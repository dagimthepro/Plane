import { codeOf, find } from "../../../../../lib/site";

/** The build code as plain text. With the right ?rev= (the pages do that) it never changes and stays cached. */
export async function GET(request: Request, { params }: { params: Promise<{ id: string }> }) {
  const e = await find((await params).id.toUpperCase());
  if (!e) return new Response("No such build.", { status: 404, headers: { "Cache-Control": "public, max-age=0, s-maxage=30" } });
  return new Response(new Uint8Array(await codeOf(e)), {
    headers: {
      "Content-Type": "text/plain; charset=utf-8", "Access-Control-Allow-Origin": "*",
      "Cache-Control": new URL(request.url).searchParams.get("rev") === e.rev ? "public, max-age=31536000, s-maxage=31536000, immutable" : "public, max-age=0, s-maxage=30, stale-while-revalidate=300",
    },
  });
}
