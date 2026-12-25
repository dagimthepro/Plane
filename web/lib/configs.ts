// What the game lets you set on each kind of block: its keys, its sliders (with the range the game allows) and its switches. Measured in the game
// (version 7632), the same list the script uses. The editor on a build's page shows these so people can change a build before they copy it.
import raw from "../seed/configs.json" with { type: "json" };

export type Key = { name: string; def: string };
export type Slider = { name: string; min?: number; max?: number; def?: number; whole?: boolean };
export type Toggle = { name: string; def: boolean };
export type Config = { keys?: Key[]; sliders?: Slider[]; toggles?: Toggle[]; texts?: { name: string }[] };

const CONFIGS = raw as Record<string, Config>;
export const configOf = (block: string): Config | undefined => CONFIGS[block];
/** Puts a number inside the slider's range, and makes it whole where the game only takes whole numbers. */
export function fit(s: Slider, want: number): number {
  let v = want;
  if (s.min !== undefined) v = Math.max(s.min, v);
  if (s.max !== undefined) v = Math.min(s.max, v);
  return s.whole ? Math.round(v) : Math.round(v * 1000) / 1000;
}

// Turns a key the browser reports into the name the game uses (Roblox's KeyCode; the names are checked against Roblox's own list in edittest.mjs).
const CODES: Record<string, string> = {
  Space: "Space", Enter: "Return", Backspace: "Backspace", CapsLock: "CapsLock", ArrowUp: "Up", ArrowDown: "Down", ArrowLeft: "Left", ArrowRight: "Right",
  ShiftLeft: "LeftShift", ShiftRight: "RightShift", ControlLeft: "LeftControl", ControlRight: "RightControl", AltLeft: "LeftAlt", AltRight: "RightAlt",
  Comma: "Comma", Period: "Period", Slash: "Slash", Backslash: "BackSlash", Semicolon: "Semicolon", Quote: "Quote", BracketLeft: "LeftBracket", BracketRight: "RightBracket",
  Minus: "Minus", Equal: "Equals", Backquote: "Backquote", Insert: "Insert", Delete: "Delete", Home: "Home", End: "End", PageUp: "PageUp", PageDown: "PageDown",
  NumpadEnter: "KeypadEnter", NumpadAdd: "KeypadPlus", NumpadSubtract: "KeypadMinus", NumpadMultiply: "KeypadMultiply", NumpadDivide: "KeypadDivide", NumpadDecimal: "KeypadPeriod",
};
const DIGIT = ["Zero", "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine"];
export function keyName(e: { key: string; code: string }): string | null {
  if (CODES[e.code]) return CODES[e.code];
  const digit = e.code.match(/^(Digit|Numpad)([0-9])$/);
  if (digit) return (digit[1] === "Numpad" ? "Keypad" : "") + DIGIT[+digit[2]];
  if (/^F([1-9]|1[0-2])$/.test(e.code)) return e.code;
  if (/^[a-zA-Z]$/.test(e.key)) return e.key.toUpperCase();
  return e.code.match(/^Key([A-Z])$/)?.[1] ?? null; // (a keyboard set to another alphabet)
}
