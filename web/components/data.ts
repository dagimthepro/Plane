"use client";
// What the browser loads once and then keeps: the block catalog and the codes it has already seen.
import type { Catalog } from "../lib/catalog.ts";
import { decode, type Build } from "../lib/codec.ts";
import { codeUrl } from "../lib/links.ts";

let catalog: Promise<Catalog> | undefined;
export function loadCatalog(): Promise<Catalog> {
  catalog ??= fetch("/data/catalog.json").then((r) => { if (!r.ok) throw new Error("The block shapes could not be loaded."); return r.json(); }).catch((e) => { catalog = undefined; throw e; });
  return catalog;
}
const codes = new Map<string, Promise<string>>();
export function loadCode(id: string, rev: string): Promise<string> {
  const k = id + rev;
  let c = codes.get(k);
  if (!c) {
    c = fetch(codeUrl(id, rev)).then((r) => { if (!r.ok) throw new Error("This build could not be loaded. Try again."); return r.text(); });
    c.catch(() => codes.delete(k));
    codes.set(k, c);
    if (codes.size > 60) codes.delete(codes.keys().next().value!);
  }
  return c;
}
export const loadBuild = async (id: string, rev: string): Promise<Build> => decode(await loadCode(id, rev));

/** Puts text in the clipboard, also when it still has to be loaded (Safari only allows that this way). */
export async function copy(text: string | Promise<string>): Promise<void> {
  if (typeof text === "string") return navigator.clipboard.writeText(text);
  if (typeof ClipboardItem !== "undefined" && navigator.clipboard.write) {
    try { return await navigator.clipboard.write([new ClipboardItem({ "text/plain": text.then((t) => new Blob([t], { type: "text/plain" })) })]); } catch { /* the plain way below */ }
  }
  return navigator.clipboard.writeText(await text);
}

/** True when the visitor asked their computer for less movement. */
export const calm = () => typeof matchMedia !== "undefined" && matchMedia("(prefers-reduced-motion: reduce)").matches;
export const hasWebGL = () => { try { return !!document.createElement("canvas").getContext("webgl2"); } catch { return false; } };
