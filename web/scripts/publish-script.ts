// At deploy time, put the Skyprint script into the file store, where /api/loader reads it after a key check. The readable script is never in GitHub: the repo
// holds only private/skyprint.enc, an AES-256-GCM blob that is useless without SKYPRINT_SCRIPT_KEY (a Vercel env var, not in the repo). The build decrypts it
// here and writes the plaintext (already obfuscated) into private Blob. If there is nothing to publish, the script already in the store is kept.
import { createDecipheriv } from "node:crypto";
import { access, readFile } from "node:fs/promises";
import { store } from "../lib/store.ts";

async function body(): Promise<Buffer | null> {
  // 1) an encrypted script committed to the repo + the key in the environment
  const enc = process.env.SKYPRINT_SCRIPT_ENC ?? "./private/skyprint.enc", keyHex = process.env.SKYPRINT_SCRIPT_KEY;
  try {
    await access(enc);
    if (!keyHex) { console.error("private/skyprint.enc is here but SKYPRINT_SCRIPT_KEY is not set — cannot publish the script"); process.exit(1); }
    const raw = Buffer.from((await readFile(enc, "utf8")).trim(), "base64"), key = Buffer.from(keyHex.trim(), "hex");
    const d = createDecipheriv("aes-256-gcm", key, raw.subarray(0, 12)); d.setAuthTag(raw.subarray(12, 28));
    return Buffer.concat([d.update(raw.subarray(28)), d.final()]);
  } catch (e) { if ((e as NodeJS.ErrnoException).code !== "ENOENT") throw e; }
  // 2) a plain script.lua uploaded with the deploy
  const plain = process.env.SKYPRINT_SCRIPT ?? "./script.lua";
  try { await access(plain); return await readFile(plain); } catch (e) { if ((e as NodeJS.ErrnoException).code !== "ENOENT") throw e; }
  return null;
}

try {
  const data = await body();
  if (!data) { console.log("no script to publish with this deploy — keeping the one already in the store"); }
  else if (data.length < 1000) { console.error(`the script is only ${data.length} bytes — refusing to publish that`); process.exit(1); }
  else { await store.write("script.lua", data, "text/plain; charset=utf-8"); console.log(`published the script to the store (${data.length} bytes)`); }
} catch (e) { console.error("could not publish the script:", e); process.exit(1); }
