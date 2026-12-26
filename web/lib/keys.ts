// The keys that let Skyprint run. A key is made in Discord (/key new), with a length and, if you want, locked to one Roblox account. It is kept here in the
// file store, never in the script and never on GitHub. Nothing about how a key looks lets you guess another one: each is random.
// A key starts counting its days the first time it is used (so a key you hand out is not already half gone), and from then on it is tied to that one
// Roblox account unless it was tied to one already.
import { Changed, store } from "./store.ts";

const FILE = "keys.json";
// no 0/O/1/I/L, so a key read out or typed cannot be mixed up
const ALPHABET = "ABCDEFGHJKMNPQRSTUVWXYZ23456789";
const DAY = 864e5;

export type Key = {
  key: string; // how it is shown, e.g. SKY-7F3KQ-9MXR4-2WHPN
  norm: string; // only the letters and digits, in capitals, for looking it up
  days: number | null; // how long it lasts once used; null = forever
  createdAt: number;
  by?: string; // who made it, on Discord
  note?: string;
  boundId: number | null; // the Roblox id it is locked to (set when made, or on first use)
  boundName?: string;
  activatedAt?: number; // when it was first used
  expiresAt?: number | null; // activatedAt + days; null = forever; unset until used
  uses?: number;
  lastAt?: number;
  lastId?: number;
  lastName?: string;
  revoked?: boolean;
  revokedAt?: number;
};
type Book = { v: 1; keys: Key[] };

export const normalize = (s: string) => (s || "").toUpperCase().replace(/[^A-Z0-9]/g, "");
/** SKY-XXXXX-XXXXX-XXXXX from real randomness. */
function freshKey(): string {
  const bytes = crypto.getRandomValues(new Uint8Array(15));
  const body = Array.from(bytes, (b) => ALPHABET[b % ALPHABET.length]).join("");
  return `SKY-${body.slice(0, 5)}-${body.slice(5, 10)}-${body.slice(10, 15)}`;
}

const parse = (saved: { data: Buffer } | null): Book => {
  if (!saved) return { v: 1, keys: [] };
  try { const d = JSON.parse(saved.data.toString("utf8")) as Book; return Array.isArray(d?.keys) ? { v: 1, keys: d.keys } : { v: 1, keys: [] }; } catch { return { v: 1, keys: [] }; }
};

/** Reads the book, lets `how` change it, and writes it back safely even if another request writes at the same moment. `how` returns the new book (or the
 * same one to write nothing) and whatever the caller wants back. */
async function edit<T>(how: (book: Book) => { book: Book; result: T; write: boolean }): Promise<T> {
  for (let i = 0; i < 6; i++) {
    const saved = await store.read(FILE, true), book = parse(saved), out = how(book);
    if (!out.write) return out.result;
    try { await store.write(FILE, JSON.stringify(out.book), "application/json", saved ? saved.etag : null); return out.result; }
    catch (e) { if (e instanceof Changed) continue; throw e; }
  }
  throw new Error("The key store was too busy. Try again.");
}
const read = async (): Promise<Book> => parse(await store.read(FILE, true));
const find = (book: Book, raw: string) => { const n = normalize(raw); return n ? book.keys.find((k) => k.norm === n) : undefined; };

export type Made = { key: string; days: number | null; boundId: number | null; boundName?: string };
/** Makes a key. `days` null = forever. `boundId` locks it to that Roblox account from the start. */
export async function makeKey(o: { days: number | null; boundId?: number | null; boundName?: string; by?: string; note?: string }): Promise<Made> {
  return edit((book) => {
    let key = freshKey();
    while (book.keys.some((k) => k.norm === normalize(key))) key = freshKey();
    const made: Key = { key, norm: normalize(key), days: o.days, createdAt: Date.now(), by: o.by, note: o.note, boundId: o.boundId ?? null, boundName: o.boundName };
    return { book: { v: 1, keys: [...book.keys, made].slice(-5000) }, result: { key, days: made.days, boundId: made.boundId, boundName: made.boundName }, write: true };
  });
}

export type Redeemed = { ok: true; key: string; expiresAt: number | null; name?: string } | { ok: false; reason: string };
/** A player starts the script with this key. Checks it, starts its clock and locks it to the account the first time, and says yes or no. Writes only when
 * something really changes, so starting the script again and again costs the store nothing. */
export async function redeem(raw: string, id: number, name: string): Promise<Redeemed> {
  const now = Date.now();
  return edit<Redeemed>((book) => {
    const k = find(book, raw);
    const no = (reason: string): { book: Book; result: Redeemed; write: boolean } => ({ book, result: { ok: false, reason }, write: false });
    if (!k) return no("That key is not real. Check it, or get one in the Discord.");
    if (k.revoked) return no("This key was turned off. Ask in the Discord.");
    if (k.boundId != null && k.boundId !== id) return no(`This key belongs to ${k.boundName ? k.boundName : "another account"}. Get your own in the Discord.`);
    if (k.activatedAt && k.expiresAt != null && now > k.expiresAt) return no("This key has run out. Get a new one in the Discord.");
    // good: start its clock and lock it the first time; note the last use now and then
    const next = { ...k };
    let write = false;
    if (k.boundId == null) { next.boundId = id; next.boundName = name; write = true; }
    if (!k.activatedAt) { next.activatedAt = now; next.expiresAt = k.days == null ? null : now + k.days * DAY; write = true; }
    if (!k.lastAt || now - k.lastAt > DAY) { next.lastAt = now; next.lastId = id; next.lastName = name; next.uses = (k.uses ?? 0) + 1; write = true; }
    const book2 = write ? { v: 1 as const, keys: book.keys.map((x) => (x.norm === k.norm ? next : x)) } : book;
    return { book: book2, result: { ok: true, key: next.key, expiresAt: next.expiresAt ?? null, name: next.boundName }, write };
  });
}

/** A light check for the script's heartbeat: is this key still good for this account? Never writes, so it is cheap to call often. */
export async function checkKey(raw: string, id: number): Promise<{ ok: boolean; reason?: string }> {
  const k = find(await read(), raw);
  if (!k) return { ok: false, reason: "That key is not real." };
  if (k.revoked) return { ok: false, reason: "This key was turned off." };
  if (k.boundId != null && k.boundId !== id) return { ok: false, reason: "This key belongs to another account." };
  if (k.activatedAt && k.expiresAt != null && Date.now() > k.expiresAt) return { ok: false, reason: "This key has run out." };
  return { ok: true };
}

export async function revoke(raw: string): Promise<boolean> {
  return edit((book) => { const k = find(book, raw); if (!k || k.revoked) return { book, result: false, write: false }; return { book: { v: 1, keys: book.keys.map((x) => (x.norm === k.norm ? { ...x, revoked: true, revokedAt: Date.now() } : x)) }, result: true, write: true }; });
}
/** Lets a key be used on a new account (clears who it was locked to and restarts its clock on next use). */
export async function resetKey(raw: string): Promise<boolean> {
  return edit((book) => { const k = find(book, raw); if (!k) return { book, result: false, write: false }; return { book: { v: 1, keys: book.keys.map((x) => (x.norm === k.norm ? { ...x, boundId: null, boundName: undefined, activatedAt: undefined, expiresAt: undefined, revoked: false, revokedAt: undefined } : x)) }, result: true, write: true }; });
}
export const keyInfo = async (raw: string): Promise<Key | undefined> => find(await read(), raw);
export const recentKeys = async (limit = 20): Promise<Key[]> => [...(await read()).keys].sort((a, b) => (b.lastAt ?? b.createdAt) - (a.lastAt ?? a.createdAt)).slice(0, limit);

/** Turns a Roblox name into its id, so a key can be locked to a name typed in Discord. undefined when there is no such account. */
export async function robloxId(name: string): Promise<{ id: number; name: string } | undefined> {
  const clean = name.trim().replace(/^@/, "");
  if (/^\d{3,}$/.test(clean)) { // an id was given
    const users = process.env.ROBLOX_USERS ?? "https://users.roblox.com";
    const r = await fetch(`${users}/v1/users/${clean}`, { signal: AbortSignal.timeout(4000), cache: "no-store" }).then((x) => x.json()).catch(() => null) as { id?: number; name?: string } | null;
    return r?.id ? { id: r.id, name: r.name ?? clean } : undefined;
  }
  if (!/^\w{3,20}$/.test(clean)) return undefined;
  const users = process.env.ROBLOX_USERS ?? "https://users.roblox.com";
  const r = await fetch(`${users}/v1/usernames/users`, { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ usernames: [clean], excludeBannedUsers: false }), signal: AbortSignal.timeout(4000), cache: "no-store" }).then((x) => x.json()).catch(() => null) as { data?: { id: number; name: string }[] } | null;
  const hit = r?.data?.[0];
  return hit?.id ? { id: hit.id, name: hit.name } : undefined;
}

/** How a key stands, for Discord. */
export function describe(k: Key): string {
  const when = (ms: number) => `<t:${Math.floor(ms / 1000)}:R>`, day = (ms: number) => `<t:${Math.floor(ms / 1000)}:d>`;
  const life = k.days == null ? "forever" : `${k.days} day${k.days === 1 ? "" : "s"}`;
  const lines = [`**\`${k.key}\`**`, `Length: ${life}`];
  if (k.revoked) lines.push(`⛔ Turned off ${k.revokedAt ? when(k.revokedAt) : ""}`);
  else if (!k.activatedAt) lines.push("🟡 Not used yet — the clock starts on first use");
  else if (k.expiresAt != null && Date.now() > k.expiresAt) lines.push(`🔴 Ran out ${when(k.expiresAt)}`);
  else lines.push(k.expiresAt == null ? "🟢 Active (forever)" : `🟢 Active, runs out ${when(k.expiresAt)} (${day(k.expiresAt)})`);
  lines.push(k.boundId != null ? `Locked to: ${k.boundName ?? "?"} (\`${k.boundId}\`)` : "Not locked yet (locks to the first account that uses it)");
  if (k.note) lines.push(`Note: ${k.note}`);
  if (k.by) lines.push(`Made by ${k.by}`);
  if (k.lastAt) lines.push(`Last used ${when(k.lastAt)}${k.lastName ? ` by ${k.lastName}` : ""}`);
  return lines.join("\n");
}
