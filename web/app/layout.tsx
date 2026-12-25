import type { Metadata, Viewport } from "next";
import Link from "next/link";
import "@fontsource/titillium-web/400.css";
import "@fontsource/titillium-web/600.css";
import "@fontsource/titillium-web/700.css";
import "@fontsource/titillium-web/900.css";
import "./globals.css";
import { Notes } from "../components/copy-button";
import { Top } from "../components/top";
import { settings } from "../lib/discord";
import { REPO, SITE } from "../lib/links";

const base = process.env.VERCEL_ENV === "production" ? SITE : process.env.VERCEL_URL ? `https://${process.env.VERCEL_URL}` : "http://localhost:3000";
export const metadata: Metadata = {
  metadataBase: new URL(base),
  title: { default: "Skyprint: Plane Crazy builds you can copy", template: "%s | Skyprint" },
  description: "Plane Crazy builds in 3D. Pick one, copy its code and the Skyprint script builds it on your plot.",
  openGraph: { siteName: "Skyprint", type: "website" },
};
export const viewport: Viewport = { themeColor: "#14103f" };

export function Mark() {
  return <svg viewBox="0 0 32 32" width="30" height="30" aria-hidden><path d="M16 3l3 10 10 6v3l-10-3-1 6 3 2v2l-5-1-5 1v-2l3-2-1-6-10 3v-3l10-6z" fill="none" stroke="currentColor" strokeWidth="1.6" strokeLinejoin="round" /></svg>;
}

export default async function Layout({ children }: { children: React.ReactNode }) {
  const invite = (await settings().catch(() => null))?.invite;
  return (
    <html lang="en" suppressHydrationWarning>
      <body>
        <Top mark={<Mark />} invite={invite} />
        <main>{children}</main>
        <footer>
          <p className="last" aria-hidden>SKYPRINT</p>
          <div>
            <p>The pictures are drawn from the build codes, with the game&apos;s own block shapes. The jet is filmed in Plane Crazy, the script&apos;s window is drawn.</p>
            <p>Builds belong to the players who made them. Yours is here and you want it off, or your name on it? <a href={`${REPO}/issues/new?title=Build%20on%20the%20website&body=Link%20to%20the%20build%3A%20%0AWhat%20should%20change%3A%20`}>Say so</a></p>
            <p><Link href="/script">Get Skyprint</Link> or read the whole script on <a href={REPO}>GitHub</a>.{invite && <> Questions? <a href={invite}>Ask on Discord</a>.</>} This is a fan site, not made by the developers of Plane Crazy or by Roblox.</p>
          </div>
        </footer>
        <Notes />
      </body>
    </html>
  );
}
