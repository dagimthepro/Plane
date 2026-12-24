import sharp from "sharp";
import { CARD, shareCard } from "../../../lib/share-card";
import { find, pictureOf, withBox } from "../../../lib/site";

export const size = CARD, contentType = "image/png", alt = "The build in front of its number of blocks";
export const revalidate = 86400;

export default async function Image({ params }: { params: Promise<{ id: string }> }) {
  const e = await find((await params).id.toUpperCase()), view = e?.spawned ? "s" : "a", pic = e && (await pictureOf(e, view));
  if (!e || !pic) return new Response("No such build.", { status: 404 });
  return shareCard(await withBox(e), view, await sharp(pic).png().toBuffer());
}
