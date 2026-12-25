// What the gallery knows about a build: its kind, size, colours and blocks, read from the code itself.
import { CELL, type Catalog } from "./catalog.ts";
import type { Build } from "./codec.ts";
import { assemble, hasPose, heading, mainBody, partsOf } from "./assemble.ts";

export const TYPES = {
  plane: "Planes", helicopter: "Helicopters", car: "Cars and trucks", tank: "Tanks", mech: "Mechs", boat: "Boats", train: "Trains", building: "Buildings", other: "Other",
} as const;
export type Type = keyof typeof TYPES;
const ONE: Record<Type, string> = { plane: "plane", helicopter: "helicopter", car: "car", tank: "tank", mech: "mech", boat: "boat", train: "train", building: "building", other: "build" };

export type Entry = {
  id: string;
  title: string;
  type: Type;
  blocks: number;
  /** wide, high, long in blocks, as the pilot sees it */
  size: [number, number, number];
  /** painted blocks, and how many of them have their colours in the code */
  painted: number;
  colored: number;
  /** blocks whose settings (motors, compress blocks, texts) are in the code */
  settings: number;
  /** the main colours and the share of the surface they cover (0..100) */
  colors: [number, number][];
  /** block types and how many of each, most first */
  uses: [string, number][];
  /** the code also holds the shape it has while it flies */
  spawned: boolean;
  added: number;
  updated: number;
  /** changes with the code and the pictures, part of their addresses */
  rev: string;
  /** the owner gave it its title */
  named?: boolean;
  /** how good its pictures are (see LOOK in pictures.ts; none = 1) */
  look?: number;
  /** what part of each picture the build fills: left, top, right, bottom (0..1) */
  box?: Partial<Record<"a" | "b" | "s", [number, number, number, number]>>;
};

/** Without the game's height pass a plot is this many blocks high. */
export const FREE_HEIGHT = 44;

const WORDS: [Type, RegExp][] = [
  ["mech", /\b(mech\w*|robot|walker|spider|titan|gundam|transformer)\b/i],
  ["helicopter", /\b(heli\w*|chopper|gyrocopter|quadcopter|drone)\b/i],
  ["train", /\b(train|tram|locomotive|railway|metro|station)\b/i],
  ["tank", /\b(tank|panzer|ifv|apc|spg|howitzer|armou?red vehicle|fighting vehicle)\b/i],
  ["boat", /\b(\w*boat|ship|warship|battleship|submarine|sub|yacht|carrier|destroyer|frigate|ferry)\b/i],
  ["car", /\b(car|truck|jeep|rover|van|\w*bus|buggy|lorry|kart|racer|off-?roader|suv|pickup|bike|motorcycle|limo|launcher|chassis|convoy)\b/i],
  ["plane", /\b(\w*plane|jet|bomber|fighter|glider|airliner|wing|gunship|vtol|shuttle|spaceship|cruiser|cargo)\b/i],
  ["building", /\b(house|building|tower|castle|base|bridge|stage|statue|city|shop|hangar|screen|board)\b/i],
];

export function typeOf(cat: Catalog, build: Build, title = ""): Type {
  for (const [t, words] of WORDS) if (words.test(title)) return t;
  const uses = new Map<string, number>();
  for (const b of build.blocks) uses.set(b.n, (uses.get(b.n) ?? 0) + 1);
  return kindOf(cat, [...uses], hasPose(cat, build) ? flownSize(cat, build) : sizeOf(build), build.blocks.length, true);
}
/** wide, high, long in blocks once it is spawned (what was folded up is folded out then) */
function flownSize(cat: Catalog, build: Build): [number, number, number] {
  const p = assemble(cat, build, true), use = mainBody(p), h = heading(build), lo = [Infinity, Infinity, Infinity], hi = [-Infinity, -Infinity, -Infinity];
  for (let i = 0; i < p.n; i++) {
    if (!use[i]) continue;
    const x = p.m[i * 12 + 3], z = p.m[i * 12 + 11], v = [x * Math.cos(h) - z * Math.sin(h), p.m[i * 12 + 7], x * Math.sin(h) + z * Math.cos(h)];
    for (let k = 0; k < 3; k++) { if (v[k] < lo[k]) lo[k] = v[k]; if (v[k] > hi[k]) hi[k] = v[k]; }
  }
  return hi[0] < lo[0] ? sizeOf(build) : [0, 1, 2].map((k) => (hi[k] - lo[k]) / CELL + 1) as [number, number, number];
}
/** What a build is, told from the blocks it uses and how big it is. (sure: that is its real shape, not a folded one) */
function kindOf(cat: Catalog, uses: [string, number][], [w, h, l]: [number, number, number], blocks: number, sure = false): Type {
  const n = (...names: string[]) => uses.reduce((a, [k, c]) => a + (names.includes(k) ? c : 0), 0), group = (g: string) => uses.reduce((a, [k, c]) => a + (cat.blocks[k]?.[1] === g ? c : 0), 0);
  const water = uses.reduce((a, [k, c]) => a + (/^(WaterPropeller|WaterWheel|Floaty|BallastTank)/.test(k) ? c : 0), 0), power = group("Propulsion") - water;
  const wings = group("Wings") - n("Trail", "PropellorBlade"), motors = n("MotorBlock", "MotorBlock2"), wheels = n("Wheel", "WinterWheel", "BallWheel"), springs = n("SuspensionBlock");
  if (n("TrainWheel2") > 1 || (sure && !water && wings < 20 && l > 40 && l > 4 * w && l > 4 * h)) return "train";
  if (water > 0 && !(wings >= 20 && wings > 6 * water && power > 0)) return "boat"; // (a plane can have a water propeller too)
  if (n("PropellorBlade") >= 4 && motors && wings < 60) return "helicopter";
  if (n("HingeBlock") >= 40 && motors >= 2) return "tank";
  if (h > 1.4 * Math.max(w, l) && blocks > 150) return "mech";
  if (wings >= 12 || wings / blocks > 0.06) return "plane";
  if (n("CompressionBlock") > FOLDED * blocks) return "other"; // (nearly all of it is there to pull it into shape: parked, nobody can tell)
  if (wheels >= 2 || springs >= 2 || motors >= 4) return "car";
  if (!motors && !group("Propulsion")) return "building";
  return "other";
}
const FOLDED = 0.45;

function sizeOf(build: Build): [number, number, number] {
  if (!build.blocks.length) return [0, 0, 0];
  const lo = [Infinity, Infinity, Infinity], hi = [-Infinity, -Infinity, -Infinity];
  for (const b of build.blocks) { const p = [b.x, b.y, b.z]; for (let k = 0; k < 3; k++) { if (p[k] < lo[k]) lo[k] = p[k]; if (p[k] > hi[k]) hi[k] = p[k]; } }
  const s = [0, 1, 2].map((k) => Math.round((hi[k] - lo[k]) / CELL) + 1), side = Math.abs(Math.sin(heading(build))) > 0.7;
  return side ? [s[2], s[1], s[0]] : [s[0], s[1], s[2]];
}

/** a colour as brightness and two tint numbers, spaced the way eyes see it */
export function oklab(c: number): number[] {
  const [r, g, b] = [c >> 16, (c >> 8) & 255, c & 255].map((v) => { const x = v / 255; return x <= 0.04045 ? x / 12.92 : ((x + 0.055) / 1.055) ** 2.4; });
  const l = Math.cbrt(0.4122 * r + 0.5363 * g + 0.0515 * b), m = Math.cbrt(0.2119 * r + 0.6807 * g + 0.1074 * b), s = Math.cbrt(0.0883 * r + 0.2817 * g + 0.63 * b);
  return [0.2105 * l + 0.7936 * m - 0.0041 * s, 1.978 * l - 2.4286 * m + 0.4506 * s, 0.0259 * l + 0.7828 * m - 0.8087 * s];
}

function mainColors(cat: Catalog, build: Build): [number, number][] {
  const sum = new Map<number, number>();
  let all = 0;
  for (const b of build.blocks) partsOf(cat, b.n).forEach((p, i) => {
    const c = b.cols?.[i] ?? p[7], area = p[1] * p[2] + p[2] * p[3] + p[1] * p[3];
    sum.set(c, (sum.get(c) ?? 0) + area); all += area;
  });
  const groups: { c: number; a: number }[] = [];
  const seen = new Map<number, number[]>(), look = (c: number) => seen.get(c) ?? seen.set(c, oklab(c)).get(c)!;
  const far = (x: number, y: number) => { const a = look(x), b = look(y); return Math.hypot(a[0] - b[0], (a[1] - b[1]) * 2, (a[2] - b[2]) * 2); };
  for (const [c, a] of [...sum].sort((x, y) => y[1] - x[1])) { const g = groups.find((q) => far(q.c, c) < 0.075); if (g) g.a += a; else groups.push({ c, a }); }
  return groups.sort((x, y) => y.a - x.a).slice(0, 6).map((g) => [g.c, Math.round((g.a / all) * 100)] as [number, number]).filter((g) => g[1] >= 2);
}

function colorName(c: number): string {
  const r = (c >> 16) / 255, g = ((c >> 8) & 255) / 255, b = (c & 255) / 255, hi = Math.max(r, g, b), lo = Math.min(r, g, b), d = hi - lo;
  if (d < 0.12 && !(hi < 0.45 && d / hi > 0.2)) return hi > 0.8 ? "white" : hi > 0.28 ? "grey" : "black";
  const h = (hi === r ? ((g - b) / d + 6) % 6 : hi === g ? (b - r) / d + 2 : (r - g) / d + 4) * 60;
  if (h < 18 || h >= 340) return hi < 0.35 ? "dark red" : "red";
  if (h < 45) return hi < 0.6 ? "brown" : "orange";
  if (h < 70) return hi < 0.55 ? "olive" : "yellow";
  if (h < 165) return hi < 0.3 ? "dark green" : "green";
  if (h < 260) return hi < 0.3 ? "dark blue" : "blue";
  return h < 300 ? "purple" : "pink";
}

/** The name to show. A name that only says whose build it was is not used: the kind, size and colour say more. */
export function titleOf(wish: string | undefined, build: Build, type: Type, colors: [number, number][]): string {
  const clean = (s: string) => s.replace(/[\u0000-\u001f<>]/g, " ").replace(/\s+/g, " ").trim().slice(0, 60);
  const name = clean(wish ?? build.name), low = name.toLowerCase(), who = build.source.toLowerCase();
  const plain = !name || /^(rescued build|imported build|my plot|unnamed)/i.test(name) || /['’]s (build|plane|plot)$/i.test(name) || (who.length > 2 && low.includes(who));
  if (!plain) return name;
  if (type === "other" && build.blocks.filter((b) => b.n === "CompressionBlock").length > FOLDED * build.blocks.length) return "Compressed build";
  const n = build.blocks.length, big = n >= 5000 ? "Giant" : n >= 1500 ? "Big" : n <= 150 ? "Small" : "", color = colors[0] && colors[0][1] >= 35 ? colorName(colors[0][0]) : "";
  const t = [big, color, ONE[type]].filter(Boolean).join(" ");
  return t[0].toUpperCase() + t.slice(1);
}

const GIVEN = new RegExp(`^((?:(?:Giant|Big|Small) )?(?:(?:white|grey|black|dark red|red|brown|orange|olive|yellow|dark green|green|dark blue|blue|purple|pink) ?)?)(${Object.values(ONE).join("|")})$`, "i");
/** Is its name one that the rules above made, and not one that somebody gave it? */
export const madeUp = (e: Pick<Entry, "title" | "named">) => !e.named && (GIVEN.test(e.title) || e.title === "Compressed build");
/** A build that got its kind and its name from the rules above before they were as good as now: it gets them again. A name that somebody gave it stays. */
export function mend(cat: Catalog, e: Entry): Entry {
  const m = e.named || (e.look ?? 1) > 1 ? null : GIVEN.exec(e.title); // (from look 2 on its spawned shape was looked at too, which is not to be seen here)
  if (!m) return e;
  const type = kindOf(cat, e.uses, e.size, e.blocks);
  if (type === e.type) return e;
  const t = type === "other" && (e.uses.find(([n]) => n === "CompressionBlock")?.[1] ?? 0) > FOLDED * e.blocks ? "Compressed build" : `${m[1]}${ONE[type]}`;
  return { ...e, type, title: t[0].toUpperCase() + t.slice(1) };
}

/** How much of two builds is the same blocks (0..1). */
const alike = (a: Entry, b: Entry) => {
  const have = new Map(b.uses), most = Math.max(a.blocks, b.blocks);
  return a.uses.reduce((sum, [n, c]) => sum + Math.min(c, have.get(n) ?? 0), 0) / most;
};
/** A build that was saved again while it grew counts once: for every older version, the id of the newest one. */
export function newerOf(all: Entry[]): Map<string, string> {
  const out = new Map<string, string>(), heads: Entry[] = [];
  for (const e of [...all].sort((a, b) => b.added - a.added || (a.id < b.id ? -1 : 1))) {
    const head = heads.find((h) => h.size.every((v, i) => Math.abs(v - e.size[i]) <= 2) && alike(h, e) > 0.88);
    if (head) out.set(e.id, head.id); else heads.push(e);
  }
  return out;
}

export function describe(cat: Catalog, build: Build, wish?: string): Omit<Entry, "added" | "updated" | "rev"> {
  const count = new Map<string, number>();
  let painted = 0, colored = 0, settings = 0;
  for (const b of build.blocks) { count.set(b.n, (count.get(b.n) ?? 0) + 1); if (b.painted) painted++; if (b.cols) colored++; if (b.set) settings++; }
  const type = typeOf(cat, build, wish ?? build.name), colors = mainColors(cat, build);
  return {
    id: build.id, title: titleOf(wish, build, type, colors), type, blocks: build.blocks.length, size: sizeOf(build), painted, colored, settings, colors,
    uses: [...count].sort((a, b) => b[1] - a[1] || (a[0] < b[0] ? -1 : 1)), spawned: hasPose(cat, build),
  };
}
