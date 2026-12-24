import { DiscordError, bot, change, connect, inviteUrl, places, settings, type Settings } from "../../../lib/discord";
import { SITE } from "../../../lib/links";
import { enter, link, mustBeOwner } from "../../../lib/owner";
import { Refused, checkOwner } from "../../../lib/site";

export const maxDuration = 60;
/** What the page shows. The token itself never leaves the server. */
async function state(s: Settings | null) {
  if (!s) return { ok: true, bot: null };
  let where: Awaited<ReturnType<typeof places>> = [], trouble = "";
  try { where = await places(s); } catch (e) { trouble = e instanceof DiscordError ? (e.status === 401 ? "Discord does not take the token any more. Paste a new one." : e.message) : "Discord does not answer right now."; }
  return { ok: true, bot: { name: s.name, invite: inviteUrl(s), guild: s.guild, channel: s.channel, people: s.people, ask: s.ask, blocked: s.blocked.length }, where, trouble };
}
const fail = (e: unknown) => {
  if (e instanceof Refused || e instanceof DiscordError) return Response.json({ ok: false, error: e.message }, { status: e instanceof Refused ? e.status : 400 });
  console.error("the owner's page", e);
  return Response.json({ ok: false, error: "That did not work. Try again." }, { status: 500 });
};

export async function GET(request: Request) { try { await mustBeOwner(request); return Response.json(await state(await settings(true))); } catch (e) { return fail(e); } }

export async function POST(request: Request) {
  try {
    const d = (await request.json().catch(() => ({}))) as { do?: string; token?: string; guild?: string; channel?: string; people?: boolean; ask?: boolean };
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
      case "set": return Response.json(await state(await change((s) => s && { ...s, people: d.people ?? s.people, ask: d.ask ?? s.ask })));
      case "forget": return Response.json(await state(await change(() => null)));
      default: throw new Refused(400, "I don't know what that is.");
    }
  } catch (e) { return fail(e); }
}
