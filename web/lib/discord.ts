// The link to Discord: the bot's settings, talking to Discord, and checking that a request really comes from there.
// The bot belongs to the website's owner. Its token is typed in on /owner and kept in the file store, locked with the website's own secret.
import { createCipheriv, createDecipheriv, createHash, createHmac, createPublicKey, randomBytes, timingSafeEqual, verify } from "node:crypto";
import { revalidateTag, unstable_cache } from "next/cache";
import { store } from "./store.ts";

export type Settings = {
  /** the bot: its application, the key its requests are signed with, its name and its (locked) token */
  app: string; key: string; name: string; token: string;
  /** where builds arrive */
  guild?: string; guildName?: string; channel?: string; channelName?: string;
  /** may other people send builds in */
  people: boolean;
  /** the owner's own library: straight on the website, or asked about too */
  ask: boolean;
  /** show the staff who starts the script; not set: yes */
  log?: boolean;
  /** a short message the owner wants everyone running the script to see once (a PSA); cleared when unset */
  psa?: { id: string; text: string };
  /** Roblox ids the owner has banned from the tool, with the reason the person is shown; Skyprint will not run for them. `hwid` is their device/executor id, learned
   * the first time they run after the ban, so switching Roblox accounts on the same device does not get around it. */
  banned?: { id: number; reason: string; at: number; by?: string; hwid?: string }[];
  /** personal messages waiting to be shown once to one Roblox id in their window (display-only, never run as code) */
  tells?: { id: number; key: string; text: string; at: number; by?: string; sent?: boolean }[];
  /** senders that are not taken any more */
  blocked: string[];
  /** the last builds that got a no: id:rev for that version, id:* for the build whatever becomes of it (taken off, or from the owner's own library) */
  declined: string[];
  /** what was set up on the server: the role that Verify gives and the one it takes away, where new builds are shown, where it says who runs the script, where tickets are opened, the staff's roles, what was posted where, and rights the bot turned out to need on top */
  server?: { member?: string; unverified?: string; feed?: string; runs?: string; active?: string; ticket?: string; staff?: string[]; posts?: Record<string, string>; extra?: string };
  /** the link that the website invites people with */
  invite?: string;
  /** which version of the commands Discord knows */
  commands?: number;
};

const FILE = "discord.json", secret = (what: string) => createHash("sha256").update(`${what}|${process.env.SKYPRINT_OWNER ?? ""}`).digest();
const seal = (text: string) => { const iv = randomBytes(12), c = createCipheriv("aes-256-gcm", secret("discord"), iv), body = Buffer.concat([c.update(text, "utf8"), c.final()]); return Buffer.concat([iv, c.getAuthTag(), body]).toString("base64"); };
const unseal = (text: string) => { const b = Buffer.from(text, "base64"), d = createDecipheriv("aes-256-gcm", secret("discord"), b.subarray(0, 12)); d.setAuthTag(b.subarray(12, 28)); return Buffer.concat([d.update(b.subarray(28)), d.final()]).toString("utf8"); };
/** A short stamp that only this website can make. */
export const stamp = (what: string, length = 24) => createHmac("sha256", secret("stamp")).update(what).digest("base64url").slice(0, length);
export const sameText = (a: string, b: string) => a.length === b.length && timingSafeEqual(Buffer.from(a), Buffer.from(b));

const read = async (): Promise<Settings | null> => { const f = await store.read(FILE, true); return f ? (JSON.parse(f.data.toString("utf8")) as Settings) : null; };
const remembered = unstable_cache(read, ["skyprint-discord"], { tags: ["discord"], revalidate: 86400 });
/** What is set up. `fresh`: straight from the file, for the moments right after a change. */
export const settings = (fresh = false): Promise<Settings | null> => (fresh ? read() : remembered());
/** Changes the settings; the last one who writes wins (there is one owner). */
export async function change(how: (s: Settings | null) => Settings | null): Promise<Settings | null> {
  const old = await read(), next = how(old);
  if (JSON.stringify(next) === JSON.stringify(old)) return next;
  if (next) await store.write(FILE, JSON.stringify(next), "application/json"); else await store.remove([FILE]);
  revalidateTag("discord", { expire: 0 });
  return next;
}
/** Everything that is needed to post builds is there. */
export const connected = (s: Settings | null): s is Settings & { channel: string } => !!s?.channel;

export class DiscordError extends Error { status: number; constructor(status: number, message: string) { super(message); this.status = status; } }
const API = process.env.DISCORD_API ?? "https://discord.com/api/v10";
export type Attached = { name: string; data: Buffer; type: string };

/** Asks Discord for something. `auth`: the bot's token, or null for addresses that carry their own. */
export async function ask<T = unknown>(auth: string | null, method: string, path: string, body?: unknown, files?: Attached[]): Promise<T> {
  for (let i = 0; ; i++) {
    const headers: Record<string, string> = { "User-Agent": "DiscordBot (https://skyprint-builds.vercel.app, 1)" };
    let send: BodyInit | undefined;
    if (auth) headers.Authorization = `Bot ${auth}`;
    if (files) { const f = new FormData(); f.set("payload_json", JSON.stringify(body)); files.forEach((x, k) => f.set(`files[${k}]`, new Blob([new Uint8Array(x.data)], { type: x.type }), x.name)); send = f; }
    else if (body !== undefined) { headers["Content-Type"] = "application/json"; send = JSON.stringify(body); }
    const r = await fetch(API + path, { method, headers, body: send, cache: "no-store" });
    if (r.status === 429 && i < 3) { const d = (await r.json().catch(() => ({}))) as { retry_after?: number }; await new Promise((ok) => setTimeout(ok, Math.min(8, d.retry_after ?? 1) * 1000 + 100)); continue; }
    if (!r.ok) { const d = (await r.json().catch(() => ({}))) as { message?: string; errors?: unknown }; throw new DiscordError(r.status, `${d.message ?? "Discord said no"}${d.errors ? " " + JSON.stringify(d.errors).slice(0, 300) : ""}`); }
    return (r.status === 204 ? null : await r.json()) as T;
  }
}
/** The same as the bot of these settings. */
export const bot = <T = unknown>(s: Settings, method: string, path: string, body?: unknown, files?: Attached[]) => ask<T>(unseal(s.token), method, path, body, files);

/** Was this request signed by Discord for our bot? */
export function signed(s: Pick<Settings, "key">, signature: string | null, time: string | null, body: string): boolean {
  if (!signature || !time || !/^[0-9a-f]{128}$/i.test(signature) || !/^[0-9a-f]{64}$/i.test(s.key)) return false;
  const key = createPublicKey({ key: Buffer.concat([Buffer.from("302a300506032b6570032100", "hex"), Buffer.from(s.key, "hex")]), format: "der", type: "spki" });
  try { return verify(null, Buffer.from(time + body), key, Buffer.from(signature, "hex")); } catch { return false; }
}

/** Counted up when the list below changes: Discord is told again then. */
const COMMANDS_VERSION = 3;
const COMMANDS = [{
  name: "build", description: "Show a build from the website", type: 1, contexts: [0], options: [{ type: 3, name: "name", description: "Which one (empty: a random one)", autocomplete: true }],
}, {
  name: "script", description: "Get the Skyprint script", type: 1, contexts: [0],
}, {
  name: "skyprint", description: "The builds on the Skyprint website", type: 1, default_member_permissions: "32", contexts: [0],
  options: [
    { type: 1, name: "here", description: "New builds to look at come to this channel" },
    { type: 1, name: "people", description: "May other people send builds in?", options: [{ type: 5, name: "on", description: "Yes or no", required: true }] },
    { type: 1, name: "mine", description: "Your own library: ask you first, or straight on the website?", options: [{ type: 5, name: "ask", description: "Ask me first", required: true }] },
    { type: 1, name: "rename", description: "Give a build on the website another name", options: [{ type: 3, name: "build", description: "Which one", required: true, autocomplete: true }, { type: 3, name: "name", description: "Its new name", required: true, max_length: 60 }] },
    { type: 1, name: "remove", description: "Take a build off the website", options: [{ type: 3, name: "build", description: "Which one", required: true, autocomplete: true }] },
  ],
}, {
  name: "key", description: "Make and manage Skyprint keys", type: 1, default_member_permissions: "32", contexts: [0],
  options: [
    { type: 1, name: "new", description: "Make a key", options: [
      { type: 3, name: "length", description: "How long it lasts (starts when first used)", required: true, choices: [
        { name: "1 day", value: "1" }, { name: "3 days", value: "3" }, { name: "7 days", value: "7" }, { name: "14 days", value: "14" }, { name: "30 days", value: "30" }, { name: "90 days", value: "90" }, { name: "Lifetime", value: "0" }] },
      { type: 3, name: "roblox", description: "Lock it to this Roblox name or id (optional)", max_length: 40 },
      { type: 3, name: "note", description: "A note for yourself (optional)", max_length: 100 }] },
    { type: 1, name: "revoke", description: "Turn a key off at once", options: [{ type: 3, name: "key", description: "Which key", required: true, autocomplete: true }] },
    { type: 1, name: "reset", description: "Let a key be used on a new account", options: [{ type: 3, name: "key", description: "Which key", required: true, autocomplete: true }] },
    { type: 1, name: "info", description: "Show how a key stands", options: [{ type: 3, name: "key", description: "Which key", required: true, autocomplete: true }] },
    { type: 1, name: "list", description: "The keys used most recently" },
  ],
}];
/** see the channel, write, show pictures, attach files, read what is there */
const RIGHTS = 1024 + 2048 + 16384 + 32768 + 65536;
export const inviteUrl = (s: Pick<Settings, "app">) => `https://discord.com/oauth2/authorize?client_id=${s.app}&scope=bot+applications.commands&permissions=${RIGHTS}`;

/** Takes the bot whose token this is into use. */
export async function connect(token: string, site: string): Promise<Settings> {
  token = token.trim().replace(/^Bot\s+/i, "");
  if (!/^[\w-]{20,}\.[\w-]{4,}\.[\w-]{20,}$/.test(token)) throw new DiscordError(400, "That is not a bot token. On Discord's page open Bot, press Reset Token and copy what it shows.");
  let app: { id: string; verify_key: string; name: string };
  try { app = await ask(token, "GET", "/applications/@me"); } catch (e) { throw e instanceof DiscordError && e.status === 401 ? new DiscordError(400, "Discord does not know that token. Press Reset Token there and copy the new one.") : e; }
  // the settings first: Discord tries the address out while it is being set, and the answer needs the key
  const s = (await change((old) => ({ ...(old?.app === app.id ? old : { people: old?.people ?? true, ask: old?.ask ?? false, blocked: old?.blocked ?? [], declined: old?.declined ?? [] }), app: app.id, key: app.verify_key, name: app.name, token: seal(token) })))!;
  await ask(token, "PATCH", "/applications/@me", { interactions_endpoint_url: `${site}/api/discord` });
  return tellCommands(s);
}
/** Tells Discord which commands there are, when it knows an older list. */
export async function tellCommands(s: Settings): Promise<Settings> {
  if (s.commands === COMMANDS_VERSION) return s;
  await bot(s, "PUT", `/applications/${s.app}/commands`, COMMANDS);
  return (await change((x) => x && { ...x, commands: COMMANDS_VERSION })) ?? s;
}
type Channel = { id: string; name: string; type: number; position?: number };
/** The servers the bot is in, with the channels it could write to. */
export async function places(s: Settings): Promise<{ id: string; name: string; channels: { id: string; name: string }[] }[]> {
  const guilds = await bot<{ id: string; name: string }[]>(s, "GET", "/users/@me/guilds");
  return Promise.all(guilds.slice(0, 10).map(async (g) => ({ id: g.id, name: g.name, channels: (await bot<Channel[]>(s, "GET", `/guilds/${g.id}/channels`)).filter((c) => c.type === 0 || c.type === 5).sort((a, b) => (a.position ?? 0) - (b.position ?? 0)).map((c) => ({ id: c.id, name: c.name })) })));
}
