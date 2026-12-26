// Keys and the loader gate, end to end, against the folder store (no Discord, no Blob). Run: node --experimental-strip-types --no-warnings test/keys.ts
import { mkdtempSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";

process.env.SKYPRINT_DATA = mkdtempSync(join(tmpdir(), "skykeys-"));
delete process.env.BLOB_READ_WRITE_TOKEN;
delete process.env.BLOB_STORE_ID;

const { store } = await import("../lib/store.ts");
const K = await import("../lib/keys.ts");
const loader = await import("../app/api/loader/route.ts");

let n = 0;
const ok = (cond: unknown, what: string) => { if (!cond) throw new Error("FAIL: " + what); n++; };
const get = async (q: string) => (await loader.GET(new Request("http://x/api/loader" + q))).text();

// a key, bound to nobody yet
const made = await K.makeKey({ days: 30, by: "tester", note: "for Alice" });
ok(/^SKY-[A-Z0-9]{5}-[A-Z0-9]{5}-[A-Z0-9]{5}$/.test(made.key), "key looks right: " + made.key);
ok(made.boundId === null && made.days === 30, "made unbound, 30 days");

// loader with no key / a wrong key / before the script is uploaded
ok((await get("?id=100&n=alice")).includes("No key"), "no key -> notice");
ok((await get("?k=SKY-ZZZZZ-ZZZZZ-ZZZZZ&id=100&n=alice")).includes("not real"), "wrong key -> notice");
ok((await get(`?k=${made.key}&id=100&n=alice`)).includes("being set up"), "good key but no script yet -> set-up notice");

// put a (pretend) script in the store, then the good key gets it with a prelude that carries the key
await store.write("script.lua", "-- SKYPRINT BODY MARKER\nprint('hi')\n".padEnd(2000, "-"), "text/plain");
const served = await get(`?k=${made.key}&id=100&n=alice`);
ok(served.includes("getgenv().__SKYPRINT_KEY = " + JSON.stringify(made.key)), "prelude sets the key");
ok(served.includes("__SKYPRINT_LICENSE") && served.includes("SKYPRINT BODY MARKER"), "prelude + the script body are served");

// it locked to the first account; the same one is fine, another is turned away
const again = await K.redeem(made.key, 100, "alice");
ok(again.ok && again.expiresAt && again.expiresAt > Date.now(), "re-redeem by the same account is fine and the clock is running");
const other = await K.redeem(made.key, 200, "mallory");
ok(!other.ok && /belongs to/i.test((other as { reason: string }).reason), "another account is refused");
ok((await get(`?k=${made.key}&id=200&n=mallory`)).includes("belongs to"), "loader refuses the wrong account");
ok((await K.checkKey(made.key, 100)).ok && !(await K.checkKey(made.key, 200)).ok, "checkKey: right account yes, wrong account no");

// expiry: force the clock into the past
const data = JSON.parse((await store.read("keys.json", true))!.data.toString());
data.keys = data.keys.map((k: { norm: string; expiresAt?: number }) => (k.norm === K.normalize(made.key) ? { ...k, expiresAt: Date.now() - 1000 } : k));
await store.write("keys.json", JSON.stringify(data), "application/json");
ok(!(await K.checkKey(made.key, 100)).ok, "an expired key fails checkKey");
ok((await get(`?k=${made.key}&id=100&n=alice`)).includes("run out"), "loader refuses an expired key");

// revoke stops it; reset frees it for a new account
ok(await K.revoke(made.key), "revoke works");
ok(!(await K.checkKey(made.key, 100)).ok && (await get(`?k=${made.key}&id=100&n=alice`)).includes("turned off"), "a revoked key is refused");
ok(await K.resetKey(made.key), "reset works");
const taken = await K.redeem(made.key, 300, "newowner");
ok(taken.ok, "after a reset a new account can take it");
ok((await K.keyInfo(made.key))!.boundId === 300, "it is locked to the new account now");

// a lifetime key never expires
const life = await K.makeKey({ days: null });
const lr = await K.redeem(life.key, 400, "forever");
ok(lr.ok && lr.expiresAt === null, "a lifetime key has no end");

// a key made already locked to an account refuses everyone else from the start
const bound = await K.makeKey({ days: 7, boundId: 555, boundName: "VIP" });
ok(!(await K.redeem(bound.key, 999, "nope")).ok && (await K.redeem(bound.key, 555, "VIP")).ok, "a pre-locked key only serves its account");

// rate limit: many bad tries in a row start getting turned away
let limited = false;
for (let i = 0; i < 20; i++) if ((await get("?k=SKY-AAAAA-AAAAA-AAAAA&id=100&n=alice")).includes("Slow down")) limited = true;
ok(limited, "too many bad tries are rate limited");

console.log(`keys + loader: all ${n} checks passed`);
