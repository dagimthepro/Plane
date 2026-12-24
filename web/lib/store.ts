// Where the website keeps its files: Vercel Blob when it is connected, a folder on this computer when it is not (for trying things out).
import { BlobPreconditionFailedError, del, get, put } from "@vercel/blob";
import { mkdir, readFile, rm, stat, writeFile } from "node:fs/promises";
import { dirname, join } from "node:path";

export type Saved = { data: Buffer; etag: string };
/** Somebody else changed the file between reading and writing it. */
export class Changed extends Error {}
export interface Store {
  /** `fresh`: not from a cache */
  read(path: string, fresh?: boolean): Promise<Saved | null>;
  /** With `etag` it only writes over that very version; null = only when there is no such file yet. */
  write(path: string, data: Buffer | string, type: string, etag?: string | null): Promise<void>;
  remove(paths: string[]): Promise<void>;
}

const cloud: Store = {
  async read(path, fresh = false) {
    const r = await get(path, { access: "private", useCache: !fresh });
    if (!r || r.statusCode !== 200 || !r.stream) return null;
    // (a file that came over compressed has W/ before its version, and the store does not take that back)
    return { data: Buffer.from(await new Response(r.stream).arrayBuffer()), etag: r.blob.etag.replace(/^W\//, "") };
  },
  async write(path, data, contentType, etag) {
    try {
      await put(path, data, { access: "private", contentType, allowOverwrite: etag !== null, ...(etag ? { ifMatch: etag } : {}) });
    } catch (e) {
      if (e instanceof BlobPreconditionFailedError || (etag === null && /already exists/i.test(String(e)))) throw new Changed();
      throw e;
    }
  },
  async remove(paths) { if (paths.length) await del(paths); },
};

const root = process.env.SKYPRINT_DATA ?? join(/*turbopackIgnore: true*/ process.cwd(), ".data");
const folder: Store = {
  async read(path) {
    try { const f = join(/*turbopackIgnore: true*/ root, path); return { data: await readFile(f), etag: String((await stat(f)).mtimeMs) }; } catch { return null; }
  },
  async write(path, data, _type, etag) {
    const f = join(/*turbopackIgnore: true*/ root, path), old = await this.read(path);
    if ((etag === null && old) || (etag && old?.etag !== etag)) throw new Changed();
    await mkdir(dirname(f), { recursive: true });
    await writeFile(f, data);
  },
  async remove(paths) { for (const p of paths) await rm(join(/*turbopackIgnore: true*/ root, p), { force: true }); },
};

export const store: Store = process.env.BLOB_READ_WRITE_TOKEN || process.env.BLOB_STORE_ID ? cloud : folder;
