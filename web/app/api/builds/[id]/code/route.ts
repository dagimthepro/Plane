import { codePath, list } from "../../../../../lib/site";
import { store } from "../../../../../lib/store";

/** The build code as plain text. With ?rev= (the pages do that) it never changes and stays cached. */
export async function GET(request: Request, { params }: { params: Promise<{ id: string }> }) {
  const id = (await params).id.toUpperCase(), asked = new URL(request.url).searchParams.get("rev");
  if (!/^[0-9A-F]{8}$/.test(id)) return new Response("No such build.", { status: 404 });
  const rev = asked && /^[0-9a-f]{10}$/.test(asked) ? asked : (await list()).find((b) => b.id === id)?.rev;
  const file = rev ? await store.read(codePath(id, rev)) : null;
  if (!file) return new Response("No such build.", { status: 404, headers: { "Cache-Control": "public, s-maxage=30" } });
  return new Response(new Uint8Array(file.data), {
    headers: {
      "Content-Type": "text/plain; charset=utf-8", "Access-Control-Allow-Origin": "*",
      "Cache-Control": asked ? "public, max-age=31536000, s-maxage=31536000, immutable" : "public, max-age=0, s-maxage=30, stale-while-revalidate=300",
    },
  });
}
