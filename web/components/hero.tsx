"use client";
// The opening: a jet over the evening sea, filmed in the game. One film holds the picture and, below it, the cut-out of the jet,
// so the giant word can stand behind the jet and in front of the sky.
import Link from "next/link";
import { useEffect, useRef } from "react";
import { calm } from "./data";

const VERT = "attribute vec2 p; varying vec2 v; void main() { v = vec2(p.x * 0.5 + 0.5, 0.5 - p.y * 0.5); gl_Position = vec4(p, 0.0, 1.0); }";
const FRAG = "precision mediump float; varying vec2 v; uniform sampler2D f; void main() { float a = smoothstep(0.06, 0.94, texture2D(f, vec2(v.x, 0.6667 + v.y * 0.3325)).r); gl_FragColor = vec4(texture2D(f, vec2(v.x, v.y * 0.6660)).rgb * a, a); }";

/** Draws the cut-out part of the film onto a canvas with a clear background. */
function cutter(canvas: HTMLCanvasElement) {
  const gl = canvas.getContext("webgl", { alpha: true, premultipliedAlpha: true, antialias: false });
  if (!gl) return;
  const program = gl.createProgram()!;
  for (const [type, source] of [[gl.VERTEX_SHADER, VERT], [gl.FRAGMENT_SHADER, FRAG]] as const) { const s = gl.createShader(type)!; gl.shaderSource(s, source); gl.compileShader(s); gl.attachShader(program, s); }
  gl.linkProgram(program);
  if (!gl.getProgramParameter(program, gl.LINK_STATUS)) return;
  gl.useProgram(program);
  gl.bindBuffer(gl.ARRAY_BUFFER, gl.createBuffer());
  gl.bufferData(gl.ARRAY_BUFFER, new Float32Array([-1, -1, 3, -1, -1, 3]), gl.STATIC_DRAW);
  gl.enableVertexAttribArray(0);
  gl.bindAttribLocation(program, 0, "p");
  gl.vertexAttribPointer(gl.getAttribLocation(program, "p"), 2, gl.FLOAT, false, 0, 0);
  gl.bindTexture(gl.TEXTURE_2D, gl.createTexture());
  for (const [k, v] of [[gl.TEXTURE_MIN_FILTER, gl.LINEAR], [gl.TEXTURE_MAG_FILTER, gl.LINEAR], [gl.TEXTURE_WRAP_S, gl.CLAMP_TO_EDGE], [gl.TEXTURE_WRAP_T, gl.CLAMP_TO_EDGE]]) gl.texParameteri(gl.TEXTURE_2D, k, v);
  return (film: HTMLVideoElement) => {
    gl.viewport(0, 0, canvas.width, canvas.height);
    gl.texImage2D(gl.TEXTURE_2D, 0, gl.RGB, gl.RGB, gl.UNSIGNED_BYTE, film);
    gl.drawArrays(gl.TRIANGLES, 0, 3);
  };
}

export function Hero({ count }: { count: number }) {
  const root = useRef<HTMLElement>(null), back = useRef<HTMLCanvasElement>(null), front = useRef<HTMLCanvasElement>(null);
  useEffect(() => {
    const r = root.current!, tall = matchMedia("(max-aspect-ratio: 1/1)"), slow = (navigator as { connection?: { saveData?: boolean } }).connection?.saveData;
    if (calm() || slow) return;
    let film: HTMLVideoElement | undefined, frame = 0, seen = true, held = document.documentElement.classList.contains("intro-on"), gone = false;
    const cut = cutter(front.current!), sky = back.current!.getContext("2d", { alpha: false });
    if (!cut || !sky) return;
    const next = () => { if (!film || gone) return; frame = "requestVideoFrameCallback" in film ? film.requestVideoFrameCallback(draw) : requestAnimationFrame(draw); };
    const draw = () => {
      const f = film!, w = f.videoWidth, h = Math.round((f.videoHeight * 2) / 3);
      if (w && f.readyState >= 2) {
        for (const c of [back.current!, front.current!]) if (c.width !== w || c.height !== h) { c.width = w; c.height = h; }
        sky.drawImage(f, 0, 0, w, h, 0, 0, w, h);
        cut(f);
        r.classList.add("moving");
      }
      next();
    };
    const go = () => { if (film && seen && !held && !document.hidden) film.play().catch(() => {}); else film?.pause(); };
    const load = () => {
      film?.pause();
      r.classList.remove("moving");
      film = document.createElement("video");
      film.muted = film.loop = film.playsInline = true;
      film.preload = "auto";
      film.src = `/film/hero${tall.matches ? "-tall" : ""}.mp4?2`;
      next();
      go();
    };
    load();
    const watch = new IntersectionObserver(([e]) => { seen = e.isIntersecting; go(); }), after = () => { held = false; if (film) film.currentTime = 0; go(); }, wait = () => { held = true; go(); };
    watch.observe(r);
    // the letters stand further away than the jet
    const lean = (e: PointerEvent) => { if (e.pointerType !== "mouse") return; r.style.setProperty("--mx", String((e.clientX / innerWidth - 0.5) * 2)); r.style.setProperty("--my", String((e.clientY / innerHeight - 0.5) * 2)); };
    tall.addEventListener("change", load); document.addEventListener("visibilitychange", go); addEventListener("intro-over", after); addEventListener("intro-start", wait); addEventListener("pointermove", lean, { passive: true });
    return () => {
      gone = true; watch.disconnect(); film?.pause(); if (film) { if ("cancelVideoFrameCallback" in film) film.cancelVideoFrameCallback(frame); film.src = ""; } cancelAnimationFrame(frame);
      tall.removeEventListener("change", load); document.removeEventListener("visibilitychange", go); removeEventListener("intro-over", after); removeEventListener("intro-start", wait); removeEventListener("pointermove", lean);
    };
  }, []);
  const still = (part: string) => <picture><source media="(max-aspect-ratio: 1/1)" srcSet={`/film/hero-tall${part}.webp?2`} /><img src={`/film/hero${part}.webp?2`} alt="" fetchPriority="high" /></picture>;
  return (
    <section className="hero" ref={root} aria-label="Skyprint">
      <div className="film">{still("")}<canvas ref={back} /></div>
      <p className="bigword" aria-hidden><span>SKY</span><span>PRINT</span></p>
      <div className="film near">{still("-front")}<canvas ref={front} /></div>
      <div className="say">
        <h1>Copy any build in Plane Crazy</h1>
        <p>Pick one of these {count} builds, copy its code, and the Skyprint script puts it on your plot block by block.</p>
        <div className="row"><Link href="/script" className="main">Get the script</Link><a href="#builds" className="line">See the builds</a></div>
      </div>
      <button type="button" className="replay-intro" onClick={() => dispatchEvent(new Event("intro-again"))}><svg viewBox="0 0 24 24" width="20" height="20" aria-hidden><path d="M7 4.5v15l12-7.5z" fill="currentColor" /></svg>Play the intro</button>
    </section>
  );
}
