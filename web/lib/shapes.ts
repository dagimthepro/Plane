import { BALL, BALL_CORNER, BOX, CORNER, CYLINDER, FIRST_MESH, HALF_BALL, WEDGE, type Catalog } from "./catalog.ts";

/** Loose triangles of a shape that is 1 x 1 x 1 big: 9 numbers of places and 9 of normals for each. */
export type Shape = { pos: Float32Array; nor: Float32Array; solid: boolean };

type V3 = [number, number, number];
const sub = (a: V3, b: V3): V3 => [a[0] - b[0], a[1] - b[1], a[2] - b[2]];
const cross = (a: V3, b: V3): V3 => [a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], a[0] * b[1] - a[1] * b[0]];
const dot = (a: V3, b: V3) => a[0] * b[0] + a[1] * b[1] + a[2] * b[2];
const unit = (a: V3): V3 => { const l = Math.hypot(a[0], a[1], a[2]) || 1; return [a[0] / l, a[1] / l, a[2] / l]; };

class Builder {
  pos: number[] = [];
  nor: number[] = [];
  /** a triangle that faces away from `inside`; `n` gives the normal of a corner (left out: flat) */
  tri(a: V3, b: V3, c: V3, inside: V3, n?: (p: V3) => V3) {
    let f = cross(sub(b, a), sub(c, a));
    if (Math.hypot(...f) < 1e-9) return;
    const mid: V3 = [(a[0] + b[0] + c[0]) / 3, (a[1] + b[1] + c[1]) / 3, (a[2] + b[2] + c[2]) / 3];
    if (dot(f, sub(mid, inside)) < 0) { [b, c] = [c, b]; f = [-f[0], -f[1], -f[2]]; }
    f = unit(f);
    for (const p of [a, b, c]) { this.pos.push(...p); this.nor.push(...(n ? n(p) : f)); }
  }
  face(points: V3[], inside: V3, n?: (p: V3) => V3) { for (let i = 2; i < points.length; i++) this.tri(points[0], points[i - 1], points[i], inside, n); }
  done(solid = true): Shape { return { pos: Float32Array.from(this.pos), nor: Float32Array.from(this.nor), solid }; }
}
const O: V3 = [0, 0, 0];

function box(): Shape {
  const b = new Builder(), h = 0.5;
  for (let axis = 0; axis < 3; axis++) for (const s of [-h, h]) {
    const p = (u: number, v: number): V3 => { const q: V3 = [0, 0, 0]; q[axis] = s; q[(axis + 1) % 3] = u; q[(axis + 2) % 3] = v; return q; };
    b.face([p(-h, -h), p(h, -h), p(h, h), p(-h, h)], O);
  }
  return b.done();
}
function hull(v: V3[], faces: number[][]): Shape {
  const b = new Builder();
  const m = v.reduce<V3>((a, p) => [a[0] + p[0] / v.length, a[1] + p[1] / v.length, a[2] + p[2] / v.length], [0, 0, 0]);
  for (const f of faces) b.face(f.map((i) => v[i]), m);
  return b.done();
}
const wedge = () => hull([[-0.5, -0.5, -0.5], [0.5, -0.5, -0.5], [0.5, -0.5, 0.5], [-0.5, -0.5, 0.5], [-0.5, 0.5, 0.5], [0.5, 0.5, 0.5]], [[0, 1, 2, 3], [3, 2, 5, 4], [0, 4, 5, 1], [0, 3, 4], [1, 5, 2]]);
const corner = () => hull([[-0.5, -0.5, -0.5], [0.5, -0.5, -0.5], [0.5, -0.5, 0.5], [-0.5, -0.5, 0.5], [0.5, 0.5, -0.5]], [[0, 1, 2, 3], [0, 4, 1], [1, 4, 2], [2, 4, 3], [3, 4, 0]]);
function cylinder(n = 28): Shape {
  const b = new Builder(), at = (i: number, x: number): V3 => [x, 0.5 * Math.cos((2 * Math.PI * i) / n), 0.5 * Math.sin((2 * Math.PI * i) / n)];
  for (let i = 0; i < n; i++) {
    b.face([at(i, -0.5), at(i + 1, -0.5), at(i + 1, 0.5), at(i, 0.5)], O, (p) => unit([0, p[1], p[2]]));
    b.tri([-0.5, 0, 0], at(i, -0.5), at(i + 1, -0.5), O);
    b.tri([0.5, 0, 0], at(i, 0.5), at(i + 1, 0.5), O);
  }
  return b.done();
}
/** a piece of a ball: `at` gives the place for two angles from 0 to 1 */
function dome(b: Builder, nu: number, nv: number, at: (u: number, v: number) => V3, middle: V3) {
  for (let i = 0; i < nu; i++) for (let j = 0; j < nv; j++) {
    const p = [at(i / nu, j / nv), at((i + 1) / nu, j / nv), at((i + 1) / nu, (j + 1) / nv), at(i / nu, (j + 1) / nv)];
    b.face(p, middle, (q) => unit(sub(q, middle)));
  }
}
function ball(): Shape {
  const b = new Builder();
  dome(b, 24, 12, (u, v) => { const a = u * 2 * Math.PI, e = v * Math.PI; return [0.5 * Math.sin(e) * Math.cos(a), 0.5 * Math.cos(e), 0.5 * Math.sin(e) * Math.sin(a)]; }, O);
  return b.done();
}
/** flat side at -x, round towards +x; half as thick as it is wide */
function halfBall(): Shape {
  const b = new Builder(), n = 24;
  const at = (u: number, v: number): V3 => { const a = u * 2 * Math.PI, e = (v * Math.PI) / 2; return [-0.5 + Math.cos(e), 0.5 * Math.sin(e) * Math.cos(a), 0.5 * Math.sin(e) * Math.sin(a)]; };
  // (the shape is stretched: 1 long in x stands for the radius, 1 in y and z for the whole width)
  for (let i = 0; i < n; i++) for (let j = 0; j < 8; j++) b.face([at(i / n, j / 8), at((i + 1) / n, j / 8), at((i + 1) / n, (j + 1) / 8), at(i / n, (j + 1) / 8)], [-0.5, 0, 0], (p) => unit([p[0] + 0.5, p[1] * 4, p[2] * 4]));
  for (let i = 0; i < n; i++) b.tri([-0.5, 0, 0], at(i / n, 1), at((i + 1) / n, 1), O);
  return b.done();
}
/** an eighth of a ball with its middle at (-x, -y, +z) */
function ballCorner(): Shape {
  const b = new Builder(), m: V3 = [-0.5, -0.5, 0.5], n = 9;
  const at = (u: number, v: number): V3 => { const a = (u * Math.PI) / 2, e = (v * Math.PI) / 2; return [m[0] + Math.sin(e) * Math.cos(a), m[1] + Math.cos(e), m[2] - Math.sin(e) * Math.sin(a)]; };
  dome(b, n, n, at, m);
  const inside: V3 = [-0.2, -0.2, 0.2];
  for (let i = 0; i < n; i++) {
    b.tri(m, at(i / n, 1), at((i + 1) / n, 1), inside);
    b.tri(m, at(0, i / n), at(0, (i + 1) / n), inside);
    b.tri(m, at(1, i / n), at(1, (i + 1) / n), inside);
  }
  return b.done();
}
/** a mesh of the game: faces that meet at less than 40 degrees look round */
function mesh(m: { v: number[]; f: number[] }): Shape {
  const n = m.f.length / 3, fn = new Float32Array(n * 3), area = new Float32Array(n);
  let volume = 0;
  const P = (i: number, k: number) => m.v[m.f[i] * 3 + k] / 2000;
  for (let t = 0; t < n; t++) {
    const a: V3 = [P(t * 3, 0), P(t * 3, 1), P(t * 3, 2)], b: V3 = [P(t * 3 + 1, 0), P(t * 3 + 1, 1), P(t * 3 + 1, 2)], c: V3 = [P(t * 3 + 2, 0), P(t * 3 + 2, 1), P(t * 3 + 2, 2)];
    const x = cross(sub(b, a), sub(c, a)), l = Math.hypot(...x);
    volume += dot(a, cross(b, c));
    area[t] = l;
    if (l > 0) fn.set([x[0] / l, x[1] / l, x[2] / l], t * 3);
  }
  const flip = volume < 0 ? -1 : 1, around = new Map<number, number[]>();
  for (let i = 0; i < m.f.length; i++) { const k = m.f[i]; (around.get(k) ?? around.set(k, []).get(k)!).push(Math.floor(i / 3)); }
  const pos = new Float32Array(n * 9), nor = new Float32Array(n * 9);
  for (let t = 0; t < n; t++) for (let c = 0; c < 3; c++) {
    const i = t * 3 + (flip < 0 ? 2 - c : c), o = t * 9 + c * 3;
    let x = 0, y = 0, z = 0;
    for (const u of around.get(m.f[i])!) if (fn[u * 3] * fn[t * 3] + fn[u * 3 + 1] * fn[t * 3 + 1] + fn[u * 3 + 2] * fn[t * 3 + 2] > 0.766) { x += fn[u * 3] * area[u]; y += fn[u * 3 + 1] * area[u]; z += fn[u * 3 + 2] * area[u]; }
    const l = (Math.hypot(x, y, z) || 1) * flip;
    pos.set([P(i, 0), P(i, 1), P(i, 2)], o);
    nor.set([x / l, y / l, z / l], o);
  }
  return { pos, nor, solid: false };
}

/** Makes the shapes of a catalog, each once, when it is first asked for. */
export function shapeMaker(cat: Catalog): (id: number) => Shape {
  const made = new Map<number, Shape>();
  const make: Record<number, () => Shape> = { [BOX]: box, [WEDGE]: wedge, [CORNER]: corner, [CYLINDER]: cylinder, [BALL]: ball, [HALF_BALL]: halfBall, [BALL_CORNER]: ballCorner };
  return (id) => {
    let s = made.get(id);
    if (!s) { s = id >= FIRST_MESH && cat.meshes[id - FIRST_MESH] ? mesh(cat.meshes[id - FIRST_MESH]) : (make[id] ?? box)(); made.set(id, s); }
    return s;
  };
}
