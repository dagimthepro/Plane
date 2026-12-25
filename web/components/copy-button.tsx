"use client";
import { useEffect, useRef, useState } from "react";
import { copy } from "./data";

/** A button that copies something and says so. `get` may load it first. */
export function CopyButton({ get, children, done = "Copied", className = "", label, note }: { get: () => string | Promise<string>; children: React.ReactNode; done?: React.ReactNode; className?: string; label?: string; note?: string }) {
  const [state, set] = useState<"" | "busy" | "done" | "failed">("");
  const timer = useRef<ReturnType<typeof setTimeout>>(undefined);
  useEffect(() => () => clearTimeout(timer.current), []);
  const press = async () => {
    set("busy");
    try { await copy(get()); set("done"); if (note) window.dispatchEvent(new CustomEvent("note", { detail: note })); }
    catch (e) { set("failed"); window.dispatchEvent(new CustomEvent("note", { detail: e instanceof Error && e.name !== "NotAllowedError" ? e.message : "Your browser did not allow copying. Click the page once and try again." })); }
    clearTimeout(timer.current);
    timer.current = setTimeout(() => set(""), 2200);
  };
  return <button type="button" className={`${className} ${state}`} onClick={press} aria-label={label} aria-live="polite">{state === "done" ? done : state === "failed" ? "Not copied" : children}</button>;
}

/** One line at the bottom of the window that says what to do next. */
export function Notes() {
  const [text, set] = useState("");
  useEffect(() => {
    let t: ReturnType<typeof setTimeout>;
    const on = (e: Event) => { set((e as CustomEvent<string>).detail); clearTimeout(t); t = setTimeout(() => set(""), 6000); };
    window.addEventListener("note", on);
    return () => { window.removeEventListener("note", on); clearTimeout(t); };
  }, []);
  return <div className={`note ${text ? "on" : ""}`} role="status">{text}</div>;
}
export const PASTE = "Code copied. In Skyprint open Library, press Import and paste it — the script loads the build from here.";
