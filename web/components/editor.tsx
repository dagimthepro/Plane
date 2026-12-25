"use client";
// Change a build before you build it: take blocks out (click, or drag a box), set the keys and the settings, then copy the new code. Nothing is saved
// anywhere; the code is yours. In Skyprint it is imported as a build of its own, so it does not go back on the website by itself.
import { useCallback, useEffect, useMemo, useRef, useState } from "react";
import type { Build, Value } from "../lib/codec.ts";
import { encode } from "../lib/codec.ts";
import { mine } from "../lib/mine.ts";
import { configOf, fit, keyName, type Config } from "../lib/configs.ts";
import { copy, hasWebGL, loadBuild, loadCatalog } from "./data";
import type { Catalog } from "../lib/catalog.ts";
import type { Eye, Stage } from "./stage";

const PICK: [number, number, number] = [1, 0.835, 0.29];
const clamp = (v: number, a: number, b: number) => Math.max(a, Math.min(b, v));

/** One canvas: orbit, pick a block, drag a box over several, and keep the look in step with what is removed and selected. */
class Edit {
  eye: Eye; private want: Eye; private frame = 0; private dirty = true; private last = 0;
  private touches = new Map<number, { x: number; y: number }>(); private moved = 0; private off: (() => void)[] = [];
  private box?: { x0: number; y0: number; x: number; y: number };
  mode: "rotate" | "select" = "rotate";
  onPick: (block: number | null, add: boolean) => void = () => {};
  onBox: (blocks: number[], add: boolean) => void = () => {};
  onBoxDraw: (r: { left: number; top: number; width: number; height: number } | null) => void = () => {};
  constructor(readonly stage: Stage, readonly side: number, readonly height: number) {
    const c = stage.canvas, on = <K extends keyof HTMLElementEventMap>(n: K, f: (e: HTMLElementEventMap[K]) => void, o?: AddEventListenerOptions) => { c.addEventListener(n, f, o); this.off.push(() => c.removeEventListener(n, f, o)); };
    this.eye = this.want = this.home();
    const watch = new ResizeObserver(() => { this.dirty = true; });
    watch.observe(c); this.off.push(() => watch.disconnect());
    on("pointerdown", (e) => { c.setPointerCapture(e.pointerId); this.touches.set(e.pointerId, { x: e.clientX, y: e.clientY }); if (this.touches.size === 1) { this.moved = 0; if (this.selecting(e)) { const r = c.getBoundingClientRect(); this.box = { x0: e.clientX - r.left, y0: e.clientY - r.top, x: e.clientX - r.left, y: e.clientY - r.top }; } } });
    on("pointermove", (e) => {
      const t = this.touches.get(e.pointerId);
      if (!t) return;
      const dx = e.clientX - t.x, dy = e.clientY - t.y, two = this.touches.size === 2, others = [...this.touches].find(([k]) => k !== e.pointerId)?.[1];
      this.moved += Math.abs(dx) + Math.abs(dy);
      if (this.box) { const r = c.getBoundingClientRect(); this.box.x = clamp(e.clientX - r.left, 0, r.width); this.box.y = clamp(e.clientY - r.top, 0, r.height); this.drawBox(); }
      else if (two && others) { const was = Math.hypot(t.x - others.x, t.y - others.y), now = Math.hypot(e.clientX - others.x, e.clientY - others.y); this.zoom(was / Math.max(1, now)); this.pan(dx / 2, dy / 2); }
      else if (e.buttons & 6 || e.shiftKey) this.pan(dx, dy);
      else this.turn(-dx * 0.35, dy * 0.3);
      this.touches.set(e.pointerId, { x: e.clientX, y: e.clientY });
    });
    const up = (e: PointerEvent) => {
      if (!this.touches.delete(e.pointerId)) return;
      if (this.box) { const b = this.box; this.box = undefined; this.onBoxDraw(null); if (Math.abs(b.x - b.x0) + Math.abs(b.y - b.y0) > 6) this.pickBox(b, e.shiftKey || e.ctrlKey || e.metaKey); else this.clickAt(e); }
      else if (this.moved < 5 && e.type === "pointerup" && this.mode === "select") this.clickAt(e);
    };
    on("pointerup", up); on("pointercancel", up);
    on("contextmenu", (e) => e.preventDefault());
    on("wheel", (e) => { e.preventDefault(); this.zoom(Math.exp(clamp(e.deltaY, -240, 240) * 0.0014)); }, { passive: false });
    this.frame = requestAnimationFrame(this.step);
  }
  private selecting(e: PointerEvent) { return this.mode === "select" && this.touches.size === 1 && !(e.buttons & 6) && !e.shiftKey; }
  private aspect() { const c = this.stage.canvas; return c.clientWidth / Math.max(1, c.clientHeight); }
  home(): Eye { return this.stage.turntable(this.side, this.height, this.aspect()); }
  turn(side: number, height: number) { this.want = { ...this.want, side: this.want.side + side, height: clamp(this.want.height + height, -80, 88) }; }
  zoom(f: number) { const h = this.home().dist; this.want = { ...this.want, dist: clamp(this.want.dist * f, h * 0.05, h * 3) }; }
  pan(dx: number, dy: number) {
    const e = this.stage.camera.matrixWorld.elements, k = (this.want.dist * Math.tan((this.stage.camera.fov * Math.PI) / 360) * 2) / Math.max(1, this.stage.canvas.clientHeight), t = this.want.target;
    this.want = { ...this.want, target: [0, 1, 2].map((i) => t[i] - e[i] * dx * k + e[4 + i] * dy * k) as [number, number, number] };
  }
  reset() { const h = this.home(); this.want = { ...h, side: h.side + Math.round((this.want.side - h.side) / 360) * 360 }; this.dirty = true; }
  private ndc(e: { clientX: number; clientY: number }) { const r = this.stage.canvas.getBoundingClientRect(); return [((e.clientX - r.left) / r.width) * 2 - 1, 1 - ((e.clientY - r.top) / r.height) * 2] as const; }
  private clickAt(e: PointerEvent) { const [x, y] = this.ndc(e); const i = this.stage.pick(x, y); this.onPick(i < 0 ? null : i, e.shiftKey || e.ctrlKey || e.metaKey); }
  private pickBox(b: { x0: number; y0: number; x: number; y: number }, add: boolean) {
    const p = this.stage.parts;
    if (!p) return;
    const r = this.stage.canvas, w = r.clientWidth, h = r.clientHeight, lo = [Math.min(b.x0, b.x), Math.min(b.y0, b.y)], hi = [Math.max(b.x0, b.x), Math.max(b.y0, b.y)];
    const found = new Set<number>(), seen = new Set<number>();
    for (let i = 0; i < p.n; i++) {
      const bl = p.block[i];
      if (!p.alpha[i] || seen.has(bl)) continue;
      seen.add(bl);
      const [sx, sy] = this.stage.project(p.m[i * 12 + 3], p.m[i * 12 + 7], p.m[i * 12 + 11]);
      if (sx * w >= lo[0] && sx * w <= hi[0] && sy * h >= lo[1] && sy * h <= hi[1]) found.add(bl);
    }
    this.onBox([...found], add);
  }
  private drawBox() { const b = this.box; if (!b) return; this.onBoxDraw({ left: Math.min(b.x0, b.x), top: Math.min(b.y0, b.y), width: Math.abs(b.x - b.x0), height: Math.abs(b.y - b.y0) }); }
  touch() { this.dirty = true; }
  private step = (now: number) => {
    this.frame = requestAnimationFrame(this.step);
    const dt = Math.min(0.1, (now - this.last) / 1000); this.last = now;
    const k = 1 - Math.exp(-dt * 12), a = this.eye, b = this.want, next: Eye = { side: a.side + (b.side - a.side) * k, height: a.height + (b.height - a.height) * k, dist: a.dist + (b.dist - a.dist) * k, target: a.target.map((v, i) => v + (b.target[i] - v) * k) as [number, number, number] };
    if (Math.abs(next.side - a.side) + Math.abs(next.height - a.height) > 0.002 || Math.abs(next.dist - a.dist) > 0.002 || next.target.some((v, i) => Math.abs(v - a.target[i]) > 0.002)) this.dirty = true;
    if (!this.dirty) return;
    this.dirty = false; this.eye = next;
    const c = this.stage.canvas, w = c.clientWidth, h = c.clientHeight, ratio = Math.min(2, devicePixelRatio || 1);
    if (!w || !h) return;
    if (c.width !== Math.floor(w * ratio) || c.height !== Math.floor(h * ratio)) this.stage.size(w, h, ratio);
    this.stage.render(this.eye);
  };
  dispose() { cancelAnimationFrame(this.frame); this.off.forEach((f) => f()); this.stage.dispose(); }
}

type KeyCh = { kind: "key"; name: string; key: string };
type SliderCh = { kind: "slider"; name: string; cfg: import("../lib/configs.ts").Slider };
type ToggleCh = { kind: "toggle"; name: string };
type Change = KeyCh | SliderCh | ToggleCh;
/** The settings the selected blocks share, by kind of block. */
function fields(kinds: Map<string, number>): { keys: KeyCh[]; sliders: SliderCh[]; toggles: ToggleCh[] } {
  const keys = new Map<string, KeyCh>(), sliders = new Map<string, SliderCh>(), toggles = new Map<string, ToggleCh>();
  for (const name of kinds.keys()) {
    const c = configOf(name);
    if (!c) continue;
    for (const k of c.keys ?? []) keys.set(k.name, { kind: "key", name: k.name, key: `Events/${k.name}/KeyBind` });
    for (const s of c.sliders ?? []) sliders.set(s.name, { kind: "slider", name: s.name, cfg: s });
    for (const t of c.toggles ?? []) toggles.set(t.name, { kind: "toggle", name: t.name });
  }
  return { keys: [...keys.values()], sliders: [...sliders.values()], toggles: [...toggles.values()] };
}

export function Editor({ id, rev, title }: { id: string; rev: string; title: string }) {
  const holder = useRef<HTMLDivElement>(null), edit = useRef<Edit>(undefined), orig = useRef<Build>(undefined), cat = useRef<Catalog>(undefined);
  const [state, setState] = useState<"loading" | "ready" | string>("loading"), [mode, setMode] = useState<"rotate" | "select">("rotate");
  const [removed, setRemoved] = useState<Set<number>>(new Set()), [sel, setSel] = useState<Set<number>>(new Set()), [edits, setEdits] = useState<Map<number, Record<string, Value>>>(new Map());
  const [past, setPast] = useState<{ removed: Set<number>; edits: Map<number, Record<string, Value>> }[]>([]), [future, setFuture] = useState<typeof past>([]);
  const [box, setBox] = useState<{ left: number; top: number; width: number; height: number } | null>(null), [done, setDone] = useState("");

  // the build as it is now, for drawing (no settings: they do not show) and for the code (with them)
  const buildOf = useCallback((withEdits: boolean): Build | undefined => {
    const o = orig.current;
    if (!o) return undefined;
    const keep: import("../lib/codec.ts").Block[] = [];
    o.blocks.forEach((b, i) => { if (removed.has(i)) return; const ov = withEdits && edits.get(i); keep.push(ov ? { ...b, set: { ...(b.set ?? {}), ...ov } } : b); });
    return { ...o, blocks: keep, pose: removed.size ? undefined : o.pose };
  }, [removed, edits]);
  const map = useMemo(() => { const o = orig.current, m: number[] = []; if (o) o.blocks.forEach((_, i) => { if (!removed.has(i)) m.push(i); }); return m; }, [removed, state]);
  const mapRef = useRef<number[]>([]);
  useEffect(() => { mapRef.current = map; }, [map]);

  useEffect(() => {
    let gone = false; const c = document.createElement("canvas"); c.tabIndex = 0;
    (async () => {
      try {
        if (!hasWebGL()) throw new Error("This browser can't show 3D here.");
        const [cc, b, { Stage }] = await Promise.all([loadCatalog(), loadBuild(id, rev), import("./stage")]);
        if (gone || !holder.current) return;
        cat.current = cc; orig.current = b;
        holder.current.prepend(c);
        const stage = new Stage(c, cc, { shadow: 1536 });
        stage.show(b);
        const e = (edit.current = new Edit(stage, 38, 26));
        e.onPick = (block, add) => setSel((s) => { const n = add ? new Set(s) : new Set<number>(); if (block === null) return n; const oi = mapRef.current[block] ?? block; if (add && s.has(oi)) n.delete(oi); else n.add(oi); return n; });
        e.onBox = (blocks, add) => setSel((s) => { const n = add ? new Set(s) : new Set<number>(); for (const bl of blocks) n.add(mapRef.current[bl] ?? bl); return n; });
        e.onBoxDraw = setBox;
        setState("ready");
      } catch (err) { if (!gone) setState(err instanceof Error ? err.message : "This build could not be opened."); }
    })();
    return () => { gone = true; edit.current?.dispose(); edit.current = undefined; c.remove(); };
  }, [id, rev]);

  // redraw when blocks are taken out
  useEffect(() => { const e = edit.current, b = buildOf(false); if (e && b) { e.stage.show(b); e.touch(); } }, [removed, buildOf]);
  // keep the highlight in step with the selection
  useEffect(() => { const e = edit.current; if (!e) return; const cur = new Set<number>(); map.forEach((oi, ci) => { if (sel.has(oi)) cur.add(ci); }); e.stage.highlight(cur, PICK); e.touch(); }, [sel, map]);
  useEffect(() => { if (edit.current) edit.current.mode = mode; }, [mode]);

  const o = orig.current;
  const kinds = useMemo(() => { const m = new Map<string, number>(); if (o) for (const i of sel) { const n = o.blocks[i].n; m.set(n, (m.get(n) ?? 0) + 1); } return m; }, [sel, o]);
  const settable = useMemo(() => fields(kinds), [kinds]);
  const label = (n: string) => (cat.current?.blocks[n]?.[0] ?? n).trim();

  const step = (next: { removed?: Set<number>; edits?: Map<number, Record<string, Value>> }) => {
    setPast((p) => [...p, { removed, edits }]); setFuture([]); setDone("");
    if (next.removed) setRemoved(next.removed);
    if (next.edits) setEdits(next.edits);
  };
  const undo = () => setPast((p) => { if (!p.length) return p; const last = p[p.length - 1]; setFuture((f) => [{ removed, edits }, ...f]); setRemoved(last.removed); setEdits(last.edits); return p.slice(0, -1); });
  const redo = () => setFuture((f) => { if (!f.length) return f; const nx = f[0]; setPast((p) => [...p, { removed, edits }]); setRemoved(nx.removed); setEdits(nx.edits); return f.slice(1); });
  const remove = () => { if (!sel.size) return; const r = new Set(removed); for (const i of sel) r.add(i); step({ removed: r }); setSel(new Set()); };
  const selectKind = (n: string) => setSel(() => { const s = new Set<number>(); o?.blocks.forEach((b, i) => { if (!removed.has(i) && b.n === n) s.add(i); }); return s; });
  const selectAll = () => setSel(() => { const s = new Set<number>(); o?.blocks.forEach((_, i) => { if (!removed.has(i)) s.add(i); }); return s; });

  const apply = (ch: Change, raw: Value | null) => {
    if (!o) return;
    const e = new Map([...edits].map(([k, v]) => [k, { ...v }]));
    for (const i of sel) {
      const c = configOf(o.blocks[i].n);
      const has = ch.kind === "key" ? c?.keys?.some((k) => k.name === ch.name) : ch.kind === "slider" ? c?.sliders?.some((s) => s.name === ch.name) : c?.toggles?.some((t) => t.name === ch.name);
      if (!has) continue;
      const key = ch.kind === "key" ? ch.key : ch.name, cur = e.get(i) ?? {};
      if (raw === null) delete cur[key]; else cur[key] = ch.kind === "slider" ? fit(ch.cfg, Number(raw)) : raw;
      if (Object.keys(cur).length) e.set(i, cur); else e.delete(i);
    }
    step({ edits: e });
  };

  const code = useCallback(() => { const b = buildOf(true); if (!b) throw new Error("Nothing to copy yet."); return encode(mine(b, title)); }, [buildOf, title]);
  const save = async () => {
    try { const url = URL.createObjectURL(new Blob([code()], { type: "text/plain" })), a = document.createElement("a"); a.href = url; a.download = `${title.replace(/[^\w ()-]+/g, "").trim() || id} (edited).txt`; a.click(); setTimeout(() => URL.revokeObjectURL(url), 2000); }
    catch (e) { setDone(e instanceof Error ? e.message : "It could not be saved."); }
  };
  const put = async () => { try { await copy(code()); setDone("Code copied. In Skyprint open Library, press Import and paste it. It comes in as your own build."); } catch { setDone("Your browser did not allow copying. Use Download instead."); } };

  const kept = (o?.blocks.length ?? 0) - removed.size, changed = [...edits.values()].reduce((a, v) => a + Object.keys(v).length, 0);
  return (
    <div className={`editor ${mode}`}>
      <div className="stage" ref={holder}>
        {box && <div className="marquee" style={box} />}
        {state !== "ready" && <p className="wait">{state === "loading" ? "Loading the build" : state}</p>}
      </div>
      <div className="tools">
        <div className="seg" role="group" aria-label="What a drag does">
          {([["rotate", "Turn"], ["select", "Select"]] as const).map(([m, l]) => <button type="button" key={m} aria-pressed={mode === m} onClick={() => setMode(m)}>{l}</button>)}
        </div>
        <p className="hint">{mode === "select" ? "Drag a box over blocks, or click one. Hold Shift to add." : "Drag to turn. Switch to Select to pick blocks."}</p>
      </div>
      <div className="panel">
        <div className="count"><b>{kept.toLocaleString("en-US")}</b> blocks{removed.size > 0 && <span> · {removed.size.toLocaleString("en-US")} taken out</span>}{changed > 0 && <span> · {changed} setting{changed === 1 ? "" : "s"} changed</span>}</div>
        <div className="row wrap">
          <button type="button" className="line" onClick={selectAll} disabled={state !== "ready"}>Select all</button>
          <button type="button" className="line" disabled={!sel.size} onClick={() => setSel(new Set())}>Clear</button>
          <button type="button" className="danger" disabled={!sel.size} onClick={remove}>Remove {sel.size || ""}</button>
          <button type="button" className="line" disabled={!past.length} onClick={undo}>Undo</button>
          <button type="button" className="line" disabled={!future.length} onClick={redo}>Redo</button>
        </div>
        {sel.size === 0 ? (
          <p className="none">Pick blocks to set their keys and settings, or to take them out. Nothing here changes the builds on the website — you get a new code to keep.</p>
        ) : (
          <>
            <div className="kinds">{[...kinds].map(([n, c]) => <button type="button" key={n} className="chip" onClick={() => selectKind(n)} title={`Select all ${label(n)}`}>{label(n)} <em>{c}</em></button>)}</div>
            {settable.keys.length + settable.sliders.length + settable.toggles.length === 0 ? (
              <p className="none">These blocks have no keys or settings to change. You can still take them out.</p>
            ) : (
              <div className="sets">
                {settable.keys.map((ch) => <KeyField key={ch.name} ch={ch} onSet={(v) => apply(ch, v)} />)}
                {settable.sliders.map((ch) => <SliderField key={ch.name} ch={ch} onSet={(v) => apply(ch, v)} />)}
                {settable.toggles.map((ch) => <ToggleField key={ch.name} ch={ch} onSet={(v) => apply(ch, v)} />)}
              </div>
            )}
          </>
        )}
        <div className="out">
          <button type="button" className="main" onClick={put} disabled={state !== "ready" || !kept}>Copy the edited code</button>
          <button type="button" className="line" onClick={save} disabled={state !== "ready" || !kept}>Download</button>
        </div>
        {done && <p className="said" role="status">{done}</p>}
      </div>
    </div>
  );
}

function KeyField({ ch, onSet }: { ch: KeyCh; onSet: (v: Value | null) => void }) {
  const [v, setV] = useState("");
  return (
    <label className="set key">
      <span>{ch.name}</span>
      <input type="text" value={v} readOnly placeholder="Press a key" onKeyDown={(e) => { e.preventDefault(); const k = keyName(e); if (k) { setV(k); onSet(k); } }} onMouseDown={(e) => { if (e.button === 1 || e.button === 2) { e.preventDefault(); const k = keyName({ key: "", code: "", button: e.button }); if (k) { setV(k); onSet(k); } } }} />
      {v && <button type="button" className="x" aria-label="Leave as it was" onClick={() => { setV(""); onSet(null); }}>×</button>}
    </label>
  );
}
function SliderField({ ch, onSet }: { ch: SliderCh; onSet: (v: Value | null) => void }) {
  const [v, setV] = useState("");
  const commit = (t: string) => { setV(t); if (t.trim() === "") onSet(null); else if (!Number.isNaN(Number(t))) onSet(Number(t)); };
  return (
    <label className="set">
      <span>{ch.name}{ch.cfg.min !== undefined && <em> {ch.cfg.min}–{ch.cfg.max}</em>}</span>
      <input type="number" value={v} step={ch.cfg.whole ? 1 : "any"} min={ch.cfg.min} max={ch.cfg.max} placeholder={ch.cfg.def !== undefined ? String(ch.cfg.def) : ""} onChange={(e) => commit(e.target.value)} />
    </label>
  );
}
function ToggleField({ ch, onSet }: { ch: ToggleCh; onSet: (v: Value | null) => void }) {
  const [v, setV] = useState<"" | "on" | "off">("");
  const pick = (next: "" | "on" | "off") => { setV(next); onSet(next === "" ? null : next === "on"); };
  return (
    <div className="set tri">
      <span>{ch.name}</span>
      <div className="seg small">{([["", "Leave"], ["on", "On"], ["off", "Off"]] as const).map(([k, l]) => <button type="button" key={k} aria-pressed={v === k} onClick={() => pick(k)}>{l}</button>)}</div>
    </div>
  );
}
