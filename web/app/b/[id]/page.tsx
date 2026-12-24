import type { Metadata } from "next";
import Link from "next/link";
import { notFound } from "next/navigation";
import { CopyCode, CopyLink, CopyScript, Download } from "../../../components/code-buttons";
import { Viewer } from "../../../components/viewer";
import { FREE_HEIGHT, TYPES, type Entry } from "../../../lib/facts";
import { hex, number, picture } from "../../../lib/links";
import { angles } from "../../../lib/pictures";
import { catalog } from "../../../lib/server-catalog";
import { list } from "../../../lib/site";

/** Every build page is made the first time someone opens it, and again when a build is added, changed or taken off. */
export const revalidate = 86400;
export const generateStaticParams = () => [];
type Props = { params: Promise<{ id: string }> };
const find = async (p: Props["params"]) => { const id = (await p).id.toUpperCase(), all = await list(); return { all, e: all.find((x) => x.id === id) }; };

export async function generateMetadata({ params }: Props): Promise<Metadata> {
  const { e } = await find(params);
  if (!e) return { title: "No such build" };
  const description = `${number(e.blocks)} blocks, ${e.size[0]} wide, ${e.size[1]} high, ${e.size[2]} long. Look at it in 3D and copy its code.`;
  return { title: e.title, description, openGraph: { title: e.title, description }, twitter: { card: "summary_large_image" } };
}

/** What someone should know before building it. */
function notes(e: Entry): string[] {
  const out: string[] = [], pass = e.uses.filter(([n]) => catalog.blocks[n]?.[1] === "GamePasses"), lost = e.painted - e.colored;
  if (pass.length) out.push(`Needs a gamepass: ${pass.map(([n, c]) => `${catalog.blocks[n][0].trim()} (${number(c)})`).join(", ")}. The script leaves those blocks out.`);
  if (e.size[1] > FREE_HEIGHT) out.push(`It is ${e.size[1]} blocks high. A plot goes up to ${FREE_HEIGHT} without the Extra build height pass.`);
  if (lost > 0.1 * e.blocks) out.push(e.colored ? `${number(lost)} painted blocks were saved without their color.` : "It was saved without its paint, so it comes out in the plain block colors.");
  if (!e.spawned && (e.uses.find(([n]) => n === "CompressionBlock")?.[1] ?? 0) > 20) out.push("This is how it stands on the plot. Its compress blocks pull it into shape when it spawns.");
  return out;
}

const same = (all: Entry[], e: Entry) => all.filter((x) => x.id !== e.id && x.type === e.type).sort((a, b) => Math.abs(Math.log(a.blocks / e.blocks)) - Math.abs(Math.log(b.blocks / e.blocks))).slice(0, 4);

export default async function BuildPage({ params }: Props) {
  const { all, e } = await find(params);
  if (!e) notFound();
  const names = Object.keys(catalog.blocks), look = notes(e), more = same(all, e);
  return (
    <article className="build">
      <Viewer id={e.id} rev={e.rev} flat={angles(e.type, e.size).a.height > 30} poster={picture(e.id, e.rev, e.spawned ? "s" : "a")} />
      <div className="side">
        <p className="back"><Link href="/">All builds</Link> <Link href={`/?type=${e.type}`}>{TYPES[e.type]}</Link></p>
        <h1>{e.title}</h1>
        <table className="block-facts">
          <tbody>
            <tr><th scope="row">Blocks</th><td>{number(e.blocks)} of {e.uses.length} kinds</td></tr>
            <tr><th scope="row">Size</th><td>{e.size[0]} wide, {e.size[1]} high, {e.size[2]} long</td></tr>
            <tr><th scope="row">Paint</th><td>{e.colored ? `${number(e.colored)} painted blocks` : "Not in the code"}</td></tr>
            <tr><th scope="row">Settings</th><td>{e.settings ? `Saved for ${number(e.settings)} blocks` : "Not in the code"}</td></tr>
          </tbody>
        </table>
        <div className="acts">
          <CopyCode id={e.id} rev={e.rev} />
          <div className="pair"><CopyLink id={e.id} /><Download id={e.id} rev={e.rev} title={e.title} /></div>
        </div>
        {look.length > 0 && <ul className="know">{look.map((t) => <li key={t}>{t}</li>)}</ul>}
        <section className="how">
          <h2>Build it</h2>
          <ol>
            <li>Join Plane Crazy and run the script. <CopyScript /></li>
            <li>In Skyprint open Library and press Import.</li>
            <li>Paste the code, then press Build.</li>
          </ol>
          <p>You can also pick it on the Website tab in Skyprint, without a code.</p>
        </section>
      </div>
      <section className="uses">
        <h2>Blocks you need</h2>
        <ul>{e.uses.map(([n, c]) => { const i = names.indexOf(n); return <li key={n}><i style={i >= 0 ? { backgroundPosition: `${((i % 16) / 15) * 100}% ${(Math.floor(i / 16) / 18) * 100}%` } : undefined} aria-hidden /><b>{number(c)}</b><span>{(catalog.blocks[n]?.[0] ?? n).trim()}</span></li>; })}</ul>
        {e.colored > 0 && <><h2>Main colors</h2><ul className="colors">{e.colors.map(([c, s]) => <li key={c}><i style={{ background: hex(c) }} aria-hidden /><b>{s}%</b><span>{hex(c)}</span></li>)}</ul></>}
      </section>
      {more.length > 0 && <section className="more"><h2>More like this</h2><div>{more.map((m) => <Link key={m.id} href={`/b/${m.id}`} prefetch={false}><img src={picture(m.id, m.rev, m.spawned ? "s" : "a")} alt="" width={720} height={540} loading="lazy" /><b>{m.title}</b><span>{number(m.blocks)} blocks</span></Link>)}</div></section>}
    </article>
  );
}
