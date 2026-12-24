import { picturePath } from "../../../lib/site";
import { store } from "../../../lib/store";

/** /pic/<id>-<rev>-<view>.webp: a picture never changes under its name, so it stays cached. */
export async function GET(_: Request, { params }: { params: Promise<{ file: string }> }) {
  const m = /^([0-9A-F]{8})-([0-9a-f]{10})-([abs])\.webp$/.exec((await params).file), file = m && (await store.read(picturePath(m[1], m[2], m[3])));
  if (!file) return new Response("No such picture.", { status: 404, headers: { "Cache-Control": "public, s-maxage=30" } });
  return new Response(new Uint8Array(file.data), { headers: { "Content-Type": "image/webp", "Cache-Control": "public, max-age=31536000, s-maxage=31536000, immutable" } });
}
