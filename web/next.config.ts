import type { NextConfig } from "next";
import { readFileSync } from "node:fs";

// the pictures of the builds in seed/ are plain files, and never change under their name
const seeds = (JSON.parse(readFileSync("seed/list.json", "utf8")) as { id: string; rev: string }[]).map((e) => `${e.id}-${e.rev}`).join("|");
const config: NextConfig = {
  poweredByHeader: false,
  // what the pages read from the disk while the website runs
  outputFileTracingIncludes: { "/b/**": ["./public/pic/*.webp", "./assets/*.woff"], "/api/**": ["./seed/*.txt"] },
  headers: async () => [
    { source: `/pic/:file((?:${seeds || "none"})-[abs](?:-big)?\\.(?:webp|png))`, headers: [{ key: "Cache-Control", value: "public, max-age=31536000, immutable" }] },
    { source: "/film/:file*", headers: [{ key: "Cache-Control", value: "public, max-age=31536000, immutable" }] }, // (their addresses carry a number)
    { source: "/data/:file*", headers: [{ key: "Cache-Control", value: "public, max-age=86400, stale-while-revalidate=604800" }] },
    { source: "/:path*", headers: [{ key: "X-Content-Type-Options", value: "nosniff" }, { key: "Referrer-Policy", value: "strict-origin-when-cross-origin" }] },
  ],
};
export default config;
