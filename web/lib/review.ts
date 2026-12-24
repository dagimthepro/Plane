// Builds that wait for a yes or no in Discord. While one waits, its code hangs on the message there and nowhere on the website:
// what nobody allowed costs the website nothing and cannot be seen on it.
import { createHash } from "node:crypto";
import sharp from "sharp";
import { decode, type Build } from "./codec.ts";
import { bot, change, connected, settings, stamp, type Settings } from "./discord.ts";
import type { Entry } from "./facts.ts";
import { SITE, number } from "./links.ts";
import { boxesOf, pictures } from "./pictures.ts";
import { shareCard } from "./share-card.tsx";
import { Refused, find, prepare } from "./site.ts";

export type State = "waiting" | "on" | "declined" | "off";
const COLOR: Record<State, number> = { waiting: 0xffd54a, on: 0x57d38c, declined: 0xf0616d, off: 0x8a86a8 };
type Button = { type: 2; style: number; label: string; custom_id?: string; url?: string; disabled?: boolean };
export type Embed = { title?: string; url?: string; description?: string; color?: number; image?: { url: string }; footer?: { text: string }; author?: { name: string } };
export type Message = { id: string; channel_id: string; embeds: Embed[]; attachments: { id: string; filename: string; url: string; size: number }[]; components?: { components?: { custom_id?: string }[] }[]; author?: { id: string } };

/** What a button knows: what it does, the build, its version, and who sent it ("me" for the owner). */
export type Tag = { does: string; id: string; rev: string; from: string };
const tag = (does: string, t: Omit<Tag, "does">) => [does, t.id, t.rev, t.from].join("|");
export const readTag = (s = ""): Tag => { const [does = "", id = "", rev = "", from = ""] = s.split("|"); return { does, id, rev, from }; };

export const lookUrl = (channel: string, message: string) => `${SITE}/look/${channel}-${message}-${stamp(`look|${channel}|${message}`)}`;
export function buttons(state: State, t: Omit<Tag, "does">, look?: string): { type: 1; components: Button[] }[] {
  const b = (style: number, label: string, does: string): Button => ({ type: 2, style, label, custom_id: tag(does, t) }), link = (label: string, url: string): Button => ({ type: 2, style: 5, label, url });
  const row = state === "waiting" ? [b(3, "Allow", "allow"), b(4, "Decline", "decline"), b(2, "Rename", "name"), ...(t.from === "me" ? [] : [b(2, "Block sender", "block")]), ...(look ? [link("See it in 3D", look)] : [])]
    : state === "on" ? [link("See it on the website", `${SITE}/b/${t.id}`), b(2, "Rename", "name"), b(4, "Take it off", "off")]
    : [b(2, state === "off" ? "Put it back" : "Allow after all", "allow"), ...(look ? [link("See it in 3D", look)] : [])];
  return [{ type: 1, components: row }];
}
const HEAD: Record<State, string> = { waiting: "Can this go on the website?", on: "On the website", declined: "Declined", off: "Taken off the website" };
export const show = (embed: Embed, state: State, by?: string): Embed => ({ ...embed, color: COLOR[state], author: { name: by ? `${HEAD[state]} (${by})` : HEAD[state] }, image: { url: "attachment://build.png" }, url: undefined });

/** Someone who sends builds in is only known by a short number that nobody can turn back into an address. */
export const senderOf = (ip: string) => createHash("sha256").update(stamp(`sender|${ip}`)).digest("hex").slice(0, 8);

/** Shows a build in the channel: to be allowed, or to say that it is on the website now. */
export async function post(s: Settings & { channel: string }, build: Build, entry: Entry, code: string, from: string, state: "waiting" | "on"): Promise<void> {
  const pics = await pictures(build, entry.type, entry.size), e = { ...entry, box: await boxesOf(pics) }, view = e.spawned ? "s" : "a", other = e.spawned ? "a" : "b";
  const png = (b: Buffer) => sharp(b).png().toBuffer(), card = Buffer.from(await (await shareCard(e, view, await png(pics[view]), { png: await png(pics[other]), label: e.spawned ? "Parked" : "Back" })).arrayBuffer());
  const t = { id: e.id, rev: e.rev, from };
  const embed: Embed = {
    title: e.title,
    description: [`${number(e.blocks)} blocks, ${e.size[0]} wide, ${e.size[1]} high, ${e.size[2]} long`, `${e.colored ? `${number(e.colored)} painted` : "No paint"}, ${e.settings ? `settings saved for ${number(e.settings)}` : "no settings"}`].join("\n"),
    footer: { text: from === "me" ? "From your own library" : `Sent in by ${from}` },
  };
  const m = await bot<Message>(s, "POST", `/channels/${s.channel}/messages`, { embeds: [show(embed, state)], components: buttons(state, t), attachments: [{ id: 0, filename: "build.png" }, { id: 1, filename: `${e.id}.pcb` }], allowed_mentions: { parse: [] } }, [{ name: "build.png", data: card, type: "image/png" }, { name: `${e.id}.pcb`, data: Buffer.from(code), type: "application/octet-stream" }]);
  if (state === "waiting") await bot(s, "PATCH", `/channels/${s.channel}/messages/${m.id}`, { components: buttons(state, t, lookUrl(m.channel_id, m.id)) }).catch((e) => console.error("the link to the 3D view is missing", e));
}

const busy = new Map<string, number[]>(); // for as long as this server lives: so that nobody keeps it drawing pictures
function tooOften(from: string): boolean {
  const now = Date.now(), last = (busy.get(from) ?? []).filter((t) => now - t < 60_000);
  busy.set(from, [...last, now]);
  if (busy.size > 500) busy.clear();
  return last.length >= 6;
}
const PER_PERSON = 5, WAITING = 40;

/** Someone sends a build in. Nothing of it is on the website until it is allowed. */
export async function sendIn(text: string, title: string | undefined, from: string): Promise<{ id: string; rev: string; title: string; state: "waiting" | "on" }> {
  const s = await settings();
  if (!connected(s) || (from !== "me" && !s.people)) throw new Refused(403, "The website does not take builds right now.");
  if (from !== "me" && s.blocked.includes(from)) throw new Refused(403, "Your builds are not taken here any more.");
  if (from !== "me" && tooOften(from)) throw new Refused(429, "That was a lot in one minute. Try again in a moment.");
  let build: Build;
  try { build = decode(text); } catch (e) { throw new Refused(400, e instanceof Error ? e.message : "The code is damaged."); }
  const { code, entry } = prepare(build, title), there = await find(entry.id), done = { id: entry.id, rev: entry.rev, title: entry.title };
  if (there && (there.rev === entry.rev || from !== "me")) return { ...done, title: there.title, state: "on" };
  if (refused(s, entry.id, entry.rev)) throw new Refused(422, from === "me" ? "You said no to this one in Discord." : "That build was looked at and not taken.");
  const last = await bot<Message[]>(s, "GET", `/channels/${s.channel}/messages?limit=100`), waiting = last.flatMap((m) => (m.components ?? []).flatMap((r) => (r.components ?? []).map((b) => readTag(b.custom_id)))).filter((t) => t.does === "decline");
  if (waiting.some((t) => t.id === entry.id && t.rev === entry.rev)) return { ...done, state: "waiting" };
  if (from !== "me" && waiting.filter((t) => t.from === from).length >= PER_PERSON) throw new Refused(429, `${PER_PERSON} of your builds are waiting to be looked at. Send more after that.`);
  if (from !== "me" && waiting.length >= WAITING) throw new Refused(429, "A lot of builds are waiting to be looked at. Try again later.");
  await post(s, build, entry, code, from, "waiting");
  return { ...done, state: "waiting" };
}

/** The code of a build that hangs on a message. */
export async function codeOn(m: Pick<Message, "attachments">): Promise<string> {
  const f = m.attachments.find((a) => a.filename.endsWith(".pcb"));
  if (!f) throw new Refused(410, "The code is not on this message any more.");
  const r = await fetch(f.url, { cache: "no-store" });
  if (!r.ok) throw new Refused(502, "Discord did not hand out the code. Try again.");
  return r.text();
}
const no = (id: string, rev: string) => `${id}:${rev}`;
export const refused = (s: Settings, id: string, rev?: string) => s.declined.includes(no(id, "*")) || (!!rev && s.declined.includes(no(id, rev)));
/** Keeps a no. `off`: it was on the website before. */
export const remember = (t: Tag, { block = false, off = false } = {}) => change((s) => { const n = no(t.id, off || t.from === "me" ? "*" : t.rev); return s && { ...s, declined: [n, ...s.declined.filter((d) => d !== n)].slice(0, 400), blocked: block ? [...new Set([...s.blocked, t.from])].slice(-500) : s.blocked }; });
/** Takes a no back, and lets its sender in again. */
export const forget = (id: string, from?: string) => change((s) => s && { ...s, declined: s.declined.filter((d) => !d.startsWith(id + ":")), blocked: s.blocked.filter((b) => b !== from) });
