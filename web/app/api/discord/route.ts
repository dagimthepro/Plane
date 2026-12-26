// What people press and type in Discord arrives here.
import { after } from "next/server";
import { DiscordError, ask, change, settings, signed, tellCommands, type Settings } from "../../../lib/discord";
import { DISCORD, SITE, loaderLua } from "../../../lib/links";
import { describe, keyInfo, makeKey, recentKeys, resetKey, revoke, robloxId } from "../../../lib/keys";
import { buttons, codeOn, forget, lookUrl, readTag, remember, show, type Embed, type Message, type State, type Tag } from "../../../lib/review";
import { Refused, codeOf, find, list, publish, unpublish } from "../../../lib/site";
import { announce, card, closeTicket, codeFor, deliver, mayClose, openTicket, script, verify, type Who } from "../../../lib/visitors";

export const maxDuration = 60;

type Option = { name: string; type: number; value?: string | number | boolean; focused?: boolean; options?: Option[] };
type Field = { custom_id?: string; value?: string; component?: Field; components?: Field[] };
type Interaction = {
  type: number; token: string; application_id: string; guild_id?: string; channel?: { id: string; name?: string }; channel_id?: string;
  member?: { permissions: string; roles?: string[]; user: { id: string; username: string; global_name?: string } };
  message?: Message; data?: { name?: string; custom_id?: string; options?: Option[]; components?: Field[] };
};
const PING = 1, COMMAND = 2, BUTTON = 3, TYPING = 4, FORM = 5;
const answer = (type: number, data?: object) => Response.json(data ? { type, data } : { type });
const whisper = (text: string) => answer(4, { content: text, flags: 64, allowed_mentions: { parse: [] } });
/** Manage Server or Administrator */
const mayDecide = (i: Interaction) => { const p = BigInt(i.member?.permissions ?? "0"); return (p & 32n) !== 0n || (p & 8n) !== 0n; };
const nameOf = (i: Interaction) => i.member?.user.global_name || i.member?.user.username || "someone";
const whoIs = (i: Interaction): Who => ({ id: i.member?.user.id ?? "", name: i.member?.user.username ?? "someone", staff: mayDecide(i), roles: i.member?.roles ?? [] });
/** Answers in a moment; until then Discord shows that the bot is thinking. `quiet`: only the one who asked sees it. */
function soon(i: Interaction, quiet: boolean, work: () => Promise<Parameters<typeof deliver>[2]>) {
  after(async () => { let r; try { r = await work(); } catch (e) { console.error("an answer in Discord did not work", e); r = { content: why(e) }; } await deliver(i.application_id, i.token, r).catch((e) => console.error("not delivered", e)); });
  return answer(5, quiet ? { flags: 64 } : {});
}
/** The buttons for everybody: go|what|more */
function go(i: Interaction, s: Settings, what: string, more: string): Response {
  const who = whoIs(i), here = i.channel?.id ?? i.channel_id ?? "";
  if (what === "verify") return soon(i, true, () => verify(s, who));
  if (what === "ticket") return soon(i, true, () => openTicket(s, who, here));
  if (what === "code") return soon(i, true, () => codeFor(more));
  if (what === "close") {
    if (!mayClose(who, more)) return whisper("Only the staff or the one who opened it can close it.");
    after(async () => { await new Promise((ok) => setTimeout(ok, 1500)); await closeTicket(s, here).catch((e) => console.error("ticket not closed", e)); });
    return answer(4, { content: `Closed by ${nameOf(i)}. The staff can open it again.`, allowed_mentions: { parse: [] } });
  }
  return whisper("That button is from an older version.");
}
const why = (e: unknown) => (e instanceof Refused || e instanceof DiscordError ? e.message : "Something went wrong. Try again.");

/** Does something that takes longer than Discord waits: the message says so at once, and shows what came out of it when it is done. */
function later(i: Interaction, embed: Embed, saying: string, work: () => Promise<{ embed: Embed; components: object[] }>, back: object[]) {
  after(async () => {
    const edit = (body: object) => ask(null, "PATCH", `/webhooks/${i.application_id}/${i.token}/messages/@original`, body);
    try { await edit({ ...(({ embed: e, components }) => ({ embeds: [e], components }))(await work()) }); }
    catch (e) { console.error("a decision in Discord did not work", e); await edit({ embeds: [{ ...embed, image: { url: "attachment://build.png" }, footer: { text: `That did not work: ${why(e)}` } }], components: back }).catch(() => {}); }
  });
  return answer(7, { embeds: [{ ...embed, image: { url: "attachment://build.png" }, author: { name: saying } }], components: [] });
}

function press(i: Interaction, s: Settings, t: Tag, m: Message): Response {
  const by = nameOf(i), embed = m.embeds[0] ?? {}, look = lookUrl(m.channel_id, m.id), was = (m.components ?? []) as object[], who = { id: t.id, rev: t.rev, from: t.from };
  const set = (state: State, tag = who, e = embed) => ({ embed: show(e, state, by), components: buttons(state, tag, look) });
  const now = (state: State) => { const n = set(state); return answer(7, { embeds: [n.embed], components: n.components }); };
  switch (t.does) {
    case "allow":
      return later(i, embed, "Putting it on the website", async () => {
        const known = !!(await find(t.id)), { entry } = await publish(await codeOn(m), embed.title, true);
        await forget(t.id, t.from);
        if (!known) await announce(s, entry).catch((e) => console.error("not announced", e));
        return set("on", { ...who, rev: entry.rev }, { ...embed, title: entry.title });
      }, was);
    case "decline": after(() => remember(t).then(() => {}, (e) => console.error("not remembered", e))); return now("declined");
    case "block": after(() => remember(t, { block: true }).then(() => {}, (e) => console.error("not remembered", e))); return now("declined");
    case "off": return later(i, embed, "Taking it off", async () => { await unpublish(t.id); await remember(t, { off: true }); return set("off"); }, was);
    case "name": return answer(9, { custom_id: `name|${t.id}|${t.rev}|${t.from}`, title: "Rename the build", components: [{ type: 18, label: "Its name on the website", component: { type: 4, custom_id: "name", style: 1, min_length: 2, max_length: 60, required: true, value: (embed.title ?? "").slice(0, 60) } }] });
    default: return whisper("That button is from an older version.");
  }
}

const typed = (f: Field[] = [], id: string): string => { for (const x of f) { if (x.custom_id === id) return x.value ?? ""; const v = typed([...(x.component ? [x.component] : []), ...(x.components ?? [])], id); if (v) return v; } return ""; };
async function rename(id: string, name: string) { const e = await find(id); if (!e) throw new Refused(404, "That build is not on the website any more."); return (await publish((await codeOf(e)).toString("utf8"), name, true)).entry; }

async function form(i: Interaction, t: Tag, m: Message | undefined): Promise<Response> {
  const name = typed(i.data?.components, "name").trim();
  if (!m || name.length < 2) return whisper("Type at least two letters.");
  const embed = { ...(m.embeds[0] ?? {}), title: name.slice(0, 60) }, was = (m.components ?? []) as object[], on = was.length > 0 && JSON.stringify(was).includes("off|");
  if (!on) return answer(7, { embeds: [{ ...embed, image: { url: "attachment://build.png" } }], components: was });
  return later(i, m.embeds[0], "Renaming it", async () => { const e = await rename(t.id, name); return { embed: show({ ...embed, title: e.title }, "on", nameOf(i)), components: buttons("on", { id: t.id, rev: e.rev, from: t.from }) }; }, was);
}

// The Message / Ban / Unban buttons under a line in the run log. Only the staff (Manage Server) get this far.
function runButton(i: Interaction): Response {
  const [, act = "", id = "", name = ""] = (i.data?.custom_id ?? "").split("|");
  if (!/^\d+$/.test(id)) return whisper("That log entry is from an older version.");
  if (act === "unban") { after(() => change((s) => (s ? { ...s, banned: (s.banned ?? []).filter((b) => String(b.id) !== id) } : s)).then(() => {}, (e) => console.error("not unbanned", e))); return whisper(`@${name} can use Skyprint again.`); }
  if (act !== "ban" && act !== "tell") return whisper("That button is from an older version.");
  const tell = act === "tell";
  return answer(9, { custom_id: `run${act}|${id}|${name}`, title: (tell ? "Message @" : "Ban @") + name.slice(0, 20), components: [{ type: 18, label: tell ? "A message to show them (text only, never run)" : "Why — they see this reason when it closes", component: { type: 4, custom_id: "text", style: 2, min_length: 1, max_length: 300, required: true } }] });
}
// The ban / message modal was submitted. Answer Discord at once (a quick ack) and do the save afterwards, so a slow write never shows "did not respond in time".
function runForm(i: Interaction): Response {
  const [kind = "", id = "", name = ""] = (i.data?.custom_id ?? "").split("|"), rid = Number(id);
  const text = typed(i.data?.components, "text").replace(/\s+/g, " ").trim().slice(0, 300);
  if (!Number.isInteger(rid) || rid <= 0) return whisper("That log entry is from an older version.");
  if (!text) return whisper("Type something first.");
  const by = nameOf(i);
  after(async () => {
    const say = (content: string) => ask(null, "PATCH", `/webhooks/${i.application_id}/${i.token}/messages/@original`, { content, allowed_mentions: { parse: [] } }).catch((e) => console.error("not delivered", e));
    try {
      if (kind === "runban") {
        await change((s) => (s ? { ...s, banned: [...(s.banned ?? []).filter((b) => b.id !== rid), { id: rid, reason: text, at: Date.now(), by }].slice(-500) } : s));
        await say(`🔨 @${name} is banned from Skyprint. They get a 30-second countdown, then it closes and shows your reason and the Discord: “${text}”. The same person on another Roblox account is blocked too, once they next run it on that device.`);
      } else {
        await change((s) => (s ? { ...s, tells: [...(s.tells ?? []).filter((t) => t.id !== rid || t.sent), { id: rid, key: String(Date.now()), text, at: Date.now(), by }].slice(-200) } : s));
        await say(`💬 Message queued for @${name}. They'll see it once in Skyprint: “${text}”`);
      }
    } catch (e) { console.error("run form", e); await say(why(e)); }
  });
  return answer(5, { flags: 64 });
}
// The owner makes and manages keys here. All answers are only for the one who asked.
function keyCommand(i: Interaction): Response {
  const sub = i.data?.options?.[0], arg = (n: string) => sub?.options?.find((o) => o.name === n)?.value, by = nameOf(i);
  if (sub?.name === "new") {
    const v = String(arg("length") ?? "0"), days = v === "0" ? null : Number(v), roblox = String(arg("roblox") ?? "").trim(), note = String(arg("note") ?? "").trim() || undefined;
    return soon(i, true, async () => {
      let boundId: number | null = null, boundName: string | undefined, warn = "";
      if (roblox) { const who = await robloxId(roblox); if (who) { boundId = who.id; boundName = who.name; } else warn = `\n\n⚠️ No Roblox account "${roblox}" found — made it unlocked instead (it locks to whoever uses it first).`; }
      const made = await makeKey({ days, boundId, boundName, by, note });
      const life = days == null ? "Lifetime" : `${days} day${days === 1 ? "" : "s"}`, lock = boundId != null ? `Locked to ${boundName} (\`${boundId}\`)` : "Locks to the first account that uses it";
      return { embeds: [{ color: 0xffd54a, title: "New key", description: [`**\`${made.key}\`**`, `Length: ${life} — the clock starts the first time it is used`, lock, note ? `Note: ${note}` : "", "", "Give the buyer this. They paste it into their executor while in Plane Crazy:", "```lua", loaderLua(made.key), "```"].filter(Boolean).join("\n") + warn }] };
    });
  }
  const raw = String(arg("key") ?? "").trim();
  if (sub?.name === "revoke") return soon(i, true, async () => ({ content: (await revoke(raw)) ? `🔴 \`${raw}\` is off. New starts are refused at once; anyone already running it is dropped within a couple of minutes.` : "No such key, or it was already off." }));
  if (sub?.name === "reset") return soon(i, true, async () => ({ content: (await resetKey(raw)) ? `♻️ \`${raw}\` is unlocked and its clock is reset. The next account to use it takes it over.` : "No such key." }));
  if (sub?.name === "info") return soon(i, true, async () => { const k = await keyInfo(raw); return { embeds: [{ color: 0xffd54a, title: "Key", description: k ? describe(k) : "No such key." }] }; });
  if (sub?.name === "list") return soon(i, true, async () => { const ks = await recentKeys(15); return { embeds: [{ color: 0xffd54a, title: "Recent keys", description: ks.length ? ks.map((k) => `\`${k.key}\` — ${describe(k).split("\n")[2] ?? ""}${k.boundName ? ` · ${k.boundName}` : ""}`).join("\n") : `No keys yet. Make one with /key new, or join ${DISCORD}.` }] }; });
  return whisper("I don't know that key command.");
}
async function command(i: Interaction): Promise<Response> {
  if (i.data?.name === "key") return keyCommand(i);
  if (i.data?.name === "script") return soon(i, true, async () => script());
  if (i.data?.name === "build") return soon(i, false, async () => { const all = await list(), q = String(i.data?.options?.[0]?.value ?? ""), e = q ? all.find((x) => x.id === q.toUpperCase()) ?? all.find((x) => x.title.toLowerCase().includes(q.toLowerCase())) : all[Math.floor(Math.random() * all.length)]; return e ? card(e) : { content: "No build has that name. Pick one of those that come up while you type, or leave it empty for a random one." }; });
  const sub = i.data?.options?.[0], arg = (n: string) => sub?.options?.find((o) => o.name === n)?.value, channel = i.channel?.id ?? i.channel_id;
  if (sub?.name === "here" && channel) {
    await change((s) => s && { ...s, guild: i.guild_id, guildName: s.guild === i.guild_id ? s.guildName : undefined, channel, channelName: i.channel?.name });
    return whisper("New builds come to this channel from now on. You allow or decline them with the buttons. Only you see this.");
  }
  if (sub?.name === "people") { const on = arg("on") === true; await change((s) => s && { ...s, people: on }); return whisper(on ? "Other people can send builds in now. Nothing goes on the website before you allow it." : "Only your own library can send builds now."); }
  if (sub?.name === "mine") { const a = arg("ask") === true; await change((s) => s && { ...s, ask: a }); return whisper(a ? "Your own library asks you here first from now on." : "Your own library goes straight on the website."); }
  if (sub?.name === "remove" || sub?.name === "rename") {
    const id = String(arg("build") ?? "").toUpperCase(), e = await find(id);
    if (!e) return whisper("Pick one of the builds that come up while you type.");
    after(async () => {
      const say = (content: string) => ask(null, "PATCH", `/webhooks/${i.application_id}/${i.token}/messages/@original`, { content });
      try { if (sub.name === "remove") { await unpublish(id); await remember({ does: "off", id, rev: e.rev, from: "me" }, { off: true }); await say(`"${e.title}" is off the website.`); } else { const n = await rename(id, String(arg("name") ?? "")); await say(`It is called "${n.title}" now: ${SITE}/b/${id}`); } } catch (x) { await say(why(x)).catch(() => {}); }
    });
    return answer(5, { flags: 64 });
  }
  return whisper("I don't know that command.");
}

async function suggest(i: Interaction): Promise<Response> {
  const first = i.data?.options?.[0], q = String((first?.focused ? first : first?.options?.find((o) => o.focused))?.value ?? "").toLowerCase();
  if (i.data?.name === "key") {
    const ks = await recentKeys(25);
    const label = (k: Awaited<ReturnType<typeof recentKeys>>[number]) => `${k.key}${k.revoked ? " · off" : k.boundName ? ` · ${k.boundName}` : k.activatedAt ? " · active" : " · unused"}${k.note ? ` · ${k.note}` : ""}`.slice(0, 100);
    return answer(8, { choices: ks.filter((k) => `${k.key} ${k.boundName ?? ""} ${k.note ?? ""}`.toLowerCase().includes(q)).slice(0, 25).map((k) => ({ name: label(k), value: k.key })) });
  }
  const all = await list();
  return answer(8, { choices: all.filter((e) => `${e.title} ${e.id}`.toLowerCase().includes(q)).slice(0, 25).map((e) => ({ name: `${e.title}, ${e.blocks} blocks`.slice(0, 100), value: e.id })) });
}

let looked = 0, syncedAt = 0; // (requests with a wrong signature must not make it read the settings from the file over and over)
export async function POST(request: Request) {
  const body = await request.text(), sig = request.headers.get("x-signature-ed25519"), time = request.headers.get("x-signature-timestamp");
  let s: Settings | null = await settings();
  if ((!s || !signed(s, sig, time, body)) && sig && time && Date.now() - looked > 1500) { looked = Date.now(); s = await settings(true); }
  if (!s || !signed(s, sig, time, body)) return new Response("invalid request signature", { status: 401 });
  // keep Discord's list of commands in step with the code (tellCommands does nothing when it is already up to date)
  if (Date.now() - syncedAt > 300_000) { syncedAt = Date.now(); after(() => tellCommands(s).catch((e) => console.error("commands not synced", e))); }
  const i = JSON.parse(body) as Interaction;
  if (i.type === PING) return answer(1);
  const [go_, what = "", more = ""] = (i.data?.custom_id ?? "").split("|"), open = i.data?.name === "script" || i.data?.name === "build";
  if (i.type === BUTTON && go_ === "go") return go(i, s, what, more);
  if (!open && !mayDecide(i)) return i.type === TYPING ? answer(8, { choices: [] }) : whisper("You need the Manage Server permission for that.");
  if (i.type === COMMAND) return command(i);
  if (i.type === TYPING) return suggest(i);
  if (i.type === BUTTON && go_ === "run") return runButton(i);
  if (i.type === FORM && (go_ === "runban" || go_ === "runtell")) return runForm(i);
  const t = readTag(i.data?.custom_id);
  if (i.type === BUTTON && i.message) return press(i, s, t, i.message);
  if (i.type === FORM) return form(i, t, i.message);
  return whisper("I don't know what that was.");
}
