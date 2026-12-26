import { revalidatePath } from "next/cache";
import { DiscordError, bot, change, connect, inviteUrl, places, settings, tellCommands, type Settings } from "../../../lib/discord";
import { SITE } from "../../../lib/links";
import { enter, link, mustBeOwner } from "../../../lib/owner";
import { GROUPS, canGoBack, fix, front, goBack, look, missing, plan, remarks, rightsUrl, tooHigh, tree, type Done, type Group } from "../../../lib/server";
import { Refused, checkOwner, redraw } from "../../../lib/site";

export const maxDuration = 300;
/** What the page shows. The token itself never leaves the server. */
async function state(s: Settings | null) {
  if (!s) return { ok: true, bot: null };
  let where: Awaited<ReturnType<typeof places>> = [], trouble = "";
  try { where = await places(s); } catch (e) { trouble = e instanceof DiscordError ? (e.status === 401 ? "Discord does not take the token any more. Paste a new one." : e.message) : "Discord does not answer right now."; }
  return { ok: true, bot: { name: s.name, invite: inviteUrl(s), guild: s.guild, channel: s.channel, people: s.people, ask: s.ask, log: s.server?.runs ? s.log !== false : undefined, active: !!s.server?.active, psa: s.psa?.text ?? "", invites: s.invite ?? "", blocked: s.blocked.length, banned: s.banned ?? [], pending: (s.tells ?? []).filter((t) => !t.sent).map((t) => ({ id: t.id, text: t.text })) }, where, trouble };
}
/** The server the bot works in: how it is, and what would be changed. */
async function server(done?: Done[]) {
  const s = await settings(true);
  if (!s?.guild) throw new Refused(400, "Pick a channel first.");
  await tellCommands(s).catch((e) => console.error("the commands are not up to date", e));
  const l = await look(s), steps = plan(l);
  return { ok: true, server: { name: l.guild.name, missing: missing(l), rights: rightsUrl(s), tree: tree(l), roles: [...l.roles].sort((a, b) => b.position - a.position).map((r) => r.name), high: tooHigh(l), remarks: remarks(l), groups: (Object.keys(GROUPS) as Group[]).map((k) => ({ key: k, title: GROUPS[k], steps: steps.filter((x) => x.group === k).map((x) => ({ text: x.text, pic: x.pic })) })), back: await canGoBack(), done } };
}
/** The link that the website invites people with: one that was pasted, one that the bot makes (no link given), or none any more (""). */
async function invite(link?: string): Promise<Settings | null> {
  const s = await settings(true);
  if (!s) throw new Refused(400, "Connect the bot first.");
  let code = "";
  if (link === undefined) {
    if (!s.guild) throw new Refused(400, "Pick a channel first.");
    const channel = await front(s);
    try { code = (await bot<{ code: string }>(s, "POST", `/channels/${channel}/invites`, { max_age: 0, max_uses: 0 })).code; }
    catch (e) { throw e instanceof DiscordError && e.status === 403 ? new Refused(400, "The bot may not make invites. Make one in Discord (Invite People, never expires) and paste it here.") : e; }
  } else if (link.trim()) {
    code = /^(?:https?:\/\/)?(?:www\.)?(?:discord\.gg|discord(?:app)?\.com\/invite)\/([\w-]{2,40})\/?$/.exec(link.trim())?.[1] ?? "";
    if (!code) throw new Refused(400, "That is not an invite link. It looks like https://discord.gg/abc123.");
    const to = await bot<{ guild?: { id: string } }>(s, "GET", `/invites/${code}`).catch(() => null);
    if (!to) throw new Refused(400, "Discord does not know that invite. Make a new one that never expires.");
    if (s.guild && to.guild?.id !== s.guild) throw new Refused(400, "That invite goes to another server.");
  }
  const next = await change((x) => x && { ...x, invite: code ? `https://discord.gg/${code}` : undefined });
  revalidatePath("/", "layout");
  return next;
}
const fail = (e: unknown) => {
  if (e instanceof Refused || e instanceof DiscordError) return Response.json({ ok: false, error: e.message }, { status: e instanceof Refused ? e.status : 400 });
  console.error("the owner's page", e);
  return Response.json({ ok: false, error: "That did not work. Try again." }, { status: 500 });
};

export async function GET(request: Request) { try { await mustBeOwner(request); return Response.json(await state(await settings(true))); } catch (e) { return fail(e); } }

export async function POST(request: Request) {
  try {
    const d = (await request.json().catch(() => ({}))) as { do?: string; token?: string; guild?: string; channel?: string; people?: boolean; ask?: boolean; log?: boolean; psa?: string; steps?: string[]; link?: string; id?: number; reason?: string; text?: string };
    if (d.do === "link") { checkOwner(request.headers.get("x-skyprint-key")); return Response.json({ ok: true, link: SITE + link() }); }
    if (d.do === "enter") { await enter(d.token ?? ""); return Response.json(await state(await settings(true))); }
    await mustBeOwner(request);
    const at = process.env.SKYPRINT_SITE ?? SITE;
    switch (d.do) {
      case "connect": return Response.json(await state(await connect(d.token ?? "", at)));
      case "channel": {
        const s = await settings(true), place = s && (await places(s)).find((p) => p.channels.some((c) => c.id === d.channel)), channel = place?.channels.find((c) => c.id === d.channel);
        if (!s || !place || !channel) throw new Refused(404, "That channel is not there any more. Load the page again.");
        await bot(s, "POST", `/channels/${channel.id}/messages`, { embeds: [{ color: 0xffd54a, title: "Builds for the website arrive here", description: "A new build comes with its picture and two buttons, Allow and Decline. Only what you allow goes on the website.\nEveryone with the Manage Server permission can press them. Type /skyprint for the rest." }] }).catch((e) => { throw e instanceof DiscordError && (e.status === 403 || e.status === 404) ? new Refused(400, `The bot may not write in #${channel.name}. Give it View Channel, Send Messages, Embed Links and Attach Files there, or pick another channel.`) : e; });
        return Response.json(await state(await change((x) => x && { ...x, guild: place.id, guildName: place.name, channel: channel.id, channelName: channel.name })));
      }
      case "set": return Response.json(await state(await change((s) => s && { ...s, people: d.people ?? s.people, ask: d.ask ?? s.ask, log: d.log ?? s.log })));
      case "psa": { const t = typeof d.psa === "string" ? d.psa.replace(/\s+/g, " ").trim().slice(0, 300) : ""; return Response.json(await state(await change((s) => s && { ...s, psa: t ? { id: String(Date.now()), text: t } : undefined }))); }
      case "ban": { const id = Number(d.id), reason = (d.reason ?? "").replace(/\s+/g, " ").trim().slice(0, 300); if (!Number.isInteger(id) || id <= 0 || !reason) throw new Refused(400, "Give a Roblox ID and a reason."); return Response.json(await state(await change((s) => s && { ...s, banned: [...(s.banned ?? []).filter((b) => b.id !== id), { id, reason, at: Date.now(), by: "owner" }].slice(-500) }))); }
      case "unban": { const id = Number(d.id); return Response.json(await state(await change((s) => s && { ...s, banned: (s.banned ?? []).filter((b) => b.id !== id) }))); }
      case "tell": { const id = Number(d.id), t = (d.text ?? "").replace(/\s+/g, " ").trim().slice(0, 300); if (!Number.isInteger(id) || id <= 0 || !t) throw new Refused(400, "Give a Roblox ID and a message."); return Response.json(await state(await change((s) => s && { ...s, tells: [...(s.tells ?? []).filter((x) => x.id !== id || x.sent), { id, key: String(Date.now()), text: t, at: Date.now(), by: "owner" }].slice(-200) }))); }
      case "invite": return Response.json(await state(await invite(d.link)));
      case "server": return Response.json(await server());
      case "fix": return Response.json(await server(await fix(Array.isArray(d.steps) ? d.steps : [])));
      case "back": return Response.json(await server(await goBack()));
      case "redraw": return Response.json({ ok: true, drawn: await redraw() });
      case "forget": return Response.json(await state(await change(() => null)));
      default: throw new Refused(400, "I don't know what that is.");
    }
  } catch (e) { return fail(e); }
}
