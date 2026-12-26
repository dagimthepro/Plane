"use client";
import { CopyButton, PASTE } from "./copy-button";
import { loadCode } from "./data";
import { LOADSTRING } from "../lib/links.ts";
import { shortCode } from "../lib/shortcode.ts";

export const CopyCode = ({ id }: { id: string; rev?: string }) => <CopyButton className="main" get={() => shortCode(id)} note={PASTE}>Copy code</CopyButton>;
/** The short code as text. */
export const CodeLine = ({ id }: { id: string }) => (
  <div className="codeline">
    <span>Code</span>
    <code>{shortCode(id)}</code>
  </div>
);
export const CopyLink = ({ id }: { id: string }) => <CopyButton className="line" get={() => `${location.origin}/b/${id}`} done="Link copied">Copy link</CopyButton>;
export const CopyScript = ({ big = false }: { big?: boolean }) => <CopyButton className={big ? "main" : "inline"} get={() => LOADSTRING} done="Copied" note="Loader copied. Put your key where it says PASTE-YOUR-KEY-HERE, then paste it into your executor in Plane Crazy.">Copy the loader</CopyButton>;
export function Download({ id, rev, title }: { id: string; rev: string; title: string }) {
  const save = async () => {
    try {
      const url = URL.createObjectURL(new Blob([await loadCode(id, rev)], { type: "text/plain" })), a = document.createElement("a");
      a.href = url; a.download = `${title.replace(/[^\w ()-]+/g, "").trim() || id}.txt`; a.click();
      setTimeout(() => URL.revokeObjectURL(url), 2000);
    } catch (e) { window.dispatchEvent(new CustomEvent("note", { detail: e instanceof Error ? e.message : "It could not be downloaded." })); }
  };
  return <button type="button" className="line" onClick={save}>Download code</button>;
}
