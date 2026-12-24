"use client";
// Six seconds: a plane goes from blueprint to blocks on the beats of the song, and the last word cuts to the builds.
import { useCallback, useEffect, useRef, useState } from "react";
import { decode } from "../lib/codec.ts";
import { calm, hasWebGL, loadCatalog } from "./data";
import type { Stage } from "./stage";

/** where the voice lands in the clip, in seconds; it ends at the last one */
const HIT = [0.5, 1.38, 2.13, 3.1, 3.95, 4.83, 5.69], END = 6.02;
export type Extra = { src: string; title: string };
const clamp = (v: number) => (v < 0 ? 0 : v > 1 ? 1 : v), between = (t: number, a: number, b: number) => clamp((t - a) / (b - a)), out = (v: number) => 1 - (1 - v) ** 3, mix = (a: number, b: number, k: number) => a + (b - a) * k;

/** Draws the moment t of the film. Everything follows from t alone. */
export function film(t: number, w: number, h: number, ratio: number, stage: Stage | undefined, el: { root: HTMLElement; count: HTMLElement; cuts: HTMLElement[]; word: HTMLElement; line: HTMLElement; grid: HTMLElement }) {
  const show = (e: HTMLElement, on: boolean) => { e.style.visibility = on ? "visible" : "hidden"; }, aspect = w / h;
  const cuts = el.cuts.length, step = (HIT[6] - HIT[5]) / Math.max(1, cuts), cut = t >= HIT[5] && t < HIT[6] ? Math.min(cuts - 1, Math.floor((t - HIT[5]) / step)) : -1;
  // paper: the ruled lines spread out before the first word, and light up on the big hit
  el.grid.style.clipPath = t < HIT[0] ? `circle(${out(between(t, 0.04, HIT[0])) * 75}vmax at 50% 50%)` : "none";
  el.grid.style.opacity = String(0.75 + 1.6 * (t >= HIT[3] ? 1 - between(t, HIT[3], HIT[3] + 0.45) : 0));
  el.root.style.background = t < HIT[2] ? "#07243a" : t < HIT[3] ? "#0a3454" : "#0e4166";
  show(el.word, t >= HIT[6]);
  show(el.line, t < HIT[0] || (t >= 4.5 && t < HIT[5]));
  el.line.style.transform = t < HIT[0] ? `scaleX(${out(between(t, 0.05, 0.4))})` : `scaleX(${1 - between(t, 4.52, HIT[5]) ** 2})`;
  el.cuts.forEach((c, i) => { show(c, i === cut); if (i === cut) (c.firstElementChild as HTMLElement).style.transform = `scale(${1.02 + 0.09 * between(t, HIT[5] + i * step, HIT[5] + (i + 1) * step)})`; });
  const s = stage, on = !!s && t >= HIT[0] && t < 4.5;
  if (stage) show(stage.canvas, on);
  show(el.count, t >= HIT[2] && t < HIT[3]);
  if (!s || !on) return;
  const c = s.canvas, u = s.u, scan = u.uScan.value as { set(...v: number[]): void };
  if (c.width !== Math.floor(w * ratio) || c.height !== Math.floor(h * ratio)) s.size(w, h, ratio);
  let shake = 0;
  const { mid, half, reach } = s.body;
  u.uBurst.value = 0; u.uGrow.value = 1; u.uDrop.value = 0; u.uTail.value = 0.12;
  if (t < HIT[2]) { // the drawing: from the front, then from above
    s.look = "print";
    scan.set(1, 0, 0, -1e6);
    s.camera.fov = 7;
    const front = t < HIT[1], k = front ? between(t, HIT[0], HIT[1]) : between(t, HIT[1], HIT[2]);
    u.uGrow.value = front ? out(between(t, HIT[0], HIT[0] + 0.42)) : 1;
    const e = s.turntable(0, front ? 3 : 89.9, aspect, 1.1), tan = Math.tan((7 * Math.PI) / 360), fit = front ? Math.max((half[1] * 1.25) / tan, reach / tan / aspect) : Math.max((Math.max(half[0], half[2]) * 1.12) / tan, (half[2] * 1.1) / tan / aspect);
    s.render({ ...e, side: front ? mix(-3, 3, k) : mix(94, 90, out(k)), dist: fit * mix(1.16, 1.06, out(k)) + reach });
  } else if (t < HIT[3]) { // the blocks come down
    s.look = "real";
    scan.set(1, 0, 0, 1e6);
    s.camera.fov = 34;
    const k = between(t, HIT[2], HIT[3] - 0.06);
    u.uGrow.value = k ** 0.8; u.uDrop.value = 46;
    el.count.textContent = String(Math.round(s.build!.blocks.length * Math.min(1, k ** 0.8))).padStart(3, "0");
    const e = s.turntable(mix(64, 34, k), mix(24, 13, k), aspect, 0.92);
    s.render({ ...e, dist: e.dist * mix(1.05, 0.93, k) });
  } else if (t < HIT[4]) { // the bass throws it apart, and it falls back into place
    const a = out(between(t, HIT[3], HIT[3] + 0.3)), b = between(t, HIT[4] - 0.3, HIT[4] - 0.03);
    u.uBurst.value = 0.62 * a * (1 - b * b);
    shake = 1 - between(t, HIT[3], HIT[3] + 0.4);
    s.look = "real";
    scan.set(1, 0, 0, 1e6);
    s.camera.fov = 40;
    const k = between(t, HIT[3], HIT[4]), e = s.turntable(mix(-24, -44, k), mix(8, 18, k), aspect, 0.95);
    s.render({ ...e, dist: e.dist * mix(0.96, 0.86, k) });
  } else { // and it flies right over us
    s.look = "real";
    scan.set(1, 0, 0, 1e6);
    s.camera.fov = 62;
    const k = between(t, HIT[4], 4.5), fx = Math.sin(s.head), fz = Math.cos(s.head), z = mix(half[2] + reach * 1.15, -half[2] * 0.75, k * k * 0.35 + k * 0.65), up = mix(-half[1] * 0.75, -half[1] * 1.45, k);
    const from = s.camera.position.clone().set(mid[0] + fx * z + fz * half[0] * 0.16, mid[1] + up, mid[2] + fz * z - fx * half[0] * 0.16), look = [mid[0] + fx * (z - reach), mid[1] + mix(-half[1] * 0.1, half[1] * 1.5, k), mid[2] + fz * (z - reach)] as [number, number, number];
    s.render({ side: 0, height: 0, dist: reach, target: look }, from);
  }
  c.style.transform = shake > 0 ? `translate(${Math.sin(t * 190) * 13 * shake}px, ${Math.cos(t * 233) * 10 * shake}px)` : "none";
}

export function Intro({ cuts }: { cuts: Extra[] }) {
  const [state, set] = useState<"off" | "load" | "ask" | "play">("off"), root = useRef<HTMLDivElement>(null), stage = useRef<Stage>(undefined), sound = useRef<HTMLAudioElement>(undefined), frame = useRef(0), test = useRef(false);
  const close = useCallback(() => {
    cancelAnimationFrame(frame.current);
    sound.current?.pause();
    try { sessionStorage.setItem("skyprint-intro", "1"); } catch { /* it plays again next time */ }
    document.documentElement.classList.remove("intro-on");
    set("off");
    stage.current?.dispose();
    stage.current = undefined;
  }, []);
  const draw = useCallback((t: number) => {
    const r = root.current;
    if (!r) return;
    const q = (n: string) => r.querySelector<HTMLElement>(n)!;
    film(t, innerWidth, innerHeight, Math.min(1.6, devicePixelRatio || 1), stage.current, { root: r, count: q(".count"), cuts: [...r.querySelectorAll<HTMLElement>(".cut")], word: q(".word"), line: q(".ruler"), grid: q(".paper") });
  }, []);
  const run = useCallback(() => {
    set("play");
    const a = sound.current!, t0 = performance.now();
    const step = () => {
      const heard = a.currentTime, t = heard > 0 ? heard : (performance.now() - t0) / 1000 - 0.25;
      if (t >= END || a.ended) return close();
      draw(Math.max(0, t));
      frame.current = requestAnimationFrame(step);
    };
    frame.current = requestAnimationFrame(step);
  }, [close, draw]);

  useEffect(() => {
    let seen = false, gone = false;
    const again = new URLSearchParams(location.search).has("intro");
    try { seen = !!sessionStorage.getItem("skyprint-intro"); } catch { /* private window */ }
    if ((seen || calm()) && !again) { document.documentElement.classList.remove("intro-on"); return; }
    set("load");
    document.documentElement.classList.add("intro-on");
    const a = (sound.current = new Audio(new Audio().canPlayType("audio/mpeg") ? "/intro/skyprint.mp3" : "/intro/skyprint.ogg"));
    a.preload = "auto";
    a.volume = 0.8;
    const heard = new Promise<void>((ok) => { a.addEventListener("canplaythrough", () => ok(), { once: true }); a.addEventListener("error", () => ok(), { once: true }); setTimeout(ok, 6000); a.load(); });
    const drawn = (async () => {
      if (!hasWebGL()) return;
      const [cat, code, { Stage }] = await Promise.all([loadCatalog(), fetch("/intro/plane.txt").then((r) => r.text()), import("./stage")]);
      if (gone) return;
      const c = document.createElement("canvas"), s = new Stage(c, cat, { shadow: 2048 });
      root.current?.querySelector(".paper")?.after(c);
      s.show(decode(code));
      s.size(innerWidth, innerHeight, 1);
      s.render(s.turntable(30, 20, innerWidth / innerHeight)); // (so that the first beat does not wait for the graphics card)
      c.style.visibility = "hidden";
      stage.current = s;
    })().catch(() => {});
    Promise.all([heard, drawn]).then(async () => {
      if (gone || test.current) return;
      try { await a.play(); if (!gone) run(); } catch { if (!gone) set("ask"); } // (browsers only play sound after a click)
    });
    const w = window as unknown as { skyprintFilm?: (t: number) => void };
    w.skyprintFilm = (t) => { test.current = true; a.pause(); cancelAnimationFrame(frame.current); set("play"); draw(t); };
    return () => { gone = true; cancelAnimationFrame(frame.current); a.pause(); stage.current?.dispose(); stage.current = undefined; delete w.skyprintFilm; };
  }, [draw, run]);
  useEffect(() => {
    if (state === "off") return;
    const key = (e: KeyboardEvent) => { if (e.key === "Escape") close(); };
    addEventListener("keydown", key);
    return () => removeEventListener("keydown", key);
  }, [state, close]);

  if (state === "off") return null;
  const start = () => { const a = sound.current!; a.currentTime = 0; a.play().then(run, run); };
  return (
    <div className={`intro ${state}`} ref={root} role="dialog" aria-label="Skyprint intro">
      <div className="paper" />
      <div className="count" />
      {cuts.map((c, i) => <div key={c.src} className={`cut c${i % 4}`}><img src={c.src} alt="" width={720} height={540} /><b>{c.title}</b></div>)}
      <div className="ruler" />
      <div className="word">Skyprint</div>
      {state !== "play" && <button type="button" className="begin" disabled={state === "load"} autoFocus onClick={start}><span>{state === "load" ? "Loading" : "Start"}</span></button>}
      <button type="button" className="skip" onClick={close}>Skip</button>
    </div>
  );
}
