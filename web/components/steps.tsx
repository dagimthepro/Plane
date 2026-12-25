"use client";
// What the script does, in four films: the first is drawn from the window's own code, the others are from the game. One plays after the other; a click jumps to it.
import { useEffect, useRef, useState } from "react";
import { calm } from "./data";

const STEPS: { name: string; film: string; v?: number; text: string; what: string }[] = [
  { name: "Pick it", film: "pick", v: 3, text: "Choose a build in the Skyprint window, or bring a code from this page.", what: "The Skyprint window: a build is picked and Build is pressed" },
  { name: "Build it", film: "build", text: "The script places every block by itself. This one is 409 blocks, and none were missed.", what: "A jet goes up on a plot block by block, sped up" },
  { name: "Paint it", film: "paint", text: "Copy colors makes it look like the original: 507 parts in half a minute.", what: "The same jet gets its colors, sped up" },
  { name: "Fly it", film: "fly", text: "Copy settings sets the motors, lights and hinges. Get in and take off.", what: "The jet flies low over the snow" },
];

export function Steps() {
  const [at, set] = useState(0), [near, come] = useState(false), root = useRef<HTMLDivElement>(null), films = useRef<(HTMLVideoElement | null)[]>([]), bar = useRef<HTMLElement>(null), seen = useRef(false);
  useEffect(() => {
    const close = new IntersectionObserver(([e]) => { if (e.isIntersecting) { come(true); close.disconnect(); } }, { rootMargin: "600px" }), watch = new IntersectionObserver(([e]) => { seen.current = e.isIntersecting; const f = films.current.find((v) => v?.dataset.on === "1"); if (!f || calm()) return; if (seen.current) f.play().catch(() => {}); else f.pause(); }, { threshold: 0.25 });
    close.observe(root.current!); watch.observe(root.current!);
    return () => { close.disconnect(); watch.disconnect(); };
  }, []);
  useEffect(() => {
    films.current.forEach((f, i) => { if (f && i !== at) f.pause(); });
    const f = films.current[at];
    if (!f || !near) return;
    f.currentTime = 0;
    if (seen.current && !calm()) f.play().catch(() => {});
    let frame = 0;
    const step = () => { if (bar.current && f.duration) bar.current.style.transform = `scaleX(${f.currentTime / f.duration})`; frame = requestAnimationFrame(step); };
    frame = requestAnimationFrame(step);
    return () => cancelAnimationFrame(frame);
  }, [at, near]);
  return (
    <section className="steps" id="how" ref={root} aria-label="How it works">
      <ol>
        {STEPS.map((s, i) => (
          <li key={s.film} className={i === at ? "on" : ""}>
            <button type="button" aria-pressed={i === at} onClick={() => { set(i); const f = films.current[i]; if (f && i === at) { f.currentTime = 0; f.play().catch(() => {}); } }}>{s.name}</button>
            <p>{s.text}</p>
            <i ref={i === at ? bar : undefined} aria-hidden />
          </li>
        ))}
      </ol>
      <div className="screen">
        {STEPS.map((s, i) => (
          <video key={s.film} ref={(v) => { films.current[i] = v; }} className={`${s.film} ${i === at ? "on" : ""}`} data-on={i === at ? "1" : "0"} muted playsInline preload={near && (i === at || i === (at + 1) % STEPS.length) ? "auto" : "none"} poster={near ? `/film/${s.film}.webp?${s.v ?? 2}` : undefined} src={near ? `/film/${s.film}.mp4?${s.v ?? 2}` : undefined} aria-label={s.what} onEnded={() => set((i + 1) % STEPS.length)} />
        ))}
      </div>
    </section>
  );
}
