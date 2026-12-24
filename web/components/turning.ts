"use client";
// The build on a card (and the big one at the top) that turns in 3D.
import { frame, type Angle } from "../lib/assemble.ts";
import type { Catalog } from "../lib/catalog.ts";
import type { Build } from "../lib/codec.ts";
import { Stage, type Eye } from "./stage.ts";

/** The eye a picture was made from. */
export function pictureEye(stage: Stage, a: Angle, spawned: boolean): Eye {
  const v = frame(spawned && stage.flying ? stage.flying : stage.parts!, stage.head, a, 4 / 3);
  return { side: a.side, height: a.height, dist: Math.hypot(v.eye[0] - v.target[0], v.eye[1] - v.target[1], v.eye[2] - v.target[2]), target: v.target };
}
const mix = (a: number, b: number, t: number) => a + (b - a) * t;
export const ease = (t: number) => (t <= 0 ? 0 : t >= 1 ? 1 : t * t * (3 - 2 * t));

/** Turns a build round and round, starting from the very picture it takes the place of. */
export class Turning {
  readonly stage: Stage;
  private running = 0;
  private from?: Eye;
  private start = 0;
  private side = 0;
  private last = 0;
  constructor(canvas: HTMLCanvasElement, cat: Catalog, shadow = 1024) { this.stage = new Stage(canvas, cat, { shadow }); }

  /** `zoom`: how much further away it ends (for a canvas that is wider than what one sees of it) */
  play(build: Build, a: Angle, spawned: boolean, onFirst?: () => void, zoom = 1) {
    this.stop();
    const s = this.stage;
    s.show(build);
    s.u.uMorph.value = spawned && s.flying ? 1 : 0;
    this.from = pictureEye(s, a, spawned);
    this.side = a.side;
    this.start = this.last = performance.now();
    const step = (now: number) => {
      const c = s.canvas, w = c.clientWidth, h = c.clientHeight, ratio = Math.min(2, devicePixelRatio || 1);
      if (w && h) {
        if (c.width !== Math.round(w * ratio) || c.height !== Math.round(h * ratio)) s.size(w, h, ratio);
        const t = (now - this.start) / 1000, k = ease(t / 1.6), end = s.turntable(this.side, a.height, w / h, 1.07 * zoom);
        this.side += Math.min(0.1, (now - this.last) / 1000) * 26 * ease(t / 0.9);
        s.render({ side: this.side, height: mix(this.from!.height, end.height, k), dist: mix(this.from!.dist, end.dist, k), target: [0, 1, 2].map((i) => mix(this.from!.target[i], end.target[i], k)) as [number, number, number] });
        onFirst?.();
        onFirst = undefined;
      }
      this.last = now;
      this.running = requestAnimationFrame(step);
    };
    this.running = requestAnimationFrame(step);
  }
  stop() { cancelAnimationFrame(this.running); this.running = 0; }
  dispose() { this.stop(); this.stage.dispose(); }
}
