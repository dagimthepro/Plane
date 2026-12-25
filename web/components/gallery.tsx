"use client";
import Link from "next/link";
import { useRouter } from "next/navigation";
import { useCallback, useDeferredValue, useEffect, useMemo, useRef, useState } from "react";
import { TYPES, type Entry, type Type } from "../lib/facts.ts";
import { number, picture } from "../lib/links.ts";
import { SKIES, lay, skyVars, type SkyName } from "../lib/sky.ts";
import { CopyButton, PASTE } from "./copy-button";
import { calm, hasWebGL, loadBuild, loadCatalog } from "./data";
import { shortCode } from "../lib/shortcode.ts";
import { Heart, useSaved } from "./saved";
import type { Turning } from "./turning";

export type Item = Entry & { flat: boolean; sky: SkyName; olds: number };
type View = "a" | "b" | "s";
type Sort = "new" | "big" | "small" | "name";
const SORTS: Record<Sort, string> = { new: "Newest first", big: "Most blocks", small: "Fewest blocks", name: "Name, A to Z" };
const SIZES: [string, string, number, number][] = [["", "Any size", 0, 1e9], ["s", "Up to 300 blocks", 0, 300], ["m", "300 to 1,000", 301, 1000], ["l", "1,000 to 3,000", 1001, 3000], ["xl", "Over 3,000", 3001, 1e9]];
const HAS = { paint: "Paint", settings: "Settings", spawned: "Spawned" } as const, WHAT = { paint: "Only builds with their paint", settings: "Only builds with settings, for motors and so on", spawned: "Only builds that also show how they look when they are spawned" } as const;
type Has = keyof typeof HAS;
const has: Record<Has, (e: Entry) => boolean> = { paint: (e) => e.colored > 0, settings: (e) => e.settings > 0, spawned: (e) => e.spawned };
const SHORT: Partial<Record<Type, string>> = { helicopter: "Helis", car: "Cars" };
/** how many are on the page at first: the big one and three rows */
const START = 14;
const FLIES = new Set<Type>(["plane", "helicopter"]);

/** Every word of the search has to be somewhere in the title, the kind or the names of the blocks it uses. */
const matches = (e: Entry, words: string[], names: Record<string, string>) => {
  const text = `${e.title} ${TYPES[e.type]} ${e.id}`.toLowerCase();
  return words.every((w) => text.includes(w) || e.uses.some(([n]) => (names[n] ?? n).toLowerCase().includes(w)));
};

export function Gallery({ items, pick, names }: { items: Item[]; pick?: string; names: Record<string, string> }) {
  const [q, setQ] = useState(""), [type, setType] = useState<Type | "">(""), [size, setSize] = useState(""), [sort, setSort] = useState<Sort>("new"), [need, setNeed] = useState<Has[]>([]), [mine, setMine] = useState(false), [all, setAll] = useState(false);
  const saved = useSaved(), router = useRouter(), search = useRef<HTMLInputElement>(null), ready = useRef(false);
  useEffect(() => { // the address keeps what was chosen, so a link shows the same builds
    const p = new URLSearchParams(location.search);
    setQ(p.get("q") ?? ""); setType((p.get("type") as Type) in TYPES ? (p.get("type") as Type) : ""); setSize(p.get("size") ?? ""); setSort((p.get("sort") as Sort) in SORTS ? (p.get("sort") as Sort) : "new");
    setNeed((p.get("has") ?? "").split(",").filter((h): h is Has => h in HAS));
    if (["q", "type", "size", "sort", "has"].some((k) => p.has(k)) && !location.hash) document.getElementById("builds")?.scrollIntoView();
    const key = (e: KeyboardEvent) => { if (e.key === "/" && !/input|textarea|select/i.test((e.target as HTMLElement).tagName)) { e.preventDefault(); search.current?.focus(); } };
    addEventListener("keydown", key);
    return () => removeEventListener("keydown", key);
  }, []);
  useEffect(() => {
    if (!ready.current) { ready.current = true; return; }
    const p = new URLSearchParams();
    if (q) p.set("q", q); if (type) p.set("type", type); if (size) p.set("size", size); if (sort !== "new") p.set("sort", sort); if (need.length) p.set("has", need.join(","));
    history.replaceState(null, "", (p.size ? `?${p}` : location.pathname) + location.hash);
  }, [q, type, size, sort, need]);

  const words = useDeferredValue(q).toLowerCase().split(/\s+/).filter(Boolean).join(" ");
  const found = useMemo(() => {
    const [, , lo, hi] = SIZES.find((s) => s[0] === size) ?? SIZES[0], w = words.split(" ").filter(Boolean);
    return items.filter((e) => e.blocks >= lo && e.blocks <= hi && need.every((h) => has[h](e)) && (!mine || saved.ids.includes(e.id)) && matches(e, w, names));
  }, [items, words, size, need, names, mine, saved.ids]);
  const counts = useMemo(() => { const c = new Map<Type, number>(); for (const e of found) c.set(e.type, (c.get(e.type) ?? 0) + 1); return c; }, [found]);
  const shown = useMemo(() => {
    const l = type ? found.filter((e) => e.type === type) : [...found];
    return l.sort(sort === "big" ? (a, b) => b.blocks - a.blocks : sort === "small" ? (a, b) => a.blocks - b.blocks : sort === "name" ? (a, b) => a.title.localeCompare(b.title) : (a, b) => b.added - a.added);
  }, [found, type, sort]);
  const kinds = useMemo(() => (Object.keys(TYPES) as Type[]).filter((t) => items.some((e) => e.type === t)), [items]);
  const plain = !q && !type && !size && !need.length && !mine, first = plain && sort === "new" ? items.find((e) => e.id === pick) : undefined;
  const reset = () => { setQ(""); setType(""); setSize(""); setNeed([]); setSort("new"); setMine(false); };
  const live = useLive(), rest = shown.filter((e) => e !== first), cut = plain && !all && rest.length > START ? START - 1 : rest.length, keeps = items.some((e) => saved.ids.includes(e.id));

  return (
    <section className="builds" id="builds" aria-label="Builds">
      <div className="find">
        <h2>{items.length} builds</h2>
        <div className="searchbox">
          <svg viewBox="0 0 24 24" width="22" height="22" aria-hidden><circle cx="10.5" cy="10.5" r="6.5" fill="none" stroke="currentColor" strokeWidth="2.4" /><path d="M15.5 15.5L21 21" stroke="currentColor" strokeWidth="2.6" strokeLinecap="round" /></svg>
          <input ref={search} type="search" value={q} placeholder="Search builds or blocks" aria-label="Search builds or blocks" onChange={(e) => setQ(e.target.value)} onKeyDown={(e) => { if (e.key === "Escape") { setQ(""); e.currentTarget.blur(); } }} />
          <kbd aria-hidden>/</kbd>
        </div>
        <button type="button" className="line lucky" onClick={() => { const l = shown.length ? shown : items; router.push(`/b/${l[Math.floor(Math.random() * l.length)].id}`); }}><svg viewBox="0 0 24 24" width="21" height="21" aria-hidden><path d="M3 7h4l10 10h4M3 17h4l3-3M14 10l3-3h4M18 4l3 3-3 3M18 14l3 3-3 3" fill="none" stroke="currentColor" strokeWidth="2.2" strokeLinejoin="round" strokeLinecap="round" /></svg>Surprise me</button>
      </div>
      <div className="bar">
        <div className="chips" role="group" aria-label="Kind of build">
          <button type="button" aria-pressed={!type && !mine} onClick={() => { setType(""); setMine(false); }}>All</button>
          {keeps && <button type="button" className="kept" aria-pressed={mine} onClick={() => setMine(!mine)}><svg viewBox="0 0 24 24" width="16" height="16" aria-hidden><path d="M12 20.5C5.6 15.9 3 12.7 3 9.2 3 6.5 5.1 4.5 7.6 4.5c1.8 0 3.4 1 4.4 2.7 1-1.7 2.6-2.7 4.4-2.7C18.9 4.5 21 6.5 21 9.2c0 3.5-2.6 6.7-9 11.3z" fill="currentColor" /></svg><span className="sr">Saved</span><b>{items.filter((e) => saved.ids.includes(e.id)).length}</b></button>}
          {kinds.map((t) => <button type="button" key={t} aria-pressed={type === t} disabled={!counts.get(t) && type !== t} onClick={() => setType(type === t ? "" : t)}>{SHORT[t] ?? TYPES[t]} <b>{counts.get(t) ?? 0}</b></button>)}
        </div>
        <div className="picks">
          <div className="ticks">{(Object.keys(HAS) as Has[]).filter((h) => items.some(has[h])).map((h) => <label key={h} className="tick" title={WHAT[h]}><input type="checkbox" checked={need.includes(h)} onChange={() => setNeed(need.includes(h) ? need.filter((x) => x !== h) : [...need, h])} />{HAS[h]}</label>)}</div>
          <label><span className="sr">Size</span><select value={size} onChange={(e) => setSize(e.target.value)}>{SIZES.map(([k, l]) => <option key={k} value={k}>{l}</option>)}</select></label>
          <label><span className="sr">Order</span><select value={sort} onChange={(e) => setSort(e.target.value as Sort)}>{(Object.keys(SORTS) as Sort[]).map((k) => <option key={k} value={k}>{SORTS[k]}</option>)}</select></label>
        </div>
      </div>
      {!plain && <p className="result" role="status">{shown.length} of {items.length} builds <button type="button" className="inline" onClick={reset}>Show all of them</button></p>}
      {shown.length ? (
        <div className="wall">
          {first && <Pick item={first} />}
          {rest.slice(0, cut).map((e, i) => <Card key={e.id} item={e} eager={i < 6} live={live} saved={saved} />)}
        </div>
      ) : <div className="none"><p>{items.length ? "No build matches that." : "No builds here yet. They show up as soon as one is saved in the Skyprint library."}</p></div>}
      {cut < rest.length && <button type="button" className="line everything" onClick={() => setAll(true)}>Show all {items.length} builds</button>}
    </section>
  );
}

const angleOf = (e: Item, back = false) => ({ side: 38 + (back ? 180 : 0), height: e.flat ? 40 : 24 });
const viewsOf = (e: Entry): [View, string][] => (e.spawned ? [["s", "Spawned"], ["a", "Parked"]] : [["a", "Front"], ["b", "Back"]]);
const sizeOf = (e: Entry) => `${number(e.blocks)} blocks, ${e.size[0]} × ${e.size[1]} × ${e.size[2]}`;
const c = (v: number) => `${Math.round(v * 100) / 100}cqw`;

/** The sky, the block count and the build in front of it. */
function Scene({ e, view, l, eager, children }: { e: Item; view: [View, string]; l: ReturnType<typeof lay>; eager?: boolean; children?: React.ReactNode }) {
  return (
    <>
      <span className="count" aria-hidden style={{ fontSize: c(l.size), top: c(l.number) }}>{l.text}</span>
      <span className="shade" aria-hidden style={{ width: c(l.span * 0.94), top: c(l.foot - 2.5) }} />
      <span className="shot" style={{ width: c(l.w), left: c(l.left), top: c(l.top) }}><img src={picture(e.id, e.rev, view[0])} alt={`${e.title}, ${view[1].toLowerCase()}`} width={720} height={540} loading={eager ? "eager" : "lazy"} decoding="async" fetchPriority={eager ? "high" : undefined} />{children}</span>
    </>
  );
}

type Live = ReturnType<typeof useLive>;
/** One 3D canvas for all posters: it moves to the one the mouse is on. */
function useLive() {
  const turning = useRef<Turning>(undefined), canvas = useRef<HTMLCanvasElement>(undefined), wait = useRef<ReturnType<typeof setTimeout>>(undefined), now = useRef("");
  const leave = useCallback(() => {
    clearTimeout(wait.current);
    now.current = "";
    turning.current?.stop();
    const c = canvas.current;
    if (c) { c.classList.remove("on"); c.parentElement?.classList.remove("live"); }
  }, []);
  const enter = useCallback((e: Item, box: HTMLElement, view: View, zoom: number) => {
    leave();
    if (calm()) return;
    now.current = e.id + view;
    wait.current = setTimeout(async () => {
      try {
        const [cat, build, mod] = await Promise.all([loadCatalog(), loadBuild(e.id, e.rev), import("./turning")]);
        if (now.current !== e.id + view) return;
        if (!canvas.current) {
          if (!hasWebGL()) return;
          canvas.current = document.createElement("canvas");
          canvas.current.className = "live3d";
          turning.current = new mod.Turning(canvas.current, cat);
        }
        const c = canvas.current;
        c.classList.remove("on");
        box.append(c);
        turning.current!.play(build, angleOf(e, view === "b"), view === "s", () => { c.classList.add("on"); box.classList.add("live"); }, zoom);
      } catch { /* the picture stays */ }
    }, 160);
  }, [leave]);
  useEffect(() => () => { leave(); turning.current?.dispose(); canvas.current?.remove(); }, [leave]);
  return { enter, leave };
}

/** A few posters without the search around them. */
export function Posters({ items }: { items: Item[] }) {
  const live = useLive(), saved = useSaved();
  return <div className="wall">{items.map((e) => <Card key={e.id} item={e} eager={false} live={live} saved={saved} />)}</div>;
}

const CopyIcon = () => <svg viewBox="0 0 24 24" width="19" height="19" aria-hidden><path d="M8 8V4h12v12h-4M4 8h12v12H4z" fill="none" stroke="currentColor" strokeWidth="2.2" strokeLinejoin="round" /></svg>;

function Card({ item: e, eager, live, saved }: { item: Item; eager: boolean; live: Live; saved: ReturnType<typeof useSaved> }) {
  const views = viewsOf(e), [turned, turn] = useState(false), root = useRef<HTMLElement>(null), [main, other] = turned ? [views[1], views[0]] : views;
  const l = lay(e.box?.[main[0]], e.blocks, { wide: 90, tall: 62, foot: FLIES.has(e.type) && main[0] === "s" ? 92 : 99, cap: 37, top: 9 });
  const go = () => { const box = root.current?.querySelector<HTMLElement>(".shot"); if (box) live.enter(e, box, main[0], Math.max(1, l.w / 92)); };
  return (
    <article ref={root} className="poster" style={skyVars(SKIES[e.sky]) as React.CSSProperties} onPointerEnter={(p) => p.pointerType === "mouse" && go()} onPointerLeave={live.leave}>
      <Link href={`/b/${e.id}`} className="scene" prefetch={false} onFocus={(f) => f.currentTarget.matches(":focus-visible") && go()} onBlur={live.leave}>
        <Scene e={e} view={main} l={l} eager={eager} />
        <span className="name"><b>{e.title}</b><span>{sizeOf(e)}</span></span>
      </Link>
      <Heart id={e.id} title={e.title} on={saved.ids.includes(e.id)} flip={saved.flip} />
      <button type="button" className="mini" onClick={() => { turn(!turned); live.leave(); }} aria-label={`Show ${e.title}: ${other[1].toLowerCase()}`}>
        <img src={picture(e.id, e.rev, other[0])} alt="" width={720} height={540} loading="lazy" decoding="async" />
        <span>{other[1]}</span>
      </button>
      <CopyButton className="quick" get={() => shortCode(e.id)} note={PASTE} label={`Copy the code of ${e.title}`} done={<CopyIcon />}><CopyIcon /><span>Copy code</span></CopyButton>
    </article>
  );
}

/** The big one at the top: turns by itself, and by hand. */
function Pick({ item: e }: { item: Item }) {
  const root = useRef<HTMLElement>(null), view: [View, string] = viewsOf(e)[0], l = lay(e.box?.[view[0]], e.blocks, { wide: 62, tall: 42, foot: 51, cap: 27, top: 6, at: 54 });
  useEffect(() => {
    const box = root.current?.querySelector<HTMLElement>(".shot");
    if (calm() || !box || !hasWebGL()) return;
    let t: Turning | undefined, gone = false, resume = () => {};
    const c = document.createElement("canvas");
    c.className = "live3d";
    const see = new IntersectionObserver(([x]) => { if (!t || gone) return; if (x.isIntersecting && !document.hidden) resume(); else t.stop(); });
    const come = new IntersectionObserver(([x]) => {
      if (!x.isIntersecting) return;
      come.disconnect();
      Promise.all([loadCatalog(), loadBuild(e.id, e.rev), import("./turning")]).then(([cat, build, mod]) => {
        if (gone) return;
        t = new mod.Turning(c, cat, 2048);
        box.append(c);
        resume = () => t!.play(build, angleOf(e), view[0] === "s", () => { c.classList.add("on"); box.classList.add("live"); }, Math.max(1, l.w / 62));
        see.observe(box);
      }).catch(() => {});
    }, { rootMargin: "500px" });
    come.observe(box);
    return () => { gone = true; see.disconnect(); come.disconnect(); t?.dispose(); c.remove(); };
  }, [e]); // eslint-disable-line react-hooks/exhaustive-deps
  return (
    <article ref={root} className="poster pick" style={skyVars(SKIES[e.sky]) as React.CSSProperties}>
      <Link href={`/b/${e.id}`} className="scene">
        <Scene e={e} view={view} l={l} eager />
        <span className="name"><i>Today&apos;s pick</i><b>{e.title}</b><span>{sizeOf(e)}</span></span>
      </Link>
      <CopyButton className="quick" get={() => shortCode(e.id)} note={PASTE} label={`Copy the code of ${e.title}`}><CopyIcon /><span>Copy code</span></CopyButton>
    </article>
  );
}
