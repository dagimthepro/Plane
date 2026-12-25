import type { Build } from "./codec.ts";

/** What the script calls the source of a build that somebody changed here for themselves (FIX.EDITED): it does not send those to the website by itself. */
export const EDITED = "website edit";
/** A changed build as one of its own. Its number comes from its blocks in their order, so the order is turned round: with only a key changed it would
 *  otherwise have the number of the build it is from and be mixed up with that. (The spawned shape goes by the order of the blocks and is left out.) */
export function mine(b: Build, title: string): Build {
  return { ...b, name: `${title.slice(0, 60)}, changed`, source: EDITED, blocks: [...b.blocks].reverse(), pose: undefined };
}
