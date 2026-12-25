import sharp from "sharp";
import { BACK, FRONT, assemble, frame, hasPose, heading, type Angle } from "./assemble.ts";
import type { Build } from "./codec.ts";
import { draw } from "./raster.ts";
import { catalog, shapes } from "./server-catalog.ts";
import type { Entry, Type } from "./facts.ts";

/** Goes up when the pictures get better: then a build gets new ones the next time it is sent, or when its owner has them all drawn again (redraw in site.ts).
 *  2: blocks that came off while it was driven are left out of the spawned picture. Builds that were not seen spawned look the same as before. */
export const LOOK = { parked: 1, spawned: 2 };
export const WIDTH = 720, HEIGHT = 540;

/** Wide flat things (a stage, a station) are looked at from higher up than planes and cars. */
export function angles(type: Type, size: [number, number, number]): { a: Angle; b: Angle } {
  const flat = type !== "plane" && size[1] < 0.42 * Math.max(size[0], size[2]) && Math.min(size[0], size[2]) > 20;
  return flat ? { a: { ...FRONT, height: 40 }, b: { ...BACK, height: 40 } } : { a: FRONT, b: BACK };
}

/** What part of a picture is not empty: left, top, right, bottom (0..1). */
export async function boxOf(picture: Buffer): Promise<[number, number, number, number]> {
  const { data, info: { width: w, height: h } } = await sharp(picture).ensureAlpha().extractChannel(3).raw().toBuffer({ resolveWithObject: true });
  let x0 = w, y0 = h, x1 = 0, y1 = 0;
  for (let y = 0; y < h; y++) for (let x = 0; x < w; x++) if (data[y * w + x] > 40) { if (x < x0) x0 = x; if (x > x1) x1 = x; if (y < y0) y0 = y; if (y > y1) y1 = y; }
  const r = (v: number) => Math.round(v * 1000) / 1000;
  return x1 > x0 && y1 > y0 ? [r(x0 / w), r(y0 / h), r((x1 + 1) / w), r((y1 + 1) / h)] : [0, 0, 1, 1];
}
export async function boxesOf(pics: Record<string, Buffer | undefined>): Promise<Entry["box"]> {
  const out: Entry["box"] = {};
  for (const v of ["a", "b", "s"] as const) if (pics[v]) out[v] = await boxOf(pics[v]);
  return out;
}

/** The pictures of a build: a = front, b = back, s = spawned (only when the code holds that shape). Clear background. */
export async function pictures(build: Build, type: Type, size: [number, number, number]): Promise<Record<string, Buffer>> {
  const out: Record<string, Buffer> = {}, head = heading(build), look = angles(type, size), parked = assemble(catalog, build);
  const make = async (name: string, spawned: boolean, angle: Angle) => {
    const parts = spawned ? assemble(catalog, build, true) : parked, pic = draw(parts, shapes, catalog.mats, frame(parts, head, angle, WIDTH / HEIGHT), WIDTH, HEIGHT);
    out[name] = await sharp(pic.rgba, { raw: { width: WIDTH, height: HEIGHT, channels: 4 } }).webp({ quality: 84, alphaQuality: 90 }).toBuffer();
  };
  await make("a", false, look.a);
  await make("b", false, look.b);
  if (hasPose(catalog, build)) await make("s", true, look.a);
  return out;
}

/** The pictures the script shows (Roblox reads no webp): a small one, and one for its gallery. */
export const SMALL = [160, 120] as const, BIG = [400, 300] as const;
export const forScript = (picture: Buffer, [w, h]: readonly [number, number]) => sharp(picture).resize(w, h).png({ compressionLevel: 9 }).toBuffer();
