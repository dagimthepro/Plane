import data from "../public/data/catalog.json" with { type: "json" };
import type { Catalog } from "./catalog.ts";
import { shapeMaker } from "./shapes.ts";

export const catalog = data as unknown as Catalog;
export const shapes = shapeMaker(catalog);
