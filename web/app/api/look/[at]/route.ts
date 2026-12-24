import { bot, connected, sameText, settings, stamp } from "../../../../lib/discord";
import { codeOn, type Message } from "../../../../lib/review";

/** The code of a build that waits in Discord, for whoever has the link from there. */
export async function GET(_: Request, { params }: { params: Promise<{ at: string }> }) {
  const [channel = "", message = "", ...rest] = (await params).at.split("-"), s = await settings();
  if (!connected(s) || !/^\d+$/.test(channel) || !/^\d+$/.test(message) || !sameText(rest.join("-"), stamp(`look|${channel}|${message}`))) return new Response("No such build.", { status: 404 });
  try { return new Response(await codeOn(await bot<Message>(s, "GET", `/channels/${channel}/messages/${message}`)), { headers: { "Content-Type": "text/plain; charset=utf-8", "Cache-Control": "private, max-age=600" } }); }
  catch { return new Response("That message is not there any more.", { status: 404 }); }
}
