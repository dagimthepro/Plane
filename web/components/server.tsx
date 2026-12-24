"use client";
// "Fix up my server" on the owner's page: what would be changed, and the button that does it.
import { useCallback, useEffect, useState } from "react";

type Server = { name: string; people?: number; missing: string[]; rights: string; tree: { name: string; channels: { name: string; mark: string }[] }[]; roles: string[]; remarks: string[]; groups: { key: string; title: string; steps: { text: string; pic?: string }[] }[]; back: boolean; done?: { text: string; ok: boolean; error?: string }[] };

export function FixServer() {
  const [s, set] = useState<Server>(), [wide, setWide] = useState(false), [off, setOff] = useState<string[]>([]), [busy, setBusy] = useState(""), [wrong, setWrong] = useState("");
  const ask = useCallback(async (body: object, what: string) => {
    setBusy(what); setWrong("");
    try {
      const r = await fetch("/api/owner", { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify(body) }), d = await r.json();
      if (!d.ok) throw new Error(d.error);
      set((old) => ({ ...d.server, done: d.server.done ?? (what === "wait" ? old?.done : undefined) }));
    } catch (e) { setWrong(e instanceof Error ? e.message : "That did not work. Try again."); } finally { setBusy(""); }
  }, []);
  useEffect(() => { ask({ do: "server" }, "load"); }, [ask]);
  const lack = s?.missing.length ?? 0;
  useEffect(() => { // while the rights are being given on Discord's page: look again when the person comes back, and every few seconds
    if (!lack) return;
    const see = () => { if (!document.hidden) ask({ do: "server" }, "wait"); }, t = setInterval(see, 8000);
    addEventListener("focus", see);
    return () => { clearInterval(t); removeEventListener("focus", see); };
  }, [lack, ask]);
  if (!s) return <section className="fixup"><h2>Fix up my server</h2><p role="status" className={wrong ? "wrong" : ""}>{wrong || "Looking at your server"}</p></section>;
  const groups = s.groups.filter((g) => g.steps.length), on = groups.filter((g) => !off.includes(g.key)), steps = on.reduce((a, g) => a + g.steps.length, 0), bad = s.done?.filter((d) => !d.ok) ?? [], idle = !busy || busy === "wait";
  return (
    <section className="fixup">
      <h2>Fix up my server</h2>
      <p>{groups.length ? <>This is what the bot would change on <b>{s.name}</b>. Open a line to see it in detail, and take out what you don&apos;t want. Nothing gets deleted, and nothing happens before you press the button at the bottom.</> : <><b>{s.name}</b> is in order. There is nothing left to change.</>}</p>
      {s.done && <div className="outcome" role="status"><b>{s.done.length ? `${s.done.length - bad.length} of ${s.done.length} done` : "There was nothing to do"}</b>{bad.length > 0 && <ul>{bad.map((d) => <li key={d.text}><b>{d.text}.</b> {d.error}</li>)}</ul>}</div>}
      {lack > 0 && <div className="need"><h3>First: the bot needs more rights for this</h3><p>{s.missing.join(", ")}.</p><p>Press the button, then <b>Authorize</b> on Discord&apos;s page. Come back here after that, this page notices it by itself.</p><a className="main" href={s.rights} target="_blank" rel="noreferrer">Give the bot these rights</a></div>}
      {s.remarks.length > 0 && <ul className="know">{s.remarks.map((r) => <li key={r}>{r}</li>)}</ul>}
      {groups.length > 0 && <div className="changes"><button type="button" className="inline" onClick={() => setWide(!wide)}>{wide ? "Fold it up" : "Show every change"}</button>{groups.map((g) => (
        <details key={g.key + wide} open={wide} className={off.includes(g.key) ? "out" : ""}>
          <summary><input type="checkbox" checked={!off.includes(g.key)} aria-label={g.title} onClick={(e) => e.stopPropagation()} onChange={(e) => setOff(e.target.checked ? off.filter((k) => k !== g.key) : [...off, g.key])} /><span>{g.title}</span><em>{g.steps.length}<svg viewBox="0 0 24 24" width="18" height="18" aria-hidden><path d="M5 9l7 7 7-7" fill="none" stroke="currentColor" strokeWidth="2.6" /></svg></em></summary>
          <ul>{g.steps.map((t) => <li key={t.text}>{t.pic && <img src={t.pic} alt="" loading="lazy" className={t.pic.includes(".png") ? "round" : ""} />}<span>{t.text}</span></li>)}</ul>
        </details>))}</div>}
      {wrong && <p className="wrong" role="alert">{wrong}</p>}
      <div className="row">
        {groups.length > 0 && <button type="button" className="main" disabled={!!lack || !steps || !idle} onClick={() => ask({ do: "fix", groups: on.map((g) => g.key) }, "fix")}>{busy === "fix" ? "Working on it, about half a minute" : lack ? "Give the bot the rights first" : "Do it"}</button>}
        {s.back && <button type="button" className="line" disabled={!idle} onClick={() => ask({ do: "back" }, "back")}>{busy === "back" ? "Putting it back" : "Put it back how it was"}</button>}
      </div>
      <details className="now"><summary>How {s.name} looks right now</summary>
        <div className="cats">{s.tree.map((k) => <div key={k.name || "loose"}><b>{k.name || "Without a category"}</b><ul>{k.channels.map((c, i) => <li key={i}>{c.name}{c.mark && <i>{c.mark}</i>}</li>)}</ul></div>)}<div><b>Roles, highest first</b><ul>{s.roles.map((r, i) => <li key={i}>{r}</li>)}</ul></div></div>
      </details>
    </section>
  );
}
