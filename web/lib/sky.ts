// Every build hangs in its own piece of sky: a time of day that its colours stand out from.
import { oklab, type Entry } from "./facts.ts";

export type Sky = { up: string; mid: string; low: string; ground: string; deep: string; number: string };
export const SKIES = {
  noon: { up: "#0b74dc", mid: "#49abf6", low: "#c4e9ff", ground: "#2b78bd", deep: "#134a8c", number: "#ffd54a" },
  gold: { up: "#e4652f", mid: "#ffa64f", low: "#ffe6a8", ground: "#b45541", deep: "#742f43", number: "#fff2cc" },
  rose: { up: "#4f73ee", mid: "#bd80e0", low: "#ffa99c", ground: "#a05eb3", deep: "#5a40a0", number: "#ffd54a" },
  dusk: { up: "#32238c", mid: "#9f4aae", low: "#ff8d80", ground: "#72368c", deep: "#3a2672", number: "#ffc19c" },
  night: { up: "#0b1046", mid: "#2a40aa", low: "#7c93f0", ground: "#222b7c", deep: "#11164d", number: "#a9c0ff" },
  lagoon: { up: "#077087", mid: "#39b8aa", low: "#d3f6c8", ground: "#1a7f80", deep: "#0d4f62", number: "#ecfcc2" },
} as const satisfies Record<string, Sky>;
export type SkyName = keyof typeof SKIES;

const rgb = (h: string) => parseInt(h.slice(1), 16);
/** what is right behind the build */
const BEHIND = Object.fromEntries(Object.entries(SKIES).map(([k, s]) => { const a = oklab(rgb(s.mid)), b = oklab(rgb(s.low)); return [k, a.map((v, i) => v * 0.6 + b[i] * 0.4)]; })) as Record<SkyName, number[]>;

export function skyOf(e: Pick<Entry, "id" | "colors">): SkyName {
  const score = (k: SkyName) => e.colors.reduce((sum, [c, share]) => { const a = oklab(c), b = BEHIND[k]; return sum + (share / 100) * Math.min(0.5, Math.hypot(a[0] - b[0], (a[1] - b[1]) * 2.2, (a[2] - b[2]) * 2.2)); }, 0);
  const all = (Object.keys(SKIES) as SkyName[]).map((k) => [k, score(k)] as const).sort((x, y) => y[1] - x[1]), good = all.filter(([, s]) => s > all[0][1] * 0.72);
  return good[parseInt(e.id.slice(2, 8), 16) % good.length][0];
}
export const skyVars = (s: Sky) => ({ "--up": s.up, "--mid": s.mid, "--low": s.low, "--ground": s.ground, "--deep": s.deep, "--number": s.number });

export type Box = [number, number, number, number];
/** Where things go on a poster `high` percent of its width high: the build stands on `foot`, its block count stands behind it. All in percent of the width. */
export function lay(box: Box | undefined, blocks: number, o: { wide: number; tall: number; foot: number; cap: number; top: number; at?: number }) {
  const [x0, y0, x1, y1] = box ?? [0.08, 0.14, 0.92, 0.86], w = Math.min(o.wide / (x1 - x0), o.tall / (0.75 * (y1 - y0)), 175), high = (y1 - y0) * 0.75 * w, top = o.foot - high;
  const text = blocks.toLocaleString("en-US"), ems = [...text].reduce((s, c) => s + (c === "," ? 0.289 : 0.55), 0), size = Math.min(o.cap / 0.67, (o.wide * 0.97) / ems), cap = size * 0.67;
  const foot = Math.max(o.top + cap, top + Math.min(cap * 0.36, high * 0.55));
  return { text, w, left: (o.at ?? 50) - ((x0 + x1) / 2) * w, top: top - y0 * 0.75 * w, size, number: foot - cap, foot: o.foot, span: (x1 - x0) * w };
}
