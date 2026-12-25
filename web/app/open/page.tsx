import type { Metadata } from "next";
import type { Item } from "../../components/gallery";
import { OpenCode } from "../../components/open-code";
import { newerOf } from "../../lib/facts";
import { angles } from "../../lib/pictures";
import { list, withBox } from "../../lib/site";
import { skyOf } from "../../lib/sky";
export const metadata: Metadata = { title: "Open a code", description: "Paste a Skyprint build code and look at the build in 3D before you build it." };
export const revalidate = 86400;

export default async function Open() {
  const all = await list(), newer = newerOf(all), good = all.filter((e) => !newer.has(e.id) && e.colored > 0 && e.blocks < 3000).slice(0, 4);
  const items: Item[] = (await Promise.all(good.map(withBox))).map((e) => ({ ...e, flat: angles(e.type, e.size).a.height > 30, sky: skyOf(e), olds: 0 }));
  return <OpenCode items={items} />;
}
