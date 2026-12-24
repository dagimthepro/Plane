// Who may use /owner: the one with the website's key. The script makes a link that works for a quarter of an hour; after that the browser is remembered.
import { cookies } from "next/headers";
import { sameText, stamp } from "./discord.ts";
import { Refused, checkOwner } from "./site.ts";

const COOKIE = "skyprint-owner";
const make = (what: string, seconds: number) => { const until = Math.floor(Date.now() / 1000) + seconds; return `${until}.${stamp(`${what}|${until}`, 43)}`; };
const good = (what: string, token = "") => { const [until, mark = ""] = token.split("."); return +until * 1000 > Date.now() && sameText(mark, stamp(`${what}|${until}`, 43)); };

export const link = () => `/owner#${make("link", 15 * 60)}`;
export async function enter(token: string): Promise<void> {
  if (!good("link", token)) throw new Refused(401, "That link is too old. Make a new one in Skyprint: Website tab, Discord.");
  (await cookies()).set(COOKIE, make("cookie", 30 * 86400), { httpOnly: true, secure: process.env.NODE_ENV === "production" && !process.env.SKYPRINT_DATA, sameSite: "strict", path: "/", maxAge: 30 * 86400 });
}
/** Throws when it is not the owner. */
export async function mustBeOwner(request: Request): Promise<void> {
  const key = request.headers.get("x-skyprint-key");
  if (key) return checkOwner(key);
  if (!good("cookie", (await cookies()).get(COOKIE)?.value)) throw new Refused(401, "Open this page from Skyprint: Website tab, Discord.");
  const origin = request.headers.get("origin");
  if (request.method !== "GET" && origin && new URL(origin).host !== request.headers.get("host")) throw new Refused(403, "This has to come from the website itself.");
}
