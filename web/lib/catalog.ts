// The game's block types and their visible parts (public/data/catalog.json, taken from the game itself).

/** shape, size x y z, place x y z (from the block's middle), colour 0xRRGGBB, material number, transparency, turn (3x3, row by row; none = straight) */
export type PartDef = [number, number, number, number, number, number, number, number, number, number, number[]?];
export type Catalog = {
  v: number;
  mats: string[];
  /** shown name, category in the build menu, parts */
  blocks: Record<string, [string, string, PartDef[]]>;
  meshes: { v: number[]; f: number[] }[];
};
export const BOX = 0, WEDGE = 1, CORNER = 2, CYLINDER = 3, BALL = 4, HALF_BALL = 5, BALL_CORNER = 6, FIRST_MESH = 10;
/** a cell of the game's grid, in studs */
export const CELL = 2.5;
