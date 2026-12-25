import { connected, settings } from "../../../lib/discord";
import { sendIn, senderOf } from "../../../lib/review";
import { Refused } from "../../../lib/site";

export const maxDuration = 60;
const CORS = { "Access-Control-Allow-Origin": "*" };

/** Can builds be sent in, which ones were declined lately (id:rev), and does the staff want to know who starts the script? */
export async function GET() {
  const s = await settings().catch(() => null);
  return Response.json({ v: 1, open: connected(s) && s.people, declined: s?.declined ?? [], log: !!s?.server?.runs && s.log !== false }, { headers: { ...CORS, "Cache-Control": "public, max-age=0, s-maxage=30, stale-while-revalidate=300" } });
}

/** Anyone sends a build in to be looked at: the code as text, a title (percent-encoded) in x-skyprint-title when there is one. */
export async function POST(request: Request) {
  try {
    const text = await request.text();
    if (text.length > 3_000_000) throw new Refused(413, "That code is too long.");
    let title = request.headers.get("x-skyprint-title") ?? undefined;
    try { title = title && decodeURIComponent(title); } catch { title = undefined; }
    const from = senderOf((request.headers.get("x-forwarded-for") ?? "").split(",")[0].trim() || "nobody");
    return Response.json({ ok: true, ...(await sendIn(text, title, from)) }, { headers: CORS });
  } catch (e) {
    if (e instanceof Refused) return Response.json({ ok: false, error: e.message }, { status: e.status, headers: CORS });
    console.error("sending in failed", e);
    return Response.json({ ok: false, error: "The website could not take it. Try again." }, { status: 500, headers: CORS });
  }
}
export const OPTIONS = () => new Response(null, { status: 204, headers: { ...CORS, "Access-Control-Allow-Methods": "GET, POST", "Access-Control-Allow-Headers": "content-type, x-skyprint-title" } });
