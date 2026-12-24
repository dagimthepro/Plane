import { revalidatePath } from "next/cache";
import { checkOwner, list, publish, Refused } from "../../../lib/site";

export const maxDuration = 60;

/** The list, for the script and for anyone who wants to build something with it. */
export async function GET() {
  return Response.json({ v: 1, builds: await list() }, { headers: { "Cache-Control": "public, max-age=0, s-maxage=30, stale-while-revalidate=300", "Access-Control-Allow-Origin": "*" } });
}

/** The script sends a build: the code as text, its key in x-skyprint-key, a title (percent-encoded) in x-skyprint-title when there is one. */
export async function POST(request: Request) {
  try {
    await checkOwner(request.headers.get("x-skyprint-key"), true);
    const text = await request.text();
    if (text.length > 3_000_000) throw new Refused(413, "That code is too long.");
    let title = request.headers.get("x-skyprint-title") ?? undefined;
    try { title = title && decodeURIComponent(title); } catch { title = undefined; }
    const { entry, fresh } = await publish(text, title);
    if (fresh) { revalidatePath("/"); revalidatePath(`/b/${entry.id}`); }
    return Response.json({ ok: true, id: entry.id, title: entry.title, fresh });
  } catch (e) {
    if (e instanceof Refused) return Response.json({ ok: false, error: e.message }, { status: e.status });
    console.error("upload failed", e);
    return Response.json({ ok: false, error: "The website could not save it. Try again." }, { status: 500 });
  }
}
