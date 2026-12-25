import type { Metadata } from "next";
import Link from "next/link";
import { notFound } from "next/navigation";
import { CodeLine, CopyCode, CopyLink, CopyScript, Download } from "../../../components/code-buttons";
import { Viewer } from "../../../components/viewer";
import { FREE_HEIGHT, TYPES, newerOf, type Entry } from "../../../lib/facts";
import { Posters } from "../../../components/gallery";
import { SaveBuild } from "../../../components/saved";
import { hex, number, picture } from "../../../lib/links";
import { angles } from "../../../lib/pictures";
import { catalog } from "../../../lib/server-catalog";
import { list, withBox } from "../../../lib/site";
import { skyOf } from "../../../lib/sky";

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

const same = (all: Entry[], e: Entry, leave: Map<string, string>) => all.filter((x) => x.id !== e.id && x.type === e.type && !leave.has(x.id) && leave.get(e.id) !== x.id).sort((a, b) => Math.abs(Math.log(a.blocks / e.blocks)) - Math.abs(Math.log(b.blocks / e.blocks))).slice(0, 4);

export default async function BuildPage({ params }: Props) {
  const { all, e } = await find(params);
  if (!e) notFound();
  const names = Object.keys(catalog.blocks), look = notes(e), newer = newerOf(all), next = all.find((x) => x.id === newer.get(e.id)), olds = all.filter((x) => newer.get(x.id) === e.id);
  const more = (await Promise.all(same(all, e, newer).map(withBox))).map((x) => ({ ...x, flat: angles(x.type, x.size).a.height > 30, sky: skyOf(x), olds: 0 }));
  return (
    <article className="build">
      <Viewer id={e.id} rev={e.rev} flat={angles(e.type, e.size).a.height > 30} poster={picture(e.id, e.rev, e.spawned ? "s" : "a")} sky={skyOf(e)} count={e.blocks} />
      <div className="side">
        <p className="back"><Link href="/#builds">All builds</Link> <Link href={`/?type=${e.type}`}>{TYPES[e.type]}</Link></p>
        <h1>{e.title}</h1>
        <dl className="facts">
          <dt>Blocks</dt><dd>{number(e.blocks)} of {e.uses.length} kinds</dd>
          <dt>Size</dt><dd>{e.size[0]} wide, {e.size[1]} high, {e.size[2]} long</dd>
          <dt>Paint</dt><dd>{e.colored ? `${number(e.colored)} painted blocks` : "Not in the code"}</dd>
          <dt>Settings</dt><dd>{e.settings ? `Saved for ${number(e.settings)} blocks` : "Not in the code"}</dd>
        </dl>
        <div className="acts">
          <CodeLine id={e.id} />
          <CopyCode id={e.id} />
          <div className="pair"><CopyLink id={e.id} /><Download id={e.id} rev={e.rev} title={e.title} /></div>
          <SaveBuild id={e.id} title={e.title} />
          <Link className="edit-link" href={`/b/${e.id}/edit`}>Change it before you build — remove blocks, set keys and settings</Link>
        </div>
        {next && <ul className="know"><li>This is an older version. The newest one is <Link href={`/b/${next.id}`}>{next.title} with {number(next.blocks)} blocks</Link>.</li></ul>}
        {olds.length > 0 && <div className="olds" aria-label="Older versions of this build">{olds.map((o) => <Link key={o.id} href={`/b/${o.id}`} prefetch={false}>Older version, {number(o.blocks)} blocks</Link>)}</div>}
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
        <div className="strip" aria-hidden>{e.colors.map(([c, s]) => <i key={c} style={{ flexGrow: s, background: hex(c) }} />)}</div>
      </section>
      {more.length > 0 && <section className="more"><h2>More like this</h2><Posters items={more} /></section>}
    </article>
  );
}
