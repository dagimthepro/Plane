// Who starts the script, while the owner has that on: one message each in the staff's channel on Discord, with what the staff needs to know them again
// and to join them. The script, its README and the script page say that this happens. Nothing of it is kept on the website. It is what a script on
// somebody's computer says about itself, so it can be made up; only that the account exists and has that name is checked with Roblox.
import { DiscordError, bot, change, settings, type Settings } from "./discord.ts";
import { mark, refresh } from "./presence.ts";
import { DISCORD, SITE } from "./links.ts";
import { checkKey } from "./keys.ts";
import { Refused } from "./site.ts";

/** The license key check. A start with no key, or a revoked / expired / wrong-account key, is turned away the same way a ban is: the script shows the reason
 * and closes. This is the live kill-switch — revoking a key in Discord drops anyone running it at their next ping. */
async function keyGate(raw: unknown, id: number): Promise<{ blocked: true; reason: string } | null> {
  const key = raw && typeof raw === "object" && typeof (raw as { key?: unknown }).key === "string" ? (raw as { key: string }).key : "";
  if (!key) return { blocked: true, reason: `This copy of Skyprint has no key. Get one in the Discord: ${DISCORD}` };
  const r = await checkKey(key, id);
  return r.ok ? null : { blocked: true, reason: `${r.reason ?? "Your key is not valid."} Get a key: ${DISCORD}` };
}

/** The places where the script works. */
export const PLACES: Record<string, string> = { "166986752": "Plane Crazy", "844929123": "Plane Crazy Arena" };
export type Run = { id: number; name: string; display: string; age?: number; executor: string; skyprint: string; game?: number; place: string; job: string; players?: number; max?: number; device: string; starts?: number; hwid?: string };
const GUID = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;
/** The page that opens Roblox in that very server. (Discord only takes web addresses, and Roblox's own web address for it leaves out which server.) */
export const joinUrl = (place: string, job: string) => `${SITE}/join?place=${place}&job=${job}`;
/** What Roblox opens for it, or undefined when that is no server of the game. */
export const joinApp = (place = "", job = ""): string | undefined => (PLACES[place] && GUID.test(job) ? `roblox://experiences/start?placeId=${place}&gameInstanceId=${job}` : undefined);

export function readRun(raw: unknown): Run {
  const d = (raw && typeof raw === "object" ? raw : {}) as Record<string, unknown>;
  const words = (k: string, max: number) => (typeof d[k] === "string" ? (d[k] as string) : "").replace(/[\p{C}\p{Zl}\p{Zp}]+/gu, " ").trim().slice(0, max);
  const count = (k: string, max: number) => { const n = d[k]; return typeof n === "number" && Number.isInteger(n) && n >= 0 && n <= max ? n : undefined; };
  const id = count("id", 1e13), name = words("name", 20), place = String(count("place", 1e13) ?? ""), job = words("job", 36);
  if (!id || !/^\w{3,20}$/.test(name)) throw new Refused(400, "That is no Roblox account.");
  if (!PLACES[place] || !GUID.test(job)) throw new Refused(400, "That is no server of Plane Crazy.");
  const hwid = typeof d.hwid === "string" ? d.hwid.replace(/[^\w:-]/g, "").slice(0, 128) || undefined : undefined;
  return { id, name, display: words("display", 20) || name, age: count("age", 20000), executor: words("executor", 40), skyprint: words("skyprint", 12), game: count("game", 1e7), place, job, players: count("players", 200), max: count("max", 200), device: words("device", 20), starts: count("starts", 1e7), hwid };
}

/** What Roblox itself says about an account. Without an answer the script's word has to do. */
async function account(id: number): Promise<{ name?: string; display?: string; since?: number; face?: string; body?: string; gone?: boolean }> {
  const get = async (url: string) => { const r = await fetch(url, { signal: AbortSignal.timeout(4000), cache: "no-store" }); return { status: r.status, d: (await r.json().catch(() => null)) as { name?: string; displayName?: string; created?: string; data?: { state?: string; imageUrl?: string }[] } | null }; };
  const users = process.env.ROBLOX_USERS ?? "https://users.roblox.com", thumbs = process.env.ROBLOX_THUMBS ?? "https://thumbnails.roblox.com";
  const pic = (kind: string, size: string) => get(`${thumbs}/v1/users/${kind}?userIds=${id}&size=${size}&format=Png&isCircular=false`).then(({ d }) => (d?.data?.[0]?.state === "Completed" ? d.data[0].imageUrl : undefined)).catch(() => undefined);
  const [who, face, body] = await Promise.all([get(`${users}/v1/users/${id}`).catch(() => ({ status: 0, d: null })), pic("avatar-headshot", "150x150"), pic("avatar", "420x420")]);
  const since = Date.parse(who.d?.created ?? "");
  return { name: who.d?.name, display: who.d?.displayName, since: Number.isFinite(since) ? since : undefined, face, body, gone: who.status === 404 };
}

/** For one Roblox id: whether the owner has banned them from the tool (with the reason they are shown), and any one personal message waiting for them. */
export async function runExtra(s: Settings, id: number, hwid?: string, learn = false): Promise<{ blocked?: true; reason?: string; tell?: { id: string; text: string } }> {
  const banned = s.banned ?? [];
  const ban = banned.find((b) => b.id === id) ?? (hwid ? banned.find((b) => b.hwid && b.hwid === hwid) : undefined);
  if (ban) {
    // learn the device the first time a banned account runs after the ban, so the same person on another Roblox account is caught too
    if (learn && hwid && !ban.hwid && ban.id === id) await change((x) => (x ? { ...x, banned: (x.banned ?? []).map((b) => (b.id === ban.id && !b.hwid ? { ...b, hwid } : b)) } : x)).catch(() => {});
    return { blocked: true, reason: ban.reason };
  }
  const now = Date.now(), t = (s.tells ?? []).find((x) => x.id === id && !x.sent && now - x.at < 7 * 864e5);
  if (!t) return {};
  // (seen once: mark it sent, and drop old ones. Rare — only on the run that first carries it.)
  await change((x) => (x ? { ...x, tells: (x.tells ?? []).map((y) => (y.key === t.key ? { ...y, sent: true } : y)).filter((y) => now - y.at < 30 * 864e5).slice(-200) } : x)).catch(() => {});
  return { tell: { id: t.key, text: t.text } };
}

const last = new Map<string, number>(), often = new Map<string, number[]>(); // for as long as this server lives
const plain = (s: string) => s.replace(/([\\*_~`|>#\[\]()<@:-])/g, "\\$1");
/** One start of the script. `from`: a short number for where it came from (see senderOf), so that nobody can fill the channel. */
export async function logRun(raw: unknown, from: string): Promise<{ shown: boolean; psa?: Settings["psa"]; blocked?: true; reason?: string; tell?: { id: string; text: string } }> {
  const s = await settings(), channel = s?.server?.runs;
  if (!s?.guild || !channel || s.log === false) throw new Refused(403, "There is no log at the moment.");
  const r = readRun(raw), now = Date.now(), lately = (often.get(from) ?? []).filter((t) => now - t < 60_000), key = `${r.id}|${r.job}`;
  if (lately.length >= 5) throw new Refused(429, "That was a lot in one minute.");
  if (often.size > 500) often.clear();
  often.set(from, [...lately, now]);
  const gate = await keyGate(raw, r.id); // the license key: no key / revoked / expired / wrong account stops here
  if (gate) return { shown: false, ...gate };
  const extra = await runExtra(s, r.id, r.hwid, true); // ban (by id or device) / a personal message for this id
  if (extra.blocked) return { shown: false, ...extra }; // banned: the script stops, so no log line and no Roblox lookup
  // they are on now, whether or not this exact start goes in the log
  await mark({ id: r.id, name: r.name, display: r.display, place: r.place, job: r.job }).catch(() => {});
  await refresh(s).catch(() => {});
  if (now - (last.get(key) ?? 0) < 600_000) return { shown: false, psa: s.psa, ...extra }; // (the same person started it again in the same server)
  if (last.size > 2000) last.clear();
  const a = await account(r.id);
  if (a.gone || (a.name && a.name.toLowerCase() !== r.name.toLowerCase())) throw new Refused(400, "That is no Roblox account.");
  last.set(key, now);
  const page = `https://www.roblox.com/users/${r.id}/profile`, since = a.since ?? (r.age !== undefined ? now - r.age * 864e5 : undefined), field = (name: string, value: string | undefined | false, inline = true) => (value ? [{ name, value, inline }] : []);
  const embed = {
    color: 0xffd54a, author: { name: `${a.display ?? r.display} (@${a.name ?? r.name})`, url: page, ...(a.face ? { icon_url: a.face } : {}) }, ...(a.body ? { thumbnail: { url: a.body } } : {}),
    description: `Started Skyprint${r.skyprint ? " " + plain(r.skyprint) : ""} in ${PLACES[r.place]} <t:${Math.floor(now / 1000)}:R>`,
    fields: [
      ...field("Roblox ID", `\`${r.id}\``), ...field("Executor", plain(r.executor) || "It does not say"), ...field("Account made", since !== undefined && `<t:${Math.floor(since / 1000)}:D>, <t:${Math.floor(since / 1000)}:R>`),
      ...field("Device", plain(r.device)), ...field("Players there", r.players !== undefined && `${r.players}${r.max ? ` of ${r.max}` : ""}`), ...field("Times started", r.starts !== undefined && r.starts > 0 && r.starts.toLocaleString("en-US")),
      ...field("Job ID", "```\n" + r.job + "\n```", false),
      ...field("To join them, run this in Plane Crazy", "```lua\ngame:GetService(\"TeleportService\"):TeleportToPlaceInstance(" + r.place + ", \"" + r.job + "\", game:GetService(\"Players\").LocalPlayer)\n```", false),
    ],
    footer: { text: "If their server is private or full, neither way gets you in." },
  };
  const link = (label: string, url: string) => ({ type: 2, style: 5, label, url });
  const act = (style: number, label: string, cid: string) => ({ type: 2, style, label, custom_id: cid });
  const isBanned = (s.banned ?? []).some((b) => b.id === r.id);
  const row = [link("Join their server", joinUrl(r.place, r.job)), link("Roblox profile", page), act(2, "Message", `run|tell|${r.id}|${r.name}`), isBanned ? act(3, "Unban", `run|unban|${r.id}|${r.name}`) : act(4, "Ban", `run|ban|${r.id}|${r.name}`)];
  try { await bot(s, "POST", `/channels/${channel}/messages`, { embeds: [embed], components: [{ type: 1, components: row }], allowed_mentions: { parse: [] } }); }
  // falls through to the shared return below
  catch (e) {
    last.delete(key);
    // (the channel was deleted: then nobody is asked in the script any more either)
    if (e instanceof DiscordError && e.status === 404) { await change((x) => x && x.server?.runs === channel ? { ...x, server: { ...x.server, runs: undefined } } : x); throw new Refused(403, "There is no log at the moment."); }
    throw e;
  }
  return { shown: true, psa: s.psa, ...extra };
}

/** A light ping while the script runs: it keeps the "on now" list right and carries any PSA the owner set. No Roblox lookup, so it stays cheap to call often. */
export async function heartbeat(raw: unknown, from: string): Promise<{ psa?: Settings["psa"]; blocked?: true; reason?: string; tell?: { id: string; text: string } }> {
  const s = await settings();
  if (!s?.guild || s.log === false) return {};
  const now = Date.now(), lately = (often.get(from) ?? []).filter((t) => now - t < 60_000);
  if (lately.length >= 8) return { psa: s.psa }; // too chatty: still answer, but do not track this one
  if (often.size > 500) often.clear();
  often.set(from, [...lately, now]);
  let r: Run;
  try { r = readRun(raw); } catch { return { psa: s.psa }; }
  const gate = await keyGate(raw, r.id);
  if (gate) return { ...gate };
  const extra = await runExtra(s, r.id, r.hwid);
  await mark({ id: r.id, name: r.name, display: r.display, place: r.place, job: r.job }).catch(() => {});
  await refresh(s).catch(() => {});
  return { psa: s.psa, ...extra };
}
