import sharp from "sharp";
import { BACK, FRONT, assemble, frame, hasPose, heading, type Angle } from "./assemble.ts";
import type { Build } from "./codec.ts";
import { draw } from "./raster.ts";
import { catalog, shapes } from "./server-catalog.ts";
import type { Type } from "./facts.ts";

/** Goes up when the pictures get better: then every build gets new ones the next time it is sent. */
export const LOOK = 1;
export const WIDTH = 720, HEIGHT = 540;

/** Wide flat things (a stage, a station) are looked at from higher up than planes and cars. */
export function angles(type: Type, size: [number, number, number]): { a: Angle; b: Angle } {
  const flat = type !== "plane" && size[1] < 0.42 * Math.max(size[0], size[2]) && Math.min(size[0], size[2]) > 20;
  return flat ? { a: { ...FRONT, height: 40 }, b: { ...BACK, height: 40 } } : { a: FRONT, b: BACK };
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
