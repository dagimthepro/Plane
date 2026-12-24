"use client";
import { useCallback, useEffect, useRef, useState } from "react";
import type { Block, Build, Value } from "../lib/codec.ts";
import { number } from "../lib/links.ts";
import { SKIES, skyVars, type SkyName } from "../lib/sky.ts";
import { calm, hasWebGL, loadBuild, loadCatalog } from "./data";
import type { Eye, Look, Stage } from "./stage";

const LOOKS: [Look, string, string][] = [["real", "Real", "As it looks in the game"], ["print", "Blueprint", "Only the lines, with its size"], ["inside", "Inside", "Motors, engines and other working parts; the rest as thin lines"]];
const clamp = (v: number, a: number, b: number) => Math.max(a, Math.min(b, v));
const ease = (t: number) => (t <= 0 ? 0 : t >= 1 ? 1 : t * t * (3 - 2 * t));

/** Runs one canvas: turning by hand, the looks, parked and spawned, and building it up block by block. */
class Show {
  eye: Eye; private want: Eye; private frame = 0; private dirty = true; private last = 0;
  idle = true; playing = false; grow = 1; private spin = 0;
  private scan?: { from: number; to: number; start: number }; private morph?: { from: number; to: number; start: number };
  private touches = new Map<number, { x: number; y: number }>(); private moved = 0; private off: (() => void)[] = [];
  onGrow: (g: number) => void = () => {}; onPick: (b: Block | null, x: number, y: number) => void = () => {}; onIdle: () => void = () => {};
  constructor(readonly stage: Stage, readonly svg: SVGSVGElement, readonly side: number, readonly height: number) {
    const c = stage.canvas, on = <K extends keyof HTMLElementEventMap>(n: K, f: (e: HTMLElementEventMap[K]) => void, o?: AddEventListenerOptions) => { c.addEventListener(n, f, o); this.off.push(() => c.removeEventListener(n, f, o)); };
    this.eye = this.want = this.home();
    const watch = new ResizeObserver(() => { this.dirty = true; if (this.idle) this.want = { ...this.home(), side: this.want.side }; });
    watch.observe(c);
    this.off.push(() => watch.disconnect());
    on("pointerdown", (e) => { c.setPointerCapture(e.pointerId); this.touches.set(e.pointerId, { x: e.clientX, y: e.clientY }); if (this.touches.size === 1) this.moved = 0; });
    on("pointermove", (e) => {
      const t = this.touches.get(e.pointerId);
      if (!t) return;
      const dx = e.clientX - t.x, dy = e.clientY - t.y, two = this.touches.size === 2, others = [...this.touches].find(([k]) => k !== e.pointerId)?.[1];
      this.moved += Math.abs(dx) + Math.abs(dy);
      if (two && others) {
        const was = Math.hypot(t.x - others.x, t.y - others.y), now = Math.hypot(e.clientX - others.x, e.clientY - others.y);
        this.zoom(was / Math.max(1, now)); this.pan(dx / 2, dy / 2);
      } else if (e.buttons & 6 || e.shiftKey) this.pan(dx, dy);
      else this.turn(-dx * 0.35, dy * 0.3);
      this.touches.set(e.pointerId, { x: e.clientX, y: e.clientY });
    });
    const up = (e: PointerEvent) => { if (this.touches.delete(e.pointerId) && this.moved < 5 && e.type === "pointerup") this.pick(e); };
    on("pointerup", up); on("pointercancel", up);
    on("contextmenu", (e) => e.preventDefault());
    on("wheel", (e) => { e.preventDefault(); this.zoom(Math.exp(clamp(e.deltaY, -240, 240) * 0.0014)); }, { passive: false });
    on("keydown", (e) => {
      const k: Record<string, () => void> = { ArrowLeft: () => this.turn(12, 0), ArrowRight: () => this.turn(-12, 0), ArrowUp: () => this.turn(0, 8), ArrowDown: () => this.turn(0, -8), "+": () => this.zoom(0.85), "=": () => this.zoom(0.85), "-": () => this.zoom(1.18) };
      if (k[e.key]) { e.preventDefault(); k[e.key](); }
    });
    this.frame = requestAnimationFrame(this.step);
  }
  private aspect() { const c = this.stage.canvas; return c.clientWidth / Math.max(1, c.clientHeight); }
  home(): Eye { return this.stage.turntable(this.side, this.height, this.aspect()); }
  private touched() { if (this.idle) { this.idle = false; this.want = { ...this.eye }; this.onIdle(); } }
  turn(side: number, height: number) { this.touched(); this.want = { ...this.want, side: this.want.side + side, height: clamp(this.want.height + height, -80, 88) }; }
  zoom(f: number) { this.touched(); const h = this.home().dist; this.want = { ...this.want, dist: clamp(this.want.dist * f, h * 0.06, h * 3) }; }
  pan(dx: number, dy: number) {
    this.touched();
    const e = this.stage.camera.matrixWorld.elements, k = (this.want.dist * Math.tan((this.stage.camera.fov * Math.PI) / 360) * 2) / Math.max(1, this.stage.canvas.clientHeight), t = this.want.target;
    this.want = { ...this.want, target: [0, 1, 2].map((i) => t[i] - e[i] * dx * k + e[4 + i] * dy * k) as [number, number, number] };
  }
  reset() { this.idle = true; const h = this.home(); this.want = { ...h, side: h.side + Math.round((this.want.side - h.side) / 360) * 360 }; this.dirty = true; this.stage.build && this.onPick(null, 0, 0); }
  private pick(e: PointerEvent) {
    const r = this.stage.canvas.getBoundingClientRect(), x = e.clientX - r.left, y = e.clientY - r.top, i = this.stage.pick((x / r.width) * 2 - 1, 1 - (y / r.height) * 2);
    this.onPick(i < 0 ? null : this.stage.build!.blocks[i], x, y);
  }
  look(l: Look) {
    const s = this.stage, u = s.u, { mid, half } = s.body, f = [Math.sin(s.head), 0, Math.cos(s.head)], reach = Math.hypot(...half) + 4, c = f[0] * mid[0] + f[2] * mid[2];
    (u.uScan.value as { set(...v: number[]): void }).set(f[0], 0, f[2], u.uScan.value.w);
    const was = s.look === "print", now = l === "print";
    s.look = l;
    if (was !== now) this.scan = { from: now ? c + reach : c - reach, to: now ? c - reach : c + reach, start: calm() ? -1e9 : performance.now() };
    this.dirty = true;
  }
  spawned(on: boolean) { this.morph = { from: this.stage.u.uMorph.value, to: on ? 1 : 0, start: calm() ? -1e9 : performance.now() }; }
  setGrow(g: number) { this.grow = clamp(g, 0, 1); this.dirty = true; this.onGrow(this.grow); }
  play(on: boolean) { if (on && this.grow >= 1) this.setGrow(0); this.playing = on; this.last = performance.now(); }
  private step = (now: number) => {
    this.frame = requestAnimationFrame(this.step);
    const s = this.stage, dt = Math.min(0.1, (now - this.last) / 1000);
    this.last = now;
    if (this.playing) { this.setGrow(this.grow + dt / clamp(2.5 + s.build!.blocks.length / 900, 4, 11)); if (this.grow >= 1) { this.playing = false; this.onGrow(1); } }
    if (this.idle && !calm()) { this.spin = Math.min(1, this.spin + dt); this.want = { ...this.want, side: this.want.side + dt * 9 * this.spin }; } else this.spin = 0;
    if (this.scan) { const t = (now - this.scan.start) / 1100, k = ease(t); s.u.uScan.value.w = this.scan.from + (this.scan.to - this.scan.from) * k; s.u.uGlow.value = t < 1 ? 1 : 0; if (t >= 1) { s.u.uScan.value.w = this.scan.to > this.scan.from ? 1e6 : -1e6; this.scan = undefined; } this.dirty = true; }
    if (this.morph) { const t = (now - this.morph.start) / 800; s.u.uMorph.value = this.morph.from + (this.morph.to - this.morph.from) * ease(t); if (t >= 1) this.morph = undefined; this.dirty = true; }
    const k = 1 - Math.exp(-dt * 11), a = this.eye, b = this.want, next: Eye = { side: a.side + (b.side - a.side) * k, height: a.height + (b.height - a.height) * k, dist: a.dist + (b.dist - a.dist) * k, target: a.target.map((v, i) => v + (b.target[i] - v) * k) as [number, number, number] };
    if (Math.abs(next.side - a.side) + Math.abs(next.height - a.height) > 0.002 || Math.abs(next.dist - a.dist) > 0.002 || next.target.some((v, i) => Math.abs(v - a.target[i]) > 0.002)) this.dirty = true;
    if (!this.dirty) return;
    this.dirty = false;
    this.eye = next;
    const c = s.canvas, w = c.clientWidth, h = c.clientHeight, ratio = Math.min(2, devicePixelRatio || 1);
    if (!w || !h) return;
    if (c.width !== Math.floor(w * ratio) || c.height !== Math.floor(h * ratio)) s.size(w, h, ratio);
    s.u.uGrow.value = this.grow;
    s.render(this.eye);
    this.measure(w, h);
  };
  /** The size of the build as dimension lines, on the blueprint. */
  private measure(w: number, h: number) {
    const s = this.stage, on = s.look === "print" && !this.scan && this.grow >= 1;
    this.svg.style.opacity = on ? "1" : "0";
    if (!on) return;
    const { mid, half } = s.body, cam = s.camera, at = cam.position, V = at.clone();
    const flat = (p: number[]) => { V.set(p[0], p[1], p[2]).project(cam); return [((V.x + 1) / 2) * w, ((1 - V.y) / 2) * h]; };
    const sx = at.x > mid[0] ? 1 : -1, sz = at.z > mid[2] ? 1 : -1, y = mid[1] - half[1], o = 3.2, X = mid[0] + sx * (half[0] + o), Z = mid[2] + sz * (half[2] + o);
    const e = cam.matrixWorld.elements, left = (p: number[]) => p[0] * e[0] + p[2] * e[2], c1 = [mid[0] + sx * (half[0] + o), 0, mid[2] - sz * half[2]], c2 = [mid[0] - sx * half[0], 0, mid[2] + sz * (half[2] + o)], c = left(c1) > left(c2) ? c1 : c2;
    const lines = [[[mid[0] - half[0], y, Z], [mid[0] + half[0], y, Z], half[0]], [[X, y, mid[2] - half[2]], [X, y, mid[2] + half[2]], half[2]], [[c[0], y, c[2]], [c[0], y + 2 * half[1], c[2]], half[1]]] as [number[], number[], number][];
    lines.forEach(([p, q, size], i) => {
      const g = this.svg.children[i] as SVGGElement, a = flat(p), b = flat(q), dx = b[0] - a[0], dy = b[1] - a[1], l = Math.hypot(dx, dy) || 1, nx = (-dy / l) * 6, ny = (dx / l) * 6, m = [(a[0] + b[0]) / 2, (a[1] + b[1]) / 2];
      g.children[0].setAttribute("d", `M${a[0]} ${a[1]}L${b[0]} ${b[1]}M${a[0] - nx} ${a[1] - ny}L${a[0] + nx} ${a[1] + ny}M${b[0] - nx} ${b[1] - ny}L${b[0] + nx} ${b[1] + ny}`);
      const t = g.children[1];
      t.setAttribute("x", String(m[0])); t.setAttribute("y", String(m[1]));
      t.textContent = l < 46 ? "" : `${Math.round((size * 2) / 2.5)}`;
    });
  }
  touch() { this.dirty = true; }
  dispose() { cancelAnimationFrame(this.frame); this.off.forEach((f) => f()); this.stage.dispose(); }
}

const value = (v: Value) => (v === true ? "on" : v === false ? "off" : typeof v === "number" ? String(v) : `“${v}”`);
const KEYS: Record<string, string> = { ".MaxAngle": "Max angle", MaxTorque: "Torque", MaxForce: "Force", TextSize: "Text size", TextScaled: "Fit the text" };

export function Viewer({ id, rev, build: given, flat = false, poster, sky = "rose", count }: { id?: string; rev?: string; build?: Build; flat?: boolean; poster?: string; sky?: SkyName; count?: number }) {
  const holder = useRef<HTMLDivElement>(null), svg = useRef<SVGSVGElement>(null), show = useRef<Show>(undefined);
  const [state, setState] = useState<"loading" | "ready" | string>("loading"), [look, setLook] = useState<Look>("real"), [spawned, setSpawned] = useState(false), [grow, setGrow] = useState(1), [playing, setPlaying] = useState(false), [idle, setIdle] = useState(true);
  const [info, setInfo] = useState<{ b: Block; x: number; y: number; name: string } | null>(null), [build, setBuild] = useState<Build>(), [flies, setFlies] = useState(false);
  useEffect(() => {
    let gone = false;
    const c = document.createElement("canvas");
    c.tabIndex = 0;
    c.setAttribute("role", "img");
    c.setAttribute("aria-label", "The build in 3D. Arrow keys turn it, plus and minus zoom.");
    (async () => {
      try {
        if (!hasWebGL()) throw new Error("Your browser can't show 3D here. The code still works.");
        const [cat, b, { Stage }] = await Promise.all([loadCatalog(), given ?? loadBuild(id!, rev!), import("./stage")]);
        if (gone || !holder.current || !svg.current) return;
        holder.current.prepend(c);
        const stage = new Stage(c, cat, { shadow: 2048 });
        stage.show(b);
        const s = (show.current = new Show(stage, svg.current, 38, flat ? 40 : 24));
        s.onGrow = (g) => { setGrow(g); if (g >= 1) setPlaying(s.playing); };
        s.onIdle = () => setIdle(false);
        s.onPick = (k, x, y) => setInfo(k && { b: k, x, y, name: cat.blocks[k.n]?.[0] ?? k.n });
        if (stage.flying) { stage.u.uMorph.value = 1; setSpawned(true); setFlies(true); }
        setBuild(b);
        setState("ready");
      } catch (e) { if (!gone) setState(e instanceof Error ? e.message : "This build could not be shown."); }
    })();
    return () => { gone = true; show.current?.dispose(); show.current = undefined; c.remove(); };
  }, [id, rev, given, flat]);

  const pickLook = useCallback((l: Look) => { setLook(l); setInfo(null); show.current?.look(l); }, []);
  const n = build?.blocks.length ?? 0, placed = Math.round(grow * n);
  const text = number(count ?? n), ems = [...text].reduce((a, c) => a + (c === "," ? 0.289 : 0.55), 0);
  return (
    <div className={`viewer ${look} ${state === "ready" ? "ready" : ""}`}>
      <div className="stage" ref={holder} style={skyVars(SKIES[sky]) as React.CSSProperties}>
        {(count ?? n) > 0 && <span className="count" aria-hidden style={{ "--fit": `${90 / ems}cqw` } as React.CSSProperties}>{text}</span>}
        {poster && <img className="poster-still" src={poster} alt="" width={720} height={540} />}
        <svg ref={svg} className="dims" aria-hidden>{[0, 1, 2].map((i) => <g key={i}><path /><text /></g>)}</svg>
        {info && <div className="about" style={{ left: info.x, top: info.y }}><b>{info.name}</b>{info.b.set ? <dl>{Object.entries(info.b.set).map(([k, v]) => <div key={k}><dt>{KEYS[k] ?? k}</dt><dd>{value(v)}</dd></div>)}</dl> : null}<button type="button" onClick={() => setInfo(null)} aria-label="Close">×</button></div>}
        {state !== "ready" && <p className="wait">{state === "loading" ? "Loading the 3D view" : state}</p>}
      </div>
      <div className="tools" aria-hidden={state !== "ready"}>
        {flies && <div className="seg" role="group" aria-label="Parked or spawned">{[[false, "Parked"], [true, "Spawned"]].map(([v, l]) => <button type="button" key={String(l)} aria-pressed={spawned === v} onClick={() => { setSpawned(v as boolean); setInfo(null); show.current?.spawned(v as boolean); }}>{l}</button>)}</div>}
        <div className="seg" role="group" aria-label="How to show it">{LOOKS.map(([k, l, t]) => <button type="button" key={k} title={t} aria-pressed={look === k} onClick={() => pickLook(k)}>{l}</button>)}</div>
        <div className="replay">
          <button type="button" onClick={() => { const p = !playing; setPlaying(p); setInfo(null); show.current?.play(p); }}>{playing ? "Pause" : grow >= 1 ? "Watch it being built" : "Go on"}</button>
          <input type="range" min={0} max={1000} value={Math.round(grow * 1000)} aria-label="Blocks placed" onChange={(e) => { setPlaying(false); show.current?.play(false); show.current?.setGrow(+e.target.value / 1000); }} style={{ "--at": `${grow * 100}%` } as React.CSSProperties} />
          <output>{n ? `${number(placed)} of ${number(n)}` : ""}</output>
        </div>
        <button type="button" className="again" disabled={idle} onClick={() => { setIdle(true); show.current?.reset(); }}>Reset view</button>
      </div>
    </div>
  );
}
