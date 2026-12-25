import { senderOf } from "../../../lib/review";
import { heartbeat, logRun } from "../../../lib/runs";
import { Refused } from "../../../lib/site";

export const maxDuration = 30;
/** The script was started. */
export async function POST(request: Request) {
  try {
    const text = await request.text();
    if (text.length > 4000) throw new Refused(413, "That is too long.");
    let d: unknown;
    try { d = JSON.parse(text); } catch { throw new Refused(400, "That can't be read."); }
    const from = senderOf((request.headers.get("x-forwarded-for") ?? "").split(",")[0].trim() || "nobody");
    // a light "still here" ping while the script runs, versus the full start that goes in the log
    if (d && typeof d === "object" && (d as { ping?: unknown }).ping) return Response.json({ ok: true, ...(await heartbeat(d, from)) });
    return Response.json({ ok: true, ...(await logRun(d, from)) });
  } catch (e) {
    if (e instanceof Refused) return Response.json({ ok: false, error: e.message }, { status: e.status });
    console.error("a start of the script is not in the log", e);
    return Response.json({ ok: false, error: "That did not work." }, { status: 500 });
  }
}
