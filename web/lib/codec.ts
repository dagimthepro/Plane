// Build codes ("PCB1:..."), read and written the same way the script does it (src/22_library.lua).
// A code is base64 of: name, source, date, game version | block types, blocks | colours | settings | spawned shape | check number.

export type Value = number | boolean | string;
export type Block = {
  /** block type, as the game calls it inside */
  n: string;
  /** place on the plot, in studs */
  x: number; y: number; z: number;
  /** the 90 degree turn, 0..23 */
  r: number;
  loose?: boolean; painted?: boolean; guess?: boolean;
  /** 0xRRGGBB per visible part, when the block is painted */
  cols?: number[];
  set?: Record<string, Value>;
};
/** The shape while it flies, one entry per visible part (block after block): group[i] is 0 (where it was built), 1 (not there) or 2 + the number
 *  of its move. A move is a place and a turn (x y z, then a quaternion) seen from the seat. sizes: the parts that are another size, in studs. */
export type Pose = { moves: number[][]; group: number[]; sizes: [number, number[]][] };
export type Build = {
  id: string; name: string; source: string; stamp: number; version: number; unknown: number; mode: number;
  blocks: Block[]; pose?: Pose;
  /** the settings are complete (saved from the builder's own plot): what is not among them is as on a fresh block */
  full?: boolean;
};

const B64 = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";
const REV = (() => { const t = new Int16Array(128).fill(-1); for (let i = 0; i < 64; i++) t[B64.charCodeAt(i)] = i; t[45] = 62; t[95] = 63; return t; })();

function fromBase64(s: string): Uint8Array | null {
  let end = s.length;
  while (end > 0 && s[end - 1] === "=") end--;
  const out = new Uint8Array(Math.floor((end * 3) / 4));
  let acc = 0, bits = 0, o = 0;
  for (let i = 0; i < end; i++) {
    const c = s.charCodeAt(i), v = c < 128 ? REV[c] : -1;
    if (v < 0) return null;
    acc = ((acc << 6) | v) & 0xffffff;
    bits += 6;
    if (bits >= 8) { bits -= 8; out[o++] = (acc >> bits) & 255; }
  }
  return out.subarray(0, o);
}
function toBase64(b: Uint8Array): string {
  const parts: string[] = [];
  for (let i = 0; i < b.length; i += 3) {
    const a = b[i], c = b[i + 1], d = b[i + 2], left = b.length - i;
    parts.push(B64[a >> 2] + B64[((a & 3) << 4) | ((c ?? 0) >> 4)] + (left > 1 ? B64[((c & 15) << 2) | ((d ?? 0) >> 6)] : "=") + (left > 2 ? B64[d & 63] : "="));
  }
  return parts.join("");
}
function adler(b: Uint8Array): number {
  let a = 1, c = 0;
  for (let i = 0; i < b.length; i++) { a = (a + b[i]) % 65521; c = (c + a) % 65521; }
  return c * 65536 + a;
}
function hash(b: Uint8Array): string {
  let h = 5381;
  for (let i = 0; i < b.length; i++) h = (h * 33 + b[i]) % 4294967296;
  return h.toString(16).toUpperCase().padStart(8, "0");
}

class Reader {
  at = 0;
  buf: Uint8Array;
  constructor(buf: Uint8Array) { this.buf = buf; }
  byte(): number {
    if (this.at >= this.buf.length) throw new Error("The code is cut off.");
    return this.buf[this.at++];
  }
  varint(): number {
    let n = 0, mul = 1;
    for (let i = 0; i < 8; i++) {
      const b = this.byte();
      n += (b % 128) * mul;
      if (b < 128) return n;
      mul *= 128;
    }
    throw new Error("The code is damaged.");
  }
  zig(): number { const n = this.varint(); return n % 2 === 0 ? n / 2 : -(n + 1) / 2; }
  str(max: number): string {
    const len = this.varint();
    if (len > max) throw new Error("The code is damaged.");
    if (this.at + len > this.buf.length) throw new Error("The code is cut off.");
    const s = new TextDecoder().decode(this.buf.subarray(this.at, this.at + len));
    this.at += len;
    return s;
  }
}
class Writer {
  out: number[] = [];
  byte(b: number) { this.out.push(b); }
  varint(n: number) { while (n >= 128) { this.out.push((n % 128) + 128); n = Math.floor(n / 128); } this.out.push(n); }
  zig(n: number) { this.varint(n >= 0 ? n * 2 : -n * 2 - 1); }
  str(s: string, max: number) {
    let b = new TextEncoder().encode(s);
    if (b.length > max) { let cut = max; while (cut > 0 && (b[cut] & 0xc0) === 0x80) cut--; b = b.subarray(0, cut); }
    this.varint(b.length);
    for (const v of b) this.out.push(v);
  }
}

const damaged = (what: string): never => { throw new Error(`The ${what} are damaged.`); };

function readColors(r: Reader, blocks: Block[]) {
  const n = r.varint();
  if (n > 5000) damaged("colours");
  const pal: number[] = [];
  for (let i = 0; i < n; i++) { const a = r.byte(), b = r.byte(), c = r.byte(); pal.push(a * 65536 + b * 256 + c); }
  const m = r.varint();
  if (m > blocks.length) damaged("colours");
  let at = -1;
  const got: [number, number[]][] = [];
  for (let i = 0; i < m; i++) {
    at += r.varint();
    const k = r.varint();
    if (at < 0 || at >= blocks.length || k < 1 || k > 64) damaged("colours");
    const cols: number[] = [];
    for (let j = 0; j < k; j++) { const c = pal[r.varint()]; if (c === undefined) damaged("colours"); cols.push(c); }
    got.push([at, cols]);
  }
  for (const [i, c] of got) blocks[i].cols = c;
}
function readSettings(r: Reader, blocks: Block[]) {
  if (r.byte() !== 1) damaged("settings");
  const nk = r.varint();
  if (nk > 400) damaged("settings");
  const keys: string[] = [];
  for (let i = 0; i < nk; i++) keys.push(r.str(64));
  const n = r.varint();
  if (n > blocks.length) damaged("settings");
  let at = -1;
  const got: [number, Record<string, Value>][] = [];
  for (let i = 0; i < n; i++) {
    at += r.varint();
    const m = r.varint();
    if (at < 0 || at >= blocks.length || m < 1 || m > 64) damaged("settings");
    const set: Record<string, Value> = {};
    for (let j = 0; j < m; j++) {
      const k = keys[r.varint()], kind = r.byte();
      if (k === undefined) damaged("settings");
      if (kind === 0) set[k] = false; else if (kind === 1) set[k] = true; else if (kind === 2) set[k] = r.zig() / 1000; else if (kind === 3) set[k] = r.str(1000); else damaged("settings");
    }
    got.push([at, set]);
  }
  for (const [i, s] of got) blocks[i].set = s;
}
function readPose(r: Reader): Pose {
  if (r.byte() !== 1) damaged("spawned blocks");
  const n = r.varint();
  if (n > 4000) damaged("spawned blocks");
  const moves: number[][] = [];
  for (let i = 0; i < n; i++) moves.push([r.zig() / 100, r.zig() / 100, r.zig() / 100, r.zig() / 10000, r.zig() / 10000, r.zig() / 10000, r.zig() / 10000]);
  const count = r.varint(), group: number[] = [];
  if (count > 400000) damaged("spawned blocks");
  while (group.length < count) {
    const run = r.varint(), g = r.varint();
    if (run < 1 || group.length + run > count || g > n + 1) damaged("spawned blocks");
    for (let i = 0; i < run; i++) group.push(g);
  }
  const ns = r.varint(), sizes: [number, number[]][] = [];
  let at = -1;
  for (let i = 0; i < ns; i++) {
    at += r.varint();
    if (at >= count) damaged("spawned blocks");
    sizes.push([at, [r.varint() / 1000, r.varint() / 1000, r.varint() / 1000]]);
  }
  return { moves, group, sizes };
}

/** Reads a code. Throws an Error with a sentence that can be shown when it is no good. */
export function decode(text: string): Build {
  const t = text.replace(/\s+/g, "");
  if (!t.startsWith("PCB1:")) throw new Error("That does not look like a build code. It should start with PCB1:");
  const raw = fromBase64(t.slice(5));
  if (!raw) throw new Error("That code has a wrong character in it. Copy it again.");
  if (raw.length < 16) throw new Error("That code is too short.");
  const body = raw.subarray(0, raw.length - 4), e = raw.length - 4;
  if (adler(body) !== raw[e] * 16777216 + raw[e + 1] * 65536 + raw[e + 2] * 256 + raw[e + 3]) throw new Error("That code is damaged or cut off. Copy it again in one piece.");
  const r = new Reader(body);
  const name = r.str(80), source = r.str(40), stamp = r.varint(), version = r.varint(), unknown = r.varint();
  const geo = r.at;
  const mode = r.varint(), nn = r.varint();
  if (mode > 1 || nn > 500) throw new Error("The code is damaged.");
  const names: string[] = [];
  for (let i = 0; i < nn; i++) names.push(r.str(64));
  const count = r.varint();
  if (count > 30000) throw new Error("The code is damaged.");
  const blocks: Block[] = [];
  for (let i = 0; i < count; i++) {
    const n = names[r.varint()];
    if (n === undefined) throw new Error("The code is damaged.");
    const b: Block = { n, x: r.zig() / 100, y: r.zig() / 100, z: r.zig() / 100, r: 0 };
    const f = r.byte();
    b.r = f % 32;
    if (f % 64 >= 32) b.loose = true;
    if (f % 128 >= 64) b.painted = true;
    if (f >= 128) b.guess = true;
    blocks.push(b);
  }
  const id = hash(body.subarray(geo, r.at));
  let pose: Pose | undefined, full = false;
  try { // (damaged extras cost the extras, never the build)
    if (r.at < body.length) readColors(r, blocks);
    while (r.at < body.length) {
      const mark = r.byte();
      if (mark === 0xa5) readSettings(r, blocks);
      else if (mark === 0xa7) { if (r.byte() !== 1) damaged("settings"); full = r.varint() % 2 === 1; }
      else if (mark === 0xa6) pose = readPose(r); else break;
    }
  } catch { /* keep what was read */ }
  return { id, name: name || "Imported build", source, stamp, version, unknown, mode, blocks, pose, ...(full ? { full } : {}) };
}

/** Writes a code the script can read. */
export function encode(b: Build): string {
  const w = new Writer();
  w.str(b.name, 80); w.str(b.source, 40); w.varint(b.stamp); w.varint(b.version); w.varint(b.unknown);
  const names: string[] = [], index = new Map<string, number>();
  for (const k of b.blocks) if (!index.has(k.n)) { index.set(k.n, names.length); names.push(k.n); }
  w.varint(b.mode); w.varint(names.length);
  for (const n of names) w.str(n, 64);
  w.varint(b.blocks.length);
  for (const k of b.blocks) {
    w.varint(index.get(k.n)!);
    w.zig(Math.floor(k.x * 100 + 0.5)); w.zig(Math.floor(k.y * 100 + 0.5)); w.zig(Math.floor(k.z * 100 + 0.5));
    w.byte(k.r + (k.loose ? 32 : 0) + (k.painted ? 64 : 0) + (k.guess ? 128 : 0));
  }
  const colored = b.blocks.flatMap((k, i) => (k.cols ? [i] : []));
  const setted = b.blocks.flatMap((k, i) => (k.set && Object.keys(k.set).length ? [i] : []));
  if (colored.length) {
    const pal: number[] = [], pi = new Map<number, number>();
    for (const i of colored) for (const c of b.blocks[i].cols!) if (!pi.has(c)) { pi.set(c, pal.length); pal.push(c); }
    w.varint(pal.length);
    for (const c of pal) { w.byte((c >> 16) & 255); w.byte((c >> 8) & 255); w.byte(c & 255); }
    w.varint(colored.length);
    let last = -1;
    for (const i of colored) { w.varint(i - last); last = i; const c = b.blocks[i].cols!; w.varint(c.length); for (const v of c) w.varint(pi.get(v)!); }
  } else if (setted.length || b.full || b.pose) { w.byte(0); w.byte(0); }
  if (setted.length) {
    const keys: string[] = [], ki = new Map<string, number>();
    for (const i of setted) for (const k of Object.keys(b.blocks[i].set!)) if (!ki.has(k)) { ki.set(k, keys.length); keys.push(k); }
    w.byte(0xa5); w.byte(1); w.varint(keys.length);
    for (const k of keys) w.str(k, 64);
    w.varint(setted.length);
    let last = -1;
    for (const i of setted) {
      w.varint(i - last); last = i;
      const s = b.blocks[i].set!, list = Object.keys(s).sort();
      w.varint(list.length);
      for (const k of list) {
        const v = s[k];
        w.varint(ki.get(k)!);
        if (v === false) w.byte(0); else if (v === true) w.byte(1); else if (typeof v === "string") { w.byte(3); w.str(v, 1000); } else { w.byte(2); w.zig(Math.floor(v * 1000 + 0.5)); }
      }
    }
  }
  if (b.full) { w.byte(0xa7); w.byte(1); w.byte(1); }
  if (b.pose) {
    w.byte(0xa6); w.byte(1); w.varint(b.pose.moves.length);
    for (const m of b.pose.moves) { for (let i = 0; i < 3; i++) w.zig(Math.floor(m[i] * 100 + 0.5)); for (let i = 3; i < 7; i++) w.zig(Math.floor(m[i] * 10000 + 0.5)); }
    const g = b.pose.group;
    w.varint(g.length);
    for (let i = 0; i < g.length;) { let j = i; while (j < g.length && g[j] === g[i]) j++; w.varint(j - i); w.varint(g[i]); i = j; }
    w.varint(b.pose.sizes.length);
    let last = -1;
    for (const [i, s] of b.pose.sizes) { w.varint(i - last); last = i; for (const v of s) w.varint(Math.floor(v * 1000 + 0.5)); }
  }
  const body = Uint8Array.from(w.out), sum = adler(body), all = new Uint8Array(body.length + 4);
  all.set(body);
  all.set([Math.floor(sum / 16777216) % 256, Math.floor(sum / 65536) % 256, Math.floor(sum / 256) % 256, sum % 256], body.length);
  return "PCB1:" + toBase64(all);
}
