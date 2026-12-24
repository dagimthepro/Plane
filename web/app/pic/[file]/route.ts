import sharp from "sharp";
import { picturePath } from "../../../lib/site";
import { store } from "../../../lib/store";

/** /pic/<id>-<rev>-<view>.webp, and small as .png (the script shows those: Roblox reads no webp). A picture never changes under its name, so it stays cached. */
export async function GET(_: Request, { params }: { params: Promise<{ file: string }> }) {
  const m = /^([0-9A-F]{8})-([0-9a-f]{10})-([abs])\.(webp|png)$/.exec((await params).file), file = m && (await store.read(picturePath(m[1], m[2], m[3])));
  if (!m || !file) return new Response("No such picture.", { status: 404, headers: { "Cache-Control": "public, s-maxage=30" } });
  const png = m[4] === "png", body = png ? await sharp(file.data).resize(160, 120).png({ compressionLevel: 9 }).toBuffer() : file.data;
  return new Response(new Uint8Array(body), { headers: { "Content-Type": `image/${m[4]}`, "Cache-Control": "public, max-age=31536000, s-maxage=31536000, immutable" } });
}
