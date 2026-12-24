import sharp from "sharp";
import { number } from "../../../lib/links";
import { CARD, shareCard } from "../../../lib/share-card";
import { list, picturePath } from "../../../lib/site";
import { store } from "../../../lib/store";

export const size = CARD, contentType = "image/png", alt = "The build in 3D";
export const revalidate = 3600;

export default async function Image({ params }: { params: Promise<{ id: string }> }) {
  const id = (await params).id.toUpperCase(), e = (await list()).find((b) => b.id === id), pic = e && (await store.read(picturePath(e.id, e.rev, e.spawned ? "s" : "a")));
  if (!e || !pic) return new Response("No such build.", { status: 404 });
  return shareCard(e.title, `${number(e.blocks)} blocks. Look at it in 3D and copy its code.`, await sharp(pic.data).png().toBuffer());
}
