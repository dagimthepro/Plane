import { readFile } from "node:fs/promises";
import { join } from "node:path";
import { decode } from "../lib/codec";
import { pictures } from "../lib/pictures";
import { CARD, shareCard } from "../lib/share-card";
import sharp from "sharp";

export const size = CARD, contentType = "image/png", alt = "Skyprint: Plane Crazy builds you can copy";

export default async function Image() {
  const plane = decode(await readFile(join(process.cwd(), "public/intro/plane.txt"), "utf8")), { a } = await pictures(plane, "plane", [49, 16, 40]);
  return shareCard("Plane Crazy builds you can copy", "Pick one in 3D, copy its code, build it on your plot.", await sharp(a).png().toBuffer());
}
