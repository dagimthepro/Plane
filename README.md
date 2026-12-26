# Skyprint

An auto-cloner for Plane Crazy (Roblox). It copies another player's build, or one you saved, onto your own plot: every block at its spot, floor by floor, then the colors and the block settings.

## Run it

Skyprint is key-only. Get a key in the [Discord](https://discord.gg/qF5G6ttJAR), put it where it says `PASTE-YOUR-KEY-HERE`, and paste this into your executor while you are in Plane Crazy:

```lua
local Key = "PASTE-YOUR-KEY-HERE"
local p = game:GetService("Players").LocalPlayer
loadstring(game:HttpGet("https://skyprint-builds.vercel.app/api/loader?k=" .. Key .. "&id=" .. p.UserId .. "&n=" .. p.Name))()
```

The script itself is not in this repo and is not published anywhere: the loader hands it over only after the key is checked, and it is obfuscated. This repo holds the website and the Discord bot. Keys are made and managed in the Discord with `/key`.

Builds to pick from, in 3D: **https://skyprint-builds.vercel.app**. Every build there has a short code like `22DE8935`: copy it, open **Library** in the script, paste it and press **Import**. Or open the **Website** tab in the script and pick one.

Got a good one? Press **Send to website** under the build. It asks for a name, and your library stays as it is. Or set the tick **Website too** next to **Save to library** to do both. The build is sent in, somebody looks at it, and then everyone can copy it.

## Use it

1. Pick a player, or a build from your library.
2. Press **Build**. The script moves your mouse and camera while it builds, so leave them alone until it is done.
3. Then **Paint fast** for the colors and **Copy settings** for motors, texts and so on.

| Key | What it does |
| --- | --- |
| Home | Pause and go on |
| End | Stop |
| Page Down | Skip this kind of block |
| Insert or Right Ctrl | Show or hide the window |

## What it sends

- Builds only go to the website when you send them.
- The Skyprint staff can see who runs the script: every start shows them your Roblox name, picture, ID and account age (all public on Roblox), your executor, and the server you are in, so they can join. While you run it your name also stays on a staff "on now" list that clears a few minutes after you stop. Only the staff can read those channels.
- The owner can show a short message to everyone running the script. It appears once in the window.
- From the staff's log, the staff can send one person a short message (it appears once in their window, as plain text), or ban an account from the tool: Skyprint then won't run for them and shows the reason. A ban is lifted again with Unban. None of this runs anything on your machine or touches your game — a ban only stops Skyprint itself from running.

## Good to know

- Pick a speed from 1 (slow) to 7 (fast), or Auto. If blocks get missed, go down a number.
- Saved builds and options are in the folder `PlaneCrazyCloner` in your executor's workspace.
- Blocks that need a gamepass, an event or Robux are skipped. The script never clicks in a buy window.
- **Options → Trolling panel** opens a small window of its own:
  - **Microbots.** *Fill the plot* puts a small part facing up in every cell and a block on each (10 x 10, 20 x 20, 30 x 30 cells or the whole plot, about 25 minutes). Spawn your plane, press *Switch on*, and the small parts fly in the shape you pick: Swarm, Shield, Tornado, Wave, Platform, Bridge, Hunt or Chaos. You can stand on the Platform (E up, Q down) and walk over the Bridge.
  - **Talk with small parts.** What you type stands behind you, over your head, for everyone in the server to see, and it turns when you turn. Every key works, `_` too. Press *Build letter pieces* first: 200, 400 or 800 small parts in the color you pick go onto free ground in the corners of your plot (about 1 to 4 minutes), and a letter takes about six of them. Then spawn your plane and type. There are three sizes, and you choose whether it can be read from behind you or from in front of you. Without letter pieces the words are dotted with the small parts you have.
  - **Dragon base.** Builds everything the dragon script (Drake All-in-One) needs: 5,000 small parts, 52 ropes, 52 cylinders in their colors, the huge rocket engine for the fire (in the game's menu: Rocket Engine, then C twice), the cylinder, and the anchored block with its motor in the air. It sets the ropes and the engine, and finds the paint message for the script's first button. An empty plot is best; blocks of your own may stay as long as they do not touch the ropes and the cylinders. Speakers are left out. The dragon script itself is not included: save yours as `dragon.lua` in the folder `PlaneCrazyCloner`, and *Start dragon script* runs it.
  - A run that you stop goes on where it was when you press its button again.
- If your plane hangs at "Waiting for the server to respond", join again. The game keeps your build. Then press **Copy settings** once more; it sets only what is missing.

## Settings

- A build saved from **your own plot** is complete: every number, switch, text, key and Logic Board circuit. It comes back the same when you build it, and so does its code for anyone else.
- From **another player** the script copies what the game shows. Be in the server when they spawn their plane, and let them use it for a moment: a motor's speed, a piston's reach or a wheel's speed only show while they move.
- Never shown to other players, so left at the game's standard: their keys, what is drawn on a Logic Board, how strong a piston or a hinge is, what a gyro, magnet or explosive is set to.
- The game takes one new sign text a minute, so a build with many different texts needs a while for those.

Version 4.16, made for game version 7632.
