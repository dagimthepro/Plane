"use client";
import Link from "next/link";
import { usePathname } from "next/navigation";
import { useEffect, useRef, useState } from "react";

/** The bar at the top: clear over the opening, solid everywhere else. */
export function Top({ mark, invite }: { mark: React.ReactNode; invite?: string }) {
  const home = usePathname() === "/", [down, set] = useState(false), spot = useRef<HTMLElement>(null);
  useEffect(() => { const o = new IntersectionObserver(([e]) => set(!e.isIntersecting)); o.observe(spot.current!); return () => o.disconnect(); }, []);
  return (
    <>
      <i ref={spot} className="spot" aria-hidden />
      <header className={`top ${home && !down ? "clear" : ""}`}>
        <Link href="/" className="brand">{mark}Skyprint</Link>
        <nav><Link href="/#builds">Builds</Link><Link href="/open">Open a code</Link>{invite && <a href={invite} className="far">Discord</a>}<Link href="/script" className="get">Get the script</Link></nav>
      </header>
    </>
  );
}
