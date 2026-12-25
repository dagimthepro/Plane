// The list of builds on the website, and putting builds on it and taking them off.
// Builds come from two places. The ones in seed/ are part of the website itself: their pictures are made while it is built and it never has to look
// anything up for them. Later ones are in the file store. That one is free only up to 2,000 writes and 10,000 reads a month and is shut for 30 days
// after that, so: one build is one file, the list is one file, and the list is read again only after it changed.
import { createHash, timingSafeEqual } from "node:crypto";
import { readFile } from "node:fs/promises";
import { join } from "node:path";
import { revalidatePath, revalidateTag, unstable_cache } from "next/cache";
import baked from "../seed/list.json" with { type: "json" };
import { decode, encode, type Build } from "./codec.ts";
import { describe, madeUp, mend, type Entry } from "./facts.ts";
import { pack, unpack } from "./pack.ts";
import { LOOK, boxesOf, pictures } from "./pictures.ts";
import { catalog } from "./server-catalog.ts";
import { Changed, store } from "./store.ts";

const LIST = "list.json", SEEDS = new Map((baked as unknown as Entry[]).map((e) => [e.id, e]));
export class Refused extends Error { status: number; constructor(status: number, message: string) { super(message); this.status = status; } }
const packPath = (id: string, rev: string) => `builds/${id}/${rev}.pack`;

/** What the file store holds: the builds that were sent, and the ones of seed/ that were taken off. */
type Stored = { builds: Entry[]; gone: string[] };
async function load(): Promise<Stored & { etag: string | null }> {
  const f = await store.read(LIST, true), d = f ? (JSON.parse(f.data.toString("utf8")) as Partial<Stored>) : {};
  return { builds: d.builds ?? [], gone: d.gone ?? [], etag: f?.etag ?? null };
}
const stored = unstable_cache(async (): Promise<Stored> => { const { builds, gone } = await load(); return { builds, gone }; }, ["skyprint-list"], { tags: ["list"], revalidate: 86400 });

/** Every build, newest first. When the file store does not answer, the ones that are part of the website are still there. */
export async function list(): Promise<Entry[]> {
  const s = await stored().catch((e): Stored => { console.error("the file store does not answer", e); return { builds: [], gone: [] }; });
  const sent = new Set([...s.builds.map((b) => b.id), ...s.gone]);
  return [...s.builds.map((e) => mend(catalog, e)), ...[...SEEDS.values()].filter((e) => !sent.has(e.id))].sort((a, b) => b.added - a.added || (a.id < b.id ? -1 : 1));
}
export const find = async (id: string) => (await list()).find((b) => b.id === id);
const isSeed = (e: Entry) => SEEDS.get(e.id)?.rev === e.rev;

const packs = new Map<string, Promise<Record<string, Buffer>>>(); // the last few, for as long as this server lives
function files(e: Entry): Promise<Record<string, Buffer>> {
  const path = packPath(e.id, e.rev);
  let p = packs.get(path);
  if (!p) {
    p = store.read(path).then((f) => { if (!f) throw new Error(path + " is not there"); return unpack(f.data); });
    p.catch(() => packs.delete(path));
    packs.set(path, p);
    if (packs.size > 12) packs.delete(packs.keys().next().value!);
  }
  return p;
}
export async function codeOf(e: Entry): Promise<Buffer> {
  return isSeed(e) ? readFile(join(/*turbopackIgnore: true*/ process.cwd(), "seed", `${e.id}.txt`)) : (await files(e)).code;
}
/** view: a = front, b = back, s = spawned */
export async function pictureOf(e: Entry, view: string): Promise<Buffer | undefined> {
  if (isSeed(e)) return readFile(join(/*turbopackIgnore: true*/ process.cwd(), "public/pic", `${e.id}-${e.rev}-${view}.webp`)).catch(() => undefined);
  return (await files(e))[view];
}

/** Builds that were sent before the website kept what part of its pictures they fill: looked up once, and then remembered. */
export async function withBox(e: Entry): Promise<Entry> {
  if (e.box) return e;
  const look = unstable_cache(async () => { const [a, b, s] = await Promise.all(["a", "b", "s"].map((v) => (v === "s" && !e.spawned ? undefined : pictureOf(e, v)))); return boxesOf({ a, b, s }); }, ["skyprint-box", e.id, e.rev], { revalidate: false });
  return { ...e, box: await look().catch(() => undefined) };
}

/** Changes what is stored. When another upload was faster it reads the list again and repeats. */
async function change(how: (s: Stored) => Stored): Promise<void> {
  for (let i = 0; ; i++) {
    const { etag, ...s } = await load();
    try { await store.write(LIST, JSON.stringify({ v: 2, ...how(s) }), "application/json", etag); break; }
    catch (e) { if (!(e instanceof Changed) || i >= 7) throw e; await new Promise((r) => setTimeout(r, 80 + Math.random() * 250 * (i + 1))); }
  }
  revalidateTag("list", { expire: 0 });
  revalidatePath("/");
  revalidatePath("/b/[id]", "page");
}

const sha = (s: string) => createHash("sha256").update(s).digest();
/** The website belongs to one key. It lies on its owner's computer; here is only its fingerprint, in the setting SKYPRINT_OWNER. */
export function checkOwner(key: string | null): void {
  const theirs = Buffer.from(process.env.SKYPRINT_OWNER ?? "", "hex");
  if (theirs.length !== 32) throw new Refused(403, "This website has no owner yet.");
  if (!key) throw new Refused(401, "The website key is missing.");
  if (!timingSafeEqual(theirs, sha(key))) throw new Refused(403, "This key is not the one this website belongs to.");
}

/** What the website shows of a build: the code it hands out, and everything it says about it. */
export function prepare(build: Build, title?: string): { code: string; entry: Entry } {
  if (build.blocks.length < 10) throw new Refused(422, "That build has fewer than 10 blocks.");
  const facts = describe(catalog, build, title);
  if (Math.max(facts.size[0], facts.size[2]) > 60 || facts.size[1] > 66) throw new Refused(422, "That build is bigger than a plot, so it can't be built.");
  // what goes public carries the title, not the name of the player it was copied from, and no account number (a statue looks like the person whose number it has)
  const blocks = build.blocks.map((b) => (b.set?.UserID ? { ...b, set: Object.fromEntries(Object.entries(b.set).filter(([k]) => k !== "UserID")) } : b));
  const code = encode({ ...build, blocks, name: facts.title, source: "" }), look = facts.spawned ? LOOK.spawned : LOOK.parked;
  return { code, entry: { ...facts, added: build.stamp * 1000, updated: Date.now(), rev: sha(`${look}|${code}`).toString("hex").slice(0, 10), ...(look > 1 ? { look } : {}) } };
}

/** Puts a build on the website, or brings it up to date. One that is there just like that already costs nothing.
 *  `named`: the owner gave it this title himself. Then it keeps it, whatever the script calls it later. */
export async function publish(text: string, title?: string, named = false): Promise<{ entry: Entry; fresh: boolean }> {
  let build;
  try { build = decode(text); } catch (e) { throw new Refused(400, e instanceof Error ? e.message : "The code is damaged."); }
  const old = await find(build.id), keep = !named && old?.named, { code, entry } = prepare(build, keep ? old.title : title);
  if (keep || (named && title)) entry.named = true;
  if (old?.rev === entry.rev) return { entry: old, fresh: false };
  if (old) entry.added = old.added;
  const seed = SEEDS.get(entry.id)?.rev === entry.rev; // (one of the website's own that had been taken off)
  if (!seed) {
    const pics = await pictures(build, entry.type, entry.size);
    entry.box = await boxesOf(pics);
    await store.write(packPath(entry.id, entry.rev), pack({ code: Buffer.from(code), ...pics }), "application/octet-stream");
  }
  await change((s) => ({ builds: [...(seed ? [] : [entry]), ...s.builds.filter((b) => b.id !== entry.id)], gone: s.gone.filter((id) => id !== entry.id) }));
  if (old && !isSeed(old)) await store.remove([packPath(old.id, old.rev)]).catch(() => {});
  return { entry, fresh: true };
}

/** Draws the pictures again of builds whose pictures could be better by now, and looks at their facts again. Costs one write each and one for the list. */
export async function redraw(): Promise<string[]> {
  const done = new Map<string, Entry>(), old = new Map<string, string>();
  for (const e of (await load()).builds) {
    if (!e.spawned || (e.look ?? 1) >= LOOK.spawned) continue;
    const f = await store.read(packPath(e.id, e.rev));
    if (!f) continue;
    const build = decode(unpack(f.data).code.toString("utf8")), { code, entry } = prepare(build, madeUp(e) ? "" : e.title), pics = await pictures(build, entry.type, entry.size);
    if (entry.rev === e.rev) continue;
    await store.write(packPath(entry.id, entry.rev), pack({ code: Buffer.from(code), ...pics }), "application/octet-stream");
    done.set(e.id, { ...entry, added: e.added, ...(e.named ? { named: true } : {}), box: await boxesOf(pics) });
    old.set(e.id, e.rev);
  }
  if (!done.size) return [];
  // (a build that was sent anew in the meantime stays as it was sent)
  await change((s) => ({ ...s, builds: s.builds.map((b) => (old.get(b.id) === b.rev ? done.get(b.id)! : b)) }));
  await store.remove([...old].map(([id, rev]) => packPath(id, rev))).catch(() => {});
  return [...done.values()].map((e) => e.title);
}

export async function unpublish(id: string): Promise<boolean> {
  const old = await find(id);
  if (!old) return false;
  await change((s) => ({ builds: s.builds.filter((b) => b.id !== id), gone: SEEDS.has(id) ? [...s.gone.filter((g) => g !== id), id] : s.gone }));
  if (!isSeed(old)) await store.remove([packPath(id, old.rev)]).catch(() => {});
  return true;
}
