import type { Shape } from "./shapes.ts";

/** The lines of a shape: where two faces meet at more than 30 degrees, and open rims. 6 numbers for each line. */
export function edgesOf(s: Shape): Float32Array {
  const seen = new Map<string, { a: number[]; b: number[]; n: number[][] }>(), key = (p: number[]) => p.map((v) => Math.round(v * 2000)).join();
  for (let t = 0; t < s.pos.length; t += 9) {
    const p = [0, 3, 6].map((o) => [s.pos[t + o], s.pos[t + o + 1], s.pos[t + o + 2]]);
    const u = p[1].map((v, i) => v - p[0][i]), w = p[2].map((v, i) => v - p[0][i]), n = [u[1] * w[2] - u[2] * w[1], u[2] * w[0] - u[0] * w[2], u[0] * w[1] - u[1] * w[0]], l = Math.hypot(...n) || 1;
    for (let i = 0; i < 3; i++) {
      const a = p[i], b = p[(i + 1) % 3], ka = key(a), kb = key(b);
      if (ka === kb) continue;
      const k = ka < kb ? ka + "|" + kb : kb + "|" + ka, e = seen.get(k) ?? { a, b, n: [] };
      e.n.push(n.map((v) => v / l));
      seen.set(k, e);
    }
  }
  const out: number[] = [];
  for (const { a, b, n } of seen.values()) if (n.length === 1 || n.some((q) => q[0] * n[0][0] + q[1] * n[0][1] + q[2] * n[0][2] < 0.86)) out.push(...a, ...b);
  return Float32Array.from(out);
}
