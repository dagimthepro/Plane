import type { Metadata } from "next";
import Link from "next/link";
import { CopyScript } from "../../components/code-buttons";
import { DISCORD, LOADSTRING } from "../../lib/links";
export const metadata: Metadata = { title: "Get the script", description: "Run Skyprint in Plane Crazy: copy builds block by block, with colors and settings." };

export default function Script() {
  return (
    <div className="page">
      <h1>Get the script</h1>
      <p>Skyprint needs a key. Get one in the <a href={DISCORD}>Discord</a>, put it where the loader says <code>PASTE-YOUR-KEY-HERE</code>, then paste the loader into your executor while you are in Plane Crazy.</p>
      <div className="grab"><pre><code>{LOADSTRING}</code></pre><CopyScript big /></div>
      <div className="shots">
        <img src="/film/window-library.webp?3" alt="The Skyprint window with a gallery of saved builds" width={1312} height={864} loading="lazy" />
        <img src="/film/window-build.webp?3" alt="One build in the Skyprint window, with its picture, its facts and the Build button" width={1312} height={864} loading="lazy" />
      </div>
      <div className="cols">
        <section>
          <h2>What it does</h2>
          <ul>
            <li>Builds a code from <Link href="/#builds">this site</Link> on your plot, floor by floor, and fixes blocks that went wrong.</li>
            <li>Paints it, and sets motors, compress blocks, texts and keys when they are in the code.</li>
            <li>Copies the build of a player in your server and keeps it in your library, with a picture of it parked and spawned.</li>
            <li>Goes on where it stopped when your game crashes.</li>
          </ul>
        </section>
        <section>
          <h2>Good to know</h2>
          <ul>
            <li>It moves your mouse and camera while it builds. Leave them alone until it is done.</li>
            <li>Pick a speed from 1 to 7. If blocks get missed, go down a number.</li>
            <li>Blocks that need a gamepass are left out.</li>
            <li>Settings of another player&apos;s plane are read while they fly it. Your own builds are saved complete.</li>
          </ul>
        </section>
        <section>
          <h2>What it sends</h2>
          <ul>
            <li>A build only goes on this website when you send it.</li>
            <li>The Skyprint staff can see who runs the script: your Roblox name, picture, ID and account age (public on Roblox), your executor and the server you are in, so they can join. While you run it your name also stays on a staff &ldquo;on now&rdquo; list that clears a few minutes after you stop.</li>
            <li>The owner can show a short message to everyone running the script. It appears once in the window.</li>
          </ul>
        </section>
        <section>
          <h2>Keys</h2>
          <table className="keys"><tbody>
            <tr><th scope="row">Insert</th><td>Shows or hides the window</td></tr>
            <tr><th scope="row">Home</th><td>Pauses, and goes on</td></tr>
            <tr><th scope="row">End</th><td>Stops</td></tr>
            <tr><th scope="row">Page Down</th><td>Skips this kind of block</td></tr>
          </tbody></table>
        </section>
      </div>
      <p>No key yet? Get one in the <a href={DISCORD}>Discord</a>.</p>
    </div>
  );
}
