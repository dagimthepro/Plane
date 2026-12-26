export const SITE = "https://skyprint-builds.vercel.app";
export const REPO = "https://github.com/dagimthepro/Plane";
/** Where people get a key and ask for help. */
export const DISCORD = "https://discord.gg/qF5G6ttJAR";
/** What a player pastes into their executor: their key, then a tiny loader that asks the website for the script. The script itself is never public. */
export const loaderLua = (key: string) =>
  `local Key = "${key}"\n` +
  `local p = game:GetService("Players").LocalPlayer\n` +
  `loadstring(game:HttpGet("${SITE}/api/loader?k=" .. Key .. "&id=" .. p.UserId .. "&n=" .. p.Name))()`;
export const KEY_PLACEHOLDER = "PASTE-YOUR-KEY-HERE";
export const LOADSTRING = loaderLua(KEY_PLACEHOLDER);
export const picture = (id: string, rev: string, view: "a" | "b" | "s") => `/pic/${id}-${rev}-${view}.webp`;
export const codeUrl = (id: string, rev?: string) => `/api/builds/${id}/code${rev ? `?rev=${rev}` : ""}`;
export const number = (n: number) => n.toLocaleString("en-US");
export const hex = (c: number) => "#" + c.toString(16).padStart(6, "0");
