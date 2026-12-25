// A build as a list of parts that can be drawn: shape, size, place, turn, colour, material.
import { BOX, CYLINDER, type Catalog, type PartDef } from "./catalog.ts";
import type { Block, Build } from "./codec.ts";

/** The turns 0..23 of the codes as 3x3 matrices, row by row. */
export const TURNS: number[][] = Array.from({ length: 24 }, (_, code) => {
  const us = code % 2, choice = Math.floor(code / 2) % 2, r = Math.floor(code / 4), rs = r % 2, ri = Math.floor(r / 2);
  const others = [0, 1, 2].filter((k) => k !== ri), right = [0, 0, 0], up = [0, 0, 0];
  right[ri] = rs ? -1 : 1;
  up[others[choice]] = us ? -1 : 1;
  const back = [right[1] * up[2] - right[2] * up[1], right[2] * up[0] - right[0] * up[2], right[0] * up[1] - right[1] * up[0]];
  return [right[0], up[0], back[0], right[1], up[1], back[1], right[2], up[2], back[2]].map((v) => v + 0);
});

/** 12 numbers per part: the 3x3 turn with the size already in it (row by row, then the place at the end of each row). */
export type Parts = {
  n: number;
  m: Float32Array;
  shape: Uint16Array;
  color: Uint32Array;
  mat: Uint8Array;
  /** 0 = not there, 255 = solid */
  alpha: Uint8Array;
  /** the block each part belongs to */
  block: Uint32Array;
};

const UNKNOWN: PartDef[] = [[BOX, 2.5, 2.5, 2.5, 0, 0, 0, 0xa3a2a5, 0, 0]];
export const partsOf = (cat: Catalog, name: string): PartDef[] => cat.blocks[name]?.[2] ?? UNKNOWN;

function mul(a: number[], b: number[]): number[] { // two 3x4
  const o = new Array<number>(12);
  for (let r = 0; r < 3; r++) for (let c = 0; c < 4; c++) o[r * 4 + c] = a[r * 4] * b[c] + a[r * 4 + 1] * b[4 + c] + a[r * 4 + 2] * b[8 + c] + (c === 3 ? a[r * 4 + 3] : 0);
  return o;
}
function inverse(a: number[]): number[] { // (turn and place only)
  const t = [a[0], a[4], a[8], 0, a[1], a[5], a[9], 0, a[2], a[6], a[10], 0];
  for (let r = 0; r < 3; r++) t[r * 4 + 3] = -(t[r * 4] * a[3] + t[r * 4 + 1] * a[7] + t[r * 4 + 2] * a[11]);
  return t;
}
function fromQuat(m: number[]): number[] {
  const [px, py, pz, x0, y0, z0, w0] = m, l = Math.hypot(x0, y0, z0, w0) || 1, x = x0 / l, y = y0 / l, z = z0 / l, w = w0 / l;
  return [1 - 2 * (y * y + z * z), 2 * (x * y - z * w), 2 * (x * z + y * w), px, 2 * (x * y + z * w), 1 - 2 * (x * x + z * z), 2 * (y * z - x * w), py, 2 * (x * z - y * w), 2 * (y * z + x * w), 1 - 2 * (x * x + y * y), pz];
}
export const placeOf = (b: Block): number[] => { const t = TURNS[b.r] ?? TURNS[0]; return [t[0], t[1], t[2], b.x, t[3], t[4], t[5], b.y, t[6], t[7], t[8], b.z]; };

/** the block the pilot sits in (the first one, when there are more) */
export const seatOf = (build: Build): Block | undefined => build.blocks.find((b) => b.n === "PilotSeat");

/** Whether the code holds the shape this build has while it flies, and it fits the blocks. */
export function hasPose(cat: Catalog, build: Build): boolean {
  if (!build.pose || !seatOf(build)) return false;
  let n = 0;
  for (const b of build.blocks) n += partsOf(cat, b.n).length;
  return build.pose.group.length === n;
}

/** All visible parts, as built or as it flies. Part number i is the same part in both. */
export function assemble(cat: Catalog, build: Build, spawned = false): Parts {
  let n = 0;
  for (const b of build.blocks) n += partsOf(cat, b.n).length;
  const out: Parts = { n, m: new Float32Array(n * 12), shape: new Uint16Array(n), color: new Uint32Array(n), mat: new Uint8Array(n), alpha: new Uint8Array(n), block: new Uint32Array(n) };
  const pose = spawned && hasPose(cat, build) ? build.pose! : undefined;
  const seat = pose ? placeOf(seatOf(build)!) : undefined, back = seat && inverse(seat);
  const moves = pose?.moves.map((m) => mul(mul(seat!, fromQuat(m)), back!));
  const sizes = new Map(pose?.sizes);
  let o = -1;
  build.blocks.forEach((b, bi) => {
    const place = placeOf(b);
    partsOf(cat, b.n).forEach((p, pi) => {
      o++;
      const g = pose ? pose.group[o] : 0;
      const r = p[10], own = r ? [r[0], r[1], r[2], p[4], r[3], r[4], r[5], p[5], r[6], r[7], r[8], p[6]] : [1, 0, 0, p[4], 0, 1, 0, p[5], 0, 0, 1, p[6]];
      let w = mul(place, own);
      if (g > 1 && moves![g - 2]) w = mul(moves![g - 2], w);
      const s = sizes.get(o) ?? [p[1], p[2], p[3]];
      for (let k = 0; k < 3; k++) { out.m[o * 12 + k * 4] = w[k * 4] * s[0]; out.m[o * 12 + k * 4 + 1] = w[k * 4 + 1] * s[1]; out.m[o * 12 + k * 4 + 2] = w[k * 4 + 2] * s[2]; out.m[o * 12 + k * 4 + 3] = w[k * 4 + 3]; }
      // (two block types are other shapes once they are spawned: a squeezed compress block is a plain box, a small cylinder lies along x)
      out.shape[o] = b.n === "CompressionBlock" && pi > 0 && pose?.group[o - pi] === 1 ? BOX : b.n === "SmallCylinder" && sizes.has(o) ? CYLINDER : p[0];
      out.color[o] = b.cols?.[pi] ?? p[7];
      out.mat[o] = p[8];
      out.alpha[o] = g === 1 ? 0 : Math.round((1 - p[9]) * 255);
      out.block[o] = bi;
    });
  });
  if (pose) for (const bi of cameOff(cat, build, assemble(cat, build), out)) for (let i = 0; i < n; i++) if (out.block[i] === bi) out.alpha[i] = 0;
  return out;
}

/** Blocks that hang together, as the number of the first block of each lump. Blocks count as touching when their boxes are less than `gap` studs apart. */
function lumps(p: Parts, blocks: number, gap = 0.5): Int32Array {
  const to = Int32Array.from({ length: blocks }, (_, i) => i), root = (i: number): number => { while (to[i] !== i) i = to[i] = to[to[i]]; return i; };
  const C = 6, cells = new Map<string, number[]>(), box = new Float32Array(p.n * 6);
  for (let i = 0; i < p.n; i++) {
    if (!p.alpha[i]) continue;
    for (let r = 0; r < 3; r++) { const o = i * 12 + r * 4, half = (Math.abs(p.m[o]) + Math.abs(p.m[o + 1]) + Math.abs(p.m[o + 2]) + gap) / 2; box[i * 6 + r] = p.m[o + 3] - half; box[i * 6 + 3 + r] = p.m[o + 3] + half; }
    const [a, b] = [0, 3].map((k) => [0, 1, 2].map((r) => Math.floor(box[i * 6 + k + r] / C)));
    for (let x = a[0]; x <= b[0]; x++) for (let y = a[1]; y <= b[1]; y++) for (let z = a[2]; z <= b[2]; z++) {
      const k = `${x},${y},${z}`, here = cells.get(k);
      if (!here) { cells.set(k, [i]); continue; }
      for (const j of here) {
        const u = root(p.block[i]), v = root(p.block[j]);
        if (u !== v && [0, 1, 2].every((r) => box[i * 6 + r] <= box[j * 6 + 3 + r] && box[j * 6 + r] <= box[i * 6 + 3 + r])) to[Math.max(u, v)] = Math.min(u, v);
      }
      here.push(i);
    }
  }
  return to.map((_, i) => root(i));
}
/** The blocks that hung on the build on the plot and lay about on their own when its spawned shape was taken: a few plain blocks that came off while it was
 *  driven. The picture is better without them. Wheels, engines, pistons and the like stay: those can hang on something that is not to be seen. */
export function cameOff(cat: Catalog, build: Build, parked: Parts, flying: Parts): number[] {
  const n = build.blocks.length, was = lumps(parked, n), is = lumps(flying, n), many = new Map<number, number>(), now = new Map<number, number[]>(), seen = new Set<number>();
  for (const r of was) many.set(r, (many.get(r) ?? 0) + 1);
  for (let i = 0; i < flying.n; i++) if (flying.alpha[i]) seen.add(flying.block[i]);
  for (const i of seen) (now.get(is[i]) ?? now.set(is[i], []).get(is[i])!).push(i);
  const main = [...many].reduce((a, b) => (b[1] > a[1] ? b : a), [0, 0])[0];
  return [...now.values()].filter((l) => l.length <= 8 && l.length < seen.size / 10 && l.every((i) => was[i] === main && cat.blocks[build.blocks[i].n]?.[1] === "Chassis")).flat();
}

export type View = { eye: [number, number, number]; target: [number, number, number]; fov: number };
/** Turn to the side (0 = straight from the front, positive = seen from the pilot's left) and height of the look, in degrees. */
export type Angle = { side: number; height: number };
export const FRONT: Angle = { side: 38, height: 24 }, BACK: Angle = { side: 180 + 38, height: 24 };

/** which way the pilot looks, as an angle around the vertical */
export function heading(build: Build): number {
  const s = seatOf(build);
  if (!s) return 0;
  const t = TURNS[s.r] ?? TURNS[0], x = -t[2], z = -t[8]; // (the seat's back rest is at +z)
  return Math.abs(x) + Math.abs(z) < 0.5 ? 0 : Math.atan2(x, z);
}

/** The parts a picture is framed by: the main body and what is near it, not a few stray blocks at the other end of the plot. */
export function mainBody(p: Parts): Uint8Array {
  const use = new Uint8Array(p.n), G = 5, cells = new Map<string, number[]>(), at: string[] = [];
  for (let i = 0; i < p.n; i++) {
    if (!p.alpha[i]) { at.push(""); continue; }
    const k = [3, 7, 11].map((c) => Math.floor(p.m[i * 12 + c] / G)).join();
    at.push(k);
    (cells.get(k) ?? cells.set(k, []).get(k)!).push(i);
  }
  const seen = new Map<string, number>(), sizes: number[] = [];
  for (const start of cells.keys()) {
    if (seen.has(start)) continue;
    const id = sizes.length, todo = [start];
    sizes.push(0);
    seen.set(start, id);
    while (todo.length) {
      const k = todo.pop()!, [x, y, z] = k.split(",").map(Number);
      sizes[id] += cells.get(k)!.length;
      for (let dx = -1; dx <= 1; dx++) for (let dy = -1; dy <= 1; dy++) for (let dz = -1; dz <= 1; dz++) { const q = `${x + dx},${y + dy},${z + dz}`; if (cells.has(q) && !seen.has(q)) { seen.set(q, id); todo.push(q); } }
    }
  }
  const least = Math.max(...sizes, 0) * 0.12, all = sizes.reduce((a, b) => a + b, 0);
  for (let i = 0; i < p.n; i++) { const n = at[i] ? sizes[seen.get(at[i])!] : 0; use[i] = n && (n >= least || (n >= 10 && n >= all * 0.01)) ? 1 : 0; }
  return use;
}

/** The camera that shows all of it as big as it fits. */
export function frame(p: Parts, head: number, a: Angle, aspect: number, fov = 24, margin = 0.05): View {
  const use = mainBody(p);
  const az = head + (a.side * Math.PI) / 180, el = (a.height * Math.PI) / 180;
  const d = [Math.sin(az) * Math.cos(el), Math.sin(el), Math.cos(az) * Math.cos(el)]; // from the target to the eye
  const right = [Math.cos(az), 0, -Math.sin(az)], up = [d[1] * right[2] - d[2] * right[1], d[2] * right[0] - d[0] * right[2], d[0] * right[1] - d[1] * right[0]];
  const pts = new Float32Array(p.n * 24);
  let lo = [Infinity, Infinity, Infinity], hi = [-Infinity, -Infinity, -Infinity], k = 0;
  for (let i = 0; i < p.n; i++) for (let c = 0; use[i] && c < 8; c++) {
    const sx = c & 1 ? 0.5 : -0.5, sy = c & 2 ? 0.5 : -0.5, sz = c & 4 ? 0.5 : -0.5;
    for (let r = 0; r < 3; r++) { const o = i * 12 + r * 4, v = p.m[o] * sx + p.m[o + 1] * sy + p.m[o + 2] * sz + p.m[o + 3]; pts[k++] = v; if (v < lo[r]) lo[r] = v; if (v > hi[r]) hi[r] = v; }
  }
  if (!k) { lo = [-1, -1, -1]; hi = [1, 1, 1]; }
  const t = [(lo[0] + hi[0]) / 2, (lo[1] + hi[1]) / 2, (lo[2] + hi[2]) / 2], tan = Math.tan((fov * Math.PI) / 360) * (1 - margin);
  let dist = Math.hypot(hi[0] - lo[0], hi[1] - lo[1], hi[2] - lo[2]) / 2 / tan + 1;
  for (let round = 0; round < 6; round++) {
    let x0 = Infinity, x1 = -Infinity, y0 = Infinity, y1 = -Infinity;
    for (let i = 0; i < k; i += 3) {
      const x = pts[i] - t[0], y = pts[i + 1] - t[1], z = pts[i + 2] - t[2], depth = Math.max(0.1, dist - (x * d[0] + y * d[1] + z * d[2]));
      const u = (x * right[0] + y * right[1] + z * right[2]) / depth / (tan * aspect), v = (x * up[0] + y * up[1] + z * up[2]) / depth / tan;
      if (u < x0) x0 = u; if (u > x1) x1 = u; if (v < y0) y0 = v; if (v > y1) y1 = v;
    }
    if (!k) break;
    const mx = ((x0 + x1) / 2) * tan * aspect * dist, my = ((y0 + y1) / 2) * tan * dist;
    for (let r = 0; r < 3; r++) t[r] += right[r] * mx + up[r] * my;
    dist *= Math.max(0.2, Math.max((x1 - x0) / 2, (y1 - y0) / 2));
  }
  return { eye: [t[0] + d[0] * dist, t[1] + d[1] * dist, t[2] + d[2] * dist], target: [t[0], t[1], t[2]], fov };
}
