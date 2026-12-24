// The list of builds on the website, and putting builds on it and taking them off.
import { createHash, timingSafeEqual } from "node:crypto";
import { decode, encode } from "./codec.ts";
import { describe, type Entry } from "./facts.ts";
import { LOOK, pictures } from "./pictures.ts";
import { catalog } from "./server-catalog.ts";
import { Changed, store } from "./store.ts";

const LIST = "list.json", OWNER = "owner.json";
export class Refused extends Error { status: number; constructor(status: number, message: string) { super(message); this.status = status; } }

export const codePath = (id: string, rev: string) => `builds/${id}/${rev}.txt`;
export const picturePath = (id: string, rev: string, view: string) => `builds/${id}/${rev}-${view}.webp`;
const VIEWS = ["a", "b", "s"];

async function load(): Promise<{ builds: Entry[]; etag: string | null }> {
  const f = await store.read(LIST, true);
  return f ? { builds: (JSON.parse(f.data.toString("utf8")) as { builds: Entry[] }).builds, etag: f.etag } : { builds: [], etag: null };
}
export async function list(): Promise<Entry[]> { return (await load()).builds.sort((a, b) => b.added - a.added); }

/** Changes the list. When another upload was faster it reads the list again and repeats. */
async function change(how: (builds: Entry[]) => Entry[]): Promise<void> {
  for (let i = 0; ; i++) {
    const { builds, etag } = await load();
    try { await store.write(LIST, JSON.stringify({ v: 1, builds: how(builds) }), "application/json", etag); return; }
    catch (e) { if (!(e instanceof Changed) || i >= 7) throw e; await new Promise((r) => setTimeout(r, 80 + Math.random() * 250 * (i + 1))); }
  }
}

const sha = (s: string) => createHash("sha256").update(s).digest();
/** The first key that uploads owns the website; from then on only that key can change it. (Only a fingerprint of the key is kept.) */
export async function checkOwner(key: string | null, claim: boolean): Promise<void> {
  if (!key || key.length < 32 || key.length > 200) throw new Refused(401, "The website key is missing.");
  const mine = sha(key), f = await store.read(OWNER, true);
  if (!f) {
    if (!claim) throw new Refused(403, "Nobody has sent a build yet.");
    try { await store.write(OWNER, JSON.stringify({ key: mine.toString("hex") }), "application/json", null); return; } catch (e) { if (!(e instanceof Changed)) throw e; return checkOwner(key, false); }
  }
  const theirs = Buffer.from((JSON.parse(f.data.toString("utf8")) as { key: string }).key, "hex");
  if (theirs.length !== mine.length || !timingSafeEqual(theirs, mine)) throw new Refused(403, "This key is not the one this website belongs to.");
}

/** Puts a build on the website, or brings it up to date. */
export async function publish(text: string, title?: string): Promise<{ entry: Entry; fresh: boolean }> {
  let build;
  try { build = decode(text); } catch (e) { throw new Refused(400, e instanceof Error ? e.message : "The code is damaged."); }
  if (build.blocks.length < 10) throw new Refused(422, "That build has fewer than 10 blocks.");
  const facts = describe(catalog, build, title);
  if (Math.max(facts.size[0], facts.size[2]) > 60 || facts.size[1] > 66) throw new Refused(422, "That build is bigger than a plot, so it can't be built.");
  // what goes public carries the title, not the name of the player it was copied from, and no account number (a statue looks like the person whose number it has)
  const blocks = build.blocks.map((b) => (b.set?.UserID ? { ...b, set: Object.fromEntries(Object.entries(b.set).filter(([k]) => k !== "UserID")) } : b));
  const code = encode({ ...build, blocks, name: facts.title, source: "" });
  const rev = sha(`${LOOK}|${code}`).toString("hex").slice(0, 10), old = (await load()).builds.find((b) => b.id === build.id);
  const entry: Entry = { ...facts, added: old?.added ?? build.stamp * 1000, updated: old?.rev === rev ? old.updated : Date.now(), rev };
  if (old?.rev !== rev) {
    const pics = await pictures(build, facts.type, facts.size);
    await Promise.all([store.write(codePath(build.id, rev), code, "text/plain; charset=utf-8"), ...Object.entries(pics).map(([v, data]) => store.write(picturePath(build.id, rev, v), data, "image/webp"))]);
  } else if (JSON.stringify(old) === JSON.stringify(entry)) return { entry, fresh: false };
  await change((builds) => [entry, ...builds.filter((b) => b.id !== entry.id)]);
  if (old && old.rev !== rev) await store.remove([codePath(old.id, old.rev), ...VIEWS.map((v) => picturePath(old.id, old.rev, v))]).catch(() => {});
  return { entry, fresh: true };
}

export async function unpublish(id: string): Promise<boolean> {
  const old = (await load()).builds.find((b) => b.id === id);
  if (!old) return false;
  await change((builds) => builds.filter((b) => b.id !== id));
  await store.remove([codePath(id, old.rev), ...VIEWS.map((v) => picturePath(id, old.rev, v))]).catch(() => {});
  return true;
}
