// The picture that shows up when a link to a build is shared, and in Discord: its poster, lying down.
import { readFile } from "node:fs/promises";
import { join } from "node:path";
import { ImageResponse } from "next/og";
import type { Entry } from "./facts.ts";
import { SKIES, lay, skyOf } from "./sky.ts";

export const CARD = { width: 1200, height: 630 };
const font = (weight: 600 | 900) => readFile(join(process.cwd(), `assets/titillium-${weight}.woff`));

/** `second`: another picture of it for the corner (parked next to spawned, back next to front). */
export async function shareCard(e: Pick<Entry, "id" | "title" | "blocks" | "size" | "colors" | "box">, view: "a" | "b" | "s", png: Buffer, second?: { png: Buffer; label: string }) {
  const [heavy, bold] = await Promise.all([font(900), font(600)]), s = SKIES[skyOf(e)], W = CARD.width / 100, l = lay(e.box?.[view], e.blocks, { wide: 66, tall: 39, foot: 42.5, cap: 25, top: 4, at: 52 });
  const src = (p: Buffer) => `data:image/png;base64,${p.toString("base64")}`;
  return new ImageResponse(
    <div style={{ width: "100%", height: "100%", display: "flex", position: "relative", backgroundImage: `linear-gradient(180deg, ${s.up} 0%, ${s.mid} 44%, ${s.low} 70.8%, ${s.ground} 71%, ${s.deep} 100%)`, color: "#f6f3ff", fontFamily: "Titillium" }}>
      <div style={{ position: "absolute", left: 0, right: 0, top: l.number * W - l.size * W * 0.232, display: "flex", justifyContent: "center", fontSize: l.size * W, fontWeight: 900, lineHeight: 1, color: s.number }}>{l.text}</div>
      <img alt="" src={src(png)} width={l.w * W} height={l.w * W * 0.75} style={{ position: "absolute", left: l.left * W, top: l.top * W }} />
      {second && <div style={{ position: "absolute", right: 0, top: 0, width: 236, height: 196, display: "flex", flexDirection: "column", alignItems: "center", backgroundColor: "rgba(12,9,44,.45)" }}><img alt="" src={src(second.png)} width={208} height={156} /><div style={{ display: "flex", fontSize: 24, fontWeight: 600 }}>{second.label}</div></div>}
      <div style={{ position: "absolute", left: 46, bottom: 34, display: "flex", flexDirection: "column" }}>
        <div style={{ display: "flex", fontSize: e.title.length > 30 ? 50 : 68, fontWeight: 900, lineHeight: 1.08, letterSpacing: "-0.015em" }}>{e.title}</div>
        <div style={{ display: "flex", fontSize: 27, fontWeight: 600, opacity: 0.88 }}>{`${e.size[0]} wide, ${e.size[1]} high, ${e.size[2]} long`}</div>
      </div>
      <div style={{ position: "absolute", right: 46, bottom: 40, display: "flex", fontSize: 40, fontWeight: 900, color: "#ffd54a" }}>Skyprint</div>
    </div>,
    { ...CARD, fonts: [{ name: "Titillium", data: heavy, weight: 900, style: "normal" }, { name: "Titillium", data: bold, weight: 600, style: "normal" }] },
  );
}
