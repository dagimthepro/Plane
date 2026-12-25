// Who is running the script right now. Kept in one small file in the store and shown as a single message in the staff's "on now" channel, edited as people
// come and go. Nothing here lasts: an entry goes stale a few minutes after the last ping, and the script pings while it runs. Like the run log, it is the
// script's own word about itself, used only for a staff list nobody else sees. It works only when the owner turned the script-log on and set the channel.
import { bot, type Settings } from "./discord.ts";
import { PLACES, joinUrl } from "./runs.ts";
import { Changed, store } from "./store.ts";

const FILE = "presence.json", GONE = 220_000; // a little over two pings (the script pings about every 90s)
export type Here = { id: number; name: string; display?: string; place: string; job: string; at: number };
type Presence = { msg?: string; shown?: string; here: Record<string, Here> };

async function read(): Promise<{ p: Presence; etag: string | null }> {
  const f = await store.read(FILE, true);
  if (!f) return { p: { here: {} }, etag: null };
  try { return { p: JSON.parse(f.data.toString("utf8")) as Presence, etag: f.etag }; } catch { return { p: { here: {} }, etag: f.etag }; }
}
const plain = (s: string) => s.replace(/([\\*_~`|>#\[\]()<@:-])/g, "\\$1");
const living = (p: Presence, now: number) => Object.values(p.here).filter((h) => now - h.at < GONE).sort((a, b) => b.at - a.at);

/** What the "on now" message shows. One message, edited in place. */
function render(list: Here[]): object {
  if (!list.length) return { color: 0x9aa0a6, title: "Nobody is on Skyprint right now", description: "This keeps itself up to date as people start and stop the script." };
  const lines = list.map((h) => `• **${plain(h.display || h.name)}** (@${plain(h.name)}) — ${PLACES[h.place] ?? "Plane Crazy"} · [join](${joinUrl(h.place, h.job)})`);
  return { color: 0x37d67a, title: `On Skyprint now — ${list.length}`, description: lines.join("\n").slice(0, 3900), footer: { text: "A name drops off a few minutes after their last sign. Join may fail if their server is private or full." } };
}

/** Marks that this person is on (or still on) and prunes the stale ones. Best effort: on a clash it retries once, else lets the next ping fix it. */
export async function mark(h: Omit<Here, "at">): Promise<void> {
  for (let i = 0; i < 2; i++) {
    const { p, etag } = await read(), now = Date.now();
    for (const k of Object.keys(p.here)) if (now - p.here[k].at >= GONE) delete p.here[k];
    p.here[`${h.id}|${h.job}`] = { ...h, at: now };
    try { await store.write(FILE, JSON.stringify(p), "application/json", etag); return; }
    catch (e) { if (e instanceof Changed && i === 0) continue; return; }
  }
}

/** Edits the "on now" message to match, when the owner set that channel. Talks to Discord only when the text actually changed. */
export async function refresh(s: Settings): Promise<void> {
  const channel = s.server?.active;
  if (!channel) return;
  for (let i = 0; i < 2; i++) {
    const { p, etag } = await read(), now = Date.now();
    const embed = render(living(p, now)), body = JSON.stringify(embed);
    if (p.msg && p.shown === body) return; // nothing changed since the message was last written
    let msg = p.msg;
    try {
      if (msg) await bot(s, "PATCH", `/channels/${channel}/messages/${msg}`, { embeds: [embed], allowed_mentions: { parse: [] } });
      else msg = (await bot<{ id: string }>(s, "POST", `/channels/${channel}/messages`, { embeds: [embed], allowed_mentions: { parse: [] } })).id;
    } catch {
      // the old message is gone (deleted, or the channel changed): make a new one
      msg = (await bot<{ id: string }>(s, "POST", `/channels/${channel}/messages`, { embeds: [embed], allowed_mentions: { parse: [] } }).catch(() => null))?.id;
      if (!msg) return;
    }
    try { await store.write(FILE, JSON.stringify({ ...p, msg, shown: body }), "application/json", etag); return; }
    catch (e) { if (e instanceof Changed && i === 0) continue; return; }
  }
}
