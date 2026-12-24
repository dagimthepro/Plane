import { BIG, SMALL, forScript } from "../../../lib/pictures";
import { find, pictureOf } from "../../../lib/site";

/** /pic/<id>-<rev>-<view>.webp, and for the script small as .png and bigger as -big.png (Roblox reads no webp). A picture never changes under its name, so it stays cached.
 *  The pictures of the builds in seed/ are plain files in public/pic and never come here. */
export async function GET(_: Request, { params }: { params: Promise<{ file: string }> }) {
  const m = /^([0-9A-F]{8})-([0-9a-f]{10})-([abs])(-big)?\.(webp|png)$/.exec((await params).file), e = m && (await find(m[1])), data = m && e?.rev === m[2] ? await pictureOf(e, m[3]) : undefined;
  if (!m || !data) return new Response("No such picture.", { status: 404, headers: { "Cache-Control": "public, max-age=0, s-maxage=30" } });
  const body = m[5] === "png" ? await forScript(data, m[4] ? BIG : SMALL) : data;
  return new Response(new Uint8Array(body), { headers: { "Content-Type": `image/${m[5]}`, "Cache-Control": "public, max-age=31536000, s-maxage=31536000, immutable" } });
}
