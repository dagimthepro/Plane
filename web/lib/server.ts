// Putting the owner's Discord server in order: what is there, what would be changed, and changing it when the owner presses the button on /owner.
// Nothing is ever deleted, posts only go where nobody has written yet, and how everything was is kept so that it can be put back.
import { DiscordError, bot, change, inviteUrl, settings, type Settings } from "./discord.ts";
import { LOADSTRING, REPO, SITE } from "./links.ts";
import { Refused } from "./site.ts";
import { store } from "./store.ts";

const bit = (n: number) => 1n << BigInt(n);
export const P = { KICK: bit(1), BAN: bit(2), ADMIN: bit(3), CHANNELS: bit(4), GUILD: bit(5), VIEW: bit(10), SEND: bit(11), MESSAGES: bit(13), EMBED: bit(14), ATTACH: bit(15), HISTORY: bit(16), EVERYONE: bit(17), ROLES: bit(28), HOOKS: bit(29), COMMANDS: bit(31), THREADS: bit(34), THREAD_PUBLIC: bit(35), THREAD_PRIVATE: bit(36), THREAD_SEND: bit(38) };
/** The rights by their names in Discord. */
const NAMES: Record<number, string> = { 0: "Create Invite", 1: "Kick Members", 2: "Ban Members", 3: "Administrator", 4: "Manage Channels", 5: "Manage Server", 6: "Add Reactions", 7: "View Audit Log", 8: "Priority Speaker", 9: "Video", 10: "View Channels", 11: "Send Messages", 12: "Send Text-to-Speech Messages", 13: "Manage Messages", 14: "Embed Links", 15: "Attach Files", 16: "Read Message History", 17: "Mention @everyone, @here, and All Roles", 18: "Use External Emoji", 20: "Connect", 21: "Speak", 22: "Mute Members", 23: "Deafen Members", 24: "Move Members", 25: "Use Voice Activity", 26: "Change Nickname", 27: "Manage Nicknames", 28: "Manage Roles", 29: "Manage Webhooks", 30: "Manage Expressions", 31: "Use Application Commands", 32: "Request to Speak", 33: "Manage Events", 34: "Manage Threads and Posts", 35: "Create Public Threads", 36: "Create Private Threads", 37: "Use External Stickers", 38: "Send Messages in Threads", 39: "Use Activities", 40: "Timeout Members", 42: "Use Soundboard", 43: "Create Expressions", 44: "Create Events", 45: "Use External Sounds", 46: "Send Voice Messages", 49: "Create Polls", 50: "Use External Apps", 51: "Pin Messages", 52: "Bypass Slowmode" };
const named = (b: bigint) => { const out: string[] = []; for (let i = 0; i < 63; i++) if (b & bit(i)) out.push(NAMES[i] ?? `right number ${i}`); return out; };
/** What the bot needs to put a server in order. */
export const RIGHTS = P.VIEW | P.SEND | P.EMBED | P.ATTACH | P.HISTORY | P.CHANNELS | P.ROLES | P.GUILD | P.THREADS | P.THREAD_PUBLIC | P.THREAD_PRIVATE | P.THREAD_SEND;

export type Overwrite = { id: string; type: 0 | 1; allow: string; deny: string };
export type Channel = { id: string; name: string; type: number; position: number; parent_id: string | null; topic?: string | null; permission_overwrites?: Overwrite[] };
export type Role = { id: string; name: string; permissions: string; position: number; managed: boolean; color?: number; tags?: { bot_id?: string } };
export type Guild = { id: string; name: string; icon: string | null; owner_id: string; verification_level: number; default_message_notifications: number; explicit_content_filter: number; system_channel_id: string | null; system_channel_flags: number; features: string[]; approximate_member_count?: number };
export type Auto = { id: string; name: string; trigger_type: number; enabled: boolean };
type Saved = NonNullable<Settings["server"]>;
/** `written`: who has posted in a channel already ("shut": the bot cannot look into it) */
export type Live = { guild: Guild; roles: Role[]; channels: Channel[]; me: { id: string; avatar: string | null; roles: string[] }; auto: Auto[] | null; written: Record<string, "nobody" | "us" | "others" | "shut">; saved: Saved };

const plainName = (n: string) => n.toLowerCase().replace(/[^a-z0-9-]/g, "").replace(/^-+|-+$/g, "");
type Kind = "read" | "talk" | "staff" | "ticket" | "free";
type Known = { match: string[]; emoji: string; name: string; topic: string; kind: Kind; near: string[]; make?: boolean };
/** The channels a server like this has. `near`: which channel's category it belongs to, `make`: it is added when it is missing. */
export const KNOWN = {
  welcome: { match: ["welcome", "start-here"], emoji: "👋", name: "welcome", topic: "What this server is about, and where to find what.", kind: "read", near: ["rules", "verify"], make: true },
  verify: { match: ["verify", "verification"], emoji: "✅", name: "verify", topic: "Press the button and you can write everywhere.", kind: "read", near: ["welcome", "rules"], make: true },
  rules: { match: ["rules", "rule"], emoji: "📜", name: "rules", topic: "Short and simple. Read them once.", kind: "read", near: ["welcome", "verify"], make: true },
  news: { match: ["announcements", "announcement", "news", "updates"], emoji: "📢", name: "announcements", topic: "News about Skyprint and this server.", kind: "read", near: ["social", "giveaways", "rules"], make: true },
  social: { match: ["social-media", "socials", "social"], emoji: "🚀", name: "social-media", topic: "Our videos and posts.", kind: "read", near: ["news", "giveaways"] },
  giveaways: { match: ["giveaways", "giveaway"], emoji: "🎉", name: "giveaways", topic: "Giveaways run here.", kind: "read", near: ["news", "social"] },
  script: { match: ["get-script", "script", "skyprint", "download"], emoji: "📥", name: "get-script", topic: "The Skyprint script and how to use it.", kind: "read", near: ["builds"], make: true },
  builds: { match: ["new-builds", "builds", "build-feed"], emoji: "🧩", name: "new-builds", topic: "Every build that is new on the website shows up here.", kind: "read", near: ["script"], make: true },
  general: { match: ["general", "chat", "general-chat"], emoji: "💭", name: "general", topic: "Talk about Plane Crazy and anything else.", kind: "talk", near: ["media"] },
  media: { match: ["media", "showcase"], emoji: "📷", name: "media", topic: "Screenshots and videos of your builds.", kind: "talk", near: ["general"] },
  commands: { match: ["bot-commands", "commands", "bots"], emoji: "🤖", name: "bot-commands", topic: "Use the bots here. Try /build and /script.", kind: "talk", near: ["general"] },
  cheats: { match: ["cheats", "cheat"], emoji: "🤑", name: "cheats", topic: "Scripts and tools for Plane Crazy.", kind: "free", near: ["general"] },
  support: { match: ["support", "help"], emoji: "🎟️", name: "support", topic: "Something does not work? Ask here. For private things open a ticket.", kind: "talk", near: ["ticket", "general"] },
  ticket: { match: ["ticket", "tickets", "open-a-ticket"], emoji: "🎫", name: "ticket", topic: "Open a ticket to talk to the staff in private.", kind: "ticket", near: ["support", "general"], make: true },
  staff: { match: ["staff-chat", "staff", "admin-chat", "mod-chat"], emoji: "⭐", name: "staff-chat", topic: "Only the staff can read this.", kind: "staff", near: ["logs"] },
  logs: { match: ["logs", "log", "bot-logs"], emoji: "📋", name: "logs", topic: "New builds to allow or decline, and new tickets.", kind: "staff", near: ["staff"] },
} satisfies Record<string, Known>;
export type Key = keyof typeof KNOWN;
const KEYS = Object.keys(KNOWN) as Key[], know = (k: Key): Known => KNOWN[k];
type Which = Partial<Record<Key, Channel>>;

export const GROUPS = {
  order: "Channels in the right place, and the ones that are missing",
  posts: "Welcome, rules, script and tickets, nicely written",
  verify: "The Verify button. Only people who pressed it can write",
  read: "Only the staff can write in welcome, rules, news and so on",
  staff: "Staff channels that nobody else can see",
  safe: "Discord blocks spam, slurs and invite ads by itself",
  topics: "A line under every channel that says what it is for",
  look: "Pictures for the server and the bot",
} as const;
export type Group = keyof typeof GROUPS;
type Rights = [string, bigint][];
type Edit = { name?: string; topic?: string; parent?: string; allow?: Rights; deny?: Rights };
type Act =
  | { do: "role"; name: string; color: number } | { do: "category"; name: string; before?: string } | { do: "channel"; key: Key; name: string; parent: string } | { do: "edit"; id: string; edit: Edit }
  | { do: "post"; key: Key } | { do: "guild"; patch: Record<string, unknown> } | { do: "auto"; rule: Record<string, unknown> } | { do: "everyone"; permissions: string } | { do: "icon" } | { do: "avatar" };
/** `pic`: what it will look like */
export type Step = { group: Group; text: string; pic?: string; act: Act };

const has = (r: { permissions: string }, b: bigint) => (BigInt(r.permissions) & b) !== 0n;
/** What the bot may do in the whole server. */
export function rightsOf(l: Live): bigint {
  const r = l.roles.filter((x) => x.id === l.guild.id || l.me.roles.includes(x.id)).reduce((a, x) => a | BigInt(x.permissions), 0n);
  return r & P.ADMIN ? (1n << 63n) - 1n : r;
}
const needs = (l: { saved: Saved }) => RIGHTS | BigInt(l.saved.extra ?? "0");
export const missing = (l: Live) => named(needs(l) & ~rightsOf(l));
/** Which channel is which. */
export function whichIs(channels: Channel[]): Which {
  const out: Which = {}, text = channels.filter((c) => c.type === 0 || c.type === 5);
  for (const k of KEYS) for (const m of know(k).match) { const c = text.find((x) => plainName(x.name) === m && !Object.values(out).includes(x)); if (c) { out[k] = c; break; } }
  return out;
}
const ofBot = (l: Live) => l.roles.find((r) => r.tags?.bot_id === l.me.id);
const staffRoles = (l: Live) => l.roles.filter((r) => r.id !== l.guild.id && !r.managed && (has(r, P.ADMIN) || has(r, P.GUILD) || has(r, P.KICK) || has(r, P.BAN) || has(r, P.MESSAGES)));
/** Does role a stand below role b? (Of two at the same height the older one is higher.) */
const below = (a: Role, b: Role) => a.position < b.position || (a.position === b.position && BigInt(a.id) > BigInt(b.id));
/** The role that Verify gives: one that is there already (and that the bot can give), or a new one. */
export function memberRole(l: Live): { role?: Role; tooHigh?: Role } {
  const fits = l.roles.filter((r) => !r.managed && r.id !== l.guild.id && !staffRoles(l).includes(r) && (r.id === l.saved.member || /^(verified|members?|community|user)$/.test(plainName(r.name))));
  const role = fits.find((r) => r.id === l.saved.member) ?? fits[0], mine = l.roles.filter((r) => l.me.roles.includes(r.id));
  return !role ? {} : mine.some((r) => below(role, r)) ? { role } : { tooHigh: role };
}
const of = (c: Channel | undefined, id: string) => c?.permission_overwrites?.find((o) => o.id === id);
const denied = (c: Channel | undefined, id: string, b: bigint) => (BigInt(of(c, id)?.deny ?? "0") & b) === b;
const allowed = (c: Channel | undefined, id: string, b: bigint) => (BigInt(of(c, id)?.allow ?? "0") & b) === b;
/** where the bot posts */
const WRITES: Key[] = ["welcome", "rules", "verify", "script", "builds", "ticket"], POSTS: Key[] = ["welcome", "rules", "verify", "script", "ticket"];
const TALK = P.SEND | P.THREAD_PUBLIC | P.THREAD_PRIVATE | P.THREAD_SEND, OURS = P.VIEW | P.SEND | P.EMBED | P.ATTACH | P.HISTORY;
/** Who may do what in a channel that only the staff writes in. In a ticket channel people write in their own thread, and the staff sees all of them. */
function reading(l: Live, ticket: boolean): { deny: Rights; allow: Rights } {
  const staff = staffRoles(l).filter((r) => !has(r, P.ADMIN)), own = ofBot(l);
  return { deny: [[l.guild.id, ticket ? TALK & ~P.THREAD_SEND : TALK]], allow: [...staff.map((r): [string, bigint] => [r.id, ticket ? P.SEND | P.THREAD_SEND | P.THREADS : P.SEND]), ...(own ? [[own.id, ticket ? OURS | P.THREAD_PRIVATE | P.THREAD_SEND | P.THREADS : OURS] as [string, bigint]] : [])] };
}
/** Rights that nobody should have just for being on the server. */
const TOO_MUCH = P.ADMIN | P.GUILD | P.CHANNELS | P.ROLES | P.KICK | P.BAN | P.MESSAGES | P.HOOKS | P.EVERYONE;

export const AUTO: { name: string; trigger_type: number; [k: string]: unknown }[] = [
  { name: "No slurs and nothing sexual", trigger_type: 4, trigger_metadata: { presets: [2, 3] } },
  { name: "No spam", trigger_type: 3, trigger_metadata: {} },
  { name: "Not more than 6 mentions in a message", trigger_type: 5, trigger_metadata: { mention_total_limit: 6, mention_raid_protection_enabled: true } },
  { name: "No invites to other servers", trigger_type: 1, trigger_metadata: { regex_patterns: ["(?i)discord(?:\\.gg|(?:app)?\\.com/invite)/\\w+"] } },
];

/** Would something be posted there? Not when somebody has written in it already, or when we did. */
const empty = (l: Live, k: Key, is: Which) => { const c = is[k]; return !c || (l.written[c.id] ?? "nobody") === "nobody"; };

/** Everything that would be changed right now. The same call after it was done gives an empty list. */
export function plan(l: Live): Step[] {
  const out: Step[] = [], is = whichIs(l.channels), g = l.guild.id, add = (group: Group, text: string, act: Act, pic?: string) => { out.push({ group, text, act, pic }); }, at = (c: Channel) => `#${c.name}`;
  const text = l.channels.filter((c) => c.type === 0), styled = text.filter((c) => c.name.includes("・")).length * 2 > text.length, nameOf = (k: Key) => (styled ? `${KNOWN[k].emoji}・${KNOWN[k].name}` : KNOWN[k].name);
  const cats = l.channels.filter((c) => c.type === 4).sort((a, b) => a.position - b.position), staff = staffRoles(l), own = ofBot(l);
  /** the channel it should stand next to */
  const beside = (k: Key) => know(k).near.map((n) => is[n as Key]).find((c) => c?.parent_id);

  // what is missing, and what stands around loose
  const making = KEYS.filter((k) => know(k).make && !is[k]), ours = cats.find((c) => /skyprint/i.test(c.name)), mine = (k: Key) => k === "script" || k === "builds";
  if (!ours && making.some(mine)) add("order", "Add a category for Skyprint", { do: "category", name: cats.some((c) => /[a-z]/.test(c.name)) || !cats.length ? "Skyprint" : "SKYPRINT", before: is.general?.parent_id ?? undefined });
  for (const k of making) add("order", `Add #${nameOf(k)}`, { do: "channel", key: k, name: nameOf(k), parent: mine(k) ? (ours?.id ?? "skyprint") : (beside(k)?.parent_id ?? "") });
  for (const k of KEYS) {
    const c = is[k];
    if (!c) continue;
    const edit: Edit = {}, say: string[] = [], next = beside(k);
    if (styled && !c.name.includes("・")) { edit.name = nameOf(k); say.push(`Rename ${at(c)} to #${edit.name}`); }
    if (!c.parent_id && next) { edit.parent = next.parent_id!; say.push(say.length ? `put it next to ${at(next)}` : `Put ${at(c)} next to ${at(next)}`); }
    if (say.length) add("order", say.join(" and "), { do: "edit", id: c.id, edit });
    if (!c.topic) add("topics", `${at(c)}: ${KNOWN[k].topic}`, { do: "edit", id: c.id, edit: { topic: KNOWN[k].topic } });
  }

  // what is posted
  const TEXT: [Key, string][] = [["welcome", "a welcome that shows people around"], ["rules", "seven short rules"], ["script", "the script with a short guide"], ["ticket", "a button that opens a private ticket"]];
  for (const [k, t] of TEXT) if (empty(l, k, is)) add("posts", `#${is[k]?.name ?? nameOf(k)}: ${t}`, { do: "post", key: k }, `/discord/${k}.jpg?1`);

  // the button. Another bot's button gives another role: then all of this stays as it is
  const m = memberRole(l), member = m.role?.id ?? "member", gated = !!m.role && l.channels.some((c) => c.id !== is.staff?.id && c.id !== is.logs?.id && denied(c, g, P.VIEW) && allowed(c, m.role!.id, P.VIEW));
  if (!m.tooHigh && (empty(l, "verify", is) || l.written[is.verify!.id] === "us")) {
    if (!m.role) add("verify", "Add the role Member, for everybody who pressed Verify", { do: "role", name: "Member", color: 0xffd54a });
    if (empty(l, "verify", is)) add("verify", `#${is.verify?.name ?? nameOf("verify")}: the button`, { do: "post", key: "verify" }, "/discord/verify.jpg?1");
    if (!gated) for (const k of KEYS) { const c = is[k]; if (c && know(k).kind === "talk" && !denied(c, g, P.SEND)) add("verify", `${at(c)}: everybody can read it, and write after pressing Verify`, { do: "edit", id: c.id, edit: { deny: [[g, TALK]], allow: [[member, TALK], ...staff.filter((r) => !has(r, P.ADMIN)).map((r): [string, bigint] => [r.id, TALK]), ...(own ? [[own.id, OURS | P.THREAD_SEND] as [string, bigint]] : [])] } }); }
  }

  // who may do what
  for (const k of KEYS) {
    const c = is[k], kind = know(k).kind;
    if (!c) continue;
    if (kind === "read" || kind === "ticket") {
      if (!denied(c, g, P.SEND)) add("read", `${at(c)}: only the staff can write`, { do: "edit", id: c.id, edit: reading(l, kind === "ticket") });
      else if (own && WRITES.includes(k) && !allowed(c, own.id, P.SEND)) add("read", `${at(c)}: the bot can post there`, { do: "edit", id: c.id, edit: { allow: reading(l, kind === "ticket").allow.slice(-1) } });
    }
    if (kind === "staff") {
      const parent = l.channels.find((x) => x.id === c.parent_id), hidden = denied(c, g, P.VIEW) || (!of(c, g) && denied(parent, g, P.VIEW));
      if (!hidden) add("staff", `Hide ${at(c)} from everybody but ${staff.length ? staff.map((r) => r.name).join(", ") : "you"}`, { do: "edit", id: c.id, edit: { deny: [[g, P.VIEW]], allow: [...staff.map((r): [string, bigint] => [r.id, P.VIEW | P.SEND | P.HISTORY]), ...(own ? [[own.id, OURS] as [string, bigint]] : [])] } });
    }
  }

  // the server's own protection
  const every = l.roles.find((r) => r.id === g), much = every ? BigInt(every.permissions) & TOO_MUCH : 0n;
  if (every && much) add("safe", `Take this away from @everyone: ${named(much).join(", ")}`, { do: "everyone", permissions: String(BigInt(every.permissions) & ~much) });
  // (without the right for it the bot is not told which rules there are; nothing happens then anyway)
  const auto = l.auto ?? (missing(l).length ? [] : null);
  if (auto) for (const r of AUTO) if (!auto.some((a) => a.trigger_type === r.trigger_type && (r.trigger_type !== 1 || a.name === r.name))) add("safe", r.name, { do: "auto", rule: r });
  const patch: Record<string, unknown> = {}, say: string[] = [];
  if (l.guild.verification_level < 1) { patch.verification_level = 1; say.push("accounts need a confirmed e-mail"); }
  if (l.guild.explicit_content_filter < 2) { patch.explicit_content_filter = 2; say.push("pictures are checked"); }
  if (l.guild.default_message_notifications === 0) { patch.default_message_notifications = 1; say.push("phones only ring when somebody is mentioned"); }
  const greet = is.general ?? is.welcome;
  if (!l.guild.system_channel_id && greet) { patch.system_channel_id = greet.id; patch.system_channel_flags = l.guild.system_channel_flags & ~1; say.push(`new people are greeted in ${at(greet)}`); }
  if (say.length) add("safe", `Server settings: ${say.join(", ")}`, { do: "guild", patch });

  if (!l.guild.icon) add("look", "The server gets a picture", { do: "icon" }, "/discord/server.png?1");
  if (!l.me.avatar) add("look", "The bot gets a picture", { do: "avatar" }, "/discord/bot.png?1");
  return out;
}
/** What it cannot do by itself, and why. */
export function remarks(l: Live): string[] {
  const out: string[] = [], is = whichIs(l.channels), m = memberRole(l), own = ofBot(l)?.name ?? "of the bot";
  if (m.tooHigh) out.push(`The bot cannot give people the role "${m.tooHigh.name}", because that one stands above its own role "${own}". In Discord open Server Settings, Roles, and drag "${own}" above "${m.tooHigh.name}". Then the Verify button shows up in this list.`);
  if (is.verify && l.written[is.verify.id] === "others") out.push(`Somebody has posted in #${is.verify.name} already, so the Verify button and who can write stay as they are. Delete the posts in there and the button shows up in this list.`);
  const taken = (["welcome", "rules", "script", "ticket"] as Key[]).filter((k) => is[k] && l.written[is[k]!.id] === "others").map((k) => `#${is[k]!.name}`), shut = POSTS.filter((k) => is[k] && l.written[is[k]!.id] === "shut").map((k) => `#${is[k]!.name}`);
  if (taken.length) out.push(`${taken.join(", ")}: there is a post already, so nothing new is posted. Delete it if you want the new one.`);
  if (shut.length) out.push(`${shut.join(", ")}: the bot cannot look into it, so nothing is posted there.`);
  return out;
}

/** What there is on the server right now. */
export async function look(s: Settings): Promise<Live> {
  const g = s.guild;
  if (!g) throw new Refused(400, "Pick a channel first.");
  const [me, guild, channels] = await Promise.all([bot<{ id: string; avatar: string | null }>(s, "GET", "/users/@me"), bot<Guild & { roles: Role[] }>(s, "GET", `/guilds/${g}?with_counts=true`), bot<Channel[]>(s, "GET", `/guilds/${g}/channels`)]);
  const [member, auto] = await Promise.all([bot<{ roles: string[] }>(s, "GET", `/guilds/${g}/members/${me.id}`), bot<Auto[]>(s, "GET", `/guilds/${g}/auto-moderation/rules`).catch(() => null)]);
  const is = whichIs(channels), written: Live["written"] = {};
  await Promise.all(POSTS.map(async (k) => {
    const c = is[k];
    if (!c) return;
    // (that somebody joined, a pin and the like are not posts; the bot sees who wrote, not what)
    const m = await bot<{ type: number; author: { id: string } }[]>(s, "GET", `/channels/${c.id}/messages?limit=20`).catch(() => null), real = m?.filter((x) => [0, 19, 20, 23].includes(x.type));
    written[c.id] = !real ? "shut" : real.some((x) => x.author.id !== me.id) ? "others" : real.length ? "us" : "nobody";
  }));
  return { guild, roles: guild.roles, channels, me: { ...me, roles: member.roles }, auto, written, saved: s.server ?? {} };
}

/** The server as a list to read: categories, channels, who can see and write. */
export function tree(l: Live): { name: string; channels: { name: string; mark: string }[] }[] {
  const g = l.guild.id, sort = (a: Channel, b: Channel) => (a.type === 2 ? 1 : 0) - (b.type === 2 ? 1 : 0) || a.position - b.position;
  const show = (c: Channel) => ({ name: `${c.type === 2 ? "Voice: " : "#"}${c.name}`, mark: [denied(c, g, P.VIEW) ? "hidden" : "", denied(c, g, P.SEND) ? "read only" : ""].filter(Boolean).join(", ") });
  return [{ name: "", channels: l.channels.filter((c) => !c.parent_id && c.type !== 4).sort(sort).map(show) }, ...l.channels.filter((c) => c.type === 4).sort(sort).map((k) => ({ name: `${k.name}${denied(k, g, P.VIEW) ? " (hidden)" : ""}`, channels: l.channels.filter((c) => c.parent_id === k.id).sort(sort).map(show) }))].filter((x) => x.name || x.channels.length);
}

export const rightsUrl = (s: Settings) => `${inviteUrl(s).replace(/permissions=\d+/, `permissions=${needs({ saved: s.server ?? {} }) | P.COMMANDS}`)}${s.guild ? `&guild_id=${s.guild}&disable_guild_select=true` : ""}`;
const YELLOW = 0xffd54a, pic = (n: string) => ({ image: { url: `${SITE}/discord/${n}.jpg?1` } }), link = (label: string, url: string) => ({ type: 2, style: 5, label, url }), press = (label: string, id: string, style = 1) => ({ type: 2, style, label, custom_id: id });
/** What is posted in a channel. `to`: how to point at the others. */
export function message(k: Key, to: (k: Key) => string, server: string): object {
  const row = (...b: object[]) => [{ type: 1, components: b }];
  switch (k) {
    case "welcome": return { embeds: [{ color: YELLOW, title: `Welcome to ${server}`, description: "This server is about building in Plane Crazy, and about **Skyprint**, the script that copies a build onto your plot block by block.", ...pic("welcome"), fields: [{ name: "Start here", value: `Read ${to("rules")}, then press the button in ${to("verify")}.` }, { name: "Get the script", value: `${to("script")} has it, with a short guide.` }, { name: "Pick a build", value: `The website has builds you can turn in 3D and copy. New ones show up in ${to("builds")}.` }, { name: "Need help?", value: `Ask in ${to("support")}, or open a ticket in ${to("ticket")}.` }] }], components: row(link("Open the website", SITE), link("Get the script", `${SITE}/script`)) };
    case "rules": return { embeds: [{ color: YELLOW, title: "Rules", ...pic("rules"), description: ["**1. Be nice.** No hate, no threats, no picking on people.", "**2. No spam and no ads,** here or in private messages.", "**3. Keep it clean.** Nothing sexual, nothing gory.", "**4. No scams.** Do not ask for passwords, accounts or money, and do not share anyone's private data.", `**5. Builds belong to the people who made them.** Yours is on the website and you want it off, or your name on it? Open a ticket in ${to("ticket")}.`, `**6. Use the right channel.** Questions go to ${to("support")}, bots to ${to("commands")}.`, "**7. The staff has the last word.** Whoever breaks the rules can be muted, kicked or banned.", "", "Discord's own rules count here too: https://discord.com/terms"].join("\n") }] };
    case "verify": return { embeds: [{ color: 0x57d38c, title: "One click and you are in", description: `Press **Verify** and you can write in the server. With that you say that you have read ${to("rules")}.`, ...pic("verify") }], components: row(press("Verify", "go|verify", 3)) };
    case "script": return { embeds: [{ color: YELLOW, title: "Get Skyprint", ...pic("script"), description: ["Skyprint copies a build onto your plot, with colors and settings.", "", "**1.** Join Plane Crazy and open your executor.", "**2.** Paste this and run it:", "```lua", LOADSTRING, "```", "**3.** Pick a player's build, one from your library or one from the website, and press **Build**.", "", "**Insert** shows or hides the window, **Home** pauses, **End** stops."].join("\n") }], components: row(link("More about it", `${SITE}/script`), link("Pick a build", SITE), link("The code on GitHub", REPO)) };
    default: return { embeds: [{ color: YELLOW, title: "Talk to the staff", description: "A problem you do not want to post in public, a report, or a question about your build on the website? Open a ticket. Only you and the staff can read it.", ...pic("ticket") }], components: row(press("Open a ticket", "go|ticket")) };
  }
}

const BEFORE = "server-before.json";
type Before = { at: number; channels: Channel[]; guild: Pick<Guild, "verification_level" | "explicit_content_filter" | "default_message_notifications" | "system_channel_id" | "system_channel_flags">; everyone: string };
export type Done = { text: string; ok: boolean; error?: string };
const why = (e: unknown) => (e instanceof DiscordError && e.status === 403 ? "The bot may not do that." : e instanceof DiscordError && e.status === 429 ? "Discord wants a break. Press the button again in ten minutes." : e instanceof Error ? e.message : "That did not work.");
/** Rights somebody has in a channel (or is denied), and that the bot does not have itself: it can then not touch that entry. */
class Foreign extends Error { bits: bigint; constructor(bits: bigint) { super(`The bot needs one more right for that: ${named(bits).join(", ")}. Press "Give the bot these rights" above, and then the button once more.`); this.bits = bits; } }

/** Does what was ticked. A step that fails does not stop the others; pressing the button again does what is left. */
export async function fix(groups: Group[]): Promise<Done[]> {
  const s = await settings(true);
  if (!s?.guild) throw new Refused(400, "Pick a channel first.");
  const l = await look(s), lack = missing(l);
  if (lack.length) throw new Refused(400, `The bot still needs: ${lack.join(", ")}.`);
  const steps = plan(l).filter((x) => groups.includes(x.group)), g = `/guilds/${s.guild}`, done: Done[] = [], ids: Record<string, string> = {}, is = whichIs(l.channels), may = rightsOf(l), every = l.roles.find((r) => r.id === s.guild)?.permissions ?? "0";
  if (!steps.length) return [];
  if (!(await store.read(BEFORE, true))) await store.write(BEFORE, JSON.stringify({ at: Date.now(), channels: l.channels, guild: { verification_level: l.guild.verification_level, explicit_content_filter: l.guild.explicit_content_filter, default_message_notifications: l.guild.default_message_notifications, system_channel_id: l.guild.system_channel_id, system_channel_flags: l.guild.system_channel_flags }, everyone: every } satisfies Before), "application/json");
  const saved: Saved = { ...l.saved, extra: undefined };
  const attempt = async (text: string, work: () => Promise<unknown>) => {
    try { await work(); done.push({ text, ok: true }); }
    catch (e) { console.error("server:", text, e); if (e instanceof Foreign) saved.extra = String(BigInt(saved.extra ?? "0") | e.bits); done.push({ text, ok: false, error: why(e) }); }
  };
  const member = memberRole(l).role;
  if (member) saved.member = ids.member = member.id;
  const picture = async (n: string) => { const r = await fetch(`${process.env.SKYPRINT_SITE ?? SITE}/discord/${n}.png?1`); if (!r.ok) throw new Error("The picture is not there."); return `data:image/png;base64,${Buffer.from(await r.arrayBuffer()).toString("base64")}`; };
  const roles = (r: Rights = []): Rights => r.flatMap(([id, b]): Rights => (id !== "member" ? [[id, b]] : ids.member ? [[ids.member, b]] : []));
  /** What the entries of a channel become. Those that are shut out come last: until then nobody loses anything, the bot itself least of all. */
  const mix = (have: Overwrite[] = [], e: Edit): Overwrite[] => {
    const was = new Map(have.map((x) => [x.id, x])), next = new Map<string, { allow: bigint; deny: bigint }>(), get = (id: string) => next.get(id) ?? next.set(id, { allow: BigInt(was.get(id)?.allow ?? "0"), deny: BigInt(was.get(id)?.deny ?? "0") }).get(id)!;
    for (const [id, b] of roles(e.allow)) { const x = get(id); x.allow |= b; x.deny &= ~b; }
    for (const [id, b] of roles(e.deny)) { const x = get(id); x.deny |= b; x.allow &= ~b; }
    return [...next].map(([id, x]) => ({ id, type: was.get(id)?.type ?? 0, allow: String(x.allow), deny: String(x.deny) }));
  };
  const permit = async (channel: string, o: Overwrite) => {
    try { await bot(s, "PUT", `/channels/${channel}/permissions/${o.id}`, { type: o.type, allow: o.allow, deny: o.deny }); }
    catch (e) { const more = (BigInt(o.allow) | BigInt(o.deny)) & ~may; throw e instanceof DiscordError && e.status === 403 && more ? new Foreign(more) : e; }
  };

  for (const { text, act } of steps) {
    if (act.do === "icon") await attempt(text, async () => bot(s, "PATCH", g, { icon: await picture("server") }));
    if (act.do === "avatar") await attempt(text, async () => bot(s, "PATCH", "/users/@me", { avatar: await picture("bot") }));
    if (act.do === "role") await attempt(text, async () => { saved.member = ids.member = (await bot<Role>(s, "POST", `${g}/roles`, { name: act.name, color: act.color, permissions: "0", hoist: false, mentionable: false })).id; });
    if (act.do === "category") await attempt(text, async () => {
      ids.skyprint = (await bot<Channel>(s, "POST", `${g}/channels`, { name: act.name, type: 4 })).id;
      const order = l.channels.filter((c) => c.type === 4).sort((a, b) => a.position - b.position).map((c) => c.id), i = act.before ? order.indexOf(act.before) : -1;
      if (i >= 0) { order.splice(i, 0, ids.skyprint); await bot(s, "PATCH", `${g}/channels`, order.map((id, position) => ({ id, position }))); }
    });
  }
  for (const { text, act } of steps) if (act.do === "channel") {
    const parent = act.parent === "skyprint" ? ids.skyprint : act.parent;
    await attempt(text, async () => { is[act.key] = await bot<Channel>(s, "POST", `${g}/channels`, { name: act.name, type: 0, topic: KNOWN[act.key].topic, ...(parent ? { parent_id: parent } : {}), permission_overwrites: mix([], reading(l, act.key === "ticket")) }); });
  }
  // Discord allows only two changes of a name or a topic in ten minutes, so a channel gets all of them in one go
  const locks = steps.filter((x) => x.group === "verify" && x.act.do === "edit"), edits = new Map<string, { edit: Edit; texts: string[] }>();
  for (const x of steps) if (x.act.do === "edit" && !locks.includes(x)) { const e = edits.get(x.act.id) ?? edits.set(x.act.id, { edit: {}, texts: [] }).get(x.act.id)!; e.texts.push(x.text); e.edit = { ...e.edit, ...x.act.edit, allow: [...(e.edit.allow ?? []), ...(x.act.edit.allow ?? [])], deny: [...(e.edit.deny ?? []), ...(x.act.edit.deny ?? [])] }; }
  for (const [id, { edit: e, texts }] of edits) {
    const c = l.channels.find((x) => x.id === id)!, plain = { ...(e.name ? { name: e.name } : {}), ...(e.topic ? { topic: e.topic } : {}), ...(e.parent ? { parent_id: e.parent } : {}) };
    await attempt(texts.join("; "), async () => { if (Object.keys(plain).length) await bot(s, "PATCH", `/channels/${id}`, plain); for (const o of mix(c.permission_overwrites, e)) await permit(id, o); });
  }
  const to = (k: Key) => (is[k] ? `<#${is[k]!.id}>` : `#${KNOWN[k].name}`);
  let button = !!is.verify && l.written[is.verify.id] === "us";
  for (const { text, act } of steps) {
    if (act.do === "post") await attempt(text, async () => {
      const c = is[act.key];
      if (!c) throw new Error("The channel for it is missing.");
      if (act.key === "verify" && !ids.member) throw new Error("The role for it is missing.");
      await bot(s, "POST", `/channels/${c.id}/messages`, { ...message(act.key, to, l.guild.name), allowed_mentions: { parse: [] } });
      if (act.key === "verify") button = true;
    });
    if (act.do === "guild") await attempt(text, () => bot(s, "PATCH", g, act.patch));
    if (act.do === "auto") await attempt(text, () => bot(s, "POST", `${g}/auto-moderation/rules`, { ...act.rule, event_type: 1, enabled: true, actions: [{ type: 1, metadata: { custom_message: "That is not allowed on this server." } }, { type: 2, metadata: { channel_id: s.channel } }], exempt_roles: staffRoles(l).map((r) => r.id).slice(0, 20) }));
  }
  // only when the button is there and gives a role: otherwise nobody could write any more
  for (const { text, act } of locks) if (act.do === "edit") await attempt(text, async () => { if (!button || !ids.member) throw new Error("Not done, because the Verify button is not there."); for (const o of mix(l.channels.find((x) => x.id === act.id)?.permission_overwrites, act.edit)) await permit(act.id, o); });
  // (last: the bot itself may have one of these rights only because everybody has it)
  for (const { text, act } of steps) if (act.do === "everyone") await attempt(text, () => bot(s, "PATCH", `${g}/roles/${s.guild}`, { permissions: act.permissions }));
  await change((x) => x && { ...x, server: { ...saved, feed: is.builds?.id ?? saved.feed, ticket: is.ticket?.id ?? saved.ticket, staff: staffRoles(l).map((r) => r.id).slice(0, 5) } });
  return done;
}

/** Is there something to go back to? */
export const canGoBack = async () => !!(await store.read(BEFORE, true));
/** Names, places, topics and rights of the channels and the server's settings as they were before the first time. What was added stays; it can be deleted by hand. */
export async function goBack(): Promise<Done[]> {
  const s = await settings(true), f = await store.read(BEFORE, true);
  if (!s?.guild || !f) throw new Refused(404, "There is nothing to go back to.");
  const b = JSON.parse(f.data.toString("utf8")) as Before, now = new Map((await bot<Channel[]>(s, "GET", `/guilds/${s.guild}/channels`)).map((c) => [c.id, c])), done: Done[] = [];
  const attempt = async (text: string, work: () => Promise<unknown>) => { try { await work(); done.push({ text, ok: true }); } catch (e) { console.error("back:", text, e); done.push({ text, ok: false, error: why(e) }); } };
  const same = (a?: Overwrite, x?: Overwrite) => (a?.allow ?? "0") === (x?.allow ?? "0") && (a?.deny ?? "0") === (x?.deny ?? "0");
  for (const c of b.channels) {
    const n = now.get(c.id), old = c.permission_overwrites ?? [], cur = n?.permission_overwrites ?? [], plain = { ...(n?.name !== c.name ? { name: c.name } : {}), ...((n?.topic ?? "") !== (c.topic ?? "") ? { topic: c.topic ?? "" } : {}), ...(n?.parent_id !== c.parent_id ? { parent_id: c.parent_id } : {}) };
    const put = old.filter((o) => !same(o, cur.find((x) => x.id === o.id))), drop = cur.filter((x) => !old.some((o) => o.id === x.id));
    if (!n || (!Object.keys(plain).length && !put.length && !drop.length)) continue;
    // everybody first, so that the bot does not lose sight of the channel on the way
    const first = (id: string) => (id === s.guild ? 0 : 1), todo = [...put.map((o) => ({ id: o.id, o })), ...drop.map((o) => ({ id: o.id, o: undefined }))].sort((x, y) => first(x.id) - first(y.id));
    await attempt(`#${c.name}`, async () => { if (Object.keys(plain).length) await bot(s, "PATCH", `/channels/${c.id}`, plain); for (const { id, o } of todo) await (o ? bot(s, "PUT", `/channels/${c.id}/permissions/${id}`, { type: o.type, allow: o.allow, deny: o.deny }) : bot(s, "DELETE", `/channels/${c.id}/permissions/${id}`)); });
  }
  await attempt("Server settings", () => bot(s, "PATCH", `/guilds/${s.guild}`, b.guild));
  await attempt("Rights of @everyone", async () => {
    try { await bot(s, "PATCH", `/guilds/${s.guild}/roles/${s.guild}`, { permissions: b.everyone }); }
    catch (e) { throw e instanceof DiscordError && e.status === 403 ? new Error(`The bot may not give rights that it does not have. Do it by hand in Server Settings, Roles, @everyone: ${named(BigInt(b.everyone) & TOO_MUCH).join(", ")}.`) : e; }
  });
  if (done.every((d) => d.ok || d.text === "Rights of @everyone")) await store.remove([BEFORE]);
  return done;
}
