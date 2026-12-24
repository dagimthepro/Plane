"use client";
import Link from "next/link";
import { useCallback, useDeferredValue, useEffect, useMemo, useRef, useState } from "react";
import { TYPES, type Entry, type Type } from "../lib/facts.ts";
import { hex, number, picture } from "../lib/links.ts";
import { CopyButton, PASTE } from "./copy-button";
import { calm, hasWebGL, loadBuild, loadCatalog, loadCode } from "./data";
import type { Turning } from "./turning";

export type Item = Entry & { flat: boolean };
type Sort = "new" | "big" | "small" | "name";
const SORTS: Record<Sort, string> = { new: "Newest first", big: "Most blocks", small: "Fewest blocks", name: "Name, A to Z" };
const SIZES: [string, string, number, number][] = [["", "Any size", 0, 1e9], ["s", "Up to 300 blocks", 0, 300], ["m", "300 to 1,000", 301, 1000], ["l", "1,000 to 3,000", 1001, 3000], ["xl", "Over 3,000", 3001, 1e9]];
const HAS = { paint: "Paint", settings: "Settings", spawned: "Spawned view" } as const;
type Has = keyof typeof HAS;
const has: Record<Has, (e: Entry) => boolean> = { paint: (e) => e.colored > 0, settings: (e) => e.settings > 0, spawned: (e) => e.spawned };

/** Every word of the search has to be somewhere in the title, the kind or the names of the blocks it uses. */
const matches = (e: Entry, words: string[], names: Record<string, string>) => {
  const text = `${e.title} ${TYPES[e.type]} ${e.id}`.toLowerCase();
  return words.every((w) => text.includes(w) || e.uses.some(([n]) => (names[n] ?? n).toLowerCase().includes(w)));
};

export function Gallery({ items, pick, names }: { items: Item[]; pick?: string; names: Record<string, string> }) {
  const [q, setQ] = useState(""), [type, setType] = useState<Type | "">(""), [size, setSize] = useState(""), [sort, setSort] = useState<Sort>("new"), [need, setNeed] = useState<Has[]>([]);
  const search = useRef<HTMLInputElement>(null), ready = useRef(false);
  useEffect(() => { // the address keeps what was chosen, so a link shows the same builds
    const p = new URLSearchParams(location.search);
    setQ(p.get("q") ?? ""); setType((p.get("type") as Type) in TYPES ? (p.get("type") as Type) : ""); setSize(p.get("size") ?? ""); setSort((p.get("sort") as Sort) in SORTS ? (p.get("sort") as Sort) : "new");
    setNeed((p.get("has") ?? "").split(",").filter((h): h is Has => h in HAS));
    const key = (e: KeyboardEvent) => { if (e.key === "/" && !/input|textarea|select/i.test((e.target as HTMLElement).tagName)) { e.preventDefault(); search.current?.focus(); } };
    addEventListener("keydown", key);
    return () => removeEventListener("keydown", key);
  }, []);
  useEffect(() => {
    if (!ready.current) { ready.current = true; return; }
    const p = new URLSearchParams();
    if (q) p.set("q", q); if (type) p.set("type", type); if (size) p.set("size", size); if (sort !== "new") p.set("sort", sort); if (need.length) p.set("has", need.join(","));
    history.replaceState(null, "", p.size ? `?${p}` : location.pathname);
  }, [q, type, size, sort, need]);

  const words = useDeferredValue(q).toLowerCase().split(/\s+/).filter(Boolean).join(" ");
  const found = useMemo(() => {
    const [, , lo, hi] = SIZES.find((s) => s[0] === size) ?? SIZES[0], w = words.split(" ").filter(Boolean);
    return items.filter((e) => e.blocks >= lo && e.blocks <= hi && need.every((h) => has[h](e)) && matches(e, w, names));
  }, [items, words, size, need, names]);
  const counts = useMemo(() => { const c = new Map<Type, number>(); for (const e of found) c.set(e.type, (c.get(e.type) ?? 0) + 1); return c; }, [found]);
  const shown = useMemo(() => {
    const l = type ? found.filter((e) => e.type === type) : [...found];
    return l.sort(sort === "big" ? (a, b) => b.blocks - a.blocks : sort === "small" ? (a, b) => a.blocks - b.blocks : sort === "name" ? (a, b) => a.title.localeCompare(b.title) : (a, b) => b.added - a.added);
  }, [found, type, sort]);
  const kinds = useMemo(() => (Object.keys(TYPES) as Type[]).filter((t) => items.some((e) => e.type === t)), [items]);
  const plain = !q && !type && !size && !need.length, first = plain && sort === "new" ? items.find((e) => e.id === pick) : undefined;
  const reset = () => { setQ(""); setType(""); setSize(""); setNeed([]); setSort("new"); };
  const live = useLive();

  return (
    <>
      <div className="searchbox">
        <input ref={search} type="search" value={q} placeholder="Search builds or blocks" aria-label="Search builds or blocks" onChange={(e) => setQ(e.target.value)} onKeyDown={(e) => { if (e.key === "Escape") { setQ(""); e.currentTarget.blur(); } }} />
        <kbd aria-hidden>/</kbd>
      </div>
      <div className="find">
        <h1>Pick a Plane Crazy build and copy its code. The Skyprint script builds it on your plot.</h1>
        <div className="chips" role="group" aria-label="Kind of build">
          <button type="button" aria-pressed={!type} onClick={() => setType("")}>All <b>{found.length}</b></button>
          {kinds.map((t) => <button type="button" key={t} aria-pressed={type === t} disabled={!counts.get(t) && type !== t} onClick={() => setType(type === t ? "" : t)}>{TYPES[t]} <b>{counts.get(t) ?? 0}</b></button>)}
        </div>
        <div className="picks">
          <label><span className="sr">Size</span><select value={size} onChange={(e) => setSize(e.target.value)}>{SIZES.map(([k, l]) => <option key={k} value={k}>{l}</option>)}</select></label>
          <label><span className="sr">Order</span><select value={sort} onChange={(e) => setSort(e.target.value as Sort)}>{(Object.keys(SORTS) as Sort[]).map((k) => <option key={k} value={k}>{SORTS[k]}</option>)}</select></label>
          <fieldset><legend className="sr">Only builds that come with</legend>{(Object.keys(HAS) as Has[]).filter((h) => items.some(has[h])).map((h) => <label key={h} className="tick"><input type="checkbox" checked={need.includes(h)} onChange={() => setNeed(need.includes(h) ? need.filter((x) => x !== h) : [...need, h])} />{HAS[h]}</label>)}</fieldset>
          {!plain && <button type="button" className="reset" onClick={reset}>Reset</button>}
        </div>
      </div>
      {shown.length ? (
        <div className="sheet" ref={live.sheet}>
          {first && <Pick item={first} />}
          {shown.filter((e) => e !== first).map((e, i) => <Card key={e.id} item={e} eager={i < 6} live={live} />)}
        </div>
      ) : <div className="none"><p>{items.length ? "No build matches that." : "No builds here yet. They show up as soon as one is saved in the Skyprint library."}</p>{!plain && <button type="button" className="line" onClick={reset}>Show all builds</button>}</div>}
    </>
  );
}

const angleOf = (e: Item, back = false) => ({ side: 38 + (back ? 180 : 0), height: e.flat ? 40 : 24 });

function Paint({ colors }: { colors: [number, number][] }) {
  return <div className="paint" aria-hidden>{colors.map(([c, s]) => <i key={c} style={{ flexGrow: s, background: hex(c) }} />)}</div>;
}

type Live = ReturnType<typeof useLive>;
/** One 3D canvas for all cards: it moves to the card the mouse is on. */
function useLive() {
  const sheet = useRef<HTMLDivElement>(null), turning = useRef<Turning>(undefined), canvas = useRef<HTMLCanvasElement>(undefined), wait = useRef<ReturnType<typeof setTimeout>>(undefined), now = useRef("");
  const leave = useCallback(() => {
    clearTimeout(wait.current);
    now.current = "";
    turning.current?.stop();
    const c = canvas.current;
    if (c) { c.classList.remove("on"); c.parentElement?.classList.remove("live"); }
  }, []);
  const enter = useCallback((e: Item, box: HTMLElement, view: "a" | "b" | "s") => {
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
        turning.current!.play(build, angleOf(e, view === "b"), view === "s", () => { c.classList.add("on"); box.classList.add("live"); });
      } catch { /* the picture stays */ }
    }, 160);
  }, [leave]);
  useEffect(() => () => { leave(); turning.current?.dispose(); canvas.current?.remove(); }, [leave]);
  return { sheet, enter, leave };
}

function Card({ item: e, eager, live }: { item: Item; eager: boolean; live: Live }) {
  const views: ["a" | "b" | "s", string][] = e.spawned ? [["s", "Spawned"], ["a", "Parked"]] : [["a", "Front"], ["b", "Back"]];
  const [turned, turn] = useState(false), shot = useRef<HTMLAnchorElement>(null), [main, other] = turned ? [views[1], views[0]] : views;
  const go = () => shot.current && live.enter(e, shot.current, main[0]);
  return (
    <article className="cell" onPointerEnter={(p) => p.pointerType === "mouse" && go()} onPointerLeave={live.leave}>
      <Link ref={shot} href={`/b/${e.id}`} className="shot" prefetch={false} onFocus={(f) => f.currentTarget.matches(":focus-visible") && go()} onBlur={live.leave}>
        <img src={picture(e.id, e.rev, main[0])} alt={`${e.title}, ${main[1].toLowerCase()}`} width={720} height={540} loading={eager ? "eager" : "lazy"} decoding="async" />
        <span className="tag">{main[1]}</span>
      </Link>
      <div className="plate">
        <div className="words">
          <h2><Link href={`/b/${e.id}`} prefetch={false}>{e.title}</Link></h2>
          <p>{number(e.blocks)} blocks</p>
          <p className="dim" title="wide × high × long, in blocks">{e.size.join(" × ")}</p>
          <CopyButton className="quick" get={() => loadCode(e.id, e.rev)} note={PASTE} label={`Copy the code of ${e.title}`}>Copy code</CopyButton>
        </div>
        <button type="button" className="mini" onClick={() => { turn(!turned); live.leave(); }} aria-label={`Show ${e.title}: ${other[1].toLowerCase()}`}>
          <img src={picture(e.id, e.rev, other[0])} alt="" width={720} height={540} loading="lazy" decoding="async" />
          <span>{other[1]}</span>
        </button>
      </div>
      <Paint colors={e.colors} />
    </article>
  );
}

/** The big one at the top: turns by itself, and by hand. */
function Pick({ item: e }: { item: Item }) {
  const box = useRef<HTMLAnchorElement>(null), [on, set] = useState(false), view = e.spawned ? "s" : "a";
  useEffect(() => {
    if (calm() || !box.current || !hasWebGL()) return;
    let t: Turning | undefined, gone = false;
    const c = document.createElement("canvas");
    c.className = "live3d";
    const see = new IntersectionObserver(([x]) => { if (!t) return; if (x.isIntersecting && !document.hidden) t.stage.build && !gone && resume(); else t.stop(); });
    let resume = () => {};
    Promise.all([loadCatalog(), loadBuild(e.id, e.rev), import("./turning")]).then(([cat, build, mod]) => {
      if (gone || !box.current) return;
      t = new mod.Turning(c, cat, 2048);
      box.current.append(c);
      resume = () => t!.play(build, angleOf(e), view === "s", () => { c.classList.add("on"); set(true); });
      resume();
      see.observe(box.current);
    }).catch(() => {});
    return () => { gone = true; see.disconnect(); t?.dispose(); c.remove(); };
  }, [e, view]);
  return (
    <article className="cell pick">
      <Link ref={box} href={`/b/${e.id}`} className={`shot ${on ? "live" : ""}`}>
        <img src={picture(e.id, e.rev, view)} alt={e.title} width={720} height={540} fetchPriority="high" />
        <span className="tag">Today&apos;s pick</span>
      </Link>
      <div className="plate">
        <div className="words">
          <h2><Link href={`/b/${e.id}`}>{e.title}</Link></h2>
          <p>{number(e.blocks)} blocks, {e.uses.length} kinds</p>
          <p className="dim">{e.size[0]} wide, {e.size[1]} high, {e.size[2]} long</p>
        </div>
        <div className="acts">
          <Link className="line" href={`/b/${e.id}`}>Look at it in 3D</Link>
          <CopyButton className="main" get={() => loadCode(e.id, e.rev)} note={PASTE}>Copy code</CopyButton>
        </div>
      </div>
      <Paint colors={e.colors} />
    </article>
  );
}
