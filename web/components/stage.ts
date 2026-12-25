// Draws a build live with the graphics card. The light is the same as in lib/raster.ts, so a picture on a card and the 3D view that
// takes its place on hover look alike. One Stage = one canvas; it can show one build after another.
import * as THREE from "three";
import { assemble, hasPose, heading, mainBody, type Parts } from "../lib/assemble.ts";
import type { Catalog } from "../lib/catalog.ts";
import type { Build } from "../lib/codec.ts";
import { edgesOf } from "../lib/edges.ts";
import { openness } from "../lib/open.ts";
import { shapeMaker, type Shape } from "../lib/shapes.ts";

export type Look = "real" | "print" | "inside";
export type Eye = { side: number; height: number; dist: number; target: [number, number, number] };

const VERT = /* glsl */ `
precision highp float; precision highp int;
in vec3 position;
in vec4 a0, a1, a2, b0, b1, b2, tint, openA, openB;
in vec2 ord;
uniform mat4 projectionMatrix, viewMatrix;
uniform float uMorph, uGrow, uTail, uDrop, uBurst;
uniform vec3 uMiddle;
out vec3 vW; flat out vec4 vTint; flat out vec4 vOpenA; flat out vec4 vOpenB; flat out float vFresh;
#ifdef FILL
in vec3 normal;
out vec3 vN;
#endif
vec3 put(vec4 p) { return mix(vec3(dot(a0, p), dot(a1, p), dot(a2, p)), vec3(dot(b0, p), dot(b1, p), dot(b2, p)), uMorph); }
void main() {
  float k = clamp((uGrow * (1.0 + uTail) - ord.x) / uTail, 0.0, 1.0);
  bool there = k > 0.0 && (uMorph < 0.5 || openB.w > 0.5);
  vec3 c = put(vec4(0.0, 0.0, 0.0, 1.0)), w = put(vec4(position, 1.0));
  float e = 1.0 - k; e *= e;
  w = c + (w - c) * (1.0 - 0.45 * e);
  w.y += e * uDrop * (0.6 + 0.8 * ord.y);
  w += (c - uMiddle) * uBurst * (0.7 + 0.6 * ord.y);
  vW = w; vTint = tint; vOpenA = openA; vOpenB = openB; vFresh = 1.0 - k;
#ifdef FILL
  vec3 ca = vec3(a0.x, a1.x, a2.x), cb = vec3(a0.y, a1.y, a2.y), cc = vec3(a0.z, a1.z, a2.z);
  if (uMorph > 0.5) { ca = vec3(b0.x, b1.x, b2.x); cb = vec3(b0.y, b1.y, b2.y); cc = vec3(b0.z, b1.z, b2.z); }
  vN = ca * (normal.x / dot(ca, ca)) + cb * (normal.y / dot(cb, cb)) + cc * (normal.z / dot(cc, cc));
#endif
  gl_Position = there ? projectionMatrix * viewMatrix * vec4(w, 1.0) : vec4(2.0, 2.0, 2.0, 1.0);
}`;

const FRAG = /* glsl */ `
precision highp float; precision highp int; precision highp sampler2DShadow;
in vec3 vW, vN; flat in vec4 vTint, vOpenA, vOpenB; flat in float vFresh;
uniform vec3 cameraPosition, uSun, uPaper, uTrace;
uniform vec4 uScan;
uniform mat4 uSunMatrix;
uniform sampler2DShadow uShadow;
uniform float uShadowSize, uShadowTexel, uInside, uGlow, uAlpha;
uniform vec3 uShine[16];
out vec4 color;
vec3 lin(vec3 c) { return mix(c / 12.92, pow((c + 0.055) / 1.055, vec3(2.4)), step(0.04045, c)); }
vec3 srgb(vec3 c) { c = clamp(c, 0.0, 1.0); return mix(c * 12.92, 1.055 * pow(c, vec3(1.0 / 2.4)) - 0.055, step(0.0031308, c)); }
void main() {
  vec3 n = normalize(gl_FrontFacing ? vN : -vN);
  float d = uScan.w - dot(uScan.xyz, vW);
  if (uInside > 0.5 && vOpenB.z < 0.5) discard;
  float glow = uGlow * exp(-abs(d) * 1.6);
  if (d < 0.0) {
#ifdef GLASS
    discard;
#endif
    vec3 paper = uPaper * (0.94 + 0.16 * n.y + 0.05 * n.x);
    color = vec4(mix(paper, uTrace, clamp(glow, 0.0, 1.0)), 1.0);
    return;
  }
  vec3 base = lin(vTint.rgb), e = normalize(cameraPosition - vW), s2 = n * n;
  vec3 shine = uShine[int(vTint.a * 255.0 + 0.5)];
  float open = s2.x * (n.x > 0.0 ? vOpenA.x : vOpenA.y) + s2.y * (n.y > 0.0 ? vOpenA.z : vOpenA.w) + s2.z * (n.z > 0.0 ? vOpenB.x : vOpenB.y);
  open = mix(open, 1.0, 0.12);
  float ndl = dot(n, uSun), sunny = 0.0;
  if (ndl > 0.0) {
    vec4 q = uSunMatrix * vec4(vW + n * (0.05 + uShadowTexel * 1.4), 1.0);
    vec3 s = q.xyz * 0.5 + 0.5;
    float px = 1.1 / uShadowSize;
    sunny = (texture(uShadow, vec3(s.xy + vec2(-px, -px * 0.4), s.z)) + texture(uShadow, vec3(s.xy + vec2(px * 0.4, -px), s.z)) + texture(uShadow, vec3(s.xy + vec2(px, px * 0.4), s.z)) + texture(uShadow, vec3(s.xy + vec2(-px * 0.4, px), s.z))) * 0.25;
  }
  float sky = 0.5 + 0.5 * n.y, nv = max(0.0, dot(n, e)), rim = pow(1.0 - nv, 3.0) * 0.22 * (0.4 + 0.6 * sky) * open;
  vec3 ambient = (vec3(0.30, 0.33, 0.40) + vec3(0.30, 0.36, 0.45) * sky) * open, warm = vec3(1.0, 0.965, 0.9);
  float gloss = sunny * shine.x * pow(max(0.0, dot(n, normalize(uSun + e))), shine.y) * 1.6;
  vec3 c = shine.z > 0.5 ? base * 1.15 + 0.04 : base * (ambient + 1.75 * max(0.0, ndl) * sunny * warm) + gloss * warm + rim * vec3(0.55, 0.8, 1.0) * (0.35 + 0.65 * base);
  c *= 1.45; c = c * (1.0 + c / 7.5) / (1.0 + c);
  float grey = dot(c, vec3(0.21, 0.72, 0.07));
  c = srgb(grey + (c - grey) * 1.16);
  c = mix(c, uTrace, clamp(glow + vFresh * 0.5, 0.0, 1.0));
#ifdef GLASS
  float a = clamp(vOpenB.w * uAlpha, 0.0, 1.0);
  a = GLASS_A;
  color = vec4(c * a, a);
#else
  color = vec4(c, 1.0);
#endif
}`;

const LINE_FRAG = /* glsl */ `
precision highp float; precision highp int;
in vec3 vW; flat in vec4 vTint, vOpenA, vOpenB; flat in float vFresh;
uniform vec4 uScan; uniform vec3 uLine, uTrace; uniform float uEdge, uInside, uGlow, uFaint;
out vec4 color;
void main() {
  float d = uScan.w - dot(uScan.xyz, vW), glow = uGlow * exp(-abs(d) * 1.6);
  vec3 c = uLine; float a = 0.9;
  if (d >= 0.0) { c = vec3(0.01, 0.05, 0.09); a = uEdge; }
  if (uInside > 0.5) { if (vOpenB.z < 0.5) { c = uLine; a = uFaint; } else { c = vec3(0.01, 0.05, 0.09); a = 0.35; } }
  float t = clamp(glow + vFresh, 0.0, 1.0);
  c = mix(c, uTrace, t); a = mix(a, 1.0, t);
  color = vec4(c * a, a);
}`;
const NO_FRAG = `precision highp float; void main() {}`;

const SHINE: Record<string, [number, number, number]> = {
  Plastic: [0.1, 18, 0], SmoothPlastic: [0.22, 40, 0], Metal: [0.35, 30, 0], DiamondPlate: [0.35, 30, 0], Foil: [0.6, 60, 0], Neon: [0, 1, 1], Glass: [0.7, 80, 0], Ice: [0.5, 60, 0],
  Rubber: [0.05, 8, 0], Wood: [0.05, 10, 0], WoodPlanks: [0.05, 10, 0], Slate: [0.04, 8, 0], Fabric: [0, 1, 0], Leather: [0.08, 14, 0],
};
const PLAIN = new Set(["Chassis"]);
const attribute = (data: Float32Array, size: number) => new THREE.InstancedBufferAttribute(data, size);
const bytes = (data: Uint8Array, size: number) => new THREE.InstancedBufferAttribute(data, size, true);

/** where the camera stands for an Eye; `head` = the way the pilot looks */
export function eyePoint(e: Eye, head: number): THREE.Vector3 {
  const az = head + (e.side * Math.PI) / 180, el = (e.height * Math.PI) / 180;
  return new THREE.Vector3(e.target[0] + Math.sin(az) * Math.cos(el) * e.dist, e.target[1] + Math.sin(el) * e.dist, e.target[2] + Math.cos(az) * Math.cos(el) * e.dist);
}

export class Stage {
  readonly gl: THREE.WebGLRenderer;
  readonly camera = new THREE.PerspectiveCamera(24, 4 / 3, 1, 4000);
  build?: Build;
  parts?: Parts;
  flying?: Parts;
  /** turn of the pilot's look around the vertical */
  head = 0;
  /** middle and half size of the main body, parked and spawned, and how far it reaches from the middle when it turns */
  body = { mid: [0, 0, 0] as [number, number, number], half: [1, 1, 1], reach: 1 };
  private readonly scene = new THREE.Scene();
  private readonly sunCamera = new THREE.OrthographicCamera(-1, 1, 1, -1, 0, 1);
  private readonly shadow: THREE.WebGLRenderTarget;
  private readonly shape: (id: number) => Shape;
  private readonly edge = new Map<number, Float32Array>();
  private readonly fills: THREE.Mesh[] = [];
  private readonly lines: THREE.LineSegments[] = [];
  private readonly glass: THREE.Mesh[] = [];
  private readonly fill: THREE.RawShaderMaterial;
  private readonly clear: THREE.RawShaderMaterial;
  private readonly line: THREE.RawShaderMaterial;
  private readonly dark: THREE.RawShaderMaterial;
  readonly u: Record<string, THREE.IUniform>;
  look: Look = "real";
  drawLines = true;

  constructor(readonly canvas: HTMLCanvasElement, readonly cat: Catalog, opts: { shadow?: number; keep?: boolean } = {}) {
    this.gl = new THREE.WebGLRenderer({ canvas, antialias: true, alpha: true, premultipliedAlpha: true, powerPreference: "high-performance", preserveDrawingBuffer: opts.keep ?? false });
    this.gl.setClearColor(0x000000, 0);
    this.gl.autoClear = false;
    this.shape = shapeMaker(cat);
    const size = Math.min(opts.shadow ?? 2048, this.gl.capabilities.maxTextureSize), depth = new THREE.DepthTexture(size, size, THREE.UnsignedIntType);
    depth.compareFunction = THREE.LessEqualCompare;
    depth.minFilter = depth.magFilter = THREE.LinearFilter;
    this.shadow = new THREE.WebGLRenderTarget(size, size, { depthTexture: depth, depthBuffer: true });
    const shine = Array.from({ length: 16 }, (_, i) => new THREE.Vector3(...(SHINE[cat.mats[i]] ?? SHINE.Plastic)));
    this.u = {
      uMorph: { value: 0 }, uGrow: { value: 1 }, uTail: { value: 0.06 }, uDrop: { value: 16 }, uBurst: { value: 0 }, uMiddle: { value: new THREE.Vector3() },
      uSun: { value: new THREE.Vector3(0, 1, 0) }, uSunMatrix: { value: new THREE.Matrix4() }, uShadow: { value: depth }, uShadowSize: { value: size }, uShadowTexel: { value: 0.1 },
      uScan: { value: new THREE.Vector4(1, 0, 0, 1e6) }, uGlow: { value: 0 }, uInside: { value: 0 }, uShine: { value: shine }, uAlpha: { value: 1 }, uEdge: { value: 0.2 }, uFaint: { value: 0.16 },
      uPaper: { value: new THREE.Color().setRGB(0.055, 0.255, 0.4) }, uLine: { value: new THREE.Color().setRGB(0.66, 0.86, 0.97) }, uTrace: { value: new THREE.Color().setRGB(1, 0.835, 0.29) },
    };
    const make = (fragmentShader: string, defines: Record<string, unknown>, more: Partial<THREE.ShaderMaterialParameters>) => new THREE.RawShaderMaterial({ glslVersion: THREE.GLSL3, vertexShader: VERT, fragmentShader, uniforms: this.u, defines, side: THREE.DoubleSide, ...more } as THREE.ShaderMaterialParameters);
    this.fill = make(FRAG, { FILL: 1 }, { polygonOffset: true, polygonOffsetFactor: 1, polygonOffsetUnits: 1 });
    this.clear = make(FRAG, { FILL: 1, GLASS: 1, GLASS_A: "0.42 + 0.4 * pow(1.0 - nv, 3.0)" }, { transparent: true, depthWrite: false, blending: THREE.CustomBlending, blendSrc: THREE.OneFactor, blendDst: THREE.OneMinusSrcAlphaFactor });
    this.line = make(LINE_FRAG, {}, { transparent: true, depthWrite: false, blending: THREE.CustomBlending, blendSrc: THREE.OneFactor, blendDst: THREE.OneMinusSrcAlphaFactor });
    this.dark = make(NO_FRAG, { FILL: 1 }, { colorWrite: false });
  }

  /** Loads a build. Whatever was shown before goes away. */
  show(build: Build) {
    this.empty();
    this.build = build;
    const p = (this.parts = assemble(this.cat, build)), f = (this.flying = hasPose(this.cat, build) ? assemble(this.cat, build, true) : undefined);
    this.head = heading(build);
    this.measure();
    // the order the script places them in: floor by floor, along the rows
    const blocks = build.blocks, order = blocks.map((_, i) => i).sort((a, b) => blocks[a].y - blocks[b].y || blocks[a].z - blocks[b].z || blocks[a].x - blocks[b].x), rank = new Float32Array(blocks.length);
    order.forEach((b, i) => { rank[b] = i / Math.max(1, blocks.length); });
    this.order = order;
    const openP = openness(p), openF = f ? openness(f) : openP;
    this.openings = [openP, openF];
    const groups = new Map<number, number[]>();
    for (let i = 0; i < p.n; i++) { const k = p.shape[i] * 2 + (p.alpha[i] < 250 ? 1 : 0); (groups.get(k) ?? groups.set(k, []).get(k)!).push(i); }
    for (const [k, list] of groups) {
      const shape = this.shape(k >> 1), n = list.length, attrs: [string, THREE.InstancedBufferAttribute][] = [];
      const rows = (q: Parts, r: number) => { const a = new Float32Array(n * 4); list.forEach((i, j) => a.set(q.m.subarray(i * 12 + r * 4, i * 12 + r * 4 + 4), j * 4)); return attribute(a, 4); };
      for (let r = 0; r < 3; r++) { const a = rows(p, r); attrs.push([`a${r}`, a], [`b${r}`, f ? rows(f, r) : a]); }
      const tint = new Uint8Array(n * 4), oa = new Uint8Array(n * 4), ob = new Uint8Array(n * 4), ord = new Float32Array(n * 2);
      list.forEach((i, j) => {
        const c = p.color[i], b = p.block[i];
        tint.set([c >> 16, (c >> 8) & 255, c & 255, p.mat[i]], j * 4);
        oa.set(openP.subarray(i * 6, i * 6 + 4), j * 4);
        ob.set([openP[i * 6 + 4], openP[i * 6 + 5], PLAIN.has(this.cat.blocks[blocks[b].n]?.[1] ?? "") ? 0 : 255, f && !f.alpha[i] ? 0 : 255], j * 4);
        ord.set([rank[b], ((b * 7919) % 101) / 101], j * 2);
      });
      attrs.push(["tint", bytes(tint, 4)], ["openA", bytes(oa, 4)], ["openB", bytes(ob, 4)], ["ord", attribute(ord, 2)]);
      const geo = new THREE.InstancedBufferGeometry();
      geo.instanceCount = n;
      geo.setAttribute("position", new THREE.BufferAttribute(shape.pos, 3));
      geo.setAttribute("normal", new THREE.BufferAttribute(shape.nor, 3));
      for (const [name, a] of attrs) geo.setAttribute(name, a);
      const clear = (k & 1) === 1, mesh = new THREE.Mesh(geo, clear ? this.clear : this.fill);
      mesh.frustumCulled = false;
      mesh.userData.list = list;
      mesh.userData.tint0 = tint.slice();
      (clear ? this.glass : this.fills).push(mesh);
      let e = this.edge.get(k >> 1);
      if (!e) this.edge.set(k >> 1, (e = edgesOf(shape)));
      if (!e.length) continue;
      const lg = new THREE.InstancedBufferGeometry();
      lg.instanceCount = n;
      lg.setAttribute("position", new THREE.BufferAttribute(e, 3));
      for (const [name, a] of attrs) lg.setAttribute(name, a);
      const l = new THREE.LineSegments(lg, this.line);
      l.frustumCulled = false;
      this.lines.push(l);
    }
    this.scene.add(...this.fills, ...this.glass, ...this.lines);
    this.u.uMorph.value = 0; this.u.uGrow.value = 1; this.u.uBurst.value = 0;
  }
  order: number[] = [];
  private openings: Uint8Array[] = [];
  private openNow = 0;

  /** Shades corners for the parked (0) or the spawned (1) shape. */
  private shade(which: number) {
    if (this.openNow === which || this.openings[0] === this.openings[1]) return;
    this.openNow = which;
    const o = this.openings[which];
    for (const m of [...this.fills, ...this.glass]) {
      const list = m.userData.list as number[], a = m.geometry.getAttribute("openA") as THREE.BufferAttribute, b = m.geometry.getAttribute("openB") as THREE.BufferAttribute;
      list.forEach((i, j) => { (a.array as Uint8Array).set(o.subarray(i * 6, i * 6 + 4), j * 4); (b.array as Uint8Array)[j * 4] = o[i * 6 + 4]; (b.array as Uint8Array)[j * 4 + 1] = o[i * 6 + 5]; });
      a.needsUpdate = b.needsUpdate = true;
    }
  }

  /** Where a world point lands on the canvas, 0..1 from the top left. Nothing for a point behind the camera. */
  project(x: number, y: number, z: number): [number, number] | undefined {
    const v = new THREE.Vector3(x, y, z).project(this.camera);
    return v.z > 1 ? undefined : [(v.x + 1) / 2, (1 - v.y) / 2];
  }
  /** Paints the parts of the blocks in `cur` (current block indices) in `on`, and puts every other block back to its own colour. */
  highlight(cur: Set<number>, on: [number, number, number]) {
    const p = this.parts;
    if (!p) return;
    const [r, g, b] = on.map((v) => Math.round(v * 255));
    for (const m of [...this.fills, ...this.glass]) {
      const list = m.userData.list as number[], t0 = m.userData.tint0 as Uint8Array, a = m.geometry.getAttribute("tint") as THREE.BufferAttribute, arr = a.array as Uint8Array;
      let touched = false;
      list.forEach((i, j) => {
        const sel = cur.has(p.block[i]), o = j * 4;
        const nr = sel ? r : t0[o], ng = sel ? g : t0[o + 1], nb = sel ? b : t0[o + 2];
        if (arr[o] !== nr || arr[o + 1] !== ng || arr[o + 2] !== nb) { arr[o] = nr; arr[o + 1] = ng; arr[o + 2] = nb; touched = true; }
      });
      if (touched) a.needsUpdate = true;
    }
  }

  private measure() {
    const lo = [Infinity, Infinity, Infinity], hi = [-Infinity, -Infinity, -Infinity];
    for (const p of [this.parts, this.flying]) {
      if (!p) continue;
      const use = mainBody(p);
      for (let i = 0; i < p.n; i++) if (use[i]) for (let r = 0; r < 3; r++) {
        const o = i * 12 + r * 4, c = p.m[o + 3], h = (Math.abs(p.m[o]) + Math.abs(p.m[o + 1]) + Math.abs(p.m[o + 2])) / 2;
        lo[r] = Math.min(lo[r], c - h); hi[r] = Math.max(hi[r], c + h);
      }
    }
    this.body = { mid: [0, 0, 0], half: [2, 2, 2], reach: 3 };
    if (Number.isFinite(lo[0])) {
      const mid: [number, number, number] = [(lo[0] + hi[0]) / 2, (lo[1] + hi[1]) / 2, (lo[2] + hi[2]) / 2];
      let reach = 1;
      for (const p of [this.parts, this.flying]) {
        if (!p) continue;
        const use = mainBody(p), m = p.m;
        for (let i = 0; i < p.n; i++) if (use[i]) { const o = i * 12, e = Math.hypot(m[o], m[o + 1], m[o + 2], m[o + 8], m[o + 9], m[o + 10]) / 2; reach = Math.max(reach, Math.hypot(m[o + 3] - mid[0], m[o + 11] - mid[2]) + e); }
      }
      this.body = { mid, half: [(hi[0] - lo[0]) / 2, (hi[1] - lo[1]) / 2, (hi[2] - lo[2]) / 2], reach };
    }
    (this.u.uMiddle.value as THREE.Vector3).set(...this.body.mid);
  }

  /** An eye that keeps all of it in the picture while it turns. */
  turntable(side: number, height: number, aspect: number, margin = 1.07): Eye {
    const { mid, half, reach: r } = this.body, tan = Math.tan((this.camera.fov * Math.PI) / 360) / margin, el = (Math.abs(height) * Math.PI) / 180, c = Math.cos(el), s = Math.sin(el);
    return { side, height, dist: Math.max((half[1] * c + r * s) / tan + Math.max(0, r * c - half[1] * s), Math.hypot(r / (tan * aspect), r) + half[1] * s), target: mid };
  }

  size(width: number, height: number, ratio: number) {
    this.gl.setPixelRatio(ratio);
    this.gl.setSize(width, height, false);
    this.camera.aspect = width / Math.max(1, height);
  }

  /** Draws one frame. `from`: another place for the camera than the eye's own. */
  render(eye: Eye, from?: THREE.Vector3) {
    if (!this.parts) { this.gl.setRenderTarget(null); this.gl.clear(); return; }
    const c = this.camera, u = this.u, { mid, half } = this.body, at = from ?? eyePoint(eye, this.head);
    c.position.copy(at);
    c.up.set(0, 1, 0);
    if (Math.abs(eye.height) > 85 && !from) c.up.set(-Math.sin(this.head + (eye.side * Math.PI) / 180), 0, -Math.cos(this.head + (eye.side * Math.PI) / 180));
    c.lookAt(...eye.target);
    const reach = Math.hypot(...half) * (2.4 + 3 * u.uBurst.value) + 60;
    c.near = Math.max(0.5, at.distanceTo(c.position.clone().set(...mid)) - reach); c.far = c.near + reach * 2 + 1;
    c.updateProjectionMatrix();
    c.updateMatrixWorld();
    this.shade(u.uMorph.value > 0.5 ? 1 : 0);
    // the sun stands to the upper left of the viewer
    const e = c.matrixWorld.elements, L = u.uSun.value as THREE.Vector3;
    L.set(-e[0] * 0.62 + e[4] * 0.2 + e[8] * 0.42, 0.86, -e[2] * 0.62 + e[6] * 0.2 + e[10] * 0.42).normalize();
    const s = this.sunCamera, R = Math.hypot(...half) * (1 + 1.2 * u.uBurst.value) + 2;
    s.left = s.bottom = -R; s.right = s.top = R; s.near = 0; s.far = R * 4;
    s.position.set(...mid).addScaledVector(L, R * 2);
    s.lookAt(...mid);
    s.updateProjectionMatrix();
    s.updateMatrixWorld();
    (u.uSunMatrix.value as THREE.Matrix4).multiplyMatrices(s.projectionMatrix, s.matrixWorldInverse);
    u.uShadowTexel.value = (2 * R) / this.shadow.width;
    u.uInside.value = this.look === "inside" ? 1 : 0;
    // thin lines between blocks fade out when blocks get small on the screen
    const px = (2.5 / (eye.dist * Math.tan((c.fov * Math.PI) / 360) * 2)) * this.gl.domElement.height;
    u.uEdge.value = 0.3 * THREE.MathUtils.smoothstep(px, 7, 30);
    u.uFaint.value = 0.1 + 0.16 * THREE.MathUtils.smoothstep(px, 4, 24);

    for (const m of this.glass) m.visible = false;
    for (const l of this.lines) l.visible = false;
    this.scene.overrideMaterial = this.dark;
    this.gl.setRenderTarget(this.shadow);
    this.gl.clear();
    this.gl.render(this.scene, s);
    this.scene.overrideMaterial = null;
    for (const m of this.glass) m.visible = this.look !== "inside";
    for (const l of this.lines) l.visible = this.drawLines;
    this.gl.setRenderTarget(null);
    this.gl.clear();
    this.gl.render(this.scene, c);
  }

  /** The block under a point of the canvas (-1..1 both ways), or -1. */
  pick(x: number, y: number): number {
    const p = this.u.uMorph.value > 0.5 && this.flying ? this.flying : this.parts;
    if (!p) return -1;
    const ray = new THREE.Raycaster();
    ray.setFromCamera(new THREE.Vector2(x, y), this.camera);
    const o = ray.ray.origin, d = ray.ray.direction, M = new THREE.Matrix4(), a = new THREE.Vector3(), b = new THREE.Vector3();
    let best = Infinity, hit = -1;
    for (let i = 0; i < p.n; i++) {
      if (!p.alpha[i] || (this.look === "inside" && PLAIN.has(this.cat.blocks[this.build!.blocks[p.block[i]].n]?.[1] ?? ""))) continue;
      const m = p.m, k = i * 12, dx = m[k + 3] - o.x, dy = m[k + 7] - o.y, dz = m[k + 11] - o.z, t = dx * d.x + dy * d.y + dz * d.z;
      let r2 = 0;
      for (let c = 0; c < 12; c++) if (c % 4 < 3) r2 += m[k + c] ** 2;
      if (t < 0 || dx * dx + dy * dy + dz * dz - t * t > r2 / 4 + 0.01) continue;
      M.set(m[k], m[k + 1], m[k + 2], m[k + 3], m[k + 4], m[k + 5], m[k + 6], m[k + 7], m[k + 8], m[k + 9], m[k + 10], m[k + 11], 0, 0, 0, 1).invert();
      a.copy(o).applyMatrix4(M); b.copy(o).add(d).applyMatrix4(M).sub(a);
      let t0 = 0, t1 = Infinity;
      for (const [q, v] of [[a.x, b.x], [a.y, b.y], [a.z, b.z]]) { const l = (-0.5 - q) / v, h = (0.5 - q) / v; t0 = Math.max(t0, Math.min(l, h)); t1 = Math.min(t1, Math.max(l, h)); }
      if (t0 <= t1 && t0 < best) { best = t0; hit = p.block[i]; }
    }
    return hit;
  }

  empty() {
    for (const m of [...this.fills, ...this.glass, ...this.lines]) { this.scene.remove(m); m.geometry.dispose(); }
    this.fills.length = this.glass.length = this.lines.length = 0;
    this.build = this.parts = this.flying = undefined;
    this.openNow = 0;
  }
  dispose() {
    this.empty();
    for (const m of [this.fill, this.clear, this.line, this.dark]) m.dispose();
    this.shadow.depthTexture?.dispose();
    this.shadow.dispose();
    this.gl.dispose();
  }
}
