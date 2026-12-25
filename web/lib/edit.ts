// What the editor on a build's page knows about settings, without anything on screen: how a block is set now, and what a change does to a selection.
import type { Block, Value } from "./codec.ts";
import { configOf, fit, type Config, type Slider } from "./configs.ts";

export type Kind = "keys" | "sliders" | "toggles";
/** One line in the panel: a setting that at least one of the picked blocks has. */
export type Field = { kind: Kind; name: string; blocks: number[] };
/** Changes, by the block's place in the original build. */
export type Edits = Map<number, Record<string, Value>>;
/** How a setting is called in a build code. */
export const codeKey = (kind: Kind, name: string) => (kind === "keys" ? `Events/${name}/KeyBind` : name);
const has = (c: Config | undefined, kind: Kind, name: string) => (c?.[kind] as { name: string; def?: Value }[] | undefined)?.find((x) => x.name === name);

export function fieldsOf(blocks: Block[], picked: Iterable<number>): Field[] {
  const out = new Map<string, Field>();
  for (const i of picked) for (const kind of ["keys", "sliders", "toggles"] as const) for (const { name } of configOf(blocks[i].n)?.[kind] ?? []) {
    const f = out.get(kind + name) ?? { kind, name, blocks: [] };
    f.blocks.push(i); out.set(kind + name, f);
  }
  const order = { keys: 0, sliders: 1, toggles: 2 };
  return [...out.values()].sort((a, b) => order[a.kind] - order[b.kind]);
}
/** How one block is set: as changed here, else as saved, else the way the game has a new one. */
export function valueOf(blocks: Block[], edits: Edits, i: number, f: Field): Value | undefined {
  const k = codeKey(f.kind, f.name);
  return edits.get(i)?.[k] ?? blocks[i].set?.[k] ?? has(configOf(blocks[i].n), f.kind, f.name)?.def;
}
/** The value that all of a field's blocks share, or "mixed". */
export function sharedValue(blocks: Block[], edits: Edits, f: Field): { value?: Value; mixed: boolean; changed: boolean } {
  const all = f.blocks.map((i) => valueOf(blocks, edits, i, f)), mixed = all.some((v) => v !== all[0]);
  return { value: mixed ? undefined : all[0], mixed, changed: f.blocks.some((i) => edits.get(i)?.[codeKey(f.kind, f.name)] !== undefined) };
}
/** The range the game allows, from the lowest to the highest over the field's blocks. */
export function rangeOf(blocks: Block[], f: Field): { min: number; max: number; whole: boolean } {
  const all = f.blocks.map((i) => has(configOf(blocks[i].n), "sliders", f.name) as Slider);
  return { min: Math.min(...all.map((s) => s.min ?? -Infinity)), max: Math.max(...all.map((s) => s.max ?? Infinity)), whole: all.every((s) => s.whole) };
}
/** Sets a field on all its blocks (undefined: back to how it was). Every block stays inside its own range. */
export function change(blocks: Block[], edits: Edits, f: Field, to: Value | undefined): Edits {
  const out: Edits = new Map(edits), k = codeKey(f.kind, f.name), phone = k.replace(/KeyBind$/, "MobileKey");
  for (const i of f.blocks) {
    const own = { ...(out.get(i) ?? {}) }, was = blocks[i].set ?? {};
    delete own[k];
    if (f.kind === "keys") delete own[phone];
    if (to !== undefined) {
      const v = f.kind === "sliders" ? fit(has(configOf(blocks[i].n), "sliders", f.name) as Slider, Number(to)) : to;
      if (v !== valueOf(blocks, new Map([[i, own]]), i, f)) {
        own[k] = v;
        if (f.kind === "keys" && was[phone] !== undefined) own[phone] = v; // (the button on a phone had a key of its own: it goes along)
      }
    }
    if (Object.keys(own).length) out.set(i, own); else out.delete(i);
  }
  return out;
}
/** How many settings are changed on the blocks that are still there. */
export const countChanges = (edits: Edits, removed: Set<number>) => [...edits].reduce((n, [i, e]) => n + (removed.has(i) ? 0 : Object.keys(e).filter((k) => !k.endsWith("/MobileKey")).length), 0);
/** The blocks that are left, with their changes. */
export const result = (blocks: Block[], removed: Set<number>, edits: Edits): Block[] => blocks.flatMap((b, i) => (removed.has(i) ? [] : [edits.has(i) ? { ...b, set: { ...(b.set ?? {}), ...edits.get(i) } } : b]));
