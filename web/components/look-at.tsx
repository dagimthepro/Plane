"use client";
import { useEffect, useState } from "react";
import { decode, type Build } from "../lib/codec.ts";
import { number } from "../lib/links.ts";
import { Viewer } from "./viewer";

/** A build that waits for a yes in Discord. */
export function LookAt({ at }: { at: string }) {
  const [build, set] = useState<Build>(), [wrong, setWrong] = useState("");
  useEffect(() => { fetch(`/api/look/${encodeURIComponent(at)}`).then(async (r) => { const t = await r.text(); if (!r.ok) throw new Error(t); set(decode(t)); }).catch((e) => setWrong(e instanceof Error ? e.message : "This build could not be loaded.")); }, [at]);
  return (
    <div className="opener">
      <h2>{build ? <>{build.name}<span>{number(build.blocks.length)} blocks</span></> : wrong ? "Nothing to see here" : "Loading the build"}</h2>
      <p>{wrong || "Only people with this link can see it. It goes on the website when you press Allow in Discord."}</p>
      {build && <Viewer build={build} />}
    </div>
  );
}
