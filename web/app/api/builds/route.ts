import { after } from "next/server";
import { decode } from "../../../lib/codec";
import { connected, settings } from "../../../lib/discord";
import { newerOf } from "../../../lib/facts";
import { forget, post, refused, sendIn } from "../../../lib/review";
import { announce } from "../../../lib/visitors";
import { checkOwner, codeOf, find, list, publish, Refused, withBox } from "../../../lib/site";

export const maxDuration = 60;

/** The list, for the script and for anyone who wants to build something with it. `newer`: a build that was saved again later has the number of its newest version.
 *  `at`: what part of its picture (spawned, or else from the front) the build fills: left, top, right, bottom (0..1). */
export async function GET() {
  const all = await list(), newer = newerOf(all);
  const builds = await Promise.all(all.map(async ({ box: had, ...e }) => {
    if (newer.has(e.id)) return { ...e, newer: newer.get(e.id) };
    const at = (await withBox({ ...e, box: had })).box?.[e.spawned ? "s" : "a"];
    return at ? { ...e, at } : e;
  }));
  return Response.json({ v: 1, builds }, { headers: { "Cache-Control": "public, max-age=0, s-maxage=30, stale-while-revalidate=300", "Access-Control-Allow-Origin": "*" } });
}

/** The owner's script sends a build: the code as text, its key in x-skyprint-key, a title (percent-encoded) in x-skyprint-title when there is one,
 *  x-skyprint-renamed: 1 when that title was just given, x-skyprint-on: 1 when the owner asked for this very build to go up. */
export async function POST(request: Request) {
  try {
    checkOwner(request.headers.get("x-skyprint-key"));
    const text = await request.text();
    if (text.length > 3_000_000) throw new Refused(413, "That code is too long.");
    let title = request.headers.get("x-skyprint-title") ?? undefined;
    try { title = title && decodeURIComponent(title); } catch { title = undefined; }
    let id: string;
    try { id = decode(text).id; } catch (e) { throw new Refused(400, e instanceof Error ? e.message : "The code is damaged."); }
    const s = await settings().catch(() => null), known = await find(id), again = request.headers.get("x-skyprint-on") === "1", renamed = request.headers.get("x-skyprint-renamed") === "1";
    if (s && refused(s, id)) { if (!again) throw new Refused(422, "You said no to this one in Discord."); await forget(id); }
    if (connected(s) && s.ask && !known && !again) { const sent = await sendIn(text, title, "me"); return Response.json({ ok: true, id, title: sent.title, fresh: true, waiting: sent.state === "waiting" }); }
    const { entry, fresh } = await publish(text, title, renamed);
    // a new one is shown in Discord too, with a button to take it off again
    if (connected(s) && !known) after(async () => { try { const code = (await codeOf(entry)).toString("utf8"); await post(s, decode(code), entry, code, "me", "on"); await announce(s, entry); } catch (e) { console.error("not shown in Discord", e); } });
    return Response.json({ ok: true, id: entry.id, title: entry.title, fresh });
  } catch (e) {
    if (e instanceof Refused) return Response.json({ ok: false, error: e.message }, { status: e.status });
    console.error("upload failed", e);
    return Response.json({ ok: false, error: "The website could not save it. Try again." }, { status: 500 });
  }
}
