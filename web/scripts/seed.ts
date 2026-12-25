// Makes the builds in seed/ part of the website: their pictures (public/pic) and what the gallery says about them (seed/list.json).
// Runs before every build of the website. To put more into seed/: node --experimental-strip-types scripts/seed.ts add <code file> "<title>" [...]
import { createHash } from "node:crypto";
import { existsSync, mkdirSync, readFileSync, readdirSync, writeFileSync } from "node:fs";
import { decode, encode } from "../lib/codec.ts";
import { describe, type Entry } from "../lib/facts.ts";
import { BIG, LOOK, SMALL, boxesOf, forScript, pictures } from "../lib/pictures.ts";
import { catalog } from "../lib/server-catalog.ts";

if (process.argv[2] === "add") for (let i = 3; i + 1 < process.argv.length; i += 2) {
  const build = decode(readFileSync(process.argv[i], "utf8")), { title } = describe(catalog, build, process.argv[i + 1]);
  const blocks = build.blocks.map((b) => (b.set?.UserID ? { ...b, set: Object.fromEntries(Object.entries(b.set).filter(([k]) => k !== "UserID")) } : b));
  writeFileSync(`seed/${build.id}.txt`, encode({ ...build, blocks, name: title, source: "" }));
}
const t0 = Date.now(), before = existsSync("seed/list.json") ? (JSON.parse(readFileSync("seed/list.json", "utf8")) as Entry[]) : [], list: Entry[] = [];
mkdirSync("public/pic", { recursive: true });
for (const f of readdirSync("seed").filter((f) => f.endsWith(".txt")).sort()) {
  const code = readFileSync(`seed/${f}`, "utf8"), build = decode(code), rev = createHash("sha256").update(`${build.pose ? LOOK.spawned : LOOK.parked}|${code}`).digest("hex").slice(0, 10);
  if (build.source || encode(build) !== code || build.id + ".txt" !== f) throw new Error(`seed/${f} was not written by this script`);
  const facts = describe(catalog, build, build.name), old = before.find((e) => e.id === build.id);
  const name = (view: string) => `public/pic/${build.id}-${rev}-${view}`, views = ["a", "b", ...(facts.spawned ? ["s"] : [])], there = views.every((v) => [".webp", ".png", "-big.png"].every((x) => existsSync(name(v) + x)));
  const pics = there ? Object.fromEntries(views.map((v) => [v, readFileSync(name(v) + ".webp")])) : await pictures(build, facts.type, facts.size);
  list.push({ ...facts, added: build.stamp * 1000, updated: old?.rev === rev ? old.updated : build.stamp * 1000, rev, box: await boxesOf(pics) });
  if (!there) for (const [view, data] of Object.entries(pics)) {
    writeFileSync(name(view) + ".webp", data);
    writeFileSync(name(view) + ".png", await forScript(data, SMALL));
    writeFileSync(name(view) + "-big.png", await forScript(data, BIG));
  }
}
writeFileSync("seed/list.json", JSON.stringify(list));
console.log(`${list.length} builds in seed/, pictures ready after ${((Date.now() - t0) / 1000).toFixed(1)} s`);
