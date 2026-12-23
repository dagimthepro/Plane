# Skyprint

An auto-cloner for Plane Crazy (Roblox). It copies another player's build, or one you saved, onto your own plot: every block at its spot, floor by floor, then the colors and the block settings.

## Run it

Paste this into your executor while you are in Plane Crazy:

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/dagimthepro/Plane/main/Skyprint.lua"))()
```

It always loads the newest version in this repo.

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

## Good to know

- Pick a speed from 1 (slow) to 7 (fast), or Auto. If blocks get missed, go down a number.
- Saved builds and options are in the folder `PlaneCrazyCloner` in your executor's workspace.
- Blocks that need a gamepass, an event or Robux are skipped. The script never clicks in a buy window.
- Settings can only be read while the other player is flying their plane, so be in the server when they spawn it. A few seconds are enough. A motor's speed only shows while they use it. What is drawn on a Logic Board can't be copied.
- If your plane hangs at "Waiting for the server to respond", join again. The game keeps your build. Then press **Copy settings** once more; it sets only what is missing.

Version 3.3, made for game update 104 (place versions 7629 and 7630).
