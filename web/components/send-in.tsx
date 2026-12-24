"use client";
import { useEffect, useState } from "react";

/** Sends a build in, so that it can be looked at and put on the website. Only there while the website takes builds. */
export function SendIn({ code, name }: { code: string; name: string }) {
  const [open, setOpen] = useState(false), [title, setTitle] = useState(name), [state, set] = useState<"" | "busy" | "done">(""), [say, setSay] = useState("");
  useEffect(() => { fetch("/api/send").then((r) => r.json()).then((d) => setOpen(d.open === true)).catch(() => {}); }, []);
  if (!open) return null;
  const send = async (e: React.FormEvent) => {
    e.preventDefault();
    set("busy"); setSay("");
    try {
      const r = await fetch("/api/send", { method: "POST", headers: { "Content-Type": "text/plain", "x-skyprint-title": encodeURIComponent(title.trim()) }, body: code }), d = await r.json();
      if (!d.ok) throw new Error(d.error);
      set("done"); setSay(d.state === "on" ? "It is on the website already." : "Sent. It shows up on the website when it was looked at and taken.");
    } catch (x) { set(""); setSay(x instanceof Error ? x.message : "That did not work. Try again."); }
  };
  return (
    <form className="sendin" onSubmit={send}>
      <h3>Put it on the website</h3>
      <p>It is looked at first. Your name does not go with it.</p>
      <div className="row"><input type="text" value={title} maxLength={60} onChange={(e) => setTitle(e.target.value)} aria-label="Name of the build" placeholder="Name of the build" /><button type="submit" className="main" disabled={state !== ""}>{state === "busy" ? "Sending" : state === "done" ? "Sent" : "Send it in"}</button></div>
      {say && <p role="status" className={state === "done" ? "good" : "wrong"}>{say}</p>}
    </form>
  );
}
