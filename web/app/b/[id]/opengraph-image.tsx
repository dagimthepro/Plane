import sharp from "sharp";
import { number } from "../../../lib/links";
import { CARD, shareCard } from "../../../lib/share-card";
import { find, pictureOf } from "../../../lib/site";

export const size = CARD, contentType = "image/png", alt = "The build in 3D";
export const revalidate = 86400;

export default async function Image({ params }: { params: Promise<{ id: string }> }) {
  const e = await find((await params).id.toUpperCase()), pic = e && (await pictureOf(e, e.spawned ? "s" : "a"));
  if (!e || !pic) return new Response("No such build.", { status: 404 });
  return shareCard(e.title, `${number(e.blocks)} blocks. Look at it in 3D and copy its code.`, await sharp(pic).png().toBuffer());
}
