// What anybody on the server can do with the bot: verify, open a ticket, copy a build's code, look one up. (Allowing builds is in review.ts.)
import { DiscordError, ask, bot, type Settings } from "./discord.ts";
import type { Entry } from "./facts.ts";
import { DISCORD, LOADSTRING, SITE, number } from "./links.ts";
import { codeOf, find } from "./site.ts";

const YELLOW = 0xffd54a;
export type Who = { id: string; name: string; staff: boolean; roles: string[] };
type Reply = { content?: string; embeds?: object[]; components?: object[]; files?: { name: string; data: Buffer; type: string }[] };

/** The card of a build: its poster, and the ways to get it. */
export function card(e: Entry, title = e.title): Reply {
  return {
    embeds: [{ color: YELLOW, title, url: `${SITE}/b/${e.id}`, description: `${number(e.blocks)} blocks, ${e.size[0]} wide, ${e.size[1]} high, ${e.size[2]} long`, image: { url: `${SITE}/b/${e.id}/opengraph-image?${e.rev}` } }],
    components: [{ type: 1, components: [{ type: 2, style: 1, label: "Copy the code", custom_id: `go|code|${e.id}` }, { type: 2, style: 5, label: "See it in 3D", url: `${SITE}/b/${e.id}` }] }],
  };
}
/** Shows a build that is new on the website in the channel for that. */
export async function announce(s: Settings, e: Entry): Promise<void> {
  if (!s.server?.feed) return;
  await fetch(`${SITE}/b/${e.id}/opengraph-image?${e.rev}`).then((r) => r.arrayBuffer()).catch(() => {}); // (drawn once now, so that Discord gets it at once)
  await bot(s, "POST", `/channels/${s.server.feed}/messages`, { ...card(e), allowed_mentions: { parse: [] } });
}

export async function verify(s: Settings, who: Who): Promise<Reply> {
  const role = s.server?.member;
  if (!role) return { content: "The role for this is not set up yet. Tell the staff." };
  if (who.roles.includes(role)) return { content: "You are verified already. Have fun!" };
  try {
    await bot(s, "PUT", `/guilds/${s.guild}/members/${who.id}/roles/${role}`);
    const old = s.server?.unverified;
    if (old && who.roles.includes(old)) await bot(s, "DELETE", `/guilds/${s.guild}/members/${who.id}/roles/${old}`).catch((e) => console.error("still has the role for unverified people", e));
    return { content: "You are in! You can write now." };
  }
  catch (e) { return { content: e instanceof DiscordError && e.status === 403 ? "The bot may not give out the role. Somebody from the staff has to move the bot's role above it in the server settings." : "That did not work. Try again in a moment." }; }
}

type Thread = { id: string; name: string; parent_id: string };
const threadName = (who: Who) => `ticket ${who.name}`.slice(0, 90);
/** A private thread for one person and the staff. One at a time. */
export async function openTicket(s: Settings, who: Who, channel: string): Promise<Reply> {
  const open = (await bot<{ threads: Thread[] }>(s, "GET", `/guilds/${s.guild}/threads/active`)).threads.find((t) => t.parent_id === channel && t.name === threadName(who));
  if (open) return { content: `You have a ticket already: <#${open.id}>` };
  const t = await bot<Thread>(s, "POST", `/channels/${channel}/threads`, { name: threadName(who), type: 12, invitable: false, auto_archive_duration: 10080 }), staff = s.server?.staff ?? [];
  await bot(s, "PUT", `/channels/${t.id}/thread-members/${who.id}`);
  await bot(s, "POST", `/channels/${t.id}/messages`, {
    content: [`<@${who.id}>`, ...staff.map((r) => `<@&${r}>`)].join(" "), allowed_mentions: { users: [who.id], roles: staff },
    embeds: [{ color: YELLOW, title: "Your ticket", description: "Write what it is about. Pictures help. Only you and the staff can read this." }],
    components: [{ type: 1, components: [{ type: 2, style: 2, label: "Close the ticket", custom_id: `go|close|${who.id}` }] }],
  });
  if (s.channel) await bot(s, "POST", `/channels/${s.channel}/messages`, { embeds: [{ color: YELLOW, description: `New ticket from <@${who.id}>: <#${t.id}>` }], allowed_mentions: { parse: [] } }).catch(() => {});
  return { content: `Your ticket is open: <#${t.id}>` };
}
export const mayClose = (who: Who, opener: string) => who.staff || who.id === opener;
export const closeTicket = (s: Settings, thread: string) => bot(s, "PATCH", `/channels/${thread}`, { archived: true, locked: true });

export async function codeFor(id: string): Promise<Reply> {
  const e = await find(id);
  if (!e) return { content: "That build is not on the website any more." };
  return { content: `**${e.title}**: open the file, copy all of it, and import it in the Library tab of Skyprint. Or open the Website tab there and pick it.`, files: [{ name: `${e.id}.txt`, data: await codeOf(e), type: "text/plain" }] };
}
export const script = (): Reply => ({ embeds: [{ color: YELLOW, title: "Skyprint", description: ["Skyprint needs a key. Get one with **/key** or from the staff, put it where it says `PASTE-YOUR-KEY-HERE`, then run this in your executor in Plane Crazy:", "```lua", LOADSTRING, "```"].join("\n") }], components: [{ type: 1, components: [{ type: 2, style: 5, label: "How it works", url: `${SITE}/script` }, { type: 2, style: 5, label: "Get a key", url: DISCORD }, { type: 2, style: 5, label: "Pick a build", url: SITE }] }] });

/** Fills in an answer that was promised with "thinking". */
export async function deliver(app: string, token: string, r: Reply): Promise<void> {
  const { files, ...body } = r;
  await ask(null, "PATCH", `/webhooks/${app}/${token}/messages/@original`, { ...body, ...(files ? { attachments: files.map((f, id) => ({ id, filename: f.name })) } : {}), allowed_mentions: { parse: [] } }, files);
}
