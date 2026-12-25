"use client";
// Change a build before you build it: take blocks out (click, or drag a box), set the keys and the settings, then copy the new code. Nothing is saved
// anywhere; the code is yours. In Skyprint it is imported as a build of its own, so it does not go back on the website by itself.
import { useCallback, useEffect, useMemo, useRef, useState } from "react";
import { encode, type Build, type Value } from "../lib/codec.ts";
import { keyName } from "../lib/configs.ts";
import { change, countChanges, fieldsOf, rangeOf, result, sharedValue, type Edits, type Field } from "../lib/edit.ts";
import { mine } from "../lib/mine.ts";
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
    on("pointerdown", (e) => { c.setPointerCapture(e.pointerId); this.touches.set(e.pointerId, { x: e.clientX, y: e.clientY }); if (this.touches.size > 1) { this.box = undefined; this.onBoxDraw(null); this.moved = 99; } else { this.moved = 0; if (this.selecting(e)) { const r = c.getBoundingClientRect(); this.box = { x0: e.clientX - r.left, y0: e.clientY - r.top, x: e.clientX - r.left, y: e.clientY - r.top }; } } });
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
  private selecting(e: PointerEvent) { return this.mode === "select" && !(e.buttons & 6); }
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
    const c = this.stage.canvas, w = c.clientWidth, h = c.clientHeight, x0 = Math.min(b.x0, b.x), y0 = Math.min(b.y0, b.y), x1 = Math.max(b.x0, b.x), y1 = Math.max(b.y0, b.y);
    const mid = new Map<number, [number, number, number, number]>(), found: number[] = []; // the middle of each block, over the parts it has
    for (let i = 0; i < p.n; i++) { if (!p.alpha[i]) continue; const m = mid.get(p.block[i]) ?? [0, 0, 0, 0]; m[0] += p.m[i * 12 + 3]; m[1] += p.m[i * 12 + 7]; m[2] += p.m[i * 12 + 11]; m[3]++; mid.set(p.block[i], m); }
    for (const [block, [x, y, z, n]] of mid) { const at = this.stage.project(x / n, y / n, z / n); if (at && at[0] * w >= x0 && at[0] * w <= x1 && at[1] * h >= y0 && at[1] * h <= y1) found.push(block); }
    this.onBox(found, add);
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

export function Editor({ id, rev, title }: { id: string; rev: string; title: string }) {
  const holder = useRef<HTMLDivElement>(null), edit = useRef<Edit>(undefined), orig = useRef<Build>(undefined), cat = useRef<Catalog>(undefined);
  const [state, setState] = useState<"loading" | "ready" | string>("loading"), [mode, setMode] = useState<"rotate" | "select">("rotate");
  const [removed, setRemoved] = useState<Set<number>>(new Set()), [sel, setSel] = useState<Set<number>>(new Set()), [edits, setEdits] = useState<Edits>(new Map());
  const [past, setPast] = useState<{ removed: Set<number>; edits: Edits }[]>([]), [future, setFuture] = useState<typeof past>([]);
  const [box, setBox] = useState<{ left: number; top: number; width: number; height: number } | null>(null), [done, setDone] = useState("");

  // the build as it is now
  const buildOf = useCallback((): Build | undefined => {
    const o = orig.current;
    if (!o) return undefined;
    return { ...o, blocks: result(o.blocks, removed, edits), pose: removed.size ? undefined : o.pose };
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
  useEffect(() => { const e = edit.current, o = orig.current; if (e && o) { e.stage.show({ ...o, blocks: result(o.blocks, removed, new Map()), pose: removed.size ? undefined : o.pose }); e.touch(); } }, [removed]);
  // keep the highlight in step with the selection
  useEffect(() => { const e = edit.current; if (!e) return; const cur = new Set<number>(); map.forEach((oi, ci) => { if (sel.has(oi)) cur.add(ci); }); e.stage.highlight(cur, PICK); e.touch(); }, [sel, map]);
  useEffect(() => { if (edit.current) edit.current.mode = mode; }, [mode]);

  const o = orig.current;
  const kinds = useMemo(() => { const m = new Map<string, number>(); if (o) for (const i of sel) { const n = o.blocks[i].n; m.set(n, (m.get(n) ?? 0) + 1); } return m; }, [sel, o]);
  const settable = useMemo(() => (o ? fieldsOf(o.blocks, sel) : []), [sel, o]);
  const lines = useMemo(() => (o ? settable.map((f) => ({ f, now: sharedValue(o.blocks, edits, f), range: f.kind === "sliders" ? rangeOf(o.blocks, f) : undefined })) : []), [settable, edits, o]);
  const label = (n: string) => (cat.current?.blocks[n]?.[0] ?? n).trim();

  const step = (next: { removed?: Set<number>; edits?: Edits }) => {
    setPast([...past, { removed, edits }]); setFuture([]); setDone("");
    if (next.removed) setRemoved(next.removed);
    if (next.edits) setEdits(next.edits);
  };
  const go = (to: { removed: Set<number>; edits: Edits }) => { setRemoved(to.removed); setEdits(to.edits); setSel(new Set([...sel].filter((i) => !to.removed.has(i)))); setDone(""); };
  const undo = () => { const to = past.at(-1); if (!to) return; setPast(past.slice(0, -1)); setFuture([{ removed, edits }, ...future]); go(to); };
  const redo = () => { const to = future[0]; if (!to) return; setFuture(future.slice(1)); setPast([...past, { removed, edits }]); go(to); };
  const remove = () => { if (!sel.size) return; const r = new Set(removed); for (const i of sel) r.add(i); step({ removed: r }); setSel(new Set()); };
  const selectKind = (n: string) => setSel(() => { const s = new Set<number>(); o?.blocks.forEach((b, i) => { if (!removed.has(i) && b.n === n) s.add(i); }); return s; });
  const selectAll = () => setSel(() => { const s = new Set<number>(); o?.blocks.forEach((_, i) => { if (!removed.has(i)) s.add(i); }); return s; });

  const apply = (f: Field, to: Value | undefined) => { if (o) step({ edits: change(o.blocks, edits, f, to) }); };

  const code = useCallback(() => { const b = buildOf(); if (!b) throw new Error("Nothing to copy yet."); return encode(mine(b, title)); }, [buildOf, title]);
  const save = async () => {
    try { const url = URL.createObjectURL(new Blob([code()], { type: "text/plain" })), a = document.createElement("a"); a.href = url; a.download = `${title.replace(/[^\w ()-]+/g, "").trim() || id} (edited).txt`; a.click(); setTimeout(() => URL.revokeObjectURL(url), 2000); }
    catch (e) { setDone(e instanceof Error ? e.message : "It could not be saved."); }
  };
  const put = async () => {
    let text: string;
    try { text = code(); } catch (e) { return setDone(e instanceof Error ? e.message : "The code could not be made."); }
    try { await copy(text); setDone("Code copied. In Skyprint open Library, press Import and paste it. It comes in as your own build."); } catch { setDone("Your browser did not allow copying. Use Download instead."); }
  };

  const kept = (o?.blocks.length ?? 0) - removed.size, changed = countChanges(edits, removed);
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
        <div className="tally"><b>{kept.toLocaleString("en-US")}</b> blocks{removed.size > 0 && <span>, {removed.size.toLocaleString("en-US")} taken out</span>}{changed > 0 && <span>, {changed} setting{changed === 1 ? "" : "s"} changed</span>}</div>
        <div className="row wrap">
          <button type="button" className="line" onClick={selectAll} disabled={state !== "ready"}>Select all</button>
          <button type="button" className="line" disabled={!sel.size} onClick={() => setSel(new Set())}>Clear</button>
          <button type="button" className="danger" disabled={!sel.size} onClick={remove}>Remove {sel.size || ""}</button>
          <button type="button" className="line" disabled={!past.length} onClick={undo}>Undo</button>
          <button type="button" className="line" disabled={!future.length} onClick={redo}>Redo</button>
        </div>
        {sel.size === 0 ? (
          <p className="tip">Pick blocks to set their keys and settings, or to take them out. Nothing here changes the builds on the website — you get a new code to keep.</p>
        ) : (
          <>
            <div className="kinds">{[...kinds].map(([n, c]) => <button type="button" key={n} className="chip" onClick={() => selectKind(n)} title={`Select all ${label(n)}`}>{label(n)} <em>{c}</em></button>)}</div>
            {!lines.length ? (
              <p className="tip">These blocks have no keys or settings to change. You can still take them out.</p>
            ) : (
              <div className="sets">
                {lines.map(({ f, now, range }) => <SetField key={f.kind + f.name} f={f} now={now} range={range} onSet={(v) => apply(f, v)} />)}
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

const MODIFIER = /^(Shift|Control|Alt)(Left|Right)$/;
/** One setting of the picked blocks. It shows how they are set now; × puts it back to how it was in the build. */
function SetField({ f, now, range, onSet }: { f: Field; now: ReturnType<typeof sharedValue>; range?: ReturnType<typeof rangeOf>; onSet: (v: Value | undefined) => void }) {
  const [draft, setDraft] = useState<string>(), held = useRef(""), name = f.name.replace(/^\./, "");
  const commit = () => { const t = (draft ?? "").trim().replace(",", "."); setDraft(undefined); if (t !== "" && Number.isFinite(Number(t)) && Number(t) !== now.value) onSet(Number(t)); };
  const back = now.changed && <button type="button" className="x" aria-label={`${name}: back to how it was`} onClick={() => onSet(undefined)}>×</button>;
  const take = (e: { key: string; code: string }) => { const k = keyName(e); if (k && k !== now.value) onSet(k); };
  if (f.kind === "toggles") return (
    <div className="set" role="group" aria-label={name}>
      <span>{name}</span>
      <div>{back}<div className="seg small">{([[true, "On"], [false, "Off"]] as const).map(([v, l]) => <button type="button" key={l} aria-pressed={now.value === v} onClick={() => now.value !== v && onSet(v)}>{l}</button>)}</div></div>
    </div>
  );
  return (
    <label className={`set ${f.kind === "keys" ? "key" : ""}`}>
      <span>{name}{range && Number.isFinite(range.max) && <em> {range.min} to {range.max}</em>}</span>
      <div>
        {back}
        {f.kind === "keys" ? (
          <input type="text" readOnly value={String(now.value ?? "")} placeholder={now.mixed ? "Mixed" : "No key"} title="Click here, then press a key"
            onKeyDown={(e) => { if (e.key === "Tab") { held.current = ""; return; } e.preventDefault(); if (e.key === "Escape") return e.currentTarget.blur(); if (MODIFIER.test(e.code)) held.current = e.code; else { held.current = ""; take(e); } }}
            onKeyUp={(e) => { if (held.current && held.current === e.code) take(e); held.current = ""; }} />
        ) : (
          <input type="text" inputMode="decimal" value={draft ?? String(now.value ?? "")} placeholder={now.mixed ? "Mixed" : ""} onFocus={(e) => e.currentTarget.select()} onChange={(e) => setDraft(e.target.value)} onBlur={commit} onKeyDown={(e) => { if (e.key === "Enter") commit(); }} />
        )}
      </div>
    </label>
  );
}
