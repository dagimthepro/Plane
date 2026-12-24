"use client";
// Six seconds from the game, cut to the song. On the last word the film gives way to the opening of the page, and the song fades out over it.
import { useCallback, useEffect, useRef, useState } from "react";
import { calm } from "./data";

/** when the last word lands and the page shows */
const END = 5.69;
/** The tall film for phones has no words in it, they stand over it: from, to, big, small. */
const WORDS: [number, number, string, string][] = [[1.38, 2.13, "410", "blocks, every one in its place"], [2.13, 3.1, "8,826", "Big ones too."], [4.83, 5.045, "MECH", "Any build."], [5.045, 5.26, "HELI", "Any build."], [5.26, 5.475, "TANK", "Any build."], [5.475, END, "ROBOT", "Any build."]];

export function Intro() {
  const [state, set] = useState<"off" | "load" | "ask" | "play">("off"), [tall, setTall] = useState(false), film = useRef<HTMLVideoElement>(null), words = useRef<HTMLDivElement>(null), sound = useRef<HTMLAudioElement>(undefined), frame = useRef(0);
  const close = useCallback((skipped: boolean) => {
    cancelAnimationFrame(frame.current);
    const a = sound.current, html = document.documentElement;
    if (a && skipped) { const fade = setInterval(() => { a.volume = Math.max(0, a.volume - 0.1); if (a.volume <= 0) { clearInterval(fade); a.pause(); } }, 30); }
    try { sessionStorage.setItem("skyprint-intro", "1"); } catch { /* it plays again next time */ }
    html.classList.remove("intro-on");
    if (!skipped) { html.classList.add("slam"); setTimeout(() => html.classList.remove("slam"), 1200); }
    set("off");
    dispatchEvent(new Event("intro-over"));
  }, []);
  const run = useCallback(() => {
    const v = film.current, a = sound.current;
    if (!v || !a) return;
    set("play");
    v.currentTime = 0; a.currentTime = 0; a.volume = 0.8;
    a.play().catch(() => {});
    v.play().catch(() => {});
    const step = () => {
      const t = v.currentTime;
      if (t >= END || v.ended) return close(false);
      if (!a.paused && Math.abs(a.currentTime - t) > 0.12 && t > 0.2) a.currentTime = t; // (the picture leads)
      const w = words.current, now = w && WORDS.find(([from, to]) => t >= from && t < to);
      if (w) { w.style.visibility = now ? "visible" : "hidden"; if (now && w.dataset.at !== now[2]) { w.dataset.at = now[2]; w.firstElementChild!.textContent = now[2]; w.lastElementChild!.textContent = now[3]; } }
      frame.current = requestAnimationFrame(step);
    };
    frame.current = requestAnimationFrame(step);
  }, [close]);

  /** Loads film and song. `asked`: someone pressed the button, so sound is allowed. */
  const open = useCallback((asked: boolean) => {
    document.documentElement.classList.add("intro-on");
    scrollTo(0, 0);
    setTall(matchMedia("(max-aspect-ratio: 1/1)").matches);
    set("load");
    dispatchEvent(new Event("intro-start"));
    const a = (sound.current ??= new Audio("/intro/skyprint.mp3?2"));
    a.preload = "auto";
    a.volume = 0.8;
    if (asked) { a.muted = true; a.play().then(() => { a.pause(); a.muted = false; }).catch(() => { a.muted = false; }); } // (so that it may play once the film has loaded)
  }, []);
  useEffect(() => {
    if (state !== "load") return;
    const v = film.current!, a = sound.current!;
    let gone = false;
    const ready = (m: HTMLMediaElement, max: number) => new Promise<void>((ok) => { if (m.readyState >= 4) return ok(); m.addEventListener("canplaythrough", () => ok(), { once: true }); m.addEventListener("error", () => ok(), { once: true }); setTimeout(ok, max); m.load(); });
    Promise.all([ready(v, 9000), ready(a, 6000)]).then(async () => {
      if (gone) return;
      if (v.error || v.readyState < 2) return close(true);
      try { a.muted = false; await a.play(); if (!gone) run(); } catch { if (!gone) set("ask"); } // (browsers only play sound after a click)
    });
    return () => { gone = true; };
  }, [state, run, close]);
  useEffect(() => {
    let seen = false;
    const again = new URLSearchParams(location.search).has("intro"), press = () => open(true);
    try { seen = !!sessionStorage.getItem("skyprint-intro"); } catch { /* private window */ }
    if ((!seen && !calm() && !location.hash) || again) open(false); else document.documentElement.classList.remove("intro-on");
    addEventListener("intro-again", press);
    return () => { removeEventListener("intro-again", press); cancelAnimationFrame(frame.current); sound.current?.pause(); };
  }, [open]);
  useEffect(() => {
    if (state === "off") return;
    const key = (e: KeyboardEvent) => { if (e.key === "Escape") close(true); };
    addEventListener("keydown", key);
    return () => removeEventListener("keydown", key);
  }, [state, close]);

  if (state === "off") return null;
  const name = tall ? "intro-tall" : "intro";
  return (
    <div className={`intro ${state}`} role="dialog" aria-label="Skyprint intro">
      <video ref={film} src={`/film/${name}.mp4?2`} poster={`/film/${name}.webp?2`} muted playsInline preload="auto" />
      {tall && <div className="over" ref={words} aria-hidden><b /><span /></div>}
      {state !== "play" && <button type="button" className="begin" disabled={state === "load"} autoFocus onClick={run}><span>{state === "load" ? "Loading" : "Start"}</span></button>}
      <button type="button" className="skip" onClick={() => close(true)}>Skip</button>
    </div>
  );
}
