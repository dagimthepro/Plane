// How much open sky a block sees in each of the six directions, from what is around it. (Shades corners and insides without a second drawing pass.)
import type { Parts } from "./assemble.ts";
import { CELL } from "./catalog.ts";

const NEAR: { x: number; y: number; z: number; w: number[] }[] = [];
for (let x = -2; x <= 2; x++) for (let y = -2; y <= 2; y++) for (let z = -2; z <= 2; z++) {
  const d = Math.hypot(x, y, z);
  if (!d || d > 2.5) continue;
  NEAR.push({ x, y, z, w: [x, -x, y, -y, z, -z].map((c) => (c > 0 ? (c / d) ** 1.4 / (d * d) : 0)) });
}
const FULL = [0, 1, 2, 3, 4, 5].map((k) => NEAR.reduce((a, n) => a + n.w[k], 0));

/** 6 numbers per part, 0 (closed in) to 255 (open): +x -x +y -y +z -z */
export function openness(p: Parts): Uint8Array {
  const fill = new Map<number, number>(), K = 4096, key = (x: number, y: number, z: number) => ((x + 2048) * K + (y + 2048)) * K + (z + 2048), at = new Float64Array(p.n);
  for (let i = 0; i < p.n; i++) {
    const m = p.m, o = i * 12, c = [m[o + 3], m[o + 7], m[o + 11]];
    at[i] = key(...(c.map((v) => Math.round(v / CELL)) as [number, number, number]));
    if (p.alpha[i] < 200) continue;
    const half = [0, 4, 8].map((r) => (Math.abs(m[o + r]) + Math.abs(m[o + r + 1]) + Math.abs(m[o + r + 2])) / 2);
    const vol = Math.abs(m[o] * (m[o + 5] * m[o + 10] - m[o + 6] * m[o + 9]) - m[o + 1] * (m[o + 4] * m[o + 10] - m[o + 6] * m[o + 8]) + m[o + 2] * (m[o + 4] * m[o + 9] - m[o + 5] * m[o + 8]));
    const lo = c.map((v, k) => Math.ceil((v - half[k]) / CELL - 0.49)), hi = c.map((v, k) => Math.floor((v + half[k]) / CELL + 0.49)), n = Math.max(1, (hi[0] - lo[0] + 1) * (hi[1] - lo[1] + 1) * (hi[2] - lo[2] + 1));
    if (n > 400) continue;
    const share = Math.min(1, vol / (n * CELL ** 3));
    for (let x = lo[0]; x <= hi[0]; x++) for (let y = lo[1]; y <= hi[1]; y++) for (let z = lo[2]; z <= hi[2]; z++) { const k = key(x, y, z); fill.set(k, Math.min(1, (fill.get(k) ?? 0) + share)); }
  }
  const out = new Uint8Array(p.n * 6), done = new Map<number, number[]>();
  for (let i = 0; i < p.n; i++) {
    let r = done.get(at[i]);
    if (!r) {
      const sum = [0, 0, 0, 0, 0, 0];
      for (const n of NEAR) { const f = fill.get(at[i] + (n.x * K + n.y) * K + n.z); if (f) for (let k = 0; k < 6; k++) sum[k] += n.w[k] * f; }
      r = sum.map((s, k) => Math.round(255 * Math.max(0.14, 1 - (s / FULL[k]) * 1.25)));
      done.set(at[i], r);
    }
    out.set(r, i * 6);
  }
  return out;
}
