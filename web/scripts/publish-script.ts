// At deploy time, put the obfuscated Skyprint script into the file store, where /api/loader reads it after a key check. The script travels only inside the
// deployment (as script.lua at the project root) and lives in private Blob — it is never committed to GitHub. No script.lua with this deploy = keep the one
// already stored, so website-only deploys do not wipe it.
import { access, readFile } from "node:fs/promises";
import { store } from "../lib/store.ts";

const path = process.env.SKYPRINT_SCRIPT ?? "./script.lua";
try {
  await access(path);
  const data = await readFile(path);
  if (data.length < 1000) throw new Error(`${path} is only ${data.length} bytes — that is not the script, refusing to publish it`);
  await store.write("script.lua", data, "text/plain; charset=utf-8");
  console.log(`published the script to the store (${data.length} bytes)`);
} catch (e) {
  if ((e as NodeJS.ErrnoException).code === "ENOENT") console.log("no script.lua with this deploy — keeping the script already in the store");
  else { console.error("could not publish the script:", e); process.exit(1); }
}
