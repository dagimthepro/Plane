"use client";
// The builds a visitor keeps for later. They are remembered in this browser only.
import { useCallback, useEffect, useState } from "react";

const KEY = "skyprint-saved", read = (): string[] => { try { const v = JSON.parse(localStorage.getItem(KEY) ?? "[]"); return Array.isArray(v) ? v.filter((x) => typeof x === "string") : []; } catch { return []; } };

/** The saved builds (none until the page is awake), and a way to put one in or take it out. */
export function useSaved() {
  const [ids, set] = useState<string[]>([]);
  useEffect(() => { const see = () => set(read()); see(); addEventListener("storage", see); addEventListener("skyprint-saved", see); return () => { removeEventListener("storage", see); removeEventListener("skyprint-saved", see); }; }, []);
  const flip = useCallback((id: string) => {
    const now = read(), next = now.includes(id) ? now.filter((x) => x !== id) : [id, ...now];
    try { localStorage.setItem(KEY, JSON.stringify(next)); } catch { /* then it lasts until the page is closed */ }
    set(next);
    dispatchEvent(new Event("skyprint-saved"));
  }, []);
  return { ids, flip };
}

export function Heart({ id, title, on, flip, label }: { id: string; title: string; on: boolean; flip: (id: string) => void; label?: boolean }) {
  return (
    <button type="button" className={label ? "line heart" : "heart"} aria-pressed={on} aria-label={label ? undefined : on ? `Take ${title} out of your saved builds` : `Save ${title} for later`} onClick={() => flip(id)}>
      <svg viewBox="0 0 24 24" width="20" height="20" aria-hidden><path d="M12 20.5C5.6 15.9 3 12.7 3 9.2 3 6.5 5.1 4.5 7.6 4.5c1.8 0 3.4 1 4.4 2.7 1-1.7 2.6-2.7 4.4-2.7C18.9 4.5 21 6.5 21 9.2c0 3.5-2.6 6.7-9 11.3z" fill={on ? "currentColor" : "none"} stroke="currentColor" strokeWidth="2.2" strokeLinejoin="round" /></svg>
      {label && (on ? "Saved" : "Save for later")}
    </button>
  );
}
/** The same with its own memory, for the page of one build. */
export function SaveBuild({ id, title }: { id: string; title: string }) { const { ids, flip } = useSaved(); return <Heart id={id} title={title} on={ids.includes(id)} flip={flip} label />; }
