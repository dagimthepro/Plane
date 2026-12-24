import type { Metadata } from "next";
import { CopyScript } from "../../components/code-buttons";
import { LOADSTRING, REPO } from "../../lib/links";
export const metadata: Metadata = { title: "Get the script", description: "Run Skyprint in Plane Crazy: copy builds block by block, with colors and settings." };

export default function Script() {
  return (
    <div className="script">
      <h1>Get the script</h1>
      <p>Paste this into your executor while you are in Plane Crazy. It always loads the newest version.</p>
      <pre><code>{LOADSTRING}</code></pre>
      <CopyScript big />
      <div className="cols">
        <section>
          <h2>What it does</h2>
          <ul>
            <li>Builds a code from this site on your plot, floor by floor, and fixes blocks that went wrong.</li>
            <li>Paints it and sets motors, compress blocks, texts and keys when they are in the code.</li>
            <li>Copies the build of a player in your server and keeps it in your library, with a picture of it parked and spawned.</li>
            <li>Goes on where it stopped when your game crashes.</li>
          </ul>
        </section>
        <section>
          <h2>Good to know</h2>
          <ul>
            <li>It moves your mouse and camera while it builds. Leave them alone until it is done.</li>
            <li>Pick a speed from 1 to 7. If blocks get missed, go down a number.</li>
            <li>Home pauses, End stops, Insert shows or hides the window.</li>
            <li>Blocks that need a gamepass are left out.</li>
            <li>Settings of another player's plane are read while they fly it. Your own builds are saved complete.</li>
          </ul>
        </section>
      </div>
      <p>The whole script is on <a href={REPO}>GitHub</a>.</p>
    </div>
  );
}
