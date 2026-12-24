"use client";
// "Fix up my server" on the owner's page: what would be changed, and the button that does it.
import { useCallback, useEffect, useState } from "react";

type Step = { text: string; pic?: string };
type Server = { name: string; missing: string[]; rights: string; high?: { role: string; own: string; low: string[] }; tree: { people: string[]; cats: { name: string; channels: { name: string; can: string[] }[] }[] }; roles: string[]; remarks: string[]; groups: { key: string; title: string; steps: Step[] }[]; back: boolean; done?: { text: string; ok: boolean; error?: string }[] };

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
  const lack = s?.missing.length ?? 0, high = !!s?.high;
  useEffect(() => { // while something is being changed on Discord's side: look again when the person comes back, and every few seconds
    const see = () => { if (!document.hidden) ask({ do: "server" }, "wait"); }, t = lack || high ? setInterval(see, 8000) : undefined;
    addEventListener("focus", see);
    return () => { clearInterval(t); removeEventListener("focus", see); };
  }, [lack, high, ask]);
  if (!s) return <section className="fixup"><h2>Fix up my server</h2><p role="status" className={wrong ? "wrong" : ""}>{wrong || "Looking at your server"}</p></section>;
  const groups = s.groups.filter((g) => g.steps.length), wanted = groups.flatMap((g) => g.steps.map((t) => t.text)).filter((t) => !off.includes(t)), bad = s.done?.filter((d) => !d.ok) ?? [], idle = !busy || busy === "wait";
  const tick = (texts: string[], on: boolean) => setOff(on ? off.filter((t) => !texts.includes(t)) : [...new Set([...off, ...texts])]);
  return (
    <section className="fixup">
      <h2>Fix up my server</h2>
      <p>{groups.length ? <>This is what the bot would change on <b>{s.name}</b>. Open a line to see it in detail, and take out what you don&apos;t want. Nothing gets deleted, and nothing happens before you press the button at the bottom.</> : <><b>{s.name}</b> is in order. There is nothing left to change.</>}</p>
      {s.done && <div className="outcome" role="status"><b>{s.done.length ? `${s.done.length - bad.length} of ${s.done.length} done` : "There was nothing to do"}</b>{bad.length > 0 && <ul>{bad.map((d) => <li key={d.text}><b>{d.text}.</b> {d.error}</li>)}</ul>}</div>}
      {lack > 0 && <div className="need"><h3>First: the bot needs more rights for this</h3><p>{s.missing.join(", ")}.</p><p>Press the button, then <b>Authorize</b> on Discord&apos;s page. Come back here after that, this page notices it by itself.</p><a className="main" href={s.rights} target="_blank" rel="noreferrer">Give the bot these rights</a></div>}
      {s.high && <div className="need"><h3>{lack ? "Second: " : ""}{lack ? "drag" : "Drag"} {s.high.own} above {s.high.role}</h3><p>A bot can only give out roles that stand below its own. In Discord, open <b>Server Settings</b>, then <b>Roles</b>, and drag <b>{s.high.own}</b> above <b>{s.high.role}</b>. After that the Verify button shows up in the list below.{s.high.low.length > 0 && ` ${s.high.low.join(", ")}: the same goes for ${s.high.low.length > 1 ? "them" : "it"}, if they should give it out too.`}</p></div>}
      {s.remarks.length > 0 && <ul className="hints">{s.remarks.map((r) => <li key={r}>{r}</li>)}</ul>}
      {groups.length > 0 && <div className="changes"><button type="button" className="inline" onClick={() => setWide(!wide)}>{wide ? "Fold it up" : "Show every change"}</button>{groups.map((g) => {
        const texts = g.steps.map((t) => t.text), on = texts.filter((t) => !off.includes(t)).length;
        return (
          <details key={g.key + wide} open={wide}>
            <summary><input type="checkbox" checked={on === texts.length} ref={(e) => { if (e) e.indeterminate = on > 0 && on < texts.length; }} aria-label={g.title} onClick={(e) => e.stopPropagation()} onChange={(e) => tick(texts, e.target.checked)} /><span>{g.title}</span><em>{on < texts.length ? `${on} of ${texts.length}` : texts.length}<svg viewBox="0 0 24 24" width="18" height="18" aria-hidden><path d="M5 9l7 7 7-7" fill="none" stroke="currentColor" strokeWidth="2.6" /></svg></em></summary>
            <ul>{g.steps.map((t) => <li key={t.text}><label className={off.includes(t.text) ? "out" : ""}><input type="checkbox" checked={!off.includes(t.text)} onChange={(e) => tick([t.text], e.target.checked)} />{t.pic && <img src={t.pic} alt="" loading="lazy" className={t.pic.includes(".png") ? "round" : ""} />}<span>{t.text}</span></label></li>)}</ul>
          </details>);
      })}</div>}
      {wrong && <p className="wrong" role="alert">{wrong}</p>}
      <div className="row">
        {groups.length > 0 && <button type="button" className="main" disabled={!!lack || !wanted.length || !idle} onClick={() => ask({ do: "fix", steps: wanted }, "fix")}>{busy === "fix" ? "Working on it, about half a minute" : lack ? "Give the bot the rights first" : `Make ${wanted.length === 1 ? "this change" : `these ${wanted.length} changes`}`}</button>}
        {s.back && <button type="button" className="line" disabled={!idle} onClick={() => ask({ do: "back" }, "back")}>{busy === "back" ? "Putting it back" : "Put it back how it was"}</button>}
      </div>
      <details className="now"><summary>Who can do what on {s.name} right now</summary>
        <div className="scroll"><table><thead><tr><th scope="col">Channel</th>{s.tree.people.map((p) => <th scope="col" key={p}>{p}</th>)}</tr></thead>
          {s.tree.cats.map((k) => <tbody key={k.name}><tr><th scope="rowgroup" colSpan={1 + s.tree.people.length}>{k.name}</th></tr>{k.channels.map((c, i) => <tr key={i}><td>{c.name}</td>{c.can.map((x, j) => <td key={j} className={x === "hidden" ? "hid" : ""}>{x}</td>)}</tr>)}</tbody>)}
        </table></div>
        <p>Roles, highest first: {s.roles.join(", ")}</p>
      </details>
    </section>
  );
}
