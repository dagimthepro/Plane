// What the game lets you set on each kind of block: its keys, its sliders (with the range the game allows) and its switches. Measured in the game
// (version 7632), the same list the script uses. The editor on a build's page shows these so people can change a build before they copy it.
import raw from "../seed/configs.json" with { type: "json" };

export type Key = { name: string; def: string };
export type Slider = { name: string; min?: number; max?: number; def?: number; whole?: boolean };
export type Toggle = { name: string; def: boolean };
export type Config = { keys?: Key[]; sliders?: Slider[]; toggles?: Toggle[]; texts?: { name: string }[] };

const CONFIGS = raw as Record<string, Config>;
export const configOf = (block: string): Config | undefined => CONFIGS[block];
export const canSet = (block: string): boolean => {
  const c = CONFIGS[block];
  return !!c && !!(c.keys?.length || c.sliders?.length || c.toggles?.length);
};

/** Puts a number inside the slider's range, and makes it whole where the game only takes whole numbers. */
export function fit(s: Slider, want: number): number {
  let v = want;
  if (s.min !== undefined) v = Math.max(s.min, v);
  if (s.max !== undefined) v = Math.min(s.max, v);
  return s.whole ? Math.round(v) : Math.round(v * 1000) / 1000;
}

// Turns a key the browser reports into the name the game uses (Roblox KeyCode). Enough for the keys that are used in builds.
const SPECIAL: Record<string, string> = {
  " ": "Space", Space: "Space", Enter: "Return", Backspace: "Backspace", Tab: "Tab", Escape: "Escape",
  ArrowUp: "Up", ArrowDown: "Down", ArrowLeft: "Left", ArrowRight: "Right",
  Shift: "LeftShift", Control: "LeftControl", Alt: "LeftAlt", ShiftLeft: "LeftShift", ShiftRight: "RightShift", ControlLeft: "LeftControl", ControlRight: "RightControl",
};
const DIGIT = ["Zero", "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine"];
export function keyName(e: { key: string; code: string; button?: number }): string | null {
  if (e.button !== undefined) return e.button === 0 ? "MouseButton1" : e.button === 2 ? "MouseButton2" : e.button === 1 ? "MouseButton3" : null;
  const k = e.key;
  if (SPECIAL[k]) return SPECIAL[k];
  if (SPECIAL[e.code]) return SPECIAL[e.code];
  if (/^[a-zA-Z]$/.test(k)) return k.toUpperCase();
  if (/^[0-9]$/.test(k)) return DIGIT[+k];
  if (/^F[0-9]{1,2}$/.test(k)) return k;
  return null;
}
