import { Gallery, type Item } from "../components/gallery";
import { Intro } from "../components/intro";
import type { Entry } from "../lib/facts";
import { picture } from "../lib/links";
import { angles } from "../lib/pictures";
import { catalog } from "../lib/server-catalog";
import { list } from "../lib/site";

export const revalidate = 3600;

/** A different build every day: painted ones with enough blocks to be worth a look. */
function todaysPick(all: Entry[]): string | undefined {
  const good = all.filter((e) => e.blocks >= 300 && angles(e.type, e.size).a.height < 30 && (e.spawned || (e.colored > e.blocks * 0.4 && (e.uses.find(([n]) => n === "CompressionBlock")?.[1] ?? 0) < e.blocks * 0.15))), from = good.length ? good : all;
  return from.length ? [...from].sort((a, b) => (a.id < b.id ? -1 : 1))[Math.floor(Date.now() / 86400000) % from.length].id : undefined;
}

const STAR = "ED023519"; // the build that the intro is made with
/** covers the page until the intro has loaded, for someone who has not seen it in this visit */
const COVER = `try{if((!sessionStorage.getItem("skyprint-intro")||/[?&]intro/.test(location.search))&&!matchMedia("(prefers-reduced-motion: reduce)").matches)document.documentElement.classList.add("intro-on")}catch(e){}`;

/** Four builds of different kinds for the end of the intro, the bigger ones first. */
function cuts(all: Entry[]) {
  const best = new Map<string, Entry>(), worth = (e: Entry) => (e.spawned ? 4 : 1) * (e.colored > e.blocks * 0.3 ? 2 : 1) * Math.min(1500, e.blocks) * ((e.uses.find(([n]) => n === "CompressionBlock")?.[1] ?? 0) > e.blocks * 0.2 && !e.spawned ? 0.3 : 1) * (e.type === "building" || e.type === "other" ? 0.2 : 1);
  for (const e of all) if (e.id !== STAR && angles(e.type, e.size).a.height < 30 && worth(e) > (best.has(e.type) ? worth(best.get(e.type)!) : 0)) best.set(e.type, e);
  return [...best.values()].sort((a, b) => worth(b) - worth(a)).slice(0, 4).map((e) => ({ src: picture(e.id, e.rev, e.spawned ? "s" : "a"), title: e.title }));
}

export default async function Home() {
  const all = await list(), items: Item[] = all.map((e) => ({ ...e, flat: angles(e.type, e.size).a.height > 30 }));
  const names = Object.fromEntries([...new Set(all.flatMap((e) => e.uses.map(([n]) => n)))].map((n) => [n, catalog.blocks[n]?.[0] ?? n]));
  return <><script dangerouslySetInnerHTML={{ __html: COVER }} /><Intro cuts={cuts(all)} /><Gallery items={items} pick={todaysPick(all)} names={names} /></>;
}
