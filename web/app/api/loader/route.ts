// The only way to get the script. A player's loader sends their key and Roblox account; if the key is good this hands back the script (hidden in the file
// store, never public), otherwise a small notice that tells them to get a key. The script text goes out only through here, after the key check.
import { DISCORD } from "../../../lib/links.ts";
import { redeem } from "../../../lib/keys.ts";
import { store } from "../../../lib/store.ts";

export const maxDuration = 30;
const CORS = { "Access-Control-Allow-Origin": "*" };
const luaHeaders = { "Content-Type": "text/plain; charset=utf-8", "Cache-Control": "no-store", ...CORS };
const lua = (body: string, status = 200) => new Response(body, { status, headers: luaHeaders });

/** A standalone Lua notice (its own ScreenGui) for when there is no script to give: a bad key, and so on. It only shows words; it never runs anything. */
function notice(title: string, text: string): string {
  const safe = (s: string) => `[[${String(s).replace(/[\u0000-\u001f]+/g, " ").replace(/\]\]/g, "] ]").slice(0, 300)}]]`;
  return [
    "local ok,err=pcall(function()",
    `local link=${safe(DISCORD)}`,
    "pcall(function() if setclipboard then setclipboard(link) end end)",
    "local host=(gethui and gethui()) or game:GetService('CoreGui')",
    "local g=Instance.new('ScreenGui') g.Name='SkyprintKey' g.ResetOnSpawn=false g.IgnoreGuiInset=true g.DisplayOrder=2000",
    "local c=Instance.new('Frame',g) c.AnchorPoint=Vector2.new(.5,.5) c.Position=UDim2.new(.5,0,.5,0) c.Size=UDim2.new(0,380,0,210) c.BackgroundColor3=Color3.fromRGB(24,20,44) c.BorderSizePixel=0",
    "Instance.new('UICorner',c).CornerRadius=UDim.new(0,10) local st=Instance.new('UIStroke',c) st.Color=Color3.fromRGB(80,70,160)",
    "local t=Instance.new('TextLabel',c) t.BackgroundTransparency=1 t.Position=UDim2.new(0,18,0,16) t.Size=UDim2.new(1,-36,0,24) t.Font=Enum.Font.GothamBold t.TextSize=18 t.TextXAlignment=Enum.TextXAlignment.Left t.TextColor3=Color3.fromRGB(255,255,255)",
    `t.Text=${safe(title)}`,
    "local b=Instance.new('TextLabel',c) b.BackgroundTransparency=1 b.Position=UDim2.new(0,18,0,48) b.Size=UDim2.new(1,-36,1,-110) b.Font=Enum.Font.Gotham b.TextSize=14 b.TextWrapped=true b.TextXAlignment=Enum.TextXAlignment.Left b.TextYAlignment=Enum.TextYAlignment.Top b.TextColor3=Color3.fromRGB(210,205,230)",
    `b.Text=${safe(text)}..'\\n\\nGet a key in the Discord (copied for you):\\n'..link`,
    "local k=Instance.new('TextButton',c) k.AnchorPoint=Vector2.new(1,1) k.Position=UDim2.new(1,-18,1,-16) k.Size=UDim2.new(0,96,0,32) k.BackgroundColor3=Color3.fromRGB(70,60,140) k.BorderSizePixel=0 k.Font=Enum.Font.GothamSemibold k.TextSize=14 k.TextColor3=Color3.fromRGB(255,255,255) k.Text='OK'",
    "Instance.new('UICorner',k).CornerRadius=UDim.new(0,8) k.MouseButton1Click:Connect(function() pcall(function() g:Destroy() end) end)",
    "g.Parent=host task.delay(30,function() if g and g.Parent then pcall(function() g:Destroy() end) end end)",
    "end) if not ok then warn('[skyprint] '..tostring(err)) end",
  ].join("\n");
}

// Slows down guessing: too many bad keys from one place and it waits. Lives as long as this server does.
const misses = new Map<string, number[]>();
function tooMany(ip: string): boolean {
  const now = Date.now(), recent = (misses.get(ip) ?? []).filter((t) => now - t < 60_000);
  misses.set(ip, recent);
  if (misses.size > 2000) misses.clear();
  return recent.length >= 12;
}
const miss = (ip: string) => misses.set(ip, [...(misses.get(ip) ?? []), Date.now()]);

async function handle(key: string, idRaw: string, name: string, ip: string): Promise<Response> {
  if (tooMany(ip)) return lua(notice("Slow down", "Too many tries from here in a minute. Wait a moment and try again."));
  const id = Number(idRaw);
  if (!Number.isInteger(id) || id <= 0 || !/^\w{3,20}$/.test(name)) return lua(notice("Who are you?", "The loader could not read your Roblox account. Use the loader exactly as the Discord gives it."));
  if (!key || key.length < 6) { miss(ip); return lua(notice("No key", "You need a key to run Skyprint. Replace PASTE-YOUR-KEY-HERE in the loader with your key.")); }
  const r = await redeem(key, id, name);
  if (!r.ok) { miss(ip); return lua(notice("Key not accepted", r.reason)); }
  const saved = await store.read("script.lua", true);
  if (!saved) return lua(notice("Just a moment", "Skyprint is being set up right now. Try again in a few minutes."));
  const prelude =
    `getgenv().SkyprintKey = ${JSON.stringify(r.key)}\n` +
    `getgenv().__SKYPRINT_KEY = ${JSON.stringify(r.key)}\n` +
    `getgenv().__SKYPRINT_LICENSE = { name = ${JSON.stringify(r.name ?? "")}, expires = ${r.expiresAt ?? "nil"} }\n`;
  return lua(prelude + saved.data.toString("utf8"));
}

export async function GET(request: Request) {
  const u = new URL(request.url), ip = (request.headers.get("x-forwarded-for") ?? "").split(",")[0].trim() || "nobody";
  return handle(u.searchParams.get("k") ?? u.searchParams.get("key") ?? "", u.searchParams.get("id") ?? "", (u.searchParams.get("n") ?? u.searchParams.get("name") ?? "").trim(), ip);
}
export async function POST(request: Request) {
  const ip = (request.headers.get("x-forwarded-for") ?? "").split(",")[0].trim() || "nobody";
  const d = (await request.json().catch(() => ({}))) as { k?: string; key?: string; id?: number | string; n?: string; name?: string };
  return handle(String(d.k ?? d.key ?? ""), String(d.id ?? ""), String(d.n ?? d.name ?? "").trim(), ip);
}
export const OPTIONS = () => new Response(null, { status: 204, headers: { ...CORS, "Access-Control-Allow-Methods": "GET, POST", "Access-Control-Allow-Headers": "content-type" } });
