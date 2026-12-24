"use client";
import Link from "next/link";
import { usePathname } from "next/navigation";
import { useEffect, useState } from "react";

/** The bar at the top: clear over the opening, solid everywhere else. */
export function Top({ mark }: { mark: React.ReactNode }) {
  const home = usePathname() === "/", [down, set] = useState(false);
  useEffect(() => { const look = () => set(scrollY > 24); look(); addEventListener("scroll", look, { passive: true }); return () => removeEventListener("scroll", look); }, []);
  return (
    <header className={`top ${home && !down ? "clear" : ""}`}>
      <Link href="/" className="brand">{mark}Skyprint</Link>
      <nav><Link href="/#builds">Builds</Link><Link href="/open">Open a code</Link><Link href="/script" className="get">Get the script</Link></nav>
    </header>
  );
}
