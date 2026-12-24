"use client";
import { useState } from "react";
import { decode, type Build } from "../lib/codec.ts";
import { number } from "../lib/links.ts";
import { SendIn } from "./send-in";
import { Viewer } from "./viewer";

/** Shows a build from a pasted code. Nothing is sent anywhere. */
export function OpenCode() {
  const [text, setText] = useState(""), [build, setBuild] = useState<Build>(), [wrong, setWrong] = useState("");
  const read = (t: string) => {
    setText(t); setBuild(undefined); setWrong("");
    if (!t.trim()) return;
    try { const b = decode(t); if (!b.blocks.length) throw new Error("There are no blocks in that code."); setBuild(b); } catch (e) { setWrong(e instanceof Error ? e.message : "That code can't be read."); }
  };
  return (
    <div className="opener">
      <h1>Look at a build before you build it</h1>
      <p>Paste a code that someone sent you. It is read here in your browser and not sent anywhere.</p>
      <textarea value={text} onChange={(e) => read(e.target.value)} placeholder="PCB1:…" aria-label="Build code" spellCheck={false} rows={3} aria-invalid={!!wrong} />
      <label className="file line">Open a file<input type="file" accept=".txt,.pcb,text/plain" onChange={async (e) => { const f = e.target.files?.[0]; if (f) read(await f.text()); e.target.value = ""; }} /></label>
      {wrong && <p className="wrong" role="alert">{wrong}</p>}
      {build && <><h2>{build.name}<span>{number(build.blocks.length)} blocks</span></h2><Viewer key={build.id + text.length} build={build} /><SendIn key={"s" + build.id} code={text.trim()} name={build.name} /></>}
    </div>
  );
}
