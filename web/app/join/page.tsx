import type { Metadata } from "next";
import { Join } from "../../components/join";
import { PLACES, joinApp } from "../../lib/runs";

export const metadata: Metadata = { title: "Join a server", robots: { index: false } };
/** Opens Roblox in one server of the game. The links to it are in the staff's channel on Discord. */
export default async function Page({ searchParams }: { searchParams: Promise<Record<string, string | string[] | undefined>> }) {
  const { place, job } = await searchParams, app = joinApp(String(place ?? ""), String(job ?? ""));
  return (
    <div className="page">
      <h1>{app ? `Join them in ${PLACES[String(place)]}` : "That link is not complete"}</h1>
      {app ? <Join app={app} /> : <p>Copy it again from Discord, all of it.</p>}
    </div>
  );
}
