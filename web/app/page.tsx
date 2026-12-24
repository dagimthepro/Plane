import { Gallery, type Item } from "../components/gallery";
import { Hero } from "../components/hero";
import { Intro } from "../components/intro";
import { Steps } from "../components/steps";
import Link from "next/link";
import { connected, settings } from "../lib/discord";
import { newerOf, type Entry } from "../lib/facts";
import { angles } from "../lib/pictures";
import { catalog } from "../lib/server-catalog";
import { list, withBox } from "../lib/site";
import { skyOf } from "../lib/sky";

export const revalidate = 3600;

/** A different build every day: painted ones with enough blocks to be worth a look. */
function todaysPick(all: Entry[]): string | undefined {
  const good = all.filter((e) => e.blocks >= 300 && angles(e.type, e.size).a.height < 30 && (e.spawned || (e.colored > e.blocks * 0.4 && (e.uses.find(([n]) => n === "CompressionBlock")?.[1] ?? 0) < e.blocks * 0.15))), from = good.length ? good : all;
  return from.length ? [...from].sort((a, b) => (a.id < b.id ? -1 : 1))[Math.floor(Date.now() / 86400000) % from.length].id : undefined;
}

/** covers the page until the intro has loaded, for someone who has not seen it in this visit */
const COVER = `try{if(((!sessionStorage.getItem("skyprint-intro")&&!location.hash)||/[?&]intro/.test(location.search))&&!matchMedia("(prefers-reduced-motion: reduce)").matches)document.documentElement.classList.add("intro-on")}catch(e){}`;

export default async function Home() {
  const all = await list(), bot = await settings().catch(() => null), open = connected(bot) && bot.people, newer = newerOf(all), heads = await Promise.all(all.filter((e) => !newer.has(e.id)).map(withBox));
  const items: Item[] = heads.map((e) => ({ ...e, flat: angles(e.type, e.size).a.height > 30, sky: skyOf(e), olds: [...newer.values()].filter((id) => id === e.id).length }));
  const names = Object.fromEntries([...new Set(heads.flatMap((e) => e.uses.map(([n]) => n)))].map((n) => [n, catalog.blocks[n]?.[0] ?? n]));
  return <>
    <script dangerouslySetInnerHTML={{ __html: COVER }} /><Intro /><Hero count={items.length} /><Steps /><Gallery items={items} pick={todaysPick(heads)} names={names} />
    {open && <section className="yours"><h2>Put yours here</h2><p>Save a build in Skyprint with the tick <b>Put it on the website</b>, or paste its code. It shows up here when it was looked at and taken.</p><Link href="/open" className="main">Paste a code</Link></section>}
  </>;
}
