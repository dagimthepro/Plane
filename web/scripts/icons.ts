// Draws a small picture of every block type into one file: public/data/blocks.webp (16 in a row, in the order of the catalog).
// Run after the catalog changes: node --experimental-strip-types scripts/icons.ts
import { readFileSync } from "node:fs";
import sharp from "sharp";
import { assemble, frame } from "../lib/assemble.ts";
import type { Build } from "../lib/codec.ts";
import { draw } from "../lib/raster.ts";
import { shapeMaker } from "../lib/shapes.ts";

const cat = JSON.parse(readFileSync("public/data/catalog.json", "utf8")), shape = shapeMaker(cat), names = Object.keys(cat.blocks), S = 88, ROW = 16;
const tiles = [];
for (const [i, n] of names.entries()) {
  const build: Build = { id: "", name: "", source: "", stamp: 0, version: 0, unknown: 0, mode: 0, blocks: [{ n, x: 0, y: 0, z: 0, r: 0 }] }, p = assemble(cat, build);
  if (!p.n) continue;
  const pic = draw(p, shape, cat.mats, frame(p, 0, { side: 180 + 36, height: 26 }, 1, 24, 0.08), S, S);
  tiles.push({ input: Buffer.from(pic.rgba), raw: { width: S, height: S, channels: 4 as const }, left: (i % ROW) * S, top: Math.floor(i / ROW) * S });
}
const out = await sharp({ create: { width: ROW * S, height: Math.ceil(names.length / ROW) * S, channels: 4, background: { r: 0, g: 0, b: 0, alpha: 0 } } }).composite(tiles).webp({ quality: 80, alphaQuality: 85 }).toFile("public/data/blocks.webp");
console.log(names.length, "block types", out.width + "x" + out.height, Math.round(out.size / 1024) + " KB");
