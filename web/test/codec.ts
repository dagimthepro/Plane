import { readFileSync, readdirSync } from "node:fs";
import assert from "node:assert/strict";
import { decode, encode } from "../lib/codec.ts";
const dir = process.argv[2];
let n = 0, blocks = 0, sets = 0, cols = 0;
for (const f of readdirSync(dir)) {
  const text = readFileSync(`${dir}/${f}`, "utf8"), b = decode(text);
  assert.equal(b.id + ".pcb", f, "the id the script gave it");
  const again = decode(encode(b));
  assert.deepEqual(again, b, f + " written and read again");
  n++; blocks += b.blocks.length; for (const k of b.blocks) { if (k.set) sets++; if (k.cols) cols++; }
}
const b = decode(readFileSync(`${dir}/${readdirSync(dir)[0]}`, "utf8"));
b.pose = { moves: [[1.25, -3.5, 0, 0, 0.7071, 0, 0.7071]], group: b.blocks.map((_, i) => (i < 5 ? 0 : i < 9 ? 1 : 2)), sizes: [[0, [1, 2.5, 0.1]], [40, [2.5, 5, 2.5]]] };
assert.deepEqual(decode(encode(b)), b, "with a spawned shape");
const good = encode(b);
for (const bad of ["", "hello", "PCB1:abc", good.slice(0, -9), good.slice(0, 900) + "A" + good.slice(901), good.slice(0, 50) + "?" + good.slice(51)]) assert.throws(() => decode(bad), Error);
console.log(`codec: ${n} builds, ${blocks} blocks, ${cols} painted, ${sets} with settings: ids match, written codes read back the same`);
