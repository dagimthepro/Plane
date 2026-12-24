// The picture that shows up when a link to the site is shared.
import { readFile } from "node:fs/promises";
import { join } from "node:path";
import { ImageResponse } from "next/og";

export const CARD = { width: 1200, height: 630 };
const font = (weight: 600 | 900) => readFile(join(process.cwd(), `assets/titillium-${weight}.woff`));

export async function shareCard(title: string, below: string, png: Buffer) {
  const [heavy, bold] = await Promise.all([font(900), font(600)]);
  const paper = "linear-gradient(rgba(143,195,224,.2) 1px, transparent 1px), linear-gradient(90deg, rgba(143,195,224,.2) 1px, transparent 1px)";
  return new ImageResponse(
    <div style={{ width: "100%", height: "100%", display: "flex", position: "relative", backgroundColor: "#0e4166", backgroundImage: paper, backgroundSize: "70px 70px", color: "#eef7fc", fontFamily: "Titillium" }}>
      <img alt="" src={`data:image/png;base64,${png.toString("base64")}`} width={600} height={450} style={{ position: "absolute", right: 36, top: 5 }} />
      <div style={{ position: "absolute", left: 56, top: 44, display: "flex", fontSize: 40, fontWeight: 900, color: "#ffd54a" }}>Skyprint</div>
      <div style={{ position: "absolute", left: 0, right: 0, bottom: 0, height: 170, padding: "0 56px", display: "flex", flexDirection: "column", justifyContent: "center", backgroundColor: "#07243a", borderTop: "2px solid #3a7ba6" }}>
        <div style={{ display: "flex", fontSize: title.length > 26 ? 56 : 76, fontWeight: 900, lineHeight: 1.05, letterSpacing: "-0.02em" }}>{title}</div>
        <div style={{ display: "flex", fontSize: 32, fontWeight: 600, color: "#b4d3e6", marginTop: 4 }}>{below}</div>
      </div>
    </div>,
    { ...CARD, fonts: [{ name: "Titillium", data: heavy, weight: 900, style: "normal" }, { name: "Titillium", data: bold, weight: 600, style: "normal" }] },
  );
}
