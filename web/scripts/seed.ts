// Makes the builds in seed/ part of the website: their pictures (public/pic) and what the gallery says about them (seed/list.json).
// Runs before every build of the website. To put more into seed/: node --experimental-strip-types scripts/seed.ts add <code file> "<title>" [...]
import { createHash } from "node:crypto";
import { existsSync, mkdirSync, readFileSync, readdirSync, writeFileSync } from "node:fs";
import sharp from "sharp";
import { decode, encode } from "../lib/codec.ts";
import { describe, type Entry } from "../lib/facts.ts";
import { LOOK, pictures } from "../lib/pictures.ts";
import { catalog } from "../lib/server-catalog.ts";

if (process.argv[2] === "add") for (let i = 3; i + 1 < process.argv.length; i += 2) {
  const build = decode(readFileSync(process.argv[i], "utf8")), { title } = describe(catalog, build, process.argv[i + 1]);
  const blocks = build.blocks.map((b) => (b.set?.UserID ? { ...b, set: Object.fromEntries(Object.entries(b.set).filter(([k]) => k !== "UserID")) } : b));
  writeFileSync(`seed/${build.id}.txt`, encode({ ...build, blocks, name: title, source: "" }));
}
const t0 = Date.now(), before = existsSync("seed/list.json") ? (JSON.parse(readFileSync("seed/list.json", "utf8")) as Entry[]) : [], list: Entry[] = [];
mkdirSync("public/pic", { recursive: true });
for (const f of readdirSync("seed").filter((f) => f.endsWith(".txt")).sort()) {
  const code = readFileSync(`seed/${f}`, "utf8"), build = decode(code), rev = createHash("sha256").update(`${LOOK}|${code}`).digest("hex").slice(0, 10);
  if (build.source || encode(build) !== code || build.id + ".txt" !== f) throw new Error(`seed/${f} was not written by this script`);
  const facts = describe(catalog, build, build.name), old = before.find((e) => e.id === build.id);
  list.push({ ...facts, added: build.stamp * 1000, updated: old?.rev === rev ? old.updated : build.stamp * 1000, rev });
  const name = (view: string) => `public/pic/${build.id}-${rev}-${view}`;
  if (["a", "b", ...(facts.spawned ? ["s"] : [])].every((v) => existsSync(name(v) + ".webp") && existsSync(name(v) + ".png"))) continue;
  for (const [view, data] of Object.entries(await pictures(build, facts.type, facts.size))) {
    writeFileSync(name(view) + ".webp", data);
    writeFileSync(name(view) + ".png", await sharp(data).resize(160, 120).png({ compressionLevel: 9 }).toBuffer()); // (for the script's window: Roblox reads no webp)
  }
}
writeFileSync("seed/list.json", JSON.stringify(list));
console.log(`${list.length} builds in seed/, pictures ready after ${((Date.now() - t0) / 1000).toFixed(1)} s`);
