"use client";
import Link from "next/link";
import { useCallback, useEffect, useRef, useState } from "react";
import { decode, type Build } from "../lib/codec.ts";
import { codeUrl, number } from "../lib/links.ts";
import { shortId } from "../lib/shortcode.ts";
import { Posters, type Item } from "./gallery";
import { SendIn } from "./send-in";
import { Viewer } from "./viewer";

/** Shows a build from a pasted code. Nothing is sent anywhere. */
export function OpenCode({ items }: { items: Item[] }) {
  const [text, setText] = useState(""), [full, setFull] = useState(""), [build, setBuild] = useState<Build>(), [wrong, setWrong] = useState(""), [over, setOver] = useState(false), field = useRef<HTMLTextAreaElement>(null);
  const job = useRef(0);
  const read = useCallback(async (t: string) => {
    const mine = ++job.current;
    setText(t); setBuild(undefined); setWrong(""); setFull("");
    if (!t.trim()) return;
    if (/^\s*(#|sky[-_ ]?|sk?)?[0-9a-f]{0,7}\s*$/i.test(t)) return; // (a short code that is still being typed)
    const id = shortId(t);
    try {
      let code = t;
      if (id) { // a short code or a link: load the real code from the website
        const r = await fetch(codeUrl(id)); if (job.current !== mine) return;
        if (!r.ok) throw new Error(r.status === 404 ? "That build is not on the website." : "That build could not be loaded. Try again.");
        code = await r.text(); if (job.current !== mine) return;
      }
      const b = decode(code); if (!b.blocks.length) throw new Error("There are no blocks in that code.");
      setFull(code); setBuild(b);
    } catch (e) { if (job.current === mine) setWrong(e instanceof Error ? e.message : "That code can't be read."); }
  }, []);
  const open = useCallback(async (f?: File | null) => { if (f) read(await f.text()); }, [read]);
  useEffect(() => { // a code pasted anywhere on the page counts
    const paste = (e: ClipboardEvent) => { if (/input|textarea/i.test((e.target as HTMLElement).tagName ?? "")) return; const t = e.clipboardData?.getData("text") ?? ""; if (t.trim()) read(t); };
    addEventListener("paste", paste);
    return () => removeEventListener("paste", paste);
  }, [read]);
  return (
    <div className="opener">
      <h1>Look at a build before you build it</h1>
      <div className={`drop ${over ? "over" : ""} ${build ? "small" : ""}`} onDragOver={(e) => { e.preventDefault(); setOver(true); }} onDragLeave={(e) => { if (!e.currentTarget.contains(e.relatedTarget as Node)) setOver(false); }} onDrop={(e) => { e.preventDefault(); setOver(false); const f = e.dataTransfer.files[0]; if (f) open(f); else read(e.dataTransfer.getData("text")); }}>
        <div>
          <label htmlFor="code"><b>Paste a code here</b></label>
          <p>Or drop the file on this field. It is read in your browser and not sent anywhere.</p>
        </div>
        <textarea id="code" ref={field} value={text} onChange={(e) => read(e.target.value)} placeholder="A code (PCB1:…), or a short code like 22DE8935" spellCheck={false} rows={build ? 2 : 4} aria-invalid={!!wrong} />
        <div className="row">
          <label className="file line">Open a file<input type="file" accept=".txt,.pcb,text/plain" onChange={async (e) => { await open(e.target.files?.[0]); e.target.value = ""; }} /></label>
          {text && <button type="button" className="line" onClick={() => { read(""); field.current?.focus(); }}>Clear</button>}
        </div>
        {wrong && <p className="wrong" role="alert">{wrong}</p>}
      </div>
      {build && <><h2>{build.name}<span>{number(build.blocks.length)} blocks</span></h2><Viewer key={build.id + text.length} build={build} />{shortId(text) ? <p><Link href={`/b/${shortId(text)}`}>This build is on the website. Open its page</Link></p> : <SendIn key={"s" + build.id} code={full.trim()} name={build.name} />}</>}
      {!build && items.length > 0 && <section className="try"><h2>No code yet? Look at one of these</h2><Posters items={items} /></section>}
    </div>
  );
}
