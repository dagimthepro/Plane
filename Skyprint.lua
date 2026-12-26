-- Skyprint 4.14, the auto-cloner for Plane Crazy.
--
-- Pick a player's build, or one from your library, and press Build: every block goes onto your own plot, at its own spot and turned
-- the same way, floor by floor. Colors and Settings are the next two stops: Paint puts the colors on, Copy settings sets the motors,
-- compress blocks, texts and so on with the game's own configure menu.
--
-- Keys: Home pauses and goes on, End stops, Page Down skips this kind of block, Insert or Right Ctrl shows or hides the window.
-- Saved builds, options and the note of an unfinished build are files in the executor's workspace folder PlaneCrazyCloner.
--
-- How a block gets placed: the game's own block table (ReplicatedStorage.ModuIes.BlockDef) says which grid cells a block fills and
-- which cell it hangs on. The script works out the turn, the cell and a face to click from that, looks at the preview in your hand,
-- and clicks only when the preview sits exactly on the spot. After the click the block itself is checked; a wrong one is taken out
-- with the Delete tool and placed again, slowly. The server accepts blocks only from the game's own tool, so placing is done with real
-- mouse moves and clicks inside Roblox (VirtualInputManager), never with messages of our own.
--
-- New in 4.14
--   * Options -> Trolling panel -> Talk with small parts: what you type stands behind you, over your head, and turns with you. It has nothing to do with the
--     camera any more. It comes by itself while you type, stays while you walk or fly, and comes back with your next plane. Clear takes it down.
--   * Every key has a letter of its own now, "_" and all other signs too. A letter is a few long straight pieces (about six) instead of up to a hundred dots, so
--     it is solid, easy to read, and hardly any work for your game: 60 pieces fly where 800 did.
--   * "Build letter pieces" makes them for you: 200, 400 or 800 small parts in four lengths, in the color you pick, with their sizes set. They go on free ground in the
--     corners of your plot. On a full plot it asks, and then small parts that have no size yet become the pieces.
--   * Three sizes of letters, and you choose whether they can be read from behind you or from in front of you. Without letter pieces the words are dotted with the small
--     parts you have.
--
-- New in 4.13
--   * Options -> Trolling panel -> Spell it with the parts: type words in the box, press Spell it, and your spawned plane's small parts fly up into the
--     air and spell them out. Because the parts really move there (same as the other microbot shapes), everyone in the server sees the words. A 5x7
--     letter shape holds A-Z, 0-9, space and . , ! ? ' - : (up to 14 characters). Switch off and they land like the other shapes.
--
-- New in 4.12
--   * From the staff's script-log channel (or /owner), a Message or Ban button next to anyone running the script. A message shows once in their window, as plain
--     text only — never run. A ban stops Skyprint running for that account and shows them the reason you typed. It is lifted with Unban. Only the staff (Manage
--     Server) see the buttons. Nothing here runs anything on anyone's machine or touches their game.
--
-- New in 4.11
--   * Dragon base: it has the huge rocket engine again. The game never took it out: it is the Rocket Engine in its third size (press C twice). 4.9 wanted it a
--     block too deep, so it was never placed, and 4.10 took other engines for it. A base from 4.9 or 4.10 only gets what it is missing.
--   * Dragon base: blocks of your own may stay on the plot now, as long as they do not touch the ropes and the cylinders.
--   * Dragon base: the ropes are painted dark. Their plates hang in the dragon's body, and white they stick out of it.
--   * Big blocks that stand on the ground (like that engine) are placed straight away: the script knows now that the game lifts them out of the ground.
--
-- New in 4.10
--   * Dragon base: other engines for the fire (see 4.11).
--
-- New in 4.9 (all of it in the Trolling panel, see Options)
--   * Microbots are made of small parts instead of Seats, up to 2,601 of them, and the script puts them on your plot by itself: one facing up in every cell,
--     and a block on each. 10 x 10, 20 x 20, 30 x 30 cells or the whole plot; a run that was stopped goes on where it was.
--   * You can stand on the Platform (E goes up, Q down) and walk over the Bridge now. In 4.8 you fell through both.
--   * Dragon base: builds everything the dragon script (Drake All-in-One) needs, paints its 52 cylinders, sets the ropes, the engine and the anchored block, and
--     finds the paint message for it. Your own dragon script starts from the panel too, when it is in the workspace folder as dragon.lua.
--
-- New in 4.8
--   * The Trolling panel is now Microbots: the detached Seats flow into formations you pick (Swarm, Shield, Tornado, Wave, Platform, Bridge, Hunt, Chaos).
--
-- New in 4.7
--   * A "Trolling panel" button in Options opens a small floating ON/OFF panel (a seat-grab prank). Put a couple of Seat blocks on your build first.
--   * While the owner's log is on, the script pings now and then so the owner's "on it now" list on Discord stays right, and shows a PSA the owner set.
--
-- New in 4.6
--   * A build that you change on the website a second time: what you set back there is set back in your library too, instead of keeping the first change.
--   * While the website's owner has the list of starts on, the first screen says in one line that the Skyprint staff can see who uses the script and where.
--
-- New in 4.5
--   * Import also takes a short code. On the website "Copy code" now gives the build's eight-character code (like 22DE8935) instead of the whole long string;
--     paste that, the "#"/"SKY-" forms, or the build's link into Import and the script loads the rest from the website. A full pasted code still works offline.
--
-- New in 4.4
--   * "Send to website" puts a player's build (or your own plot) on the website without saving it in your library. It only asks for a name.
--   * When the owner of the website turns it on, the staff of the Skyprint Discord see who starts the script (Roblox name, picture, ID, executor and the
--     server), so they can help and come along.
--   * Builds that you change on the website (keys, settings, blocks taken out) are imported as a build of their own, next to the one they come from, and
--     stay with you: they do not go back on the website by themselves.
--
-- New in 4.3
--   * Cylinders and half cylinders come out right. The game has two kinds of them that look the same: one sits on a corner of the grid, the other in the
--     middle of a cell. In other players' builds the second kind was taken for the first and ended up 1.77 studs over. Now the place it stands on says
--     which one it is. Builds you saved before are put right when you use them, and Build again on an old copy swaps the wrong ones.
--   * A new window that looks like the website: every build stands in its own piece of sky with its number of blocks behind it, what comes next has the
--     big yellow button, and Library and Website are walls of posters.
--   * The card of a run says in big numbers how many percent are done.
--   * The picture of a spawned build leaves out blocks that came off while it was driven.
--   * Should the new window not open in your game, version 4.2 opens by itself, and the console says what went wrong.
--
-- New in 4.2
--   * A tick next to Save: "Put it on the website". The build is sent in, somebody looks at it, and then it is on the website for everyone. The link under a
--     saved build says how far it is, and a note tells you when it is taken. Without the tick nothing is sent.
--   * For the owner of a website: the Discord button on the Website tab opens the page where a Discord bot is set up. New builds come to your channel with
--     a picture and the buttons Allow and Decline.
--   * A build that was saved again and again while it grew is in the Website tab only once, and its gallery has bigger pictures.
--   * The intro shows your builds the way they look when they are spawned.
--
-- New in 4.1
--   * A new intro: a short film, played live in the game with builds out of your own library. They take off, drive, put themselves together and get painted
--     in real places of the map, and every time it is another film. The song goes on behind the window and fades out slowly. A click ends it.
--   * Library and Website open as a gallery with big pictures, a search field and three orders. The build under the pointer turns. The small button next to
--     the tabs switches to the list.
--   * Saved builds have proper names in the library (the ones they have on the website), with the player they came from under it.
--   * After Copy colors with the camera the game's Hex box kept the keyboard, and the next key the script pressed went into it. Fixed.
--   * A few blocks of something else that happen to stand in the right spots are no longer taken for the beginning of a build ("Carry on").
--   * The card of a run has a whole line for what is being done right now.
--
-- New in 4.0.2
--   * Messages about something that went well no longer look like warnings.
--   * The intro's files come from the website when GitHub does not answer.
--
-- New in 4.0.1
--   * The website is online: https://skyprint-builds.vercel.app. Its builds are on the third tab, to look at and to build without a code.
--   * Your library goes there by itself when the website is yours. A build that keeps changing is sent again at most every two hours.
--
-- New in 4.0 (made for game version 7632)
--   * The game's update hid many settings of other players' planes, and version 3.3 took what was left for real: lights, pistons and trails got wrong values.
--     Every reader is rewritten and was checked with two accounts, one flying random settings, the other reading them. What does not show is left at the
--     game's standard and named, never guessed. New: texts with font, outline and size, lights, small parts, smoke, wheels, conveyors, piston reach and speed.
--   * Copy settings: one paste per block carries all its numbers, switches, texts, keys and Logic Board circuits. Every block is checked after its paste.
--   * A build saved from your own plot is complete: every setting, key and circuit comes back when you build it, for you or for someone with the code.
--   * Saving a build also keeps the texts, signs and displays of a parked build. Saving it again brings its colors and settings up to date.
--   * Two pictures of every build in the library: parked, and spawned.
--   * Two accounts on one computer no longer write over each other's unfinished build.
--   * A Website tab for builds on skyprint-builds.vercel.app, and an intro when the script opens (a click ends it).
--
-- New in 3.3 (settings, after the game's update 104)
--   * Copy settings: a switch pressed too soon after its block's menu had opened never reached the game's server. The block showed it, but the
--     plane then hung at "Waiting for the server to respond" until you joined again. It now waits as long as the game needs (measured). Of
--     several numbers typed at the same moment the ones in the middle got lost as well; they go in one by one now.
--   * Compress blocks squeeze one after another, some 55 a second. On a big plane most of the powered ones had their turn late and were read as
--     not Powered. Now it counts when a block is told to squeeze, and its size is read once it has.
--   * Reading a plane's settings missed every block behind a compress block that acts at spawn: since the update those have moved by the time the
--     plane says it has loaded. The blocks' places are now taken the moment the plane comes in, so all of them are found.
--   * When a player flew another plane after you had saved one of theirs, the other plane's values went into blocks of the saved build that stood
--     in the same spots. Now a flight only goes to the build that it was, and the last few planes of a player are remembered, not just one.
--   * A plane that was flying already when the script started: settings of parts that had moved are left out instead of landing on a wrong block.
--   * Pasting settings is twice as fast (20 blocks a second), and the estimated time of a build is worked out from the speeds of 3.2.
--   * When the game does hang at "Waiting for the server to respond", the script says what to do.
--
-- New in 3.2
--   * Faster: the script aims at the next block while the last one is still on its way, and clicks as soon as it is certain where the
--     preview is going to land. Measured in the game: 783 blocks in 303 s (427 s before), 62 blocks in 34 s.
--   * Works with the game's update 104: the logic blocks (sensors, buttons, levers, displays, laser gates, Logic Board) are built like any
--     other block, and those of their settings that can be seen on a flying plane are copied, the motors' new Invisible switch too.
--     What is drawn on a Logic Board never shows to other players, so it can not be copied.
--   * Copy settings: a switch that was pressed right after a menu had opened was lost on the game's server, and after that the plane did not
--     spawn any more until you joined again. Fixed.
--   * Nothing that costs Robux is clicked: blocks you have none of count as locked, the Gamepasses tab is left alone (a click on it can open
--     the buy window), the game's offers are closed during a run, and while a buy window is open the script does not click at all.
--   * Long blocks that the game moves one cell over next to other blocks are placed right the first time; thin blocks (trails) can be taken out.
--   * Pausing while a block is being taken out gives you the mouse back in under a second.
--
-- New in 3.1
--   * Pausing while a wrong block was being taken out left the game's Delete tool in your hand, so a click of yours could delete a
--     block, and the wrong block stayed. Now the build tool is back before you get the mouse, and the wrong block comes out afterwards.
--
-- New in 3.0
--   * New window: a drawing sheet with your build on it (drag it to turn it), and one route: Blocks, Colors, Settings.
--   * Copy settings uses the game's Copy and Paste buttons: one block of every kind is set, and all others with the same settings get
--     it pasted. A block's menu now opens in a few frames, from close up, so blocks deep inside a build are reached too.
--   * Blocks are picked through the menu's own tabs instead of the search box, which froze the game for a moment every time.
--   * Paint again works when every color already matches; before, it could say "painted" while the game had sent nothing.
--   * Fast painting is careful now: the game kicks a player who asks twice for a part nobody can paint (the inside of a jet engine). Such
--     parts are left out, and after the first no the camera does the rest.
--   * The source is split into parts and every part was gone through; the notes of the old versions are out.

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local lp = Players.LocalPlayer
local env = getgenv and getgenv() or _G

-- Names read from the live game, place 166986752.
local GAME = {
	PLACE_VERSION = 7632, -- the version the last full test ran on; the window says so when the game is newer
	BUILDS = "^P[Il]ayerAircraft$", -- workspace folder, one Model per player name
	ZONES = "BuildingZones", -- workspace model, one Part per plot, with an ObjectValue "Owner" (Player)
	TEMPLATES = "BlockModeIs", -- ReplicatedStorage folder, one Model per block type
	PREVIEW = "BuildObjects", -- under CurrentCamera
	SEAT = "PilotSeat",
	MODULES = "ModuIes", -- ReplicatedStorage folder. Spelled with a CAPITAL I, not a lowercase L.
	BLOCK_DEF = "BlockDef", -- ModuleScript in it: block ID -> FixedName, Name, Model, ModelSizes, SkipThis
	-- Path in PlayerGui to the build menu frame; it holds Container.BlockMenu (tiles) and Container.SearchBar.SearchBox.
	MENU = { "BuildGUI2", "BuildMenu", "Container" },
}

local CFG = {
	-- Tuning guesses, not game facts. Change these if something is off.
	POS_TOL = 0.45, -- studs a block may be off and still count as built
	APPROX_RADIUS = 1.8, -- same, for blocks that were not on a clean 90 degree turn in the source build
	FLOOR_HEIGHT = 1, -- studs per floor
	TOUCH_GAP = 0.5, -- studs a neighbour face may sit from the empty spot and still count as touching
	VIEW_DIST = { 24, 16, 10 }, -- head-on camera distances tried first, far to near
	TILT_DIST = { 16, 10 }, -- when every head-on view is blocked: angled views from this far away
	TILT_ANGLES = { 35, 55 }, -- degrees away from head-on for those angled views (tried in 6 directions each)
	-- Only if all of those are blocked does the camera go into the empty spot itself (about 1 stud from the face).
	CAM_FRAMES = 8, -- frames a camera move is eased over (higher = smoother, slower)
	AIM_FRAMES = 4, -- same, for the small moves while aiming
	MAX_MOVES = 16, -- most mouse moves spent on ONE face of ONE block
	PLACE_BUDGET = 6, -- seconds spent lining up one block (all faces together) before moving on
	TRIES_PER_BLOCK = 1, -- tries per pass; a missed block waits for a new neighbour instead of being retried on the spot
	MAX_ATTEMPTS = 3, -- total tries on one block over the whole run before it is given up on
	GIVE_UP_TYPE = 12, -- misses of one block type (with none of that type ever placed) before the rest of that type is skipped (4 dropped a whole type of 41 blocks)
	DEFER_LIMIT = 6, -- times a block that came out a whole number of cells from its spot waits for a neighbour before it counts as a miss
	SLACK_AFTER = 2, -- from this many missed tries on, a block may be placed as near as the grid allows
	SLACK_TOL = 1.9, -- studs sideways that last-resort placing may be off (never away from the face)
	RETRY_SWEEPS = 1, -- when everything else is done, how many times to go back over every missed block
	FLOOR_REPAIRS = 2, -- how many times a floor's missed blocks are gone over before the next floor goes on top of them
	AUTO_CLEAN = true, -- when everything else is done, the scaffold cubes that still stand are taken out with the Delete tool
	CLEAN_UNREACHED = 12, -- cubes in a row that could not be taken out before one cleaning pass gives up (the next pass tries them again)
	TIDY = true, -- also take the scaffold out while the build goes on, as soon as no block that is still to be placed is near it
	TIDY_EVERY = 12, -- placed blocks between two looks at what can go (more on a big build: one look per hundredth of it)
	TIDY_MIN = 6, -- cubes that can go before the Delete tool is picked up for them (switching tools costs a few seconds)
	TIDY_REACH = 2.5, -- studs: a cube this close to a block that is still to be placed stays (it may be what that block is placed against)
	TIDY_BATCH = 40, -- cubes taken out in one go while building (the building carries on, and the next look takes the rest)
	ERASE_MARGIN = 0.3, -- studs of clear face around the spot the Delete tool is aimed at (the click must land on that block even a pixel off)
	ERASE_MARGIN_THIN = 0.12, -- the same for a block too thin for that (a plate seen from the side)
	CLOSE_POPUPS = true, -- the game's pop-up window (FIX.POPUPS) is closed by itself the moment it shows
	LAST_RESORTS = 2, -- when everything else is done: how many times every missed block is put back, with fresh support, for one more go
	WRONG_SIDE_RETRIES = 1, -- how many fresh camera readings to take before a "wrong side" reading is believed
	ERROR_LIMIT = 10, -- unexpected script errors (each one only skips a block) before the run gives up
	HOVER_WAIT = 0.2, -- seconds the mouse rests on a button before the click
	PICK_WAIT = 1.0, -- seconds to wait for the preview to appear after choosing a menu entry
	PICK_ROUNDS = 2, -- automatic attempts per block type before it is skipped
	PICK_BUDGET = 45, -- seconds spent on one block type (all attempts together) before it is skipped
	NOPICK_LIMIT = 8, -- stop if this many types fail (locked ones do not count) and none was ever picked
	VANISH_WAIT = 5, -- seconds your build or plot may be missing mid-run before it counts as gone
	SEARCH_WAIT = 0.5, -- seconds the menu gets to filter after text goes into the Search box
	BUILD_TOOL_KEY = Enum.KeyCode.One, -- the hotbar key of the build tool (it toggles, so it is only pressed when the menu is off screen)
	NEXT_VARIANT_KEY = Enum.KeyCode.C, -- steps forward through a tile's size list (the game shows C on screen)
	PREVIOUS_VARIANT_KEY = Enum.KeyCode.Z, -- steps back (the game shows Z on screen)
	-- A menu tile whose visible text contains one of these is never clicked (purchase or event entries).
	SKIP_TILE_WORDS = { "event", "robux", "buy", "gift", "premium", "vip", "gamepass", "purchase" },
	-- Where the mouse may rest to make the preview appear, as fractions of the screen. Only spots whose ray really
	-- hits your plot are used, so the mouse no longer tours the screen.
	PARK_SPOTS = { { 0.5, 0.55 }, { 0.6, 0.5 }, { 0.4, 0.5 }, { 0.5, 0.4 }, { 0.5, 0.7 }, { 0.3, 0.55 },
		{ 0.7, 0.55 }, { 0.3, 0.35 }, { 0.7, 0.35 }, { 0.3, 0.75 }, { 0.7, 0.75 } },
	OVERVIEW = Vector3.new(0, 35, 20), -- camera offset from the plot centre while picking
	-- Turned any way that fills the same space counts as correct for these (and for other plain box blocks).
	ANY_ROTATION = { BlockStd = true, HalfBlock = true, BlockBeam = true },
	-- A name containing one of these is always rotated exactly (guesses; being wrong only costs key presses).
	KEEP_ROTATION = { "Seat", "Wedge", "Corner", "Thrust", "Engine", "Wheel", "Motor", "Hinge", "Piston",
		"Servo", "Gun", "Cannon" },
	ROT_CAM_DIST = { 22, 14, 8 }, -- distances behind the spot (toward +Z) tried for the rotation camera
	ROT_CAM_HEIGHT = { 7, 3, 12 },
	TOWER_MAX = 40, -- most scaffold blocks in one tower
	MAX_TOWERS = 30, -- fewest extra towers/paths allowed for pieces that touch nothing; a build gets one per 6 blocks if that is more
	-- Scaffold block types. Names are from the PLAIN table of the previous version of this script; they are
	-- assumed to be plain blocks. Their sizes are read from the live templates, not hardcoded.
	SCAFFOLD = { "BlockStd", "HalfBlock" },
	GRID = 2.5, -- studs between preview positions (measured: the preview snaps in 2.5 stud cells)
	HALF_STEP = 1.25, -- thin blocks hang off one side of a grid line by half a cell (measured)
}
-- Scaffold blocks may land anywhere in the nearest grid cell, so accept up to this far from the planned spot.
CFG.FREE_RADIUS = CFG.GRID * 0.8

-- The way the camera looks for turn keys when it cannot stay where it is (T and Y follow the camera, see FIX.turnsFor).
local ROT_LOOK = Vector3.new(0, 0, -1)

-- When several block types look identical, the first one listed here is used.
local PLAIN = { BlockStd = 1, WedgeStd = 2, HalfBlock = 3, BlockBeam = 4 }
local BIND = "PC_AutoCloner_Cam"

-- An older copy keeps looking at flying planes for a while after it is closed (2.23 had no way to stop that). Its writes to the
-- settings file are switched off first, so they cannot overwrite what this copy keeps.
do
	local old = env.__PC_AUTO_API and env.__PC_AUTO_API.fix
	if type(old) == "table" then
		if type(old.bookFlush) == "function" then pcall(old.bookFlush) end -- (what it has not put away yet)
		old.dead = true
		for _, k in ipairs({ "bookPut", "bookSave", "readPlane", "bookApply" }) do
			if type(old[k]) == "function" then old[k] = function() return nil end end
		end
	end
end
if env.__PC_AUTO_DESTROY then pcall(env.__PC_AUTO_DESTROY) end

local okVim, VIM = pcall(function() return game:GetService("VirtualInputManager") end)
if not okVim then VIM = nil end

local busy, cancel, skip = false, false, false
local running, paused = false, false
local pauses = 0 -- counts pauses, so a quick pause and resume still redoes the block it interrupted
local selected, view = nil, nil
local conns = {}
local gui, hud, out, marker
local skipB, stopB, pauseB
local lastReport, lastUnknown = {}, {}
local mineRef, activeZone
local rotationNotes = {}
local stats = { placed = 0, scaffold = 0 }
local lastPickWhy = nil
local everPicked = false
local pickLog = {}
local pickDeadline = math.huge -- os.clock() value after which picking the current block type is given up

-- The window is in CoreGui, which only a thread with the executor's identity may touch. Something can lower
-- that identity during an action, so it is checked and put back.
local getId = getthreadidentity or getidentity
local setId = setthreadidentity or setidentity
local HOME_ID = getId and getId()

local function keepIdentity()
	if not (setId and HOME_ID) then return end
	local now = getId()
	if now == HOME_ID then return end
	setId(HOME_ID)
	warn(("[skyprint] thread identity had changed to %d, restored to %d\n%s"):format(now, HOME_ID, debug.traceback()))
end

local function outOfTime() return os.clock() > pickDeadline end

-- Moves the held camera to `cf` in a few eased steps instead of jumping, so the screen does not twitch.
-- Nothing reads the camera until this returns, so every screen position worked out afterwards is correct.
local function setView(cf, frames)
	local from = view
	if not from or ((from.Position - cf.Position).Magnitude < 0.05 and from.LookVector:Dot(cf.LookVector) > 0.9999) then
		view = cf
		return
	end
	frames = frames or CFG.CAM_FRAMES
	for i = 1, frames do
		if cancel then break end
		local a = i / frames
		a = a * a * (3 - 2 * a)
		view = from:Lerp(cf, a)
		task.wait()
	end
	view = cf
end

---------------------------------------------------------------- block types
-- Other players' blocks are all named "Model" (seats excepted), so the type is recovered by comparing
-- shape, size, mesh and look with the block templates the client already has.
local function mainPart(m)
	if m.PrimaryPart then return m.PrimaryPart end
	local best, volume
	for _, d in ipairs(m:GetDescendants()) do
		if d:IsA("BasePart") then
			local v = d.Size.X * d.Size.Y * d.Size.Z
			if not volume or v > volume then best, volume = d, v end
		end
	end
	return best
end

local function partKey(p)
	local function n(v) return math.floor(v * 20 + 0.5) end -- 0.05 stud buckets
	local extra = ""
	if p:IsA("MeshPart") then
		extra = p.MeshId:match("%d+$") or p.MeshId
	elseif p:IsA("Part") then
		extra = p.Shape.Name
	end
	return ("%s %d,%d,%d %s"):format(p.ClassName, n(p.Size.X), n(p.Size.Y), n(p.Size.Z), extra)
end

local function fullKey(m)
	local list = {}
	for _, d in ipairs(m:GetDescendants()) do
		if d:IsA("BasePart") then list[#list + 1] = partKey(d) end
	end
	table.sort(list)
	return table.concat(list, "+")
end

local catalog
local function loadCatalog()
	if catalog then return catalog end
	local templates = ReplicatedStorage:FindFirstChild(GAME.TEMPLATES)
	if not templates then error("ReplicatedStorage." .. GAME.TEMPLATES .. " is missing (was the game updated?)") end
	local c = { byName = {}, full = {}, main = {} }
	for _, t in ipairs(templates:GetChildren()) do
		local part = mainPart(t)
		if part then
			local rec = { name = t.Name, model = t, part = part, full = fullKey(t), main = partKey(part) }
			c.byName[t.Name] = rec
			c.full[rec.full] = c.full[rec.full] or {}
			table.insert(c.full[rec.full], rec)
			c.main[rec.main] = c.main[rec.main] or {}
			table.insert(c.main[rec.main], rec)
		end
	end
	if not next(c.byName) then error("no block templates are loaded yet, try again") end
	catalog = c
	return c
end

local function sameColor(a, b)
	return math.abs(a.R - b.R) + math.abs(a.G - b.G) + math.abs(a.B - b.B) < 0.02
end

local function likeness(a, b)
	local score = 0
	if a.Material == b.Material then score = score + 4 end
	if math.abs(a.Transparency - b.Transparency) < 0.05 then score = score + 3 end
	if sameColor(a.Color, b.Color) then score = score + 2 end
	if (a:FindFirstChildOfClass("Attachment") ~= nil) == (b:FindFirstChildOfClass("Attachment") ~= nil) then
		score = score + 1
	end
	return score
end

local function plainFirst(a, b)
	local pa, pb = PLAIN[a] or 99, PLAIN[b] or 99
	if pa ~= pb then return pa < pb end
	if #a ~= #b then return #a < #b end
	return a < b
end

local known = setmetatable({}, { __mode = "k" })

-- Block type of a model, plus "A/B/C" when it could not be told apart from others.
local function identify(m)
	local c = loadCatalog()
	if c.byName[m.Name] then return m.Name end
	local hit = known[m]
	if hit then return hit.name, hit.others end
	local part = mainPart(m)
	if not part then return nil end
	local list = c.full[fullKey(m)] or c.main[partKey(part)]
	if not list then return nil end
	local best, names = -1, {}
	for _, r in ipairs(list) do
		local score = likeness(part, r.part)
		if score > best then
			best, names = score, { r.name }
		elseif score == best then
			names[#names + 1] = r.name
		end
	end
	table.sort(names, plainFirst)
	local others = #names > 1 and table.concat(names, "/") or nil
	known[m] = { name = names[1], others = others }
	return names[1], others
end

-- Glass, ice and poo blocks have no build menu tile, so use the plain block of the same shape.
do
	local SUBSTITUTE = {
		BlockGlass = "BlockStd", IceBlockStd = "BlockStd", BlockStdPoo = "BlockStd",
		GlassBeam = "BlockBeam", GlassHalfBlock = "HalfBlock",
		GlassWedgeStd = "WedgeStd", IceWedgeStd = "WedgeStd",
		GlassHalfWedgeStd = "HalfWedgeStd", GlassCornerWedgeStd = "CornerWedgeStd",
		GlassWedge1x2 = "Wedge1x2", GlassWedge1x3 = "Wedge1x3",
	}
	local exact = identify
	identify = function(m)
		local name, others = exact(m)
		return SUBSTITUTE[name] or name, others
	end
end

-- The game may reuse one preview model for different blocks, so previews are never read from the memory above.
local function previewName(m)
	known[m] = nil
	return (identify(m))
end

-- True if a preview model is this block type, whether or not the game named it.
local function looksLike(m, name)
	if m.Name == name then return true end
	local c = loadCatalog()
	local t = c.byName[name]
	if c.byName[m.Name] or not t then return false end
	local part = mainPart(m)
	return part ~= nil and (fullKey(m) == t.full or partKey(part) == t.main)
end

-- One visible box-shaped Part, with no mesh, moving joint or one-sided decoration.
local function isPlainBox(model)
	local solid, faces, faceCount = nil, {}, 0
	for _, d in ipairs(model:GetDescendants()) do
		if d:IsA("DataModelMesh") or d:IsA("Constraint") or d:IsA("BodyMover") or d:IsA("SurfaceGui") then
			return false
		elseif d:IsA("Decal") then
			if not faces[d.Face] then faces[d.Face], faceCount = true, faceCount + 1 end
		elseif d:IsA("BasePart") and d.Transparency < 1 then
			if solid or d.ClassName ~= "Part" or d.Shape.Name ~= "Block" then return false end
			solid = d
		end
	end
	return solid ~= nil and (faceCount == 0 or faceCount == 6)
end

-- A block that is one plain cylinder (nothing else visible on it): its axis in the block's own space, else nil.
-- (Everything new hangs off one table, FIX, because the script is close to Lua's limit of 200 top-level locals.)
local FIX = { axes = {}, defs = {} }

-- Speed. Level 1 is how the script has always paced itself. Each level above it cuts waiting that a good block does not
-- need (the pointer resting before the click, the settle checks, the wait after a key). The level starts from the size of
-- the build and then moves by itself: it climbs while every block checks out, and drops as soon as one is wrong or missed.
-- A block that was wrong is always redone at level 1, and the run then carries on at the level it was on.
FIX.PACES = {
	{ name = "careful", hover = 0.20, press = 0.08, after = 0.05, aim = 0.10, tap = 0.35, poll = 0.10, quick = false },
	{ name = "steady", hover = 0.12, press = 0.07, after = 0.04, aim = 0.08, tap = 0.28, poll = 0.08, quick = false, watch = true },
	{ name = "fast", hover = 0.07, press = 0.05, after = 0.03, aim = 0.06, tap = 0.22, poll = 0.06, quick = true, watch = true },
	{ name = "faster", hover = 0.04, press = 0.04, after = 0.03, aim = 0.05, tap = 0.18, poll = 0.05, quick = true, watch = true },
}
-- The numbered speeds (the speed button): 1 is the slowest and safest, 7 the fastest. A number is a FIXED pace for the whole run;
-- only Auto moves by itself. Four of them are the four levels above, to the letter (2 careful, 3 steady, 5 fast, 6 faster).
FIX.NUMBERED = {
	{ name = "slowest", hover = 0.30, press = 0.10, after = 0.07, aim = 0.14, tap = 0.45, poll = 0.14, quick = false },
	FIX.PACES[1],
	FIX.PACES[2],
	{ name = "medium", hover = 0.09, press = 0.06, after = 0.035, aim = 0.07, tap = 0.25, poll = 0.07, quick = false, watch = true },
	FIX.PACES[3],
	FIX.PACES[4],
	{ name = "max", hover = 0.02, press = 0.03, after = 0.02, aim = 0.04, tap = 0.14, poll = 0.04, quick = true, watch = true, cam = 2 },
}
FIX.SPEED_WORDS = { "slowest, for a laggy game", "careful", "steady", "medium", "fast", "faster, can miss a few", "fastest, misses more" }
FIX.pace = FIX.PACES[1]
-- `watch`: while a block is being placed, wait for what should happen instead of for a fixed time. Measured in the live game (240 frames a second,
-- 40 ms ping): a search has its tiles in 0.1 to 0.27 s, a click on a tile has the block in the hand in 0.04 to 0.06 s, and turn keys pressed in
-- consecutive frames are all taken, with the preview turned 0.18 s later however many there were.
-- A size key (Z / C) works in the frame it is let go, but the game takes no size key within 0.1 s of the last one or of a pick, and a press that
-- comes too soon starts that time over (pressing again and again never gets through): hence SIZE_GAP.
-- Turn keys right after a pick can be passed over too: hence the same gap before a turn, and TURN_START (a preview that has not begun to turn by
-- then is given the keys again).
-- The game takes no placing click within an eighth of a second of the last one. Measured with 126 clicks: every second one was refused at 0.12 s,
-- one in fourteen at 0.13 and 0.14 s, none at 0.15 s and up (70 of 70): hence CLICK_GAP.
-- (Only while FIX.placing is set: painting, deleting and the settings menu use the same clicks and keep their own timing.)
FIX.WATCH = { TILE = 1.2, NO_TILE = 0.7, TAB = 0.1, HAND_SOON = 0.25, HAND = 0.8, SIZE = 0.2, SIZE_GAP = 0.12, TURN = 0.8, TURN_START = 0.3, TURN_REST = 0.18, SHOWN = 0.03, NUDGE = 0.02, NUDGE_AGAIN = 0.15, CLICK_GAP = 0.16, STILL = 3, COUNT_EACH_FRAME = 8000, AHEAD = 3 }
FIX.TILE_PACE = { hover = 0.03, press = 0.03, after = 0 }
FIX.TAB_PACE = { hover = 0, press = 0, after = 0 }
FIX.READY_PACE = { hover = 0, press = 0.03, after = 0 } -- (a tile the pointer is waiting on already)
-- (0 = one frame.) MEASURED: the game places the block on the press, where the pointer is at that moment. Press, release and the move to the next
-- spot in one and the same frame placed 12 of 12 blocks, so the click itself takes no time at all when the pointer is resting on the spot already.
FIX.PLACE_PACE = { hover = 0, press = 0, after = 0, instant = true }
FIX.ERASE_PACE = { hover = 0.05, press = 0.03, after = 0 } -- (scaffold taken out at a watched pace)
function FIX.watching() return FIX.placing == true and FIX.pace.watch == true end
-- Waits out the rest of the moment after a pick or a size key in which the game takes no other key.
function FIX.handGap()
	local early = (FIX.handAt or 0) + FIX.WATCH.SIZE_GAP - os.clock()
	if early > 0 then task.wait(early) end
end
-- Asks `test` every frame until it gives something, for at most `limit` seconds. Returns what it gave, or nil.
function FIX.await(limit, test)
	local stop = os.clock() + limit
	repeat
		local got = test()
		if got then return got end
		task.wait()
	until os.clock() > stop or cancel
	return nil
end
FIX.speed = { mode = "auto", level = 1, cap = 1, clean = 0, hold = 0, recent = {} }
FIX.repairs, FIX.audited = {}, 0 -- floor -> how many times its missed blocks were gone over; the highest floor already checked

-- Called when a build starts. "auto" looks at the number of blocks (more blocks, more speed, because the build is long);
-- "careful" and "fast" are the two manual settings.
function FIX.speedStart(n)
	local S = FIX.speed
	if type(S.mode) == "number" then
		-- a number picked on the speed button is a fixed pace: it does not climb or drop by itself
		S.cap, S.level = S.mode, S.mode
		S.clean, S.hold, S.recent = 0, 0, {}
		FIX.pace = FIX.NUMBERED[S.mode]
		return
	end
	if S.mode == "careful" then
		S.cap = 1
	elseif S.mode == "fast" then
		S.cap = #FIX.PACES
	else
		S.cap = n >= 1000 and 4 or n >= 250 and 3 or 2
	end
	S.level = math.min(S.cap, S.mode == "fast" and 3 or 2)
	S.clean, S.hold, S.recent = 0, 0, {}
	FIX.pace = FIX.PACES[S.level]
end

-- A block that checked out. After 15 good ones in a row (and no recent trouble) the level goes up, until the cap.
function FIX.speedGood()
	local S = FIX.speed
	if type(S.mode) == "number" then return end
	S.clean = S.clean + 1
	if S.hold > 0 then S.hold = S.hold - 1 end
	if S.level < S.cap and S.hold == 0 and S.clean >= 15 then
		S.level, S.clean = S.level + 1, 0
		FIX.pace = FIX.PACES[S.level]
	end
end

-- A block that was wrong or missed: one level down, and no climbing again for a while (longer when it keeps happening).
-- Four of them within two minutes means this build does not like the speed: the cap then comes down to the level it is on.
function FIX.speedBad()
	local S = FIX.speed
	if type(S.mode) == "number" then return end -- (a fixed speed stays where it is put; the block itself is redone slowly)
	local now = os.clock()
	local fast = S.mode == "fast" -- the manual Fast setting: a bad block costs one level for a short while, never the whole run
	S.clean = 0
	S.recent[#S.recent + 1] = now
	while S.recent[1] and now - S.recent[1] > 120 do table.remove(S.recent, 1) end
	S.hold = fast and (8 + 4 * math.min(#S.recent, 5)) or (30 + 20 * math.min(#S.recent, 5))
	if S.level > (fast and 2 or 1) then S.level = S.level - 1 end
	if #S.recent >= 4 then S.cap = math.max(fast and 3 or 1, math.min(S.cap, S.level)) end
	FIX.pace = FIX.PACES[S.level]
end

-- What a speed setting means: "auto", or a whole number from 1 to 7. The old words come out as numbers ("careful" is 2, "fast" is 5).
-- nil for anything else.
function FIX.speedMode(v)
	if v == "auto" then return "auto" end
	if v == "careful" then return 2 end
	if v == "fast" then return 5 end
	local n = type(v) == "number" and v or (type(v) == "string" and tonumber(v)) or nil
	if n and n == math.floor(n) and n >= 1 and n <= #FIX.NUMBERED then return math.floor(n) end
	return nil
end

-- The slower of two paces (a block that has to be redone is placed at the careful pace, but never faster than the speed picked).
function FIX.slower(a, b)
	if a.hover >= b.hover then return a end
	return b
end

-- The pace for one block: the pace of the speed setting, except that a block that has to be redone (`careful`: it was wrong or missed)
-- goes at the careful pace, and never faster than the speed picked (at speed 1 it stays at 1).
function FIX.blockPace(it)
	if it.careful then return FIX.slower(FIX.pace, FIX.PACES[1]) end
	return FIX.pace
end

-- The pace the speed setting asks for right now (what a block that is not being redone is placed at).
function FIX.basePace()
	local S = FIX.speed
	if type(S.mode) == "number" then return FIX.NUMBERED[S.mode] end
	return FIX.PACES[S.level]
end

-- How the speed reads while it works: "speed 5" for a number, "speed 2/3" for Auto (the level it is on, and the highest it may reach).
function FIX.speedText()
	local S = FIX.speed
	if type(S.mode) == "number" then return "speed " .. S.mode end
	return ("speed %d/%d"):format(S.level, S.cap)
end

-- How long a build takes, worked out before it starts (once it runs, the card shows what it really takes).
-- MEASURED in the game with 3.2 on builds of 62 to 783 blocks: at the speeds that watch for what happens a block takes 0.27 s (speeds 5 to 7) or
-- 0.35 s (3 and 4), and each change of block type 0.8 s more: one for every (floor, block type). Speeds 1 and 2 are mostly their fixed waits, and a
-- change of type takes them about 3 s. (783 blocks with 127 changes: 313 s worked out, 303 s in the game.)
function FIX.paceSeconds(p)
	if p.watch then return p.quick and 0.27 or 0.35 end
	return 0.14 + 1.36 * (p.hover + p.press + p.after + p.aim + p.poll)
end
-- The pace a build of n blocks is made at: the number picked on the speed button, or what Auto climbs to for that size.
function FIX.paceFor(n)
	local S = FIX.speed
	if type(S.mode) == "number" then return FIX.NUMBERED[S.mode] end
	return FIX.PACES[n >= 1000 and 4 or n >= 250 and 3 or 2]
end
-- How many picks a build of n blocks needs when its blocks are not known (builds in the library average well below this).
function FIX.picksGuess(n) return math.floor(math.min(n, 1.6 * n ^ 0.62) + 0.5) end
-- How many picks a list of blocks needs: the number of different (floor, block type) pairs. Each block has .name and .rel (a CFrame).
function FIX.picksOf(list)
	local seen, k = {}, 0
	for _, b in ipairs(list) do
		local key = math.floor(b.rel.Position.Y / 2.5 + 0.5) .. "|" .. b.name
		if not seen[key] then
			seen[key] = true
			k = k + 1
		end
	end
	return k
end
-- Seconds for n blocks that need `picks` picks when everything goes well.
function FIX.estimate(n, picks)
	local pace = FIX.paceFor(n)
	return n * FIX.paceSeconds(pace) + picks * (pace.watch and 0.8 or 3)
end
-- A build with a lot of scaffold (every scaffold block is placed and taken out again), with many small floors, or with blocks the game refuses
-- (they are tried again) takes longer than that.
FIX.ESTIMATE_WORST = 2.5
-- "about 1\u{2013}6 min", "about 10\u{2013}55 min", "about 1\u{2013}4 h", "about 40 min to 3 h": the range from `lo` to `hi` seconds, rounded the way people read it.
function FIX.rangeText(lo, hi)
	local a, b = math.max(1, lo / 60), hi / 60
	local function rnd(m) return m < 10 and math.max(1, math.floor(m + 0.5)) or math.floor(m / 5 + 0.5) * 5 end
	if b < 60 then
		local x, y = rnd(a), rnd(b)
		if y < 60 then -- (rounded up to 60 minutes it is said in hours below)
			if y <= x then return ("about %d min"):format(x) end
			return ("about %d\u{2013}%d min"):format(x, y)
		end
	end
	local function hours(m) return math.floor(m / 30 + 0.5) / 2 end -- (to the nearest half hour)
	local y = hours(b)
	if a < 50 then return ("about %d min to %g h"):format(rnd(a), y) end
	local x = hours(a)
	if y <= x then return ("about %g h"):format(x) end
	return ("about %g\u{2013}%g h"):format(x, y)
end
-- The sentence for the status box, or nil when the build is too small to be worth saying. `left` = blocks that still have to be placed.
function FIX.estimateText(n, picks, left)
	if left < 20 then return nil end
	local S = FIX.speed
	local lo = FIX.estimate(left, picks * left / math.max(n, 1))
	return ("Estimated time: %s at %s. A rough guess: scaffold and blocks the game refuses take extra time."):format(
		FIX.rangeText(lo, lo * FIX.ESTIMATE_WORST), type(S.mode) == "number" and ("speed " .. S.mode) or "Auto speed")
end
-- The card's "time left" while a build runs: the time spent building (pauses are not counted) for each block made, times the blocks still to go.
function FIX.etaText(spent, made, remaining)
	local mins = spent / made * remaining / 60
	return mins < 1 and "under a minute left" or ("about %d min left"):format(math.ceil(mins))
end
-- The window scale that really gets used: what was asked, but never so big that the window is taller than the screen.
function FIX.fitScale(v, screenY, height)
	if type(v) ~= "number" then v = 1 end
	local top = 1.5
	if type(screenY) == "number" and screenY > 200 then top = math.min(top, math.max(0.6, (screenY - 80) / height)) end
	return math.clamp(v, 0.6, top)
end
-- Where the top-left corner of the window goes (screen pixels), so that the window stays on the screen with its title bar in reach when it is
-- `scale` times bigger than before (`oldScale`). A UIScale grows the window from its top-left corner and leaves the position alone, so a window
-- that sits at the right edge of the screen (within 40 pixels) is moved so that it keeps that distance from the edge.
function FIX.windowSpot(x, y, screenX, screenY, width, scale, oldScale)
	if type(oldScale) == "number" then
		local margin = screenX - (x + width * oldScale)
		if margin >= 0 and margin <= 40 then x = screenX - margin - width * scale end
	end
	return math.clamp(x, 0, math.max(0, screenX - width * scale)), math.clamp(y, 0, math.max(0, screenY - 52 * scale))
end

-- The speed button's picker and the API both come here. v is "auto" or a number from 1 to 7 (see FIX.speedMode). Kept in settings.json.
-- Returns true, or false and why.
function FIX.setSpeed(v)
	local mode = FIX.speedMode(v)
	if mode == nil then return false, "the speed is Auto or a number from 1 to 7" end
	FIX.speed.mode = mode
	FIX.settings.speed = mode
	FIX.settingsSave()
	if FIX.ui.speedLook then FIX.ui.speedLook() end
	if running then FIX.speedStart(#(FIX.items or {})) end -- (takes effect at once)
	return true
end

function FIX.speedToast()
	local m = FIX.speed.mode
	if type(m) == "number" then return ("Speed %d: %s"):format(m, FIX.SPEED_WORDS[m]) end
	if m == "auto" then return "Speed: Auto, by the size of the build" end
	return "Speed: " .. tostring(m)
end

-- Failures that have nothing to do with how fast the script clicks: there was nothing to place the block against, or the
-- camera could not see the face. They must not slow the speed down.
function FIX.noSurface(failure)
	return tostring(failure):find("no grid cell on that face", 1, true) ~= nil
end
-- The preview came out a whole number of cells from the spot every time (see placeCore and placeExact): the cell the block hangs from has
-- nothing next to it yet, or something near its end pulls it over, so the game puts the block one cell (or more) away.
FIX.WHOLE_OFF = ", a whole number of cells off"
function FIX.wholeOff(failure)
	local text = tostring(failure)
	if text:find(FIX.WHOLE_OFF, 1, true) then return true end
	if text:find("wrong side of this face", 1, true) then -- (the same thing read from the other side: the closest reading was whole cells away)
		local closest = tonumber(text:match("closest ([%d%.]+) studs"))
		if closest and closest >= CFG.GRID * 0.8 then
			local r = closest / CFG.GRID
			if math.abs(r - math.floor(r + 0.5)) < 0.08 then return true end
			-- a diagonal: whole cells along two or three directions, so the squares add up to a whole number (3.53 = 2.5 x 1.41)
			local q = r * r
			return math.abs(q - math.floor(q + 0.5)) < 0.06
		end
	end
	return false
end
function FIX.notSpeed(failure, it)
	local text = tostring(failure)
	if FIX.noSurface(text) or FIX.wholeOff(text) or text:find("the camera could not see the face", 1, true) ~= nil
		or text:find("nothing to attach", 1, true) ~= nil or text:find(FIX.OVERLAID, 1, true) ~= nil or text == FIX.SHOP then
		return true
	end
	-- A block smaller than a cell (a plate) whose preview came out a whole number of half cells from the spot is aimed at the
	-- wrong half of its cell: that says nothing about how fast the script clicks. (Measured: a few misses of HalfPlates and
	-- QuarterPlates took the speed from 4 down to 2 for the rest of the build.)
	if it and it.dims and math.min(it.dims.X, it.dims.Y, it.dims.Z) < CFG.GRID - 0.1
		and (text:find("never lined up", 1, true) or text:find("wrong side", 1, true)) then
		local closest = tonumber(text:match("closest ([%d%.]+) studs"))
		if closest and closest > 0.5 then
			local q = (closest / (CFG.GRID / 2)) ^ 2 -- (two half-cell errors along the face: the squares add up to a whole number)
			return math.abs(q - math.floor(q + 0.5)) < 0.15
		end
	end
	return false
end
-- Test option (off by default): FIX.only = { min = Vector3, max = Vector3, shift = Vector3 } copies only the blocks of
-- the source build inside that box (measured from the source plot's middle) and moves them by `shift` on your plot.
function FIX.inWindow(from, m)
	local o, p = FIX.only, from:PointToObjectSpace(m:GetPivot().Position)
	return p.X >= o.min.X and p.X <= o.max.X and p.Y >= o.min.Y and p.Y <= o.max.Y and p.Z >= o.min.Z and p.Z <= o.max.Z
end
-- Live trace of every aiming move, readable from outside through env.__PC_AUTO_API.trace() (newest 4000 lines).
env.__PC_AUTO_TRACE = {}
function FIX.trace(text)
	local t = env.__PC_AUTO_TRACE
	t[#t + 1] = ("%.2f %s"):format(os.clock() % 100000, text)
	if #t > 4000 then table.remove(t, 1) end
end
function FIX.cylAxis(name)
	local cached = FIX.axes[name]
	if cached ~= nil then return cached or nil end
	local axis = false
	local rec = loadCatalog().byName[name]
	local keep = false
	for _, word in ipairs(CFG.KEEP_ROTATION) do
		if name:find(word, 1, true) then keep = true break end
	end
	if rec and not keep then
		local solid, count, clean = nil, 0, true
		for _, d in ipairs(rec.model:GetDescendants()) do
			if d:IsA("DataModelMesh") or d:IsA("Constraint") or d:IsA("BodyMover") or d:IsA("SurfaceGui")
				or d:IsA("Decal") then
				clean = false
			elseif d:IsA("BasePart") and d.Transparency < 1 then
				count = count + 1
				solid = d
			end
		end
		if clean and count == 1 and solid.ClassName == "Part" and solid.Shape == Enum.PartType.Cylinder then
			axis = rec.model:GetPivot():VectorToObjectSpace(solid.CFrame.RightVector)
		end
	end
	FIX.axes[name] = axis
	return axis or nil
end

-- Blocks that their owner aims with the configure tool: a Camera turns to whatever is clicked next. The way it looks says nothing about how it was
-- built, so one that stands in its spot is that block, whichever way it looks.
FIX.AIMED = { Camera = true }

local function anyRotation(name)
	if CFG.ANY_ROTATION[name] then return true end
	for _, word in ipairs(CFG.KEEP_ROTATION) do
		if name:find(word, 1, true) then return false end
	end
	local rec = loadCatalog().byName[name]
	if rec and isPlainBox(rec.model) then return true end
	return FIX.cylAxis(name) ~= nil
end

---------------------------------------------------------------- builds
local function folder()
	for _, c in ipairs(workspace:GetChildren()) do
		if c:IsA("Folder") and c.Name:match(GAME.BUILDS) then return c end
	end
end

local function myBuild()
	local f = folder()
	return f and f:FindFirstChild(lp.Name) or workspace:FindFirstChild(lp.Name .. " Aircraft")
end

-- Mid-run, something of yours that was there a moment ago gets a few seconds to come back.
local function patient(get)
	local found = get()
	if not found and busy and stats.placed + stats.scaffold > 0 then
		local stop = os.clock() + CFG.VANISH_WAIT
		repeat
			task.wait(0.25)
			found = get()
		until found or cancel or os.clock() > stop
	end
	return found
end

-- Your build model; nil until the first block exists. Looked up again whenever it is gone.
local function current()
	if not (mineRef and mineRef.Parent) then mineRef = patient(myBuild) end
	return mineRef
end

local function findZone(playerName)
	local zones = workspace:FindFirstChild(GAME.ZONES)
	for _, z in ipairs(zones and zones:GetChildren() or {}) do
		local owner = z:FindFirstChild("Owner")
		if z:IsA("BasePart") and owner and owner:IsA("ObjectValue") and owner.Value and owner.Value.Name == playerName then
			return z
		end
	end
end

local function zoneOf(playerName)
	if playerName ~= lp.Name then return findZone(playerName) end
	return patient(function() return findZone(playerName) end)
end

-- Every part in a build, whatever kind it is: each Model with geometry, including ones inside Folders.
local function partsOf(container, found)
	found = found or {}
	for _, c in ipairs(container:GetChildren()) do
		if c:IsA("Folder") then
			partsOf(c, found)
		elseif c:IsA("Model") and c:FindFirstChildWhichIsA("BasePart", true) then
			found[#found + 1] = c
		end
	end
	return found
end

-- While a player's plane is spawned the game keeps their plot build in this folder (ReplicatedStorage.TemporarlyAircraftStorage, its own
-- spelling) and moves it back onto the plot when they despawn. It is whole there, with its parts where they were, so it reads like a plot build.
function FIX.storage()
	local root = FIX.storageRoot or ReplicatedStorage
	local ref = FIX.storageRef -- (found once, found again if it is ever replaced)
	if ref and ref.Parent == root then return ref end
	FIX.storageRef = nil
	local ok, kids = pcall(function() return root:GetChildren() end)
	for _, c in ipairs(ok and kids or {}) do
		if c:IsA("Folder") and c.Name:match("^Temporar%w*AircraftStorage$") then
			FIX.storageRef = c
			return c
		end
	end
end

-- Is this build one that belongs on a plot: in the plot folder, or in the game's storage while its owner's plane is spawned?
function FIX.isPlotBuild(src)
	local p = src and src.Parent
	if not p then return false end
	if p == folder() then return true end
	local store = FIX.storage()
	return store ~= nil and p == store
end

-- Where a player's build is right now: (model, "plot") on their plot, (model, "stored") in the game's storage while their plane is
-- spawned, or (model, "flying") their plane itself when there is no plot build to be found (a game without plots, say). Nothing else.
function FIX.plotOf(name, store)
	local f = folder()
	if store == nil then store = FIX.storage() end -- (FIX.scanBuilds looks the storage up once and passes it, false when there is none)
	local m = f and f:FindFirstChild(name)
	if m and m:IsA("Model") then return m, "plot" end
	m = store and store:FindFirstChild(name)
	if m and m:IsA("Model") then return m, "stored" end
	m = workspace:FindFirstChild(name .. " Aircraft")
	if m and m:IsA("Model") then return m, "flying" end
end

-- How many blocks a build has (the models that hold parts).
function FIX.countBlocks(model) return #partsOf(model) end

-- A cheap fingerprint of a build on a plot: it changes when blocks are added or taken away (nothing is counted to get it).
function FIX.sigOf(m) return ("%s:%d"):format(tostring(m:GetAttribute("Blocks")), #m:GetChildren()) end

-- One quick look at everybody's build (players who are in the game): player name -> { model, where, sig }, which players have a build
-- being loaded onto their plot right now, and who is in the game. While the game swaps a build it has models called "Loading <name>" and
-- "RemovingBuildCraft <name>" in the plot folder: they are not builds (a player's name never has a space in it), so they are never listed.
function FIX.scanBuilds()
	local out, loading, here = {}, {}, {}
	local store = FIX.storage() or false
	for _, p in ipairs(Players:GetPlayers()) do
		here[p.Name] = true
		local m, where = FIX.plotOf(p.Name, store)
		if m then out[p.Name] = { model = m, where = where, sig = where == "plot" and FIX.sigOf(m) or nil } end
	end
	local f = folder()
	for _, m in ipairs(f and f:GetChildren() or {}) do
		local waiting = m.Name:match("^Loading (.+)$")
		if waiting and here[waiting] then loading[waiting] = true end
	end
	return out, loading, here
end

-- A new card for a player's build, or nil when there is nothing in it to show.
function FIX.rowNew(name, info, loading)
	local count = FIX.countBlocks(info.model)
	if count == 0 then return nil end
	return { name = name, model = info.model, where = info.where, sig = info.sig, count = count, loading = loading or nil }
end

-- Brings one player's card up to date with what is there now (`info` from FIX.scanBuilds, nil when the player has no build). Blocks are
-- counted only when the build is on the plot and has changed, or has just come back onto it, or is a different build altogether; a build
-- that is out (spawned) is left exactly as it was. Returns what happened: "new" (a different build), "back" (on the plot again), "edit"
-- (blocks added or taken away), "tag" (only the note about spawned / loading changed), "gone" (nothing to show any more) or nil.
function FIX.rowSync(row, info, loading)
	local wasWhere, wasLoading = row.where, row.loading
	if not info then
		if loading then -- (the game is swapping their build: the card waits for the new one)
			row.loading = true
			return (not wasLoading) and "tag" or nil
		end
		return "gone"
	end
	row.loading = loading or nil
	if info.model ~= row.model then
		row.model, row.where, row.sig = info.model, info.where, info.sig
		row.count = FIX.countBlocks(info.model)
		return row.count > 0 and "new" or "gone"
	end
	row.where = info.where
	if info.where == "plot" and (wasWhere ~= "plot" or info.sig ~= row.sig) then
		row.sig = info.sig
		row.count = FIX.countBlocks(info.model)
		if row.count == 0 then return "gone" end
		return wasWhere ~= "plot" and "back" or "edit"
	end
	if wasWhere ~= row.where or wasLoading ~= row.loading then return "tag" end
end

-- Every other player's build, one for each player in the game (see FIX.plotOf): { model, name, player, count, where }.
local function builds()
	local found = {}
	for name, info in pairs((FIX.scanBuilds())) do
		if name ~= lp.Name then
			local count = FIX.countBlocks(info.model)
			if count > 0 then
				found[#found + 1] = { model = info.model, name = info.model.Name, player = name, count = count, where = info.where }
			end
		end
	end
	return found
end

-- The build of that player (by their name, or the name of their plane), as builds() lists it.
function FIX.buildNamed(name)
	for _, b in ipairs(builds()) do
		if b.name == name or b.player == name then return b end
	end
end

-- Is this model your own build: the one on your plot, or the one the game keeps while your plane is spawned?
function FIX.isMine(x)
	if x == nil then return false end
	if x == myBuild() then return true end
	local m = FIX.plotOf(lp.Name)
	return m ~= nil and x == m
end

---------------------------------------------------------------- shapes and rotations
-- Half size of a rotated box measured along the world axes.
local function halfExtent(cf, size)
	local r, u, l = cf.RightVector, cf.UpVector, cf.LookVector
	local x, y, z = size.X / 2, size.Y / 2, size.Z / 2
	return Vector3.new(
		math.abs(r.X) * x + math.abs(u.X) * y + math.abs(l.X) * z,
		math.abs(r.Y) * x + math.abs(u.Y) * y + math.abs(l.Y) * z,
		math.abs(r.Z) * x + math.abs(u.Z) * y + math.abs(l.Z) * z)
end

local function rotOf(cf) return cf - cf.Position end
local function vec(v) return ("%.2f,%.2f,%.2f"):format(v.X, v.Y, v.Z) end
local function sameRot(a, b)
	return a.RightVector:Dot(b.RightVector) > 0.99 and a.UpVector:Dot(b.UpVector) > 0.99
end

-- The 24 ways a block can be turned in 90 degree steps.
local CARDINALS = {}
do
	local list = { CFrame.new() }
	local turns = { CFrame.Angles(0, math.pi / 2, 0), CFrame.Angles(math.pi / 2, 0, 0), CFrame.Angles(0, 0, math.pi / 2) }
	local i = 1
	while list[i] do
		for _, t in ipairs(turns) do
			local r = t * list[i]
			local new = true
			for _, s in ipairs(list) do
				if sameRot(s, r) then new = false break end
			end
			if new then list[#list + 1] = r end
		end
		i = i + 1
	end
	CARDINALS = list
end

-- The 90 degree turn closest to `cf`, and how close it is (3 = identical, below 2.99 = visibly off).
local function nearestCardinal(cf)
	local best, bestScore = CARDINALS[1], -math.huge
	for _, r in ipairs(CARDINALS) do
		local s = r.RightVector:Dot(cf.RightVector) + r.UpVector:Dot(cf.UpVector) + r.LookVector:Dot(cf.LookVector)
		if s > bestScore then best, bestScore = r, s end
	end
	return best, bestScore
end

-- True if a box with these dimensions fills the same space turned like `a` as turned like `b`.
local function sameBox(a, b, dims)
	local len = { dims.X, dims.Y, dims.Z }
	local ax = { a.RightVector, a.UpVector, a.LookVector }
	local bx = { b.RightVector, b.UpVector, b.LookVector }
	for i = 1, 3 do
		local match = false
		for j = 1, 3 do
			if math.abs(ax[i]:Dot(bx[j])) > 0.99 and math.abs(len[i] - len[j]) < 0.1 then match = true end
		end
		if not match then return false end
	end
	return true
end

-- Is this orientation good enough for the block? A plain cylinder only has to point its axis the same way, and
-- only the same way round when the block sits at one end of its cell (a plate: see FIX.axisSigned).
-- While a block is being placed from an exact plan, `it.wantRot` is the one turn the plan was made for.
local function rotOk(it, cf)
	if it.wantRot then return sameRot(cf, it.wantRot) end
	local axis = FIX.cylAxis(it.name)
	if axis then
		local dot = cf:VectorToWorldSpace(axis):Dot(it.target:VectorToWorldSpace(axis))
		if FIX.axisSigned(it.name, axis) then return dot > 0.99 end
		return math.abs(dot) > 0.99
	end
	if it.anyRot then return sameBox(cf, it.target, it.dims) end
	return sameRot(cf, it.target)
end

-- Which grid phase a turn of the block snaps to: where the block's corner rule puts its centre, modulo one cell.
-- Two turns with the same text snap to the same spots; different texts snap half a cell (or more) apart.
local function latticeSig(it, rot)
	local shift = rot:VectorToWorldSpace(Vector3.new(
		(it.dims.X - CFG.GRID) / 2, (it.dims.Y - CFG.GRID) / 2, (it.dims.Z - CFG.GRID) / 2))
	local function phase(v)
		local m = v % CFG.GRID
		if m > CFG.GRID - 0.05 then m = 0 end
		return math.floor(m * 10 + 0.5)
	end
	return ("%d,%d,%d"):format(phase(shift.X), phase(shift.Y), phase(shift.Z))
end

---------------------------------------------------------------- mapping
-- The frame their build is measured from, and the matching frame on your side.
-- Plots share the block grid relative to the plot part, so no PilotSeat is needed for a build on a plot.
-- For an aircraft that has left its plot, `to` stays nil unless you already have a seat: frameAndFloors then
-- chooses it so the lowest block rests on your plot.
-- NEW: for a build on a plot, when both of you have a PilotSeat, `alt` is a second way of lining things up: on the
-- two seats. It is only offered when the move is a yaw turn in 90 degree steps plus whole grid steps, so every block
-- still lands on the grid. `prepare` decides which of the two is used.
local function anchors(src, mine)
	local ours = zoneOf(lp.Name)
	if type(src) == "table" then return FIX.savedAnchors(src, mine, ours) end -- a saved build (see FIX.restore)
	local theirs = FIX.isPlotBuild(src) and zoneOf(src.Name)
	if theirs then
		if not ours then return nil, "You have no building plot yet. Claim one, then try again." end
		-- FIX.only (test option, see the API at the end) copies just a window of the build, moved by `shift`
		local anchor = { from = theirs.CFrame, to = ours.CFrame * CFrame.new(FIX.only and FIX.only.shift or Vector3.zero), zone = ours }
		local a = src:FindFirstChild(GAME.SEAT)
		local b = mine and mine:FindFirstChild(GAME.SEAT)
		if a and b and not FIX.only then
			local la = theirs.CFrame:ToObjectSpace(a:GetPivot())
			local lb = ours.CFrame:ToObjectSpace(b:GetPivot())
			local move = lb * la:Inverse() -- their plot space to your plot space
			local _, score = nearestCardinal(rotOf(move))
			local function onGrid(v, step)
				local r = math.abs(v) % step
				return math.min(r, step - r) < 0.25
			end
			local p = move.Position
			if move.UpVector.Y > 0.99 and score >= 2.99
				and onGrid(p.X, CFG.GRID) and onGrid(p.Z, CFG.GRID) and onGrid(p.Y, CFG.HALF_STEP) then
				anchor.alt = { from = a:GetPivot(), to = b:GetPivot(), zone = ours, bySeat = true, shift = p }
			end
		end
		return anchor
	end
	local a = src:FindFirstChild(GAME.SEAT)
	if not a then return nil, "That aircraft is off its plot and has no seat to measure from. Pick its owner's build on the plot." end
	local b = mine and mine:FindFirstChild(GAME.SEAT)
	if b then return { from = a:GetPivot(), to = b:GetPivot(), zone = ours } end
	if not ours then return nil, "You have no building plot yet. Claim one (or place your PilotSeat), then try again." end
	return { from = a:GetPivot(), zone = ours }
end

-- One pass with no waiting, so a build that is moving is still read as a single snapshot.
local function mapBuild(src, from)
	if type(src) == "table" then return FIX.restore(src, from) end -- a saved build
	local items, unknown = {}, {}
	local plot = FIX.isPlotBuild(src) and findZone(src.Name) or nil
	local middle = plot and FIX.cellMiddle(plot) or nil
	for _, m in ipairs(partsOf(src)) do
		local inside = not FIX.only or FIX.inWindow(from, m)
		local name, others, twin
		if inside then name, others = identify(m) end
		if middle and name and m.Name ~= name then
			-- (another player's block: its type was told from how it looks, and where it sits tells it from its lookalike)
			twin = FIX.twinFor(name, plot.CFrame:ToObjectSpace(m:GetPivot()), middle)
			if twin then name, others = twin, nil end
		end
		if inside and name and FIX.only and FIX.only.skip and FIX.only.skip[name] then inside = false end
		if not inside then
			-- outside the window chosen with FIX.only: left out
		elseif not name then
			unknown[#unknown + 1] = partKey(mainPart(m))
		else
			local part, template = mainPart(m), loadCatalog().byName[name].part
			local boxCF, size = m:GetBoundingBox()
			local pivot = m:GetPivot()
			local off = pivot:ToObjectSpace(boxCF) -- pivot to box centre
			if twin then
				local c = FIX.boxOf(twin)
				boxCF, size, off = pivot * c.off, c.size, c.off
			end
			local cols
			if FIX.wantColors then -- (only a save reads colours: walking every part of every block is not needed for a build)
				local okCols, got = pcall(FIX.blockColors, m, name)
				cols = okCols and got or nil
			end
			local set
			if FIX.wantSets then -- (your own plot, when it is saved)
				local okSet, got, all = pcall(FIX.ownSet, m, name)
				set = okSet and got or nil
				if not (okSet and all) then FIX.wantSets = "gaps" end
			elseif FIX.wantLook then -- (somebody else's: what shows of it while it is parked)
				set = FIX.parkedSet(m, name)
			end
			items[#items + 1] = {
				name = name, others = others, size = size, tries = 0, off = off, cols = cols, set = set,
				dims = halfExtent(off, size) * 2, -- size along the block's own axes
				anyRot = anyRotation(name),
				rel = from:ToObjectSpace(pivot), box = from:ToObjectSpace(boxCF),
				painted = part.Material ~= template.Material or not sameColor(part.Color, template.Color),
			}
		end
	end
	return items, unknown
end

local function plotTop(zone) return zone.Position.Y + zone.Size.Y / 2 end

-- Places every block relative to `origin` and orders them floor by floor, by the bottom of each block.
-- A block that is not on a clean 90 degree turn (a moving part caught mid-swing) is snapped to the nearest turn
-- and marked `loose`, so it is placed approximately instead of never.
local function sortFloors(items, origin)
	local lowest = math.huge
	local _, originScore = nearestCardinal(rotOf(origin))
	local snapOk = originScore >= 2.99
	for _, it in ipairs(items) do
		local target = origin * it.rel
		it.loose = it.looseHint -- (a saved build remembers which blocks were off-angle when it was read)
		if snapOk then
			local snapped, score = nearestCardinal(rotOf(target))
			if score < 2.99 then
				target = CFrame.new(target.Position) * snapped
				it.loose = true
			end
		end
		local box = target * it.off
		it.target = target
		it.boxCF = box
		it.center = box.Position
		it.half = halfExtent(box, it.size)
		it.bottom = it.center.Y - it.half.Y
		it.rotKey = FIX.rotCode(rotOf(target)) -- (blocks turned the same way are built one after another: fewer turns of the preview)
		lowest = math.min(lowest, it.bottom)
	end
	for _, it in ipairs(items) do
		it.level = it.stage or math.floor((it.bottom - lowest) / CFG.FLOOR_HEIGHT + 0.5) -- (a build of FIX.make says itself what comes after what)
	end
	table.sort(items, function(a, b)
		if a.level ~= b.level then return a.level < b.level end
		if a.name ~= b.name then return a.name < b.name end
		if a.rotKey ~= b.rotKey then return a.rotKey < b.rotKey end
		if a.center.X ~= b.center.X then return a.center.X < b.center.X end
		return a.center.Z < b.center.Z
	end)
	local floors, last = 0, nil
	for _, it in ipairs(items) do
		if it.level ~= last then
			floors, last = floors + 1, it.level
		end
		it.floor = floors
	end
	return floors, lowest
end

-- Settles the frame on your side (when you have no seat yet, the lowest block rests on your plot) and sorts.
local function frameAndFloors(anchor, items)
	if not anchor.to then
		local zone = anchor.zone
		local top = plotTop(zone)
		local base = CFrame.new(zone.Position.X, top, zone.Position.Z) * rotOf(zone.CFrame)
		local _, lowest = sortFloors(items, base)
		anchor.to = CFrame.new(0, top - lowest, 0) * base
	end
	return sortFloors(items, anchor.to)
end

-- Face contact (within TOUCH_GAP): overlapping on at least two axes, close on the third.
-- (written out axis by axis: it is called millions of times on a big build, and the loop used to make a table every call)
local function touching(a, b)
	local ac, bc, ah, bh, gap = a.center, b.center, a.half, b.half, CFG.TOUCH_GAP
	local overlaps = 0
	local reach = ah.X + bh.X
	local d = math.abs(ac.X - bc.X)
	if d > reach + gap then return false end
	if d < reach - 0.1 then overlaps = overlaps + 1 end
	reach = ah.Y + bh.Y
	d = math.abs(ac.Y - bc.Y)
	if d > reach + gap then return false end
	if d < reach - 0.1 then overlaps = overlaps + 1 end
	reach = ah.Z + bh.Z
	d = math.abs(ac.Z - bc.Z)
	if d > reach + gap then return false end
	if d < reach - 0.1 then overlaps = overlaps + 1 end
	return overlaps >= 2
end
-- A coarse grid over boxes ({center, half}): finding the boxes near one box then looks at a few cells instead of all boxes.
FIX.CELL = 5
local function cellKey(x, y, z) return ((x + 16384) * 32768 + (y + 16384)) * 32768 + (z + 16384) end
function FIX.gridAdd(grid, entry)
	local c, h, cell = entry.center, entry.half, FIX.CELL
	for x = math.floor((c.X - h.X) / cell), math.floor((c.X + h.X) / cell) do
		for y = math.floor((c.Y - h.Y) / cell), math.floor((c.Y + h.Y) / cell) do
			for z = math.floor((c.Z - h.Z) / cell), math.floor((c.Z + h.Z) / cell) do
				local k = cellKey(x, y, z)
				local list = grid[k]
				if list then list[#list + 1] = entry else grid[k] = { entry } end
			end
		end
	end
end
-- Takes a box out of the grid again (its center and half must still be the ones it was put in with).
function FIX.gridTake(grid, entry)
	local c, h, cell = entry.center, entry.half, FIX.CELL
	for x = math.floor((c.X - h.X) / cell), math.floor((c.X + h.X) / cell) do
		for y = math.floor((c.Y - h.Y) / cell), math.floor((c.Y + h.Y) / cell) do
			for z = math.floor((c.Z - h.Z) / cell), math.floor((c.Z + h.Z) / cell) do
				local list = grid[cellKey(x, y, z)]
				local at = list and table.find(list, entry)
				if at then
					list[at] = list[#list]
					list[#list] = nil
				end
			end
		end
	end
end
-- Calls test(entry) for the boxes in the cells that the box (c, h) grown by `grow` reaches; stops at the first true.
function FIX.gridFind(grid, c, h, grow, test)
	local cell = FIX.CELL
	for x = math.floor((c.X - h.X - grow) / cell), math.floor((c.X + h.X + grow) / cell) do
		for y = math.floor((c.Y - h.Y - grow) / cell), math.floor((c.Y + h.Y + grow) / cell) do
			for z = math.floor((c.Z - h.Z - grow) / cell), math.floor((c.Z + h.Z + grow) / cell) do
				local list = grid[cellKey(x, y, z)]
				if list then
					for i = 1, #list do
						if test(list[i]) then return list[i] end
					end
				end
			end
		end
	end
end

-- Is the cell this block hangs on a cell on the ground? (A thin block that is turned over sits at the top of that cell, 2 studs over the plot. It is
-- placed against the plot all the same.)
function FIX.onFloor(it, zone)
	local def = not it.loose and it.target and FIX.def(it.name)
	if not def then return false end
	local _, j, _, off = FIX.cellAt(zone, it.target.Position - it.target:VectorToWorldSpace(def.offset))
	return j == 0 and off <= 0.12
end

-- Blocks with no chain of contact down to the plot or to one of the support boxes.
local function floating(items, zone, supports)
	local top = plotTop(zone)
	local gap = CFG.TOUCH_GAP
	local itemGrid, supportGrid = {}, {}
	for _, it in ipairs(items) do FIX.gridAdd(itemGrid, it) end
	for _, sp in ipairs(supports) do FIX.gridAdd(supportGrid, sp) end
	local held, queue = {}, {}
	for _, it in ipairs(items) do
		local ok = it.bottom - top <= gap or FIX.onFloor(it, zone)
		if not ok then
			ok = FIX.gridFind(supportGrid, it.center, it.half, gap, function(sp) return touching(it, sp) end) ~= nil
		end
		if ok then
			held[it] = true
			queue[#queue + 1] = it
		end
	end
	local i = 1
	while queue[i] do
		local q = queue[i]
		FIX.gridFind(itemGrid, q.center, q.half, gap, function(it)
			if not held[it] and touching(q, it) then
				held[it] = true
				queue[#queue + 1] = it
			end
			return false
		end)
		i = i + 1
	end
	local loose = {}
	for _, it in ipairs(items) do
		if not held[it] then loose[#loose + 1] = it end
	end
	table.sort(loose, function(a, b) return a.bottom < b.bottom end)
	return loose, top
end

local function ghost(name)
	local f = workspace.CurrentCamera:FindFirstChild(GAME.PREVIEW)
	if not f then return nil end
	for _, c in ipairs(f:GetChildren()) do
		if c:IsA("Model") and (not name or looksLike(c, name)) then return c end
	end
end

---------------------------------------------------------------- what stands on your plot
-- Is this block already standing (by its spot, and for blocks that look the same turned any way, by its box)?
-- The plain way is to look at every block of that type, which is slow when the type has hundreds on the plot and
-- hundreds of blocks are asked about in every step (it was most of the time a step took). So after a few questions
-- about one list the parts are filed by the 2.5 stud cell they sit in, and only the cells around the spot are looked at.
-- Both ways give the same answer: a part within reach of the spot always sits in one of those cells.
local function existsLinear(list, it, tol)
	for _, p in ipairs(list) do
		if sameRot(p.cf, it.target) then
			if (p.cf.Position - it.target.Position).Magnitude < tol then return true end
		elseif (FIX.AIMED[it.name] or it.anyRot and rotOk(it, p.cf)) and (p.center - it.center).Magnitude < tol then
			return true
		end
	end
	return false
end

local FILE_CELL = 2.5
local filed = setmetatable({}, { __mode = "k" }) -- list -> { asked = how many times, cf = grid, center = grid }

local function filePut(grid, pos, part)
	local x, y, z = math.floor(pos.X / FILE_CELL), math.floor(pos.Y / FILE_CELL), math.floor(pos.Z / FILE_CELL)
	local gx = grid[x]
	if not gx then gx = {} grid[x] = gx end
	local gy = gx[y]
	if not gy then gy = {} gx[y] = gy end
	local cell = gy[z]
	if not cell then gy[z] = { part } else cell[#cell + 1] = part end
end

local function fileTake(grid, pos, part)
	local gx = grid[math.floor(pos.X / FILE_CELL)]
	local gy = gx and gx[math.floor(pos.Y / FILE_CELL)]
	local cell = gy and gy[math.floor(pos.Z / FILE_CELL)]
	local at = cell and table.find(cell, part)
	if at then table.remove(cell, at) end
end

-- Calls test(part) for each part filed within `reach` cells of pos; true as soon as one test says so.
local function fileFind(grid, pos, reach, test)
	local x, y, z = math.floor(pos.X / FILE_CELL), math.floor(pos.Y / FILE_CELL), math.floor(pos.Z / FILE_CELL)
	for dx = -reach, reach do
		local gx = grid[x + dx]
		if gx then
			for dy = -reach, reach do
				local gy = gx[y + dy]
				if gy then
					for dz = -reach, reach do
						local cell = gy[z + dz]
						if cell then
							for i = 1, #cell do
								if test(cell[i]) then return true end
							end
						end
					end
				end
			end
		end
	end
	return false
end

local function exists(snap, it)
	local list = snap[it.name]
	if not list or #list == 0 then return false end
	local tol = it.loose and CFG.APPROX_RADIUS or CFG.POS_TOL
	local f = filed[list]
	if not f then
		f = { asked = 0 }
		filed[list] = f
	end
	f.asked = f.asked + 1
	if f.asked <= 6 and not f.cf then return existsLinear(list, it, tol) end
	if not f.cf then
		f.cf, f.center = {}, {}
		for _, p in ipairs(list) do
			filePut(f.cf, p.cf.Position, p)
			filePut(f.center, p.center, p)
		end
	end
	local reach = math.max(1, math.ceil(tol / FILE_CELL))
	local target = it.target
	local at = target.Position
	if fileFind(f.cf, at, reach, function(p)
		return sameRot(p.cf, target) and (p.cf.Position - at).Magnitude < tol
	end) then
		return true
	end
	local aimed = FIX.AIMED[it.name]
	if it.anyRot or aimed then
		local centre = it.center
		return fileFind(f.center, centre, reach, function(p)
			return not sameRot(p.cf, target) and (aimed or rotOk(it, p.cf)) and (p.center - centre).Magnitude < tol
		end)
	end
	return false
end
FIX.existsLinear = existsLinear -- (kept so a test can check that both ways agree)

-- The record of the blocks that stand in your build. A run asks what stands several times for every block it places (before it chooses
-- a block, before the click and after it). Reading every block each time took longer and longer as the build grew, so now only what is
-- new or gone since the last look is read.
-- A block on a plot stays where it is, but the whole build can be moved with the game's own tool: every look compares a few blocks with
-- the record, and everything is read again when one is somewhere else. (All of it is also read again when a run starts, after a pause and
-- before the build goes up a floor.)
--   entries  { m = model, name, cf = pivot, center, half } for every block with a part in it
--   list     the models alone (a new table whenever something changes, so an older one can be compared with it)
--   snap     block type -> its entries                 grid      the entries by where they are (for FIX.gridFind)
--   version  goes up with every change                 grew      when the last new block was seen
do
	local YOUNG = 1 -- seconds: the parts of a new block can still be arriving, so it is read again on every look for that long

	local function measure(m, parts)
		local name = identify(m) or m.Name
		local box, size = m:GetBoundingBox()
		return { m = m, name = name, cf = m:GetPivot(), center = box.Position, half = halfExtent(box, size), parts = parts }
	end
	local function same(a, b)
		return a.name == b.name and (a.cf.Position - b.cf.Position).Magnitude < 0.001 and (a.center - b.center).Magnitude < 0.001
			and (a.half - b.half).Magnitude < 0.001 and sameRot(a.cf, b.cf)
	end
	-- files an entry by its type and by its spot, and takes it out of there again
	local function file(S, e)
		local list = S.snap[e.name]
		if not list then
			list = {}
			S.snap[e.name] = list
		end
		list[#list + 1] = e
		local f = filed[list]
		if f and f.cf then
			filePut(f.cf, e.cf.Position, e)
			filePut(f.center, e.center, e)
		end
		FIX.gridAdd(S.grid, e)
		if S.cells then FIX.takeCells(S, e) end
	end
	local function unfile(S, e)
		local list = S.snap[e.name]
		local at = list and table.find(list, e)
		if at then table.remove(list, at) end
		local f = list and filed[list]
		if f and f.cf then
			fileTake(f.cf, e.cf.Position, e)
			fileTake(f.center, e.center, e)
		end
		FIX.gridTake(S.grid, e)
		for _, key in ipairs(e.cells or {}) do
			if S.cells and S.cells[key] == e then S.cells[key] = nil end
		end
		e.cells = nil
	end
	local function put(S, e, first)
		if not first then
			S.list = table.clone(S.list)
			S.version, S.grew = S.version + 1, os.clock()
		end
		S.list[#S.list + 1] = e.m
		S.entries[#S.entries + 1] = e
		e.on = true
		file(S, e)
	end
	local function add(S, c, first)
		if S.of[c] then return end
		S.of[c] = true
		if c:IsA("Folder") then -- (the game keeps an empty one in every build; one with blocks in it means that all is read every time)
			S.folders[#S.folders + 1] = c
			for _, m in ipairs(partsOf(c)) do
				S.deep = true
				put(S, measure(m), first)
			end
		elseif c:IsA("Model") then
			local ready = c:FindFirstChildWhichIsA("BasePart", true) ~= nil
			local e = ready and measure(c, not first and #c:GetDescendants() or nil) or { m = c }
			if ready then put(S, e, first) end
			if not (first and ready) then
				e.born = os.clock()
				S.young[#S.young + 1] = e
			end
		end
	end
	local function readAll(m)
		local old = FIX.stand
		local S = { model = m, of = {}, entries = {}, list = {}, young = {}, folders = {}, snap = {}, grid = {}, peek = 0,
			version = (old and old.version or 0) + 1, grew = old and old.model == m and old.grew or 0 }
		local kids = m:GetChildren()
		for i = 1, #kids do add(S, kids[i], true) end
		S.kids, S.last, S.at = #kids, kids[#kids], os.clock()
		FIX.stand = S
		return S
	end
	-- Something was taken away: whatever is not among the children any more leaves the record.
	local function dropGone(S, kids)
		local here = {}
		for i = 1, #kids do here[kids[i]] = true end
		local entries, list, young = {}, {}, {}
		for _, e in ipairs(S.entries) do
			if here[e.m] then
				entries[#entries + 1], list[#list + 1] = e, e.m
			else
				unfile(S, e)
			end
		end
		for _, e in ipairs(S.young) do
			if here[e.m] then young[#young + 1] = e end
		end
		for c in pairs(S.of) do
			if not here[c] then S.of[c] = nil end
		end
		S.entries, S.list, S.young = entries, list, young
		S.version = S.version + 1
		for i = 1, #kids do add(S, kids[i]) end
	end
	local function filled(S)
		for _, f in ipairs(S.folders) do
			if #partsOf(f) > 0 then return true end
		end
		return false
	end
	local function moved(S)
		for _ = 1, math.min(3, #S.entries) do
			S.peek = S.peek % #S.entries + 1
			local e = S.entries[S.peek]
			if e.m.Parent and not e.born and (e.m:GetPivot().Position - e.cf.Position).Magnitude > 0.05 then return true end
		end
		return false
	end
	local function grow(S)
		local now = os.clock()
		for i = #S.young, 1, -1 do
			local e = S.young[i]
			if not e.on then
				if e.m:FindFirstChildWhichIsA("BasePart", true) then
					for k, v in pairs(measure(e.m, #e.m:GetDescendants())) do e[k] = v end
					put(S, e)
				end
			else
				local parts = #e.m:GetDescendants()
				if parts ~= e.parts then known[e.m] = nil end -- (its type was told from the parts that were there)
				local new = measure(e.m, parts)
				if not same(e, new) then
					unfile(S, e)
					for k, v in pairs(new) do e[k] = v end
					file(S, e)
					S.version = S.version + 1
				end
				e.parts = parts
				if now - e.born > YOUNG then
					e.born = nil
					table.remove(S.young, i)
				end
			end
		end
	end

	-- The record of the build `m`, brought up to date. With `all` every block is read again.
	function FIX.look(m, all)
		local S = FIX.stand
		if all or not S or S.model ~= m or filled(S) or moved(S) then return readAll(m) end
		local kids = m:GetChildren()
		-- New blocks come at the end of the list. When the one that was last is still in its place, nothing before it was taken away.
		if #kids < S.kids or (S.kids > 0 and kids[S.kids] ~= S.last) then
			dropGone(S, kids)
		else
			for i = S.kids + 1, #kids do add(S, kids[i]) end
		end
		S.kids, S.last, S.at = #kids, kids[#kids], os.clock()
		grow(S)
		return S
	end
end

-- The cells of your plot (2.5 studs), as one number each.
function FIX.cellKey(i, j, k) return (i + 512) + (j + 512) * 1024 + (k + 512) * 1048576 end
-- The cell that holds a point, as three whole numbers, and how far the point is from its middle (in cells, along the worst axis).
-- (j = 0 is the layer on the ground. The game's own cell middles sit 1.15 studs over it, not 1.25.)
function FIX.cellAt(zone, p)
	local g = CFG.GRID
	local x, y, z = (p.X - zone.Position.X) / g, (p.Y - plotTop(zone) - 1.15) / g, (p.Z - zone.Position.Z) / g
	local i, j, k = math.floor(x + 0.5), math.floor(y + 0.5), math.floor(z + 0.5)
	return i, j, k, math.max(math.abs(x - i), math.abs(y - j), math.abs(z - k))
end

-- The cells a block fills (a list of keys) when its pivot is at `cf` and its box at `center`, `half`. The game's block table says so (see
-- FIX.def); for a block that is not in it, or that does not stand on the grid, the cells its box covers. A block often sits a little off its cell
-- (a 2.25 tall one is 0.1 off, MEASURED), so a sliver of up to 0.35 stud in the next cell does not count.
function FIX.cellsOf(zone, name, cf, center, half)
	local keys = {}
	local def = FIX.def(name)
	if def then
		local anchor = cf.Position - cf:VectorToWorldSpace(def.offset)
		for _, v in ipairs(def.voxels) do
			local i, j, k, off = FIX.cellAt(zone, anchor + cf:VectorToWorldSpace(v * CFG.GRID))
			if off > 0.15 then keys = {} break end
			keys[#keys + 1] = FIX.cellKey(i, j, k)
		end
	end
	if #keys == 0 then
		local h = Vector3.new(math.max(half.X - 0.35, 0), math.max(half.Y - 0.35, 0), math.max(half.Z - 0.35, 0))
		local x0, y0, z0 = FIX.cellAt(zone, center - h)
		local x1, y1, z1 = FIX.cellAt(zone, center + h)
		if (x1 - x0 + 1) * (y1 - y0 + 1) * (z1 - z0 + 1) <= 4096 then
			for i = x0, x1 do
				for j = y0, y1 do
					for k = z0, z1 do keys[#keys + 1] = FIX.cellKey(i, j, k) end
				end
			end
		end
	end
	return keys
end
function FIX.takeCells(S, e)
	e.cells = FIX.cellsOf(S.zone, e.name, e.cf, e.center, e.half)
	for _, key in ipairs(e.cells) do S.cells[key] = e end
end

-- The taken cells of your plot: S.cells[FIX.cellKey(i, j, k)] = the block that is there. (Made the first time it is asked for, and kept up to
-- date from then on.)
function FIX.cellMap(mine)
	local S = mine and FIX.look(mine)
	if S and activeZone and (not S.cells or S.zone ~= activeZone) then
		S.cells, S.zone = {}, activeZone
		for _, e in ipairs(S.entries) do FIX.takeCells(S, e) end
	end
	return S
end

-- How many blocks your build has, and the list of them. Without `fresh` an answer up to a second old will do.
function FIX.countMine(fresh)
	local m = current()
	if not m then return 0, {} end
	local S = FIX.stand
	if fresh or not S or S.model ~= m or os.clock() - S.at > 1 then S = FIX.look(m) end
	return #S.list, S.list
end

-- block type -> pivot and box centre of each block of a build (see `exists`). With `all` every block is read again.
local function snapshot(mine, all)
	return mine and FIX.look(mine, all).snap or {}
end

-- Boxes of the blocks you have placed, in the shape `floating` wants (a list of its own, so more can be added to it).
local function supportsOf(mine)
	return mine and table.clone(FIX.look(mine).entries) or {}
end

-- How many of the blocks in the record touch the empty spot of `it`, how many are next to it at all, and whether one of those has only
-- just arrived. (A block that missed is only tried again once the first number has gone up: a new neighbour to attach to.)
function FIX.contacts(S, it)
	local touch, near, fresh, seen = 0, 0, false, {}
	FIX.gridFind(S.grid, it.center, it.half, CFG.GRID, function(e)
		if not seen[e] then
			seen[e] = true
			local d, r = e.center - it.center, e.half + it.half
			if math.abs(d.X) < r.X + CFG.GRID and math.abs(d.Y) < r.Y + CFG.GRID and math.abs(d.Z) < r.Z + CFG.GRID then
				near = near + 1
				if e.born then fresh = true end
				if touching(it, e) then touch = touch + 1 end
			end
		end
		return false
	end)
	return touch, near, fresh
end
-- How many blocks there are within a cell of the spot of `it`, those exactly one cell away included.
function FIX.around(it)
	local m = current()
	if not m then return 0 end
	local n, seen, room = 0, {}, CFG.GRID + 0.1
	FIX.gridFind(FIX.look(m).grid, it.center, it.half, room, function(e)
		if not seen[e] then
			seen[e] = true
			local d, r = e.center - it.center, e.half + it.half
			if math.abs(d.X) < r.X + room and math.abs(d.Y) < r.Y + room and math.abs(d.Z) < r.Z + room then n = n + 1 end
		end
		return false
	end)
	return n
end
function FIX.touches(it)
	local m = current()
	return m and (FIX.contacts(FIX.look(m), it)) or 0
end
FIX.snapshot, FIX.exists = snapshot, exists

---------------------------------------------------------------- scaffold and seat
-- When the build hangs in the air, a tower of plain blocks is stacked from the plot up to the underside of the
-- PilotSeat (or, with no seat, of the lowest hanging block), and that block goes on top. Everything else then
-- attaches to it. The tower comes out again with the Delete tool once nothing needs it (see FIX.tidy and FIX.cleanScaffold).
local function overlaps(ca, ha, cb, hb)
	return math.abs(ca.X - cb.X) < ha.X + hb.X - 0.05
		and math.abs(ca.Y - cb.Y) < ha.Y + hb.Y - 0.05
		and math.abs(ca.Z - cb.Z) < ha.Z + hb.Z - 0.05
end

local function insidePlot(zone, p, half)
	local l = zone.CFrame:PointToObjectSpace(p)
	return math.abs(l.X) + half.X <= zone.Size.X / 2 and math.abs(l.Z) + half.Z <= zone.Size.Z / 2
end

-- The scaffold block types that exist in the live templates, tallest first. `rot` is the plot's rotation.
local function scaffoldKinds(rot)
	local c = loadCatalog()
	local kinds = {}
	for _, name in ipairs(CFG.SCAFFOLD) do
		local rec = c.byName[name]
		if rec then
			local boxCF, size = rec.model:GetBoundingBox()
			local half = halfExtent(rot, size)
			if half.Y * 2 > 0.2 then
				kinds[#kinds + 1] = {
					name = name, size = size, half = half, height = half.Y * 2,
					off = rec.model:GetPivot():ToObjectSpace(boxCF), -- pivot to box centre
				}
			end
		end
	end
	table.sort(kinds, function(a, b) return a.height > b.height end)
	return kinds
end

-- Returns a list of scaffold items (bottom first; empty when no tower is needed), or nil and the reason.
local function planTower(target, zone, items, rot)
	local kinds = scaffoldKinds(rot)
	if #kinds == 0 then return nil, "none of the CFG.SCAFFOLD block types exist in the templates." end
	local top = plotTop(zone)
	local gap = target.bottom - top
	if gap <= CFG.TOUCH_GAP then return {} end

	local stack, remaining = {}, gap
	while remaining > CFG.POS_TOL do
		local pick
		for _, k in ipairs(kinds) do
			if k.height <= remaining + CFG.POS_TOL then pick = k break end
		end
		if not pick then
			return nil, ("the scaffold blocks cannot fill the last %.2f studs under the %s."):format(remaining, target.name)
		end
		if #stack >= CFG.TOWER_MAX then return nil, "the tower would need more than CFG.TOWER_MAX blocks." end
		stack[#stack + 1] = pick
		remaining = remaining - pick.height
	end

	local function column(x, z)
		local boxes, y = {}, top
		for i, k in ipairs(stack) do
			local c = Vector3.new(x, y + k.height / 2, z)
			y = y + k.height
			if not insidePlot(zone, c, k.half) then return nil end
			for _, it in ipairs(items) do
				if it ~= target and overlaps(c, k.half, it.center, it.half) then return nil end
			end
			boxes[i] = c
		end
		return boxes
	end

	local topKind = stack[#stack]
	for _, o in ipairs({ { 0, 0 }, { 1, 0 }, { -1, 0 }, { 0, 1 }, { 0, -1 }, { 1, 1 }, { 1, -1 }, { -1, 1 }, { -1, -1 } }) do
		local x = target.center.X + o[1] * CFG.GRID
		local z = target.center.Z + o[2] * CFG.GRID
		-- the top block has to meet the underside of the target
		if math.abs(x - target.center.X) < target.half.X + topKind.half.X - 0.1
			and math.abs(z - target.center.Z) < target.half.Z + topKind.half.Z - 0.1 then
			local boxes = column(x, z)
			if boxes then
				local tower = {}
				for i, k in ipairs(stack) do
					local centerCF = CFrame.new(boxes[i]) * rot
					tower[i] = {
						name = k.name, size = k.size, half = k.half, off = k.off, free = true, scaffold = true,
						dims = halfExtent(k.off, k.size) * 2, anyRot = anyRotation(k.name),
						tries = 0, floor = 0, level = 0,
						center = boxes[i], boxCF = centerCF, bottom = boxes[i].Y - k.half.Y,
						target = centerCF * k.off:Inverse(),
					}
				end
				return tower
			end
		end
	end
	return nil, "no free column under the " .. target.name .. " (the build occupies every spot tried)."
end

-- Moves the planned spot of `nxt` onto the top of `prev`, using where `prev` really ended up.
local function restack(prev, nxt)
	local prevCenter = (prev.target * prev.off).Position
	local c = prevCenter + Vector3.new(0, prev.half.Y + nxt.half.Y, 0)
	local centerCF = CFrame.new(c) * rotOf(nxt.target)
	nxt.center, nxt.boxCF, nxt.bottom = c, centerCF, c.Y - nxt.half.Y
	nxt.target = centerCF * nxt.off:Inverse()
end

-- What the start of a build will do. Sets state on a seat item that needs no placing.
local function supportPlan(items, anchor, mine)
	local plan = { tower = {}, notes = {}, loose = 0 }
	local zone = anchor.zone
	if not zone then
		plan.notes[1] = "No plot found, so the scaffold and seat steps are off."
		return plan
	end
	local plotRot = rotOf(zone.CFrame) -- scaffold towers follow the plot's turn, not the seat's
	local seatItem
	for _, it in ipairs(items) do
		if it.name == GAME.SEAT then seatItem = it break end
	end
	local mineSeat = mine and mine:FindFirstChild(GAME.SEAT)
	if FIX.only and FIX.only.ignoreSeat then mineSeat = nil end -- test option: act as if you had no seat yet
	if seatItem and mineSeat then
		local off = (mineSeat:GetPivot().Position - seatItem.target.Position).Magnitude
		if off <= CFG.POS_TOL then
			seatItem.state = "there"
		else
			seatItem.state = "blocked"
			plan.notes[#plan.notes + 1] = ("Your PilotSeat is %.1f studs from where this build needs it. Blocks that only hang on the seat are left out; delete your seat first to get them."):format(off)
		end
		plan.loose = #(floating(items, zone, supportsOf(mine)))
		return plan
	end
	local loose = floating(items, zone, supportsOf(mine))
	local candidates = { seatItem }
	for _, it in ipairs(loose) do
		if it ~= seatItem then candidates[#candidates + 1] = it end
	end
	local tower, target, why
	activeZone = zone -- (the exact rule below needs to know the plot)
	for _, candidate in ipairs(candidates) do
		-- A block with an exact rule gets a tower that ends at the cell it rests against, so the rule has a face to click.
		-- The seat keeps the plain column under its box (its box starts exactly on a cell line, so that is the same thing).
		local found, reason
		if candidate ~= seatItem then
			local okTower, built = pcall(FIX.towerFor, candidate, mine, zone, items) -- (a failure here only means the plain column is used)
			if okTower then found = built end
		end
		if not found then found, reason = planTower(candidate, zone, items, plotRot) end
		if found then
			tower, target = found, candidate
			break
		end
		why = why or reason
		if #loose == 0 then break end
	end
	if not tower then
		if why then plan.notes[#plan.notes + 1] = "No scaffold: " .. why end
		plan.loose = #loose
		return plan
	end
	plan.tower, plan.target = tower, target
	local sup = supportsOf(mine)
	for _, sc in ipairs(tower) do sup[#sup + 1] = { center = sc.center, half = sc.half } end
	sup[#sup + 1] = { center = target.center, half = target.half }
	plan.loose = #(floating(items, zone, sup))
	return plan
end

local function planText(plan)
	local parts = {}
	if plan.target then
		parts[#parts + 1] = ("Start: %d scaffold block(s), then the %s."):format(#plan.tower, plan.target.name)
	elseif #plan.notes == 0 then
		parts[#parts + 1] = "Start: no scaffold needed."
	end
	for _, n in ipairs(plan.notes) do parts[#parts + 1] = n end
	if plan.loose > 0 then
		parts[#parts + 1] = ("%d block(s) have no contact path yet; extra towers will be tried for them."):format(plan.loose)
	end
	return table.concat(parts, " ")
end

-- Blocks of the clone that cannot be built where they would go: under the ground or off your plot.
local function unplaceable(items, zone)
	local n, top = 0, plotTop(zone)
	local cap = FIX.heightCap and FIX.heightCap(zone)
	for _, it in ipairs(items) do
		if it.bottom < top - 0.3 or not insidePlot(zone, it.center, it.half)
			or (cap and FIX.isHigh(it, cap)) then
			n = n + 1
		end
	end
	return n
end

-- How many spots that are still to be built have their middle inside one of your own plain box blocks: those cannot be filled. Only plain
-- boxes are counted, because the boxes of two wedges overlap even when they fit together.
local function crowded(items, mine)
	local grid, n, any = {}, 0, false
	for _, m in ipairs(mine and partsOf(mine) or {}) do
		if anyRotation(identify(m) or m.Name) then
			local cf, size = m:GetBoundingBox()
			FIX.gridAdd(grid, { center = cf.Position, half = halfExtent(cf, size) })
			any = true
		end
	end
	if not any then return 0 end
	local snap = snapshot(mine)
	for _, it in ipairs(items) do
		if it.name ~= GAME.SEAT and not exists(snap, it) then
			local hit = FIX.gridFind(grid, it.center, Vector3.zero, 0.01, function(b)
				local d = it.center - b.center
				return math.abs(d.X) < b.half.X - 0.1 and math.abs(d.Y) < b.half.Y - 0.1 and math.abs(d.Z) < b.half.Z - 0.1
			end)
			if hit then n = n + 1 end
		end
	end
	return n
end

-- Maps the build and chooses how it is lined up on your plot.
-- Returns anchor, items, unknown, floors, note   (or nil and the reason).

---------------------------------------------------------------- blocks that look the same but sit differently on the grid
-- "Cylinder 2x2" has its middle on a corner of the cells and "Cylinder 2 2x2" in the middle of a cell, and they look exactly the same. So do the two
-- X1.5 cylinders and the two kinds of the half ones. The blocks of other players carry no name, so which of the two it is only shows in where it sits.
-- (MEASURED in 40 saved builds: 116 of the 160 such blocks were the second kind. Before 4.3 all of them were taken for the first kind, which cannot
-- go there, and so they were built half a cell over.)
do
	local groups -- block type -> the types whose visible parts are the same but that sit differently on the grid

	-- The block types of the game: name -> { model, part, ... }.
	function FIX.blockTypes() return loadCatalog().byName end

	-- the parts of a block that can be seen (the invisible hitbox that one of the two has is not there on other players' blocks)
	local function visibleKey(model)
		local list = {}
		for _, d in ipairs(model:GetDescendants()) do
			if d:IsA("BasePart") and d.Transparency < 1 then list[#list + 1] = partKey(d) end
		end
		table.sort(list)
		return table.concat(list, "+")
	end
	-- where the pivot of a block of this type sits within a cell, along each of its own axes
	local function phase(name)
		local def = FIX.def(name)
		if not def then return nil end
		local function part(v) return math.abs(math.floor(FIX.cellOff(v) * 100 + 0.5)) end
		return part(def.offset.X) .. "," .. part(def.offset.Y) .. "," .. part(def.offset.Z)
	end

	-- The types this one can be mistaken for (itself among them), or nil when there is none.
	function FIX.twinsOf(name)
		if not groups then
			local by = {}
			groups = {}
			for n, rec in pairs(FIX.blockTypes()) do
				local key = visibleKey(rec.model)
				local ph = key ~= "" and phase(n)
				if ph then
					local g = by[key]
					if not g then
						g = { names = {}, phases = {}, n = 0 }
						by[key] = g
					end
					g.names[#g.names + 1] = n
					if not g.phases[ph] then g.phases[ph], g.n = true, g.n + 1 end
				end
			end
			for _, g in pairs(by) do
				if g.n > 1 then
					table.sort(g.names, plainFirst)
					for _, n in ipairs(g.names) do groups[n] = g.names end
				end
			end
		end
		return groups[name]
	end
	function FIX.twinsAnew() groups = nil end

	-- Can the game put a block of this type here? `cf` is its pivot and `o` the middle of some cell, both seen from something that stands straight on
	-- the grid (a plot, a PilotSeat). nil when the game's block table says nothing about this type.
	function FIX.onGrid(name, cf, o)
		local def = FIX.def(name)
		if not def then return nil end
		local a = cf.Position - cf:VectorToWorldSpace(def.offset) - o
		return math.abs(FIX.cellOff(a.X)) <= 0.12 and math.abs(FIX.cellOff(a.Y)) <= 0.12 and math.abs(FIX.cellOff(a.Z)) <= 0.12
	end

	-- What a block that looks like `name` really is, when `name` itself could not be where it is: the lookalike that can. nil when `name` is right, and
	-- when none of them fits.
	function FIX.twinFor(name, cf, o)
		local list = o and FIX.twinsOf(name)
		if not list or FIX.onGrid(name, cf, o) ~= false then return nil end
		for _, n in ipairs(list) do
			if n ~= name and FIX.onGrid(n, cf, o) then return n end
		end
		return nil
	end

	-- The middle of a cell seen from the plot, and seen from the PilotSeat (for an aircraft that is not on a plot). (See FIX.cellAt.)
	function FIX.cellMiddle(zone) return Vector3.new(0, (zone and zone.Size.Y or 4.7) / 2 + 1.15, 0) end
	function FIX.seatMiddle()
		local def = FIX.def(GAME.SEAT)
		return def and def.offset * -1 or nil
	end

	-- The box around a block of this type, as its template has it.
	local boxes = {}
	function FIX.boxOf(name)
		local c = boxes[name]
		if not c then
			local model = FIX.blockTypes()[name].model
			local boxCF, size = model:GetBoundingBox()
			local off = model:GetPivot():ToObjectSpace(boxCF) -- pivot to box centre
			c = { off = off, size = size, dims = halfExtent(off, size) * 2, anyRot = anyRotation(name) }
			boxes[name] = c
		end
		return c
	end

	-- Blocks on your plot that an older version put half a cell over: the lookalike of a block of this build, turned the same way, 1.77 studs beside its
	-- spot. The right one cannot go in before they are out. (One that is right for some spot of the build is never among them.)
	function FIX.halfOver(items, mine)
		local out, seen = {}, {}
		local snap
		for _, it in ipairs(items) do
			local list = not it.state and not it.free and not it.loose and it.target and FIX.twinsOf(it.name)
			if list then
				snap = snap or snapshot(mine)
				local axis = FIX.cylAxis(it.name)
				for _, n in ipairs(list) do
					for _, e in ipairs(n ~= it.name and snap[n] or {}) do
						local d = (e.cf.Position - it.target.Position).Magnitude
						local same = sameRot(e.cf, it.target)
							or axis and math.abs(e.cf:VectorToWorldSpace(axis):Dot(it.target:VectorToWorldSpace(axis))) > 0.99
						if not seen[e.m] and math.abs(d - CFG.GRID * math.sqrt(0.5)) < 0.1 and same and FIX.safeToErase(e.m) then
							seen[e.m] = true
							out[#out + 1] = e.m
						end
					end
				end
			end
		end
		return out
	end
end

---------------------------------------------------------------- blocks half a cell off the game's grid
-- Some old builds hold a block at a spot the game itself could never have given it: the anchor cell it would need is half a cell
-- off the plot's grid, and no lookalike fits there either (see above). No click can put such a block on its spot, so it is moved to the nearest spot
-- the game does allow and placed like every other block, exactly. The move goes the same way for all of them (towards -x, -y, -z
-- when two ways are equally short), so a row of them stays straight; a block of that type that already stands on your plot decides
-- the way instead (an earlier run, or the nearest-spot fallback of an older version, put it there). After misses the next nearest
-- spot is tried (FIX.snapNext).

-- how far a coordinate is from the cell grid, in cells (-0.5 .. 0.5)
function FIX.cellOff(v)
	local r = v / CFG.GRID
	return r - math.floor(r + 0.5)
end

-- Puts the block at its saved spot moved by `shift` (a world vector); the saved spot is kept in it.snapBase.
function FIX.snapSet(it, shift)
	local base = it.snapBase or it.target
	it.snapBase = base
	local target = CFrame.new(shift) * base
	local box = target * it.off
	it.target, it.boxCF, it.center = target, box, box.Position
	it.half = halfExtent(box, it.size)
	it.bottom = it.center.Y - it.half.Y
	it.planStamp, it.planCache = nil, nil
end

-- After a miss: the next nearest spot. False when this block was not moved or has no other spot.
function FIX.snapNext(it)
	local list = it.snaps
	if not list or #list < 2 then return false end
	it.snapIdx = it.snapIdx % #list + 1
	FIX.snapSet(it, list[it.snapIdx])
	if FIX.itemGrid then FIX.gridAdd(FIX.itemGrid, it) end
	return true
end

-- Moves every block of `items` that cannot be placed where it is (see above). Sets and returns FIX.snapped:
-- { n = how many, names = { type = count }, move = studs of the (first) move }.
function FIX.snapOffGrid(items, zone, mine)
	local found = { n = 0, names = {}, move = 0 }
	FIX.snapped = found
	if not (zone and zone.CFrame) then return found end
	local g = CFG.GRID
	local top = plotTop(zone)
	local zc = zone.CFrame
	local axisX, axisZ = zc:VectorToWorldSpace(Vector3.xAxis), zc:VectorToWorldSpace(Vector3.zAxis)
	local sum = Vector3.new(1, 1, 1)
	local shot
	-- the moves (studs along `axis`) that bring an anchor `e` cells off the grid onto it, the shortest first; a tie goes the way
	-- that points to the lower world coordinate
	local function options(e, axis)
		if math.abs(e) <= 0.12 then return { 0 } end
		local d1 = -e * g
		local d2 = d1 + (d1 > 0 and -g or g)
		if math.abs(math.abs(e) - 0.5) < 0.05 and axis:Dot(sum) * d1 > axis:Dot(sum) * d2 then d1, d2 = d2, d1 end
		return { d1, d2 }
	end
	local function anchorOff(it, def, R)
		local pivot = it.center - R:VectorToWorldSpace(it.off.Position)
		local A = pivot - R:VectorToWorldSpace(def.offset)
		local lz = zc:PointToObjectSpace(A)
		return FIX.cellOff(lz.X), FIX.cellOff(A.Y - (top + 1.15)), FIX.cellOff(lz.Z)
	end
	local function onGrid(ex, ey, ez)
		return math.abs(ex) <= 0.12 and math.abs(ey) <= 0.12 and math.abs(ez) <= 0.12
	end
	for _, it in ipairs(items) do
		it.snaps, it.snapIdx, it.snapBase = nil, nil, nil
		local def = (not it.free and not it.loose and it.target and it.off) and FIX.def(it.name)
		if def and not def.plain then
			local want = rotOf(it.target)
			local ex, ey, ez = anchorOff(it, def, want)
			local fine = onGrid(ex, ey, ez)
			if not fine then
				-- a turn that the block may have instead (a cylinder turned about its axis, a cube) may be on the grid
				for _, r in ipairs(CARDINALS) do
					if not sameRot(r, want) and rotOk(it, r) and onGrid(anchorOff(it, def, r)) then fine = true break end
				end
			end
			if not fine then
				local cands = {}
				for _, dx in ipairs(options(ex, axisX)) do
					for _, dy in ipairs(options(ey, Vector3.yAxis)) do
						for _, dz in ipairs(options(ez, axisZ)) do
							local v = axisX * dx + Vector3.yAxis * dy + axisZ * dz
							cands[#cands + 1] = {
								v = v, k1 = math.floor(v.Magnitude * 100 + 0.5), k2 = math.floor((v.X + v.Y + v.Z) * 100 + 0.5),
								k3 = math.floor(v.X * 100 + 0.5), k4 = math.floor(v.Y * 100 + 0.5), k5 = math.floor(v.Z * 100 + 0.5),
							}
						end
					end
				end
				table.sort(cands, function(a, b)
					if a.k1 ~= b.k1 then return a.k1 < b.k1 end
					if a.k2 ~= b.k2 then return a.k2 < b.k2 end
					if a.k3 ~= b.k3 then return a.k3 < b.k3 end
					if a.k4 ~= b.k4 then return a.k4 < b.k4 end
					return a.k5 < b.k5
				end)
				local shifts = {}
				for i, c in ipairs(cands) do shifts[i] = c.v end
				local pick = 1
				if mine then
					shot = shot or snapshot(mine)
					local standing = shot[it.name]
					if standing and #standing > 0 then
						for i, shift in ipairs(shifts) do
							FIX.snapSet(it, shift)
							if exists(shot, it) then pick = i break end
						end
					end
				end
				it.snaps, it.snapIdx = shifts, pick
				FIX.snapSet(it, shifts[pick])
				found.n = found.n + 1
				found.names[it.name] = (found.names[it.name] or 0) + 1
				if found.move == 0 then found.move = shifts[pick].Magnitude end
			end
		end
	end
	-- More than a few such blocks means that the grid rule above does not hold on this plot (rather than that the build is odd):
	-- every block is then left where it was saved, as before.
	if found.n > math.max(40, #items * 0.05) then
		for _, it in ipairs(items) do
			if it.snaps then
				FIX.snapSet(it, Vector3.zero)
				it.snaps, it.snapIdx, it.snapBase = nil, nil, nil
			end
		end
		found = { n = 0, names = {}, move = 0, undone = found.n }
		FIX.snapped = found
	end
	return found
end

local function prepare(src, mine)
	FIX.snapped = nil
	local anchor, why = anchors(src, mine)
	if not anchor then return nil, why end
	local items, unknown = mapBuild(src, anchor.from)
	if #items == 0 then return anchor, items, unknown, 0, nil end
	local floors = frameAndFloors(anchor, items)
	local note
	local alt = anchor.alt
	if alt then
		local seatItem
		for _, it in ipairs(items) do
			if it.name == GAME.SEAT then seatItem = it break end
		end
		local mineSeat = mine and mine:FindFirstChild(GAME.SEAT)
		local off = (seatItem and mineSeat) and (mineSeat:GetPivot().Position - seatItem.target.Position).Magnitude or 0
		if off > CFG.POS_TOL then
			local items2, unknown2 = mapBuild(src, alt.from)
			local floors2 = frameAndFloors(alt, items2)
			local bad1, bad2 = unplaceable(items, anchor.zone), unplaceable(items2, alt.zone)
			if bad2 == 0 or bad2 <= bad1 then
				anchor, items, unknown, floors = alt, items2, unknown2, floors2
				note = ("Lined up on your existing PilotSeat (clone moved %.1f studs). %d block(s) would not fit on the plot."):format(
					alt.shift.Magnitude, bad2)
			else
				note = ("Your PilotSeat is %.0f studs from where the clone needs it, and lining up on it would put %d blocks off your plot or underground, so the clone is placed in its original spot instead."):format(off, bad2)
			end
		end
	end
	-- (a failure here must never stop a build from being read: the blocks then stay where they were saved)
	local okSnap, errSnap = pcall(FIX.snapOffGrid, items, anchor.zone, mine)
	if not okSnap then
		FIX.snapped = { n = 0, names = {}, move = 0, err = tostring(errSnap) }
		warn("[skyprint] half-cell check failed: " .. tostring(errSnap))
	end
	return anchor, items, unknown, floors, note
end

---------------------------------------------------------------- saved builds
-- A saved build is the list of a build's blocks (type, position, turn) measured from the source plot (mode 0) or from the
-- source PilotSeat (mode 1). In memory it is a table with saved = true; as text it is a code  PCB1:<base64>  (copy it, paste
-- it, share it); on disk it is a file  PlaneCrazyCloner/library/<id>.pcb  in the executor's workspace folder.
-- anchors / mapBuild / prepare treat such a table like a live build, so nothing else in the script has to care which it is.
-- (Everything hangs off FIX because the script is close to Lua's limit of 200 top-level locals.)
FIX.ROOT = "PlaneCrazyCloner"
FIX.VERSION = "4.14"
FIX.lib, FIX.libCode = {}, {}

---------------------------------------------------------------- colours
-- A saved build can remember what colour every part of every block has. Colours are kept PER PART: a block can have a painted small
-- part next to a big part that keeps its colour (in real builds a quarter of the painted blocks are like that). A block whose parts
-- all have the colour of their template is not painted and saves nothing. Painting is a separate step (the second stop of the route).
function FIX.col8(c) -- Color3 -> one number, 0xRRGGBB
	local function ch(v) return math.clamp(math.floor(v * 255 + 0.5), 0, 255) end
	return ch(c.R) * 65536 + ch(c.G) * 256 + ch(c.B)
end
function FIX.colHex(n) return ("#%06X"):format(n) end
function FIX.colRGB(n) return math.floor(n / 65536) % 256, math.floor(n / 256) % 256, n % 256 end
function FIX.colNear(c, n, tol) -- is the Color3 `c` the colour `n` (give or take about a step per channel)?
	local r, g, b = FIX.colRGB(n)
	tol = (tol or 1.5) / 255
	return math.abs(c.R - r / 255) <= tol and math.abs(c.G - g / 255) <= tol and math.abs(c.B - b / 255) <= tol
end

-- Every part of a block, in a fixed order (the same order in every copy of the block).
function FIX.partsList(m)
	local list = {}
	local ok, all = pcall(function() return m:GetDescendants() end)
	for _, d in ipairs(ok and all or {}) do
		if d:IsA("BasePart") then list[#list + 1] = d end
	end
	return list
end

-- A part nobody can see (the game puts invisible hitboxes, Transparency 1, inside wings, control surfaces, jets ...): it is never painted and the
-- colours of a block are not kept for it.
function FIX.ghost(p)
	local ok, t = pcall(function() return p.Transparency end)
	return ok and type(t) == "number" and t >= 0.95
end

-- The parts of a block that can be seen.
function FIX.visibleParts(m)
	local list = {}
	for _, p in ipairs(FIX.partsList(m)) do
		if not FIX.ghost(p) then list[#list + 1] = p end
	end
	return list
end

-- The parts of a block except the game's hitboxes (the parts called HitBox).
function FIX.withoutBoxes(m)
	local list = {}
	for _, p in ipairs(FIX.partsList(m)) do
		if p.Name ~= "HitBox" then list[#list + 1] = p end
	end
	return list
end

-- The colours of a block type as the game's template has them (what an unpainted block looks like), or nil for an unknown type.
FIX.tcols = {}
function FIX.templateColors(name)
	local have = FIX.tcols[name]
	if have ~= nil then return have or nil end
	local t = loadCatalog().byName[name]
	local list
	if t and t.model then
		list = {}
		for i, p in ipairs(FIX.visibleParts(t.model)) do list[i] = FIX.col8(p.Color) end
	end
	FIX.tcols[name] = list or false
	return list
end

-- The colour of each part of the block `m` (a list of numbers, in part order), or nil when no part differs from its template.
function FIX.blockColors(m, name)
	local parts = FIX.visibleParts(m)
	if #parts == 0 then return nil end
	local base = FIX.templateColors(name)
	local cols, differs = {}, not base or #base ~= #parts
	for i, p in ipairs(parts) do
		local c = FIX.col8(p.Color)
		cols[i] = c
		if base and base[i] ~= c then differs = true end
	end
	return differs and cols or nil
end

-- "(312 with a color)" for the messages, nothing for a build without colors.
function FIX.colorNote(snap)
	local n = FIX.colorCount(snap)
	return n > 0 and (" (%d with a color)"):format(n) or ""
end

---------------------------------------------------------------- pictures of saved builds
FIX.PREVIEW = { ROW = 400, SHEET = 3000, YIELD = 150 } -- (most blocks in the small picture of a row, and on the sheet)

-- Which blocks of a saved build go into its picture: all of them up to `cap`. A bigger build leaves out blocks that are walled in by
-- cubes on all six sides, and if that is not enough, the ones furthest from the camera. Returns block numbers.
function FIX.previewPick(records, cap)
	local n, list = #records, {}
	if n <= cap then
		for i = 1, n do list[i] = i end
		return list
	end
	local function key(x, y, z) return x * 1048576 + y * 1024 + z end
	local function cell(p) return math.floor(p.X / 2.5 + 0.5) + 512, math.floor(p.Y / 2.5 + 0.5) + 512, math.floor(p.Z / 2.5 + 0.5) + 512 end
	local cube = {}
	for _, r in ipairs(records) do
		if r.name == "BlockStd" then cube[key(cell(r.rel.Position))] = true end
	end
	for i, r in ipairs(records) do
		local x, y, z = cell(r.rel.Position)
		if not (cube[key(x + 1, y, z)] and cube[key(x - 1, y, z)] and cube[key(x, y + 1, z)] and cube[key(x, y - 1, z)] and cube[key(x, y, z + 1)] and cube[key(x, y, z - 1)]) then
			list[#list + 1] = i
		end
	end
	if #list > cap then
		local near = {}
		for _, i in ipairs(list) do
			local p = records[i].rel.Position
			near[i] = p.X + 0.7 * p.Y - p.Z -- (the camera looks from the front corner, see FIX.buildUI)
		end
		table.sort(list, function(a, b)
			if near[a] ~= near[b] then return near[a] > near[b] end
			return a < b
		end)
		for i = #list, cap + 1, -1 do list[i] = nil end
		table.sort(list)
	end
	return list
end

-- The parts of the picture: each picked block's main part, copied from the game's own block (or a plain 2.5 cube for a block the
-- game no longer has), placed where the build has it and given its saved colour. `spawned`: where they are once it is spawned (nil when the
-- build has no spawned shape). Yields now and then (many blocks).
function FIX.previewModel(snap, cap, spawned)
	local pose = spawned and FIX.poseRead(snap) or nil
	if spawned and not pose then return nil end
	local c = loadCatalog()
	local model = Instance.new("Model")
	model.Name = "Preview"
	local offsets, home, moves = {}, pose and pose.seat, {}
	for i, m in ipairs(pose and pose.moves or {}) do moves[i] = home * m * home:Inverse() end
	for n, i in ipairs(FIX.previewPick(snap.records, cap or FIX.PREVIEW.ROW)) do
		local r = snap.records[i]
		local t = c.byName[r.name]
		local p, off, which = nil, CFrame.new(), 1
		if t and t.part then
			local o = offsets[r.name]
			if not o then
				o = { off = CFrame.new(), which = 1 }
				for k, q in ipairs(FIX.partsOf(r.name) or {}) do
					if q.main then o.off, o.which = q.off, k end
				end
				offsets[r.name] = o
			end
			off, which = o.off, o.which
		end
		local at = pose and pose.first[i] + which
		local g = at and pose.group[at] or 0
		if g ~= 1 then
			local size = at and pose.size[at]
			local plain = not (t and t.part)
			if pose and r.name == "CompressionBlock" and pose.group[pose.first[i] + 1] == 1 then plain, size = true, size or Vector3.new(2.5, 2.5, 2.5) end -- (squeezed: a box)
			if plain then
				p = Instance.new("Part")
				p.Size = Vector3.new(2.5, 2.5, 2.5)
				if t and t.part then p.Color = t.part.Color end
			else
				p = t.part:Clone()
				for _, ch in ipairs(p:GetChildren()) do ch:Destroy() end
			end
			if size then p.Size = size end
			p.CFrame = g > 1 and moves[g - 1] * r.rel * off or r.rel * off
			p.Anchored, p.CanCollide, p.CanQuery, p.CanTouch, p.CastShadow = true, false, false, false, false
			local color = r.cols and (r.cols[which] or r.cols[1])
			if color then p.Color = Color3.fromRGB(FIX.colRGB(color)) end
			p.Parent = model
		end
		if n % FIX.PREVIEW.YIELD == 0 then task.wait() end
	end
	return model
end

-- Do two saves of the same blocks have the same colours?
function FIX.colorSame(a, b)
	for i, r in ipairs(a.records) do
		local x, y = r.cols, b.records[i] and b.records[i].cols
		if (x == nil) ~= (y == nil) or (x and #x ~= #y) then return false end
		for k, c in ipairs(x or {}) do
			if c ~= y[k] then return false end
		end
	end
	return true
end

-- How many blocks of a saved build have colours saved.
function FIX.colorCount(snap)
	local n = 0
	for _, r in ipairs(snap and snap.records or {}) do
		if r.cols then n = n + 1 end
	end
	return n
end

do -- base64
	local ALPHABET = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
	local enc, dec = {}, {}
	for i = 1, 64 do
		local c = ALPHABET:sub(i, i)
		enc[i - 1] = c
		dec[c:byte()] = i - 1
	end
	FIX.b64 = {}
	function FIX.b64.encode(s)
		local out = {}
		for i = 1, #s, 3 do
			local a, b, c = s:byte(i, i + 2)
			local n = a * 65536 + (b or 0) * 256 + (c or 0)
			out[#out + 1] = enc[math.floor(n / 262144)] .. enc[math.floor(n / 4096) % 64]
				.. (b and enc[math.floor(n / 64) % 64] or "=") .. (c and enc[n % 64] or "=")
		end
		return table.concat(out)
	end
	function FIX.b64.decode(text)
		text = text:gsub("[%s=]", "")
		local out, acc, bits = {}, 0, 0
		for i = 1, #text do
			local v = dec[text:byte(i)]
			if not v then return nil end
			acc, bits = acc * 64 + v, bits + 6
			if bits >= 8 then
				bits = bits - 8
				local p = 2 ^ bits
				out[#out + 1] = string.char(math.floor(acc / p))
				acc = acc % p
			end
		end
		return table.concat(out)
	end
end

-- Check number of the code, and a short id of the blocks in it (the same blocks always give the same id).
function FIX.adler(s)
	local a, b = 1, 0
	for i = 1, #s do
		a = (a + s:byte(i)) % 65521
		b = (b + a) % 65521
	end
	return b * 65536 + a
end

function FIX.hash(s)
	local h = 5381
	for i = 1, #s do h = (h * 33 + s:byte(i)) % 4294967296 end
	return ("%08X"):format(h)
end

function FIX.writer()
	local w, buf = {}, {}
	function w.byte(b) buf[#buf + 1] = b end
	function w.varint(n) -- whole numbers from 0 up
		while n >= 128 do
			buf[#buf + 1] = n % 128 + 128
			n = math.floor(n / 128)
		end
		buf[#buf + 1] = n
	end
	function w.zig(n) -- whole numbers, negative too
		w.varint(n >= 0 and n * 2 or -n * 2 - 1)
	end
	function w.str(s)
		w.varint(#s)
		for i = 1, #s do buf[#buf + 1] = s:byte(i) end
	end
	function w.bytes()
		local parts = {}
		for i = 1, #buf, 2000 do
			parts[#parts + 1] = string.char(table.unpack(buf, i, math.min(i + 1999, #buf)))
		end
		return table.concat(parts)
	end
	return w
end

function FIX.reader(s)
	local r, i = {}, 1
	function r.pos() return i end
	function r.byte()
		local b = s:byte(i)
		if not b then error("the code is cut off", 0) end
		i = i + 1
		return b
	end
	function r.varint()
		local n, mul = 0, 1
		for _ = 1, 8 do
			local b = r.byte()
			n = n + (b % 128) * mul
			if b < 128 then return n end
			mul = mul * 128
		end
		error("the code is damaged", 0)
	end
	function r.zig()
		local n = r.varint()
		return n % 2 == 0 and n / 2 or -(n + 1) / 2
	end
	function r.str(max)
		local len = r.varint()
		if len > (max or 100) then error("the code is damaged", 0) end
		if i + len - 1 > #s then error("the code is cut off", 0) end
		local t = s:sub(i, i + len - 1)
		i = i + len
		return t
	end
	return r
end

-- A turn in 90 degree steps as one number 0..23: which axis the block's right side points along (6 ways), and which of the
-- two other axes its top points along (4 ways).
local AXES = { Vector3.xAxis, Vector3.yAxis, Vector3.zAxis }
function FIX.rotCode(rot)
	local function pick(v, skip)
		local c, best, bi = { v.X, v.Y, v.Z }, -1, 1
		for k = 1, 3 do
			if k ~= skip and math.abs(c[k]) > best then best, bi = math.abs(c[k]), k end
		end
		return bi, c[bi] < 0 and 1 or 0
	end
	local ri, rs = pick(rot.RightVector)
	local ui, us = pick(rot.UpVector, ri)
	local choice = 0
	for k = 1, 3 do
		if k ~= ri then
			if k == ui then break end
			choice = choice + 1
		end
	end
	return ((ri - 1) * 2 + rs) * 4 + choice * 2 + us
end

function FIX.rotFromCode(code)
	local us, choice = code % 2, math.floor(code / 2) % 2
	local r = math.floor(code / 4)
	local rs, ri = r % 2, math.floor(r / 2) + 1
	local others = {}
	for k = 1, 3 do
		if k ~= ri then others[#others + 1] = k end
	end
	return CFrame.fromMatrix(Vector3.zero, AXES[ri] * (rs == 1 and -1 or 1), AXES[others[choice + 1]] * (us == 1 and -1 or 1))
end

-- The colour section of a code: a palette (the colours used, 3 bytes each), then for each block that has colours how far it is from
-- the previous one (in blocks), how many parts it has and the palette number of each part. Nothing at all when no block has colours.
function FIX.encodeColors(records)
	local palette, index, colored = {}, {}, 0
	for _, r in ipairs(records) do
		if r.cols then
			colored = colored + 1
			for _, c in ipairs(r.cols) do
				if index[c] == nil then
					palette[#palette + 1] = c
					index[c] = #palette - 1
				end
			end
		end
	end
	if colored == 0 then return "" end
	local w = FIX.writer()
	w.varint(#palette)
	for _, c in ipairs(palette) do
		w.byte(math.floor(c / 65536) % 256)
		w.byte(math.floor(c / 256) % 256)
		w.byte(c % 256)
	end
	w.varint(colored)
	local last = 0
	for i, r in ipairs(records) do
		if r.cols then
			w.varint(i - last)
			last = i
			w.varint(#r.cols)
			for _, c in ipairs(r.cols) do w.varint(index[c]) end
		end
	end
	return w.bytes()
end

-- Reads the colour section. Returns { [block number] = colours }; raises when the section is damaged (the caller then reads the
-- build without colours).
function FIX.decodeColors(r, count)
	local nPalette = r.varint()
	if nPalette > 5000 then error("the colors are damaged", 0) end
	local palette = {}
	for i = 1, nPalette do
		local hi = r.byte()
		local mid = r.byte()
		local lo = r.byte()
		palette[i - 1] = hi * 65536 + mid * 256 + lo
	end
	local colored = r.varint()
	if colored > count then error("the colors are damaged", 0) end
	local got, at = {}, 0
	for _ = 1, colored do
		at = at + r.varint()
		if at < 1 or at > count then error("the colors are damaged", 0) end
		local n = r.varint()
		if n < 1 or n > 64 then error("the colors are damaged", 0) end
		local cols = {}
		for k = 1, n do
			local c = palette[r.varint()]
			if not c then error("the colors are damaged", 0) end
			cols[k] = c
		end
		got[at] = cols
	end
	return got
end

-- The settings section of a code comes after the colour section: a mark (0xA5, 1), the setting names used, then for each block
-- that has settings how far it is from the previous one (in blocks) and its settings (name number, kind: 0 off, 1 on, 2 a number
-- in thousandths). Nothing at all when no block has settings.
function FIX.encodeSettings(records)
	local keys, index, n = {}, {}, 0
	for _, r in ipairs(records) do
		if r.set and next(r.set) ~= nil then
			n = n + 1
			for k in pairs(r.set) do
				if index[k] == nil then
					keys[#keys + 1] = k
					index[k] = #keys - 1
				end
			end
		end
	end
	if n == 0 then return "" end
	local w = FIX.writer()
	w.byte(0xA5)
	w.byte(1)
	w.varint(#keys)
	for _, k in ipairs(keys) do w.str(k) end
	w.varint(n)
	local last = 0
	for i, r in ipairs(records) do
		if r.set and next(r.set) ~= nil then
			w.varint(i - last)
			last = i
			local list = {}
			for k in pairs(r.set) do list[#list + 1] = k end
			table.sort(list)
			w.varint(#list)
			for _, k in ipairs(list) do
				local v = r.set[k]
				w.varint(index[k])
				if v == false then
					w.byte(0)
				elseif v == true then
					w.byte(1)
				elseif type(v) == "string" then -- (the text of a text block)
					w.byte(3)
					w.str(v:sub(1, 1000))
				else
					w.byte(2)
					w.zig(math.floor((tonumber(v) or 0) * 1000 + 0.5))
				end
			end
		end
	end
	return w.bytes()
end

-- Reads the settings section. Returns { [block number] = settings }; raises when it is damaged (the build is then read without them).
function FIX.decodeSettings(r, count)
	if r.byte() ~= 0xA5 or r.byte() ~= 1 then error("the settings are damaged", 0) end
	local nKeys = r.varint()
	if nKeys > 400 then error("the settings are damaged", 0) end
	local keys = {}
	for i = 1, nKeys do keys[i - 1] = r.str(64) end
	local n = r.varint()
	if n > count then error("the settings are damaged", 0) end
	local got, at = {}, 0
	for _ = 1, n do
		at = at + r.varint()
		if at < 1 or at > count then error("the settings are damaged", 0) end
		local m = r.varint()
		if m < 1 or m > 64 then error("the settings are damaged", 0) end
		local set = {}
		for _ = 1, m do
			local k = keys[r.varint()]
			if not k then error("the settings are damaged", 0) end
			local kind = r.byte()
			if kind == 0 then
				set[k] = false
			elseif kind == 1 then
				set[k] = true
			elseif kind == 2 then
				set[k] = r.zig() / 1000
			elseif kind == 3 then
				set[k] = r.str(1000)
			else
				error("the settings are damaged", 0)
			end
		end
		got[at] = set
	end
	return got
end

-- snap -> "PCB1:..." and the id of its blocks.
function FIX.encode(snap)
	local names, index = {}, {}
	for _, r in ipairs(snap.records) do
		if index[r.name] == nil then
			names[#names + 1] = r.name
			index[r.name] = #names - 1
		end
	end
	local meta, geo = FIX.writer(), FIX.writer()
	meta.str((snap.name or ""):sub(1, 80))
	meta.str((snap.source or ""):sub(1, 40))
	meta.varint(snap.stamp or os.time())
	meta.varint(snap.version or 0)
	meta.varint(snap.unknown or 0)
	geo.varint(snap.mode or 0)
	geo.varint(#names)
	for _, n in ipairs(names) do geo.str(n) end
	geo.varint(#snap.records)
	for _, r in ipairs(snap.records) do
		local p = r.rel.Position
		geo.varint(index[r.name])
		geo.zig(math.floor(p.X * 100 + 0.5))
		geo.zig(math.floor(p.Y * 100 + 0.5))
		geo.zig(math.floor(p.Z * 100 + 0.5))
		geo.byte(FIX.rotCode(rotOf(r.rel)) + (r.loose and 32 or 0) + (r.painted and 64 or 0) + (r.guess and 128 or 0))
	end
	local geoBytes = geo.bytes()
	local cols, sets = FIX.encodeColors(snap.records), FIX.encodeSettings(snap.records)
	-- (the mark 0xA7 and 1, then 1: these settings are complete, and what is not among them is as on a fresh block, see FIX.FRESH)
	if snap.full then sets = sets .. string.char(0xA7, 1, 1) end
	local pose = snap.pose or ""
	if sets .. pose ~= "" and cols == "" then cols = string.char(0, 0) end -- (an empty colour section, so that the rest comes after it)
	local body = meta.bytes() .. geoBytes .. cols .. sets .. pose
	local sum = FIX.adler(body)
	local tail = string.char(math.floor(sum / 16777216) % 256, math.floor(sum / 65536) % 256, math.floor(sum / 256) % 256, sum % 256)
	return "PCB1:" .. FIX.b64.encode(body .. tail), FIX.hash(geoBytes)
end

-- "PCB1:..." -> snap, or nil and a reason that can be shown to the player.
function FIX.decode(text)
	text = tostring(text or ""):gsub("%s", "")
	if text:sub(1, 5) ~= "PCB1:" then
		return nil, "That does not look like a build code. It should start with PCB1:"
	end
	local raw = FIX.b64.decode(text:sub(6))
	if not raw then return nil, "That code has a wrong character in it, so it was probably copied badly. Copy it again." end
	if #raw < 16 then return nil, "That code is too short." end
	local body = raw:sub(1, -5)
	local t1, t2, t3, t4 = raw:byte(-4, -1)
	if FIX.adler(body) ~= t1 * 16777216 + t2 * 65536 + t3 * 256 + t4 then
		return nil, "That code is damaged or cut off (its check number does not match). Copy it again in one piece."
	end
	local ok, snap = pcall(function()
		local r = FIX.reader(body)
		local name, source = r.str(80), r.str(40)
		local stamp, version, unknown = r.varint(), r.varint(), r.varint()
		local geoStart = r.pos()
		local mode, nNames = r.varint(), r.varint()
		if mode > 1 or nNames > 500 then error("the code is damaged", 0) end
		local names = {}
		for i = 1, nNames do names[i] = r.str(64) end
		local count = r.varint()
		if count > 30000 then error("the code is damaged", 0) end
		local records = {}
		for i = 1, count do
			local nm = names[r.varint() + 1]
			if not nm then error("the code is damaged", 0) end
			local x, y, z = r.zig() / 100, r.zig() / 100, r.zig() / 100
			local flags = r.byte()
			records[i] = {
				name = nm, rel = CFrame.new(x, y, z) * FIX.rotFromCode(flags % 32),
				loose = flags % 64 >= 32 or nil, painted = flags % 128 >= 64 or nil, guess = flags >= 128 or nil,
			}
		end
		local geoEnd, pose, full = r.pos(), nil, nil
		if geoEnd <= #body then
			-- (a code from 2.14 on carries the colours here; damaged colours cost the colours, never the build)
			local okCols, got = pcall(FIX.decodeColors, r, count)
			if okCols then
				for at, cols in pairs(got) do records[at].cols = cols end
				if body:byte(r.pos()) == 0xA5 then
					-- (a code from 2.23 on can carry block settings after the colours)
					local okSets, sets = pcall(FIX.decodeSettings, r, count)
					if okSets then
						for at, set in pairs(sets) do records[at].set = set end
					end
				end
				if body:byte(r.pos()) == 0xA7 then
					r.byte()
					full = r.byte() == 1 and r.varint() % 2 == 1 or nil
				end
				if not full then
					for _, rec in ipairs(records) do
						if rec.name == "Trail" and rec.set then FIX.setMendTrail(rec.set) end
					end
				end
				-- (and from 4.0 on the shape it has when it is spawned: kept as it is until a picture needs it, see FIX.poseRead)
				if body:byte(r.pos()) == 0xA6 then pose = body:sub(r.pos()) end
			end
		end
		return {
			saved = true, name = name ~= "" and name or "Imported build", source = source, mode = mode, stamp = stamp,
			version = version, unknown = unknown, records = records, count = #records, id = FIX.hash(body:sub(geoStart, geoEnd - 1)), pose = pose, full = full,
		}
	end)
	if not ok then return nil, "That code could not be read: " .. tostring(snap) end
	return snap
end

-- Reads a live build (a Model) as it is right now. Returns a saved build, or nil and the reason.
function FIX.capture(src)
	if not (src and src.Parent) then return nil, "That build is not in the game any more." end
	local theirs = FIX.isPlotBuild(src) and findZone(src.Name)
	local from, mode
	if theirs then
		from, mode = theirs.CFrame, 0
	else
		local seat = src:FindFirstChild(GAME.SEAT)
		if not seat then return nil, "That aircraft is off its plot and has no seat to measure from. Pick its owner's build on the plot." end
		from, mode = seat:GetPivot(), 1
	end
	local only = FIX.only -- (a test window is for building, never for saving)
	FIX.only = nil
	FIX.wantColors = true -- (a save also reads the colour of every part)
	local own = FIX.isMine(src)
	FIX.wantSets, FIX.wantLook = own or nil, mode == 0 and not own or nil -- (and of your own plot every setting, of another one those that show)
	local ok, items, unknown = pcall(mapBuild, src, from)
	local full = FIX.wantSets == true or nil
	FIX.wantColors, FIX.wantSets, FIX.wantLook = nil, nil, nil
	FIX.only = only
	if not ok then return nil, tostring(items) end
	if #items == 0 then return nil, "No block in that build could be identified." end
	local records = {}
	for _, it in ipairs(items) do
		local snapped, score = nearestCardinal(rotOf(it.rel))
		local p = it.rel.Position
		records[#records + 1] = {
			name = it.name, rel = CFrame.new(p) * snapped, loose = score < 2.99 or nil, painted = it.painted or nil,
			guess = it.others ~= nil or nil, cols = it.cols, set = it.set, look = not own and it.set and FIX.setCopy(it.set) or nil,
			k1 = math.floor(p.Y * 100 + 0.5), k2 = math.floor(p.X * 100 + 0.5), k3 = math.floor(p.Z * 100 + 0.5),
		}
	end
	table.sort(records, function(a, b) -- the same build always comes out in the same order, so it gets the same id
		if a.k1 ~= b.k1 then return a.k1 < b.k1 end
		if a.k2 ~= b.k2 then return a.k2 < b.k2 end
		if a.k3 ~= b.k3 then return a.k3 < b.k3 end
		return a.name < b.name
	end)
	local source = src.Name:gsub(" Aircraft$", "")
	return {
		saved = true, name = own and ("My plot, " .. os.date("%b %d %I:%M %p")) or (source .. "'s build"), source = source,
		mode = mode, stamp = os.time(), version = game.PlaceVersion,
		unknown = #unknown, records = records, count = #records, full = full,
	}
end

-- What anchors() does for a saved build: its positions are measured from the source plot (or seat), and that frame is the
-- identity here, so `from` is the identity and `to` is the matching frame on your plot.
function FIX.savedAnchors(snap, mine, ours)
	local b = mine and mine:FindFirstChild(GAME.SEAT)
	if snap.mode == 0 then
		if not ours then return nil, "You have no building plot yet. Claim one, then try again." end
		local anchor = { from = CFrame.new(), to = ours.CFrame * CFrame.new(FIX.only and FIX.only.shift or Vector3.zero), zone = ours }
		local a
		for _, r in ipairs(snap.records) do
			if r.name == GAME.SEAT then a = r.rel break end
		end
		if a and b and not FIX.only and not snap.made then -- (one of FIX.make belongs where it is)
			local lb = ours.CFrame:ToObjectSpace(b:GetPivot())
			local move = lb * a:Inverse() -- the saved plot space to your plot space
			local _, score = nearestCardinal(rotOf(move))
			local function onGrid(v, step)
				local r = math.abs(v) % step
				return math.min(r, step - r) < 0.25
			end
			local p = move.Position
			if move.UpVector.Y > 0.99 and score >= 2.99
				and onGrid(p.X, CFG.GRID) and onGrid(p.Z, CFG.GRID) and onGrid(p.Y, CFG.HALF_STEP) then
				anchor.alt = { from = a, to = b:GetPivot(), zone = ours, bySeat = true, shift = p }
			end
		end
		return anchor
	end
	if b then return { from = CFrame.new(), to = b:GetPivot(), zone = ours } end
	if not ours then return nil, "You have no building plot yet. Claim one (or place your PilotSeat), then try again." end
	return { from = CFrame.new(), zone = ours }
end

-- What mapBuild() does for a saved build. Sizes come from the block templates the game has loaded.
function FIX.restore(snap, from)
	local items, unknown = {}, {}
	local byName = FIX.blockTypes()
	local inv, only = from:Inverse(), FIX.only
	-- (codes made before 4.3 can have a cylinder down as its lookalike: where it sits says which one it is)
	local okMiddle, middle = pcall(function() return snap.mode == 0 and FIX.cellMiddle(findZone(lp.Name)) or snap.mode == 1 and FIX.seatMiddle() or nil end)
	for _, rec in ipairs(snap.records) do
		local inside = true
		if only then
			local p = rec.rel.Position
			inside = p.X >= only.min.X and p.X <= only.max.X and p.Y >= only.min.Y and p.Y <= only.max.Y
				and p.Z >= only.min.Z and p.Z <= only.max.Z and not (only.skip and only.skip[rec.name])
		end
		if inside then
			if not byName[rec.name] then
				unknown[#unknown + 1] = rec.name
			else
				local twin = okMiddle and middle and not rec.loose and FIX.twinFor(rec.name, rec.rel, middle)
				local name = twin or rec.name
				local c = FIX.boxOf(name)
				items[#items + 1] = {
					name = name, others = rec.guess and not twin and "?" or nil, size = c.size, tries = 0, off = c.off, dims = c.dims,
					anyRot = c.anyRot, rel = inv * rec.rel, painted = rec.painted, looseHint = rec.loose, cols = rec.cols, set = rec.set, full = snap.full, stage = rec.stage,
				}
			end
		end
	end
	return items, unknown
end

function FIX.alive(x) return x ~= nil and (type(x) == "table" or x.Parent ~= nil) end

function FIX.ago(t)
	local s = os.time() - (t or 0)
	if s < 60 then return "just now" end
	if s < 3600 then return ("%d min ago"):format(math.floor(s / 60)) end
	if s < 86400 then return ("%d h ago"):format(math.floor(s / 3600)) end
	return ("%d d ago"):format(math.floor(s / 86400))
end

---- files
function FIX.canSave()
	return type(writefile) == "function" and type(readfile) == "function" and type(isfile) == "function"
		and type(isfolder) == "function" and type(makefolder) == "function" and type(listfiles) == "function"
end

function FIX.ensureFolders()
	if not isfolder(FIX.ROOT) then makefolder(FIX.ROOT) end
	if not isfolder(FIX.ROOT .. "/library") then makefolder(FIX.ROOT .. "/library") end
end

-- Writes a saved build to its file (`code`: when it was worked out already). Returns true, or false and why it could not: then it is only kept
-- until you leave.
FIX.libOnlyHere = {} -- [id] = true: those
function FIX.libWrite(id, code)
	code = code or FIX.encode(FIX.lib[id])
	FIX.libCode[id] = code
	if not FIX.canSave() then return false, "this executor cannot write files" end
	local ok, err = pcall(function()
		FIX.ensureFolders()
		writefile(FIX.ROOT .. "/library/" .. id .. ".pcb", code)
	end)
	FIX.libOnlyHere[id] = not ok or nil
	return ok, not ok and tostring(err) or nil
end

-- Puts a saved build in the library (memory and file). Returns the library's entry for it (an older one when the same
-- blocks were saved before), whether it is new, and an error text when the file could not be written.
function FIX.libSave(snap)
	pcall(FIX.bookApply, snap, nil, true) -- (settings read off the owner's plane go with it, and the types it shows)
	pcall(FIX.poseApply, snap) -- (and the shape it had when it was spawned)
	local code, id = FIX.encode(snap)
	pcall(FIX.libFresh, id) -- (another account on this computer may have changed the file since)
	local have = FIX.lib[id]
	if have then
		-- The same blocks were saved before. Colours that this copy has and that one has not, or that were painted over since, are taken over (its
		-- name and date stay). A fourth value says that this happened. Settings this one has and that copy lacks are added the same way (a fifth
		-- value says so), and the spawned shape when that copy has none.
		local cols = #have.records == #snap.records and FIX.colorCount(snap) > 0 and not FIX.colorSame(have, snap)
		-- (your own plot over an older save of it: what was set back to the standard since is standard again)
		-- (the same for a build changed on the website: the code that comes in last says how all of it is set)
		local again = (snap.full or snap.source == FIX.EDITED) and have.source == snap.source
		local sets = false
		if #have.records == #snap.records then
			for i, r in ipairs(snap.records) do
				if (r.set or again) and not FIX.setSame(r.set, have.records[i].set) then sets = true end
			end
		end
		local pose = snap.pose ~= nil and have.pose == nil
		local full = again and not have.full
		if cols or sets or pose or full then
			for i, r in ipairs(snap.records) do
				if cols then have.records[i].cols = r.cols end
				if sets and again then
					have.records[i].set = r.set
				elseif sets and r.set then
					local all = FIX.setCopy(have.records[i].set) -- (what only an earlier flight showed stays)
					for k, v in pairs(r.set) do all[k] = v end
					have.records[i].set = all
				end
			end
			if full then have.full = true end
			if pose then have.pose = snap.pose end
			local _, err = FIX.libWrite(id)
			return have, false, err, cols, sets
		end
		return have, false
	end
	snap.id = id
	FIX.lib[id] = snap
	local _, err = FIX.libWrite(id, code)
	return snap, true, err
end

-- Reads every file of the library again. Returns how many files could not be read.
function FIX.libLoad()
	FIX.lib, FIX.libCode = {}, {}
	if not FIX.canSave() then return 0 end
	pcall(FIX.ensureFolders)
	local bad = 0
	local okList, files = pcall(listfiles, FIX.ROOT .. "/library")
	for _, path in ipairs(okList and files or {}) do
		if tostring(path):lower():match("%.pcb$") then
			local okRead, text = pcall(readfile, path)
			local snap = okRead and FIX.decode(text)
			if snap then
				FIX.lib[snap.id], FIX.libCode[snap.id] = snap, text
			else
				bad = bad + 1
			end
		end
	end
	return bad
end

function FIX.libList() -- newest first
	local list = {}
	for _, s in pairs(FIX.lib) do list[#list + 1] = s end
	table.sort(list, function(a, b)
		if a.stamp ~= b.stamp then return a.stamp > b.stamp end
		return a.id < b.id
	end)
	return list
end

-- Gives a saved build another name. The blocks decide its id, so everything else stays as it is. True when it changed.
function FIX.libRename(id, name)
	local snap = FIX.lib[id]
	name = tostring(name or ""):gsub("%c", " "):gsub("^%s+", ""):sub(1, 80):gsub("%s+$", "")
	if not snap or name == "" or name == snap.name then return false end
	pcall(FIX.libFresh, id)
	snap.name = name
	pcall(FIX.webRename, id, name)
	FIX.libWrite(id)
	return true
end

function FIX.libRemove(id)
	FIX.lib[id], FIX.libCode[id], FIX.libOnlyHere[id] = nil, nil, nil
	pcall(FIX.webDrop, id)
	if FIX.canSave() and type(delfile) == "function" then pcall(delfile, FIX.ROOT .. "/library/" .. id .. ".pcb") end
end

---- the unfinished-build note: which saved build is being built and how far it got. One file for each account (two accounts on one computer
---- share the folder); the job.json of older versions is still read as long as an account has no note of its own.
function FIX.jobFile() return ("%s/job_%s.json"):format(FIX.ROOT, tostring(lp.Name)) end
function FIX.jobRead()
	if not FIX.canSave() then return nil end
	for _, path in ipairs({ FIX.jobFile(), FIX.ROOT .. "/job.json" }) do
		local okFile, there = pcall(isfile, path)
		if okFile and there then
			local okRead, text = pcall(readfile, path)
			if not okRead then return nil end
			local okJson, data = pcall(function() return game:GetService("HttpService"):JSONDecode(text) end)
			return okJson and type(data) == "table" and type(data.id) == "string" and data or nil
		end
	end
	return nil
end

function FIX.jobWrite(data)
	if not FIX.canSave() then return end
	pcall(function()
		FIX.ensureFolders()
		writefile(FIX.jobFile(), game:GetService("HttpService"):JSONEncode(data))
	end)
end

---- settings (settings.json): only the finish-sound switch for now
FIX.settings = { sound = true, speed = "auto" }
function FIX.settingsLoad()
	if not FIX.canSave() then return end
	local path = FIX.ROOT .. "/settings.json"
	local okFile, there = pcall(isfile, path)
	if not (okFile and there) then return end
	local okRead, text = pcall(readfile, path)
	if not okRead then return end
	local okJson, data = pcall(function() return game:GetService("HttpService"):JSONDecode(text) end)
	if okJson and type(data) == "table" and type(data.sound) == "boolean" then FIX.settings.sound = data.sound end
	local savedSpeed = (okJson and type(data) == "table") and FIX.speedMode(data.speed) or nil
	if savedSpeed ~= nil then
		FIX.settings.speed = savedSpeed
		FIX.speed.mode = savedSpeed
	end
	if okJson and type(data) == "table" and type(data.heightLimit) == "number" then FIX.settings.heightLimit = data.heightLimit end
	if okJson and type(data) == "table" and type(data.tidy) == "boolean" then FIX.settings.tidy = data.tidy end
	if okJson and type(data) == "table" and type(data.see) == "boolean" then FIX.settings.see = data.see end
	if okJson and type(data) == "table" and type(data.autoSets) == "boolean" then FIX.settings.autoSets = data.autoSets end
	if okJson and type(data) == "table" and type(data.intro) == "boolean" then FIX.settings.intro = data.intro end
	if okJson and type(data) == "table" and type(data.webSave) == "boolean" then FIX.settings.webSave = data.webSave end
	if okJson and type(data) == "table" and type(data.starts) == "number" then FIX.settings.starts = math.max(0, math.floor(data.starts)) end
	if okJson and type(data) == "table" and type(data.scale) == "number" then FIX.settings.scale = math.clamp(data.scale, 0.6, 1.5) end
	if okJson and type(data) == "table" and type(data.letters) == "table" then FIX.settings.letters = data.letters end -- (looked through by FIX.letters.options)
end
function FIX.settingsSave()
	if not FIX.canSave() then return end
	pcall(function()
		FIX.ensureFolders()
		writefile(FIX.ROOT .. "/settings.json", game:GetService("HttpService"):JSONEncode(FIX.settings))
	end)
end

---------------------------------------------------------------- build height limit
-- A block may only go so high over your plot (a gamepass adds a little to that). A block above the limit can never be
-- placed, so at the start it is marked "high" and never tried, instead of failing again and again before every floor.
-- Where the number comes from: FIX.settings.heightLimit (studs over the plot, set with api.heightLimit) when there is
-- one, otherwise what the game says (FIX.gameHeight, which returns studs over the plot and a short text, or nil).
function FIX.heightCap(zone)
	if not zone then return nil end
	local over, why = FIX.settings.heightLimit, "your setting"
	if over == nil and FIX.gameHeight then
		local c = FIX.heightSeen -- the game is asked at most once every few seconds (the answer can take a moment)
		if not (c and c.fn == FIX.gameHeight and os.clock() - c.at < 5) then
			local ok, a, b = pcall(FIX.gameHeight)
			c = { fn = FIX.gameHeight, at = os.clock(), over = ok and type(a) == "number" and a or nil, why = ok and b or nil }
			FIX.heightSeen = c
		end
		if c.over then over, why = c.over, c.why or "the game" end
	end
	if type(over) ~= "number" then return nil end
	return { y = zone.Position.Y + zone.Size.Y / 2 + over, over = over, why = why }
end

-- A block is above the limit when its top is higher than the limit. The game's own volume is 0.06 stud lower than a whole
-- number of blocks (44 rows of 2.5 studs make 110.0 from 54.84, but the plot top is at 54.90), so a little slack is allowed.
FIX.HEIGHT_SLACK = 0.1
function FIX.isHigh(it, cap)
	return it.center.Y + it.half.Y > cap.y + FIX.HEIGHT_SLACK
end

-- What the game itself allows. Every plot has an invisible build volume (zone.BlackListPart.BlackListPart); its top is the
-- highest a block may go. It is 110 studs tall (44 blocks) normally and 160 for owners of the "Extra build height" pass
-- (game pass 851584819), so reading it includes the pass. Returns studs over the plot top and a short text, or nil.
function FIX.gameHeight()
	local zone = zoneOf(lp.Name)
	if not zone then return nil end
	local holder = zone:FindFirstChild("BlackListPart")
	local vol = holder and (holder:FindFirstChild("BlackListPart") or holder:FindFirstChildWhichIsA("BasePart", true))
	if not (vol and vol:IsA("BasePart")) then return nil end
	local cf, size = vol.CFrame, vol.Size
	local half = (math.abs(cf.RightVector.Y) * size.X + math.abs(cf.UpVector.Y) * size.Y + math.abs(cf.LookVector.Y) * size.Z) / 2
	local over = cf.Position.Y + half - plotTop(zone)
	if over < 10 or over > 1000 then return nil end -- not a believable limit: ignore it
	return over, ("the game's build volume over your plot, about %d blocks high"):format(math.floor(over / 2.5 + 0.5))
end

-- Marks the blocks above the limit (the ones not built yet) so nothing tries them. Returns how many, and the limit.
function FIX.markHigh(items, zone)
	local cap = FIX.heightCap(zone)
	if not cap then return 0, nil end
	local n = 0
	for _, it in ipairs(items) do
		if not it.state and FIX.isHigh(it, cap) then
			it.state = "high"
			n = n + 1
		end
	end
	return n, cap
end

-- A sound and a Roblox notification when a build ends, so it can run in the background. The sounds ship with Roblox, nothing
-- is downloaded. Returns the sound (nil when it is switched off) and whether the notification was accepted.
-- `volume` and `seconds` are only for tests.
function FIX.alert(title, body, good, volume, seconds)
	local sound
	if FIX.settings.sound then
		pcall(function()
			sound = Instance.new("Sound")
			sound.Name = "PC_AutoCloner_Alert"
			sound.SoundId = good and "rbxasset://sounds/victory.wav" or "rbxasset://sounds/electronicpingshort.wav"
			sound.Volume = volume or 0.7
			sound.Parent = game:GetService("SoundService")
			sound:Play()
			local made = sound
			task.delay(6, function() made:Destroy() end)
		end)
	end
	local okNote = pcall(function()
		game:GetService("StarterGui"):SetCore("SendNotification", {
			Title = tostring(title):sub(1, 60), Text = tostring(body):sub(1, 180), Duration = seconds or 10,
		})
	end)
	return sound, okNote
end

-- Something other than the build is standing on your plot: the new blocks would fight with it, so the first press of Build
-- only warns and a second press within 15 seconds goes ahead. Returns the warning (nil: go ahead) and how many extra blocks.
-- `premarked` is false when the "already there" pass was cut short, since the count would be too high then.
function FIX.plotWarning(key, items, premarked)
	if FIX.only or not premarked then return nil, 0 end
	local there = 0
	for _, it in ipairs(items) do
		if it.state == "there" then there = there + 1 end
	end
	local extra = FIX.countMine(true) - there
	if extra <= math.max(30, #items * 0.15) then
		FIX.confirm = nil
		return nil, extra
	end
	local ask = FIX.confirm
	if ask and ask.key == key and os.clock() - ask.at < 15 then
		FIX.confirm = nil
		return nil, extra
	end
	FIX.confirm = { key = key, at = os.clock() }
	return ("Your plot already holds %d blocks that are not part of this build, and building on top of them makes many blocks miss. Clear the plot first, or press Build again within 15 seconds to build anyway."):format(extra), extra
end

-- How many blocks of a saved build are standing on your plot right now (nil when that cannot be told yet).
function FIX.onPlot(snap)
	if not zoneOf(lp.Name) then return nil end
	local mine = myBuild()
	local anchor, items = prepare(snap, mine)
	if not anchor then return nil end
	local shot, have, high = snapshot(mine, true), 0, 0
	local cap = FIX.heightCap(anchor.zone)
	for _, it in ipairs(items) do
		if exists(shot, it) then
			have = have + 1
		elseif cap and FIX.isHigh(it, cap) then
			high = high + 1
		end
	end
	return have, #items - high, high, cap
end

---------------------------------------------------------------- marker
-- A see-through box in the world. It has CanQuery off so the raycasts ignore it.
local function mark(cf, size)
	if marker then marker:Destroy() marker = nil end
	if not cf then return end
	marker = Instance.new("Part")
	marker.Anchored, marker.CanCollide, marker.CanQuery, marker.CanTouch = true, false, false, false
	marker.Material, marker.Color, marker.Transparency = Enum.Material.Neon, Color3.fromRGB(60, 220, 120), 0.5
	marker.CFrame, marker.Size = cf, size
	marker.Parent = workspace.CurrentCamera
end

---------------------------------------------------------------- input (simulated inside Roblox)
-- MEASURED (PlaceVersion 7626): the game brings its preview up to date at most some 40 times a second. A pointer move, a turn key or a click that
-- comes within 0.025 s of the last one does count, but the preview shows it only once the pointer moves again. FIX.unshown is true when the last
-- thing sent may not show for that reason, and FIX.shownAt is when the last one was sent that does: FIX.WATCH.SHOWN after that the pointer is nudged
-- (see FIX.settle and FIX.turnKeys).
-- `act`: a key or a click. Pointer moves in one frame are as good as one (the last of them shows); one in the same frame as a key or a click is not.
FIX.sentAt, FIX.shownAt, FIX.unshown, FIX.sentAct = -1, -1, false, false
function FIX.sent(act)
	local now = os.clock()
	if act or FIX.sentAct or now - FIX.sentAt > 0.002 then
		FIX.unshown = now - FIX.shownAt < FIX.WATCH.SHOWN
		if not FIX.unshown then FIX.shownAt = now end
	end
	FIX.sentAt, FIX.sentAct = now, act == true
end

local function move(x, y)
	keepIdentity()
	FIX.sent()
	if FIX.typed then
		local p = UIS:GetMouseLocation()
		if math.abs(p.X - x) + math.abs(p.Y - y) > 0.5 then FIX.typed = false end -- (see FIX.keysFree)
	end
	VIM:SendMouseMoveEvent(x, y, game)
end

-- The pointer goes a hair to the side and back: the game then shows the preview as it really is.
function FIX.nudge()
	local p = UIS:GetMouseLocation()
	move(p.X + 2, p.Y + 2)
	move(p.X, p.Y)
end

-- Before a key is pressed: no text box may have the keyboard. MEASURED on 7632: a text box of the game that was typed in and let go again still takes
-- the next key, and all that come after it, until the pointer has moved. (The key back to the build tool went into the Hex box after painting.)
-- FIX.typed is true from the moment this script lets go of a box until the pointer moves.
function FIX.keysFree()
	local box = UIS:GetFocusedTextBox()
	if box and not (gui and box:IsDescendantOf(gui)) then
		pcall(function() box:ReleaseFocus() end)
		FIX.typed = true
	end
	if FIX.typed then
		FIX.nudge()
		FIX.typed = false
		task.wait(0.05)
	end
end

-- No click of this script may ever cost you Robux. Two things can come up in the middle of the screen, right where most clicks go: Roblox's buy
-- window (MEASURED: a Subspace Mine opens it just by being picked when you own none), and offers of the game that have a Buy button. While the buy
-- window is open nothing is clicked at all, and closing it is up to you. The offers are closed during a run the way their own No button does it.
-- The windows in BuildGui come up after a flight with a weapon ("Weapons only work in PVP servers", MEASURED on 7632) or a fuel tank, and stay over the
-- middle of the screen until somebody presses "Stay in server" or "Ok", which only hides them.
FIX.OFFERS = {
	BuildGUI2 = { "FailurePopup", "WarningPopup", "DeleteFasterWarning", "RunFasterWarning", "BuyMoreWarning", "FreecamWarning", "Popup" },
	BuildGui = { "PVPWarning", "InfFuelWarning", "FuelWarning" },
}
FIX.SHOP = "a buy window was open, so nothing was clicked"
FIX.OVERLAID = "a button of the game lies over that spot"
FIX.shopFor = {} -- tile ID -> 2 or more when it was that tile that opened the buy window (it then counts as locked for the rest of the run)

function FIX.shopOpen()
	local ok, open = pcall(function()
		local app = game:GetService("CoreGui"):FindFirstChild("PurchasePromptApp")
		local box = app and app:FindFirstChild("Children")
		for _, f in ipairs(box and box:GetChildren() or {}) do
			if f:IsA("GuiObject") and #f:GetDescendants() > 1 then return true end -- (closed, there is one empty frame in it)
		end
		return false
	end)
	return ok and open
end

-- Closes the game's offers and notices while a build, a colour run or a settings run is going (out of a run they are left alone). True when it closed one.
function FIX.upsellShut()
	if not running then return false end
	local ok, shut = pcall(function()
		local any = false
		for where, names in pairs(FIX.OFFERS) do
			local screen = lp.PlayerGui:FindFirstChild(where)
			for _, name in ipairs(names) do
				local frame = screen and screen:FindFirstChild(name)
				if frame and frame.Visible then
					frame.Visible = false
					any = true
					FIX.trace("  closed the game's window " .. name)
					-- (these two say something you should know: the report has it)
					if name == "FailurePopup" then FIX.saveSpace = "full" elseif name == "WarningPopup" then FIX.saveSpace = FIX.saveSpace or "low" end
				end
			end
		end
		return any
	end)
	return ok and shut or false
end

-- The button of the game that lies over the spot x, y of the screen, or nil. A click there would go to it and never reach your plot.
function FIX.buttonAt(x, y)
	local ok, found = pcall(function()
		local inset = GuiService:GetGuiInset()
		for _, o in ipairs(lp.PlayerGui:GetGuiObjectsAtPosition(x - inset.X, y - inset.Y)) do -- (only what shows is in that list)
			if o:IsA("GuiButton") then return o end
		end
	end)
	return ok and found or nil
end

-- May a click go out at x, y? It waits while the Esc menu or a buy window is open. `world`: the click is meant for your plot, so nothing of the
-- game's own screen may lie over that spot; after a few such spots in a row it waits until they are free again.
-- Returns true, or false and the reason (no reason: stopped, paused or in the top bar).
function FIX.mayClick(x, y, world)
	local shopAt = nil
	while not cancel and not paused do
		local menu = GuiService.MenuIsOpen
		if not menu and not FIX.shopOpen() then break end
		if not menu and not shopAt then
			shopAt = os.clock()
			keepIdentity(); hud.Text = "A buy window is open. Close it with its X: nothing is clicked while it is there"
			FIX.trace("  a buy window is open: no clicks until it is closed")
			-- (right after a tile was clicked it was that tile; at another time you may have opened it yourself, so that takes a second time)
			local id = FIX.tileId
			if id then FIX.shopFor[id] = (FIX.shopFor[id] or 0) + (shopAt - FIX.tileAt < 4 and 2 or 1) end
		end
		task.wait(0.3)
	end
	if cancel or paused or y < GuiService:GetGuiInset().Y then return false end
	if shopAt then return false, FIX.SHOP end
	if not world then return true end
	if FIX.upsellShut() then task.wait() end
	local over = FIX.buttonAt(x, y)
	if not over then
		FIX.covered = 0
		return true
	end
	FIX.covered = (FIX.covered or 0) + 1
	if FIX.covered > 3 then
		keepIdentity(); hud.Text = ("Something of the game (%s) covers your plot. Close it and it goes on"):format(over.Name)
		local stop = os.clock() + 20
		while FIX.buttonAt(x, y) and os.clock() < stop and not cancel and not paused do task.wait(0.3) end
	end
	return false, FIX.OVERLAID .. " (" .. over.Name .. ")"
end

-- The start of a build, a colour run or a settings run: nothing is remembered of the run before, and an offer that is showing goes.
function FIX.guardStart()
	FIX.shopFor, FIX.tileId, FIX.covered, FIX.saveSpace = {}, nil, 0, nil
	return FIX.upsellShut()
end

-- The mouse rests on the target before the press: simulated clicks only worked after a hover. (A pointer that is there already is left alone.)
-- It never clicks into the Roblox menu, the top bar, or this script's own Stop / Skip / Pause buttons. Returns what FIX.mayClick says.
local function click(x, y, pace, world)
	local may, why = FIX.mayClick(x, y, world)
	if not may then return false, why end
	keepIdentity()
	local over = FIX.overRunCard(x, y) -- the card's buttons are only hidden when the click would land on them
	local skipShown, stopShown, pauseShown = skipB.Visible, stopB.Visible, pauseB.Visible
	if over then skipB.Visible, stopB.Visible, pauseB.Visible = false, false, false end
	local at = pace and UIS:GetMouseLocation()
	local there = at ~= nil and math.abs(at.X - x) < 0.6 and math.abs(at.Y - y) < 0.6
	local instant = there and pace.instant -- (see FIX.PLACE_PACE)
	if not there then move(x, y) end
	if not instant then task.wait(pace and pace.hover or CFG.HOVER_WAIT) end
	local shop = not instant and FIX.shopOpen() -- (it can come up while the mouse rests)
	if not shop then
		FIX.sent(true)
		VIM:SendMouseButtonEvent(x, y, 0, true, game, 1)
		if not instant then task.wait(pace and pace.press or 0.08) end
		VIM:SendMouseButtonEvent(x, y, 0, false, game, 1)
		if not instant then task.wait(pace and pace.after or 0.05) end
	end
	keepIdentity()
	if over then skipB.Visible, stopB.Visible, pauseB.Visible = skipShown and not paused, stopShown, pauseShown end
	if shop then return click(x, y, pace, world) end
	return true
end

local function tap(code, wait)
	keepIdentity()
	FIX.keysFree()
	FIX.sent(true)
	VIM:SendKeyEvent(true, code, false, game)
	task.wait(0.05)
	VIM:SendKeyEvent(false, code, false, game)
	task.wait(wait or 0.35)
end

---------------------------------------------------------------- rotation
-- MEASURED (PlaceVersion 7626, nine camera directions): each key is a turn of 90 degrees about an axis of the world. R is always the upright one.
-- T is the one that points to the right of the camera and Y the one that points back at it, each the nearest to where the camera really points,
-- however steeply it looks down or up. So the presses are worked out for the camera that is aiming already, then pressed once.
-- Returns the keys with their turns for a camera; `sure` is false when it looks about halfway between two axes.
function FIX.turnsFor(cf)
	local r = cf.RightVector
	local alongX = math.abs(r.X) >= math.abs(r.Z)
	local s = (alongX and r.X or r.Z) >= 0 and 1 or -1
	local q = math.pi / 2 * s
	return {
		{ key = Enum.KeyCode.R, turn = CFrame.Angles(0, math.pi / 2, 0) },
		{ key = Enum.KeyCode.T, turn = alongX and CFrame.Angles(q, 0, 0) or CFrame.Angles(0, 0, q) },
		{ key = Enum.KeyCode.Y, turn = alongX and CFrame.Angles(0, 0, q) or CFrame.Angles(-q, 0, 0) },
		sure = math.abs(math.abs(r.X) - math.abs(r.Z)) > 0.1,
	}
end

-- The preview's orientation once it stops changing (a turn may be animated).
local function settledRot(name)
	local last
	local pause = FIX.watching() and 0 or 0.08
	for _ = 1, 10 do
		local g = ghost(name)
		if not g then return nil end
		local rot = rotOf(g:GetPivot())
		if last and last.RightVector:Dot(rot.RightVector) > 0.9999 and last.UpVector:Dot(rot.UpVector) > 0.9999 then
			return rot
		end
		last = rot
		task.wait(pause)
	end
	return last
end

-- Presses all turn keys of a list in consecutive frames and waits until the preview is turned the way they add up to. True when it is.
-- Every key counts, but the preview hangs in the turn before the last one until the pointer moves again (see FIX.sent), which looks like a turn
-- gone wrong. A nudge FIX.WATCH.NUDGE after the last key showed the right turn in 40 of 40 tries, 0.14 s after the first key.
function FIX.turnKeys(name, now, keys, turns)
	local want = now
	FIX.keysFree()
	FIX.handGap()
	for _, code in ipairs(keys) do
		for _, t in ipairs(turns) do
			if t.key == code then want = t.turn * want end
		end
		keepIdentity()
		FIX.sent(true)
		VIM:SendKeyEvent(true, code, false, game)
		task.wait()
		VIM:SendKeyEvent(false, code, false, game)
	end
	local still, moved, last, t0 = 0, false, now, os.clock()
	local restAt = t0
	local nudgeAt = FIX.unshown and math.max(t0 + FIX.WATCH.NUDGE, FIX.shownAt + FIX.WATCH.SHOWN) or t0 + FIX.WATCH.NUDGE_AGAIN
	local how = FIX.await(FIX.WATCH.TURN, function()
		if os.clock() >= nudgeAt then
			FIX.nudge()
			nudgeAt = os.clock() + FIX.WATCH.NUDGE_AGAIN
		end
		local g = ghost(name)
		local cf = g and g:GetPivot()
		if not cf then return nil end
		still = FIX.turnedTo(cf, want) and still + 1 or 0
		if not FIX.turnedTo(cf, last) then moved, restAt = true, os.clock() end
		last = cf
		if still >= 1 then return "turned" end
		if not moved and os.clock() - t0 > FIX.WATCH.TURN_START then return "ignored" end
		if moved and os.clock() - restAt > FIX.WATCH.TURN_REST then return "turned another way" end
	end)
	if how ~= "turned" then
		FIX.trace(("  turn keys x%d: %s after %.2fs (%.2fs after the pick)"):format(#keys, how or "no answer", os.clock() - t0, t0 - (FIX.handAt or 0)))
	end
	return how == "turned"
end
function FIX.turnedTo(a, b) return a.RightVector:Dot(b.RightVector) > 0.9999 and a.UpVector:Dot(b.UpVector) > 0.9999 end

-- Shortest list of key presses from `start` to an accepted orientation, or nil if none gets there. `turns`: see FIX.turnsFor.
local function solve(start, accepted, turns)
	local queue, seen, i = { { rot = start, keys = {} } }, { start }, 1
	while queue[i] do
		local node = queue[i]
		i = i + 1
		if accepted(node.rot) then return node.keys end
		for _, t in ipairs(turns) do
			local rot, new = t.turn * node.rot, true
			for _, s in ipairs(seen) do
				if sameRot(s, rot) then new = false break end
			end
			if new then
				seen[#seen + 1] = rot
				local keys = { table.unpack(node.keys) }
				keys[#keys + 1] = t.key
				queue[#queue + 1] = { rot = rot, keys = keys }
			end
		end
	end
end

-- `extraOk(rot)` (optional) narrows what counts as accepted, used to reach a different-but-equivalent turn.
local function rotateTo(it, extraOk)
	local function accepted(rot) return rotOk(it, rot) and (not extraOk or extraOk(rot)) end
	local turns = FIX.turnsFor(view or workspace.CurrentCamera.CFrame)
	for _ = 1, 3 do -- later rounds only matter if a key press got lost
		local now = settledRot(it.name)
		if not now or cancel or skip or paused then return false end
		local keys = solve(now, accepted, turns)
		if not keys then return false end
		if #keys == 0 then return true end
		FIX.over = nil -- (a block that is turned is not kept over any more, see placeExact)
		local watched = FIX.watching()
		if watched and FIX.turnKeys(it.name, now, keys, turns) then return true end -- (if not, it is read again at the top of the next round)
		for _, code in ipairs(watched and {} or keys) do
			if cancel or skip or paused then return false end
			tap(code, FIX.pace.tap)
		end
	end
	local last = settledRot(it.name)
	return last ~= nil and accepted(last)
end

---------------------------------------------------------------- picking the block
-- The game's own block table says where every block is, so nothing is searched for by trial and error.
-- BlockDef is indexed by block ID: FixedName, Model (a template), ModelSizes (the Z / C list) and SkipThis
-- (no tile of its own). A menu tile is named after the ID, and so is the IntValue "ID" in the preview.
-- The only things ever clicked are tiles inside the build menu.
local function note(text)
	pickLog[#pickLog + 1] = text
	if #pickLog > 40 then table.remove(pickLog, 1) end
end

local blockDefs, routes -- routes[template name] = { id = block ID, tile = ID of the tile that leads to it }

local function loadDefs()
	if routes then return end
	local modules = ReplicatedStorage:FindFirstChild(GAME.MODULES)
	local module = modules and modules:FindFirstChild(GAME.BLOCK_DEF)
	if not module then error("ReplicatedStorage." .. GAME.MODULES .. "." .. GAME.BLOCK_DEF .. " is missing (was the game updated?)") end
	local defs = require(module)
	keepIdentity()
	local tileOf = {}
	for id, d in pairs(defs) do
		if not d.SkipThis then tileOf[id] = id end
	end
	-- A Z / C list entry without an ID of its own stands for the block that has the entry's name. (For example the
	-- first size of "Half Wedge Down" is block 46, but the tile it sits on is named after its second size, 86.)
	local nameId = {}
	for id, d in pairs(defs) do
		if d.Name and (not nameId[d.Name] or id < nameId[d.Name]) then nameId[d.Name] = id end
	end
	FIX.nameIds = nameId
	for id, d in pairs(defs) do
		if not d.SkipThis and d.ModelSizes then
			for _, e in ipairs(d.ModelSizes) do
				local target = e.ID or (e.Name and nameId[e.Name])
				if target and not tileOf[target] then tileOf[target] = id end
			end
		end
	end
	local found = {}
	for id, d in pairs(defs) do
		local name = d.Model and d.Model.Name
		if name and tileOf[id] and (not found[name] or id < found[name].id) then
			found[name] = { id = id, tile = tileOf[id] }
		end
	end
	blockDefs, routes = defs, found
end

-- The game's placement rule for one block type, from its block table:
--   offset  where the block's pivot sits relative to the anchor cell (in the block's own axes),
--   voxels  the cells it fills, as whole-cell offsets from the anchor cell (own axes),
--   sides   the sides of the block that attach it to a neighbour (own axes),
--   plain   a one-cell block whose pivot is the cell centre and that attaches on all six sides.
-- nil when the table has nothing usable for this block.
function FIX.def(name)
	local cached = FIX.defs[name]
	if cached ~= nil then return cached or nil end
	local found = false
	pcall(function()
		loadDefs()
		local r = routes[name]
		local d = r and blockDefs[r.id]
		if d and typeof(d.Offset) == "Vector3" then
			local voxels, sides = {}, {}
			if type(d.VoxelsUsed) == "table" then
				for _, v in ipairs(d.VoxelsUsed) do
					if typeof(v) == "Vector3" then voxels[#voxels + 1] = v end
				end
			end
			if #voxels == 0 then voxels[1] = Vector3.zero end
			if type(d.AttachableSides) == "table" then
				for _, s in ipairs(d.AttachableSides) do
					if typeof(s) == "Vector3" then sides[#sides + 1] = s end
				end
			end
			found = { id = r.id, offset = d.Offset, voxels = voxels, sides = sides, title = type(d.Name) == "string" and d.Name or nil, category = type(d.Category) == "string" and d.Category or nil }
			found.plain = d.Offset.Magnitude < 0.05 and #voxels == 1 and voxels[1].Magnitude < 0.05 and #sides >= 6
		end
	end)
	FIX.defs[name] = found
	return found or nil
end

-- What the block table says about a block's settings: { Sliders, Toggles, Texts, Keybinds, ... }, each a list of { ID, Name, Value, Range }. nil when
-- it is not in there.
function FIX.configsOf(name)
	loadDefs()
	local r = routes[name]
	local d = r and blockDefs[r.id]
	return d and type(d.Configs) == "table" and d.Configs or nil
end

-- A cylinder block with its pivot off-centre along its axis (a plate sits at one end of its cell) is not the same
-- turned the other way round, unless that flip moves it a whole number of cells.
function FIX.axisSigned(name, axis)
	local d = FIX.def(name)
	if not d then return false end
	local shift = math.abs(2 * d.offset:Dot(axis)) % CFG.GRID
	return math.min(shift, CFG.GRID - shift) > 0.1
end

-- The ID of the block in your hand, or nil when no preview is showing.
local function previewId()
	local g = ghost()
	local value = g and g:FindFirstChild("ID")
	return value and value.Value
end

local function menuParts()
	local node = lp:FindFirstChildOfClass("PlayerGui")
	for _, name in ipairs(GAME.MENU) do
		node = node and node:FindFirstChild(name)
	end
	if not node then return end
	local inner = node:FindFirstChild("Container")
	local tiles = inner and inner:FindFirstChild("BlockMenu")
	local bar = inner and inner:FindFirstChild("SearchBar")
	return node, tiles, bar and bar:FindFirstChild("SearchBox")
end

-- With another tool selected the menu is moved off the left edge of the screen.
local function menuShown(container)
	local o = container
	while o and not o:IsA("ScreenGui") do
		if o:IsA("GuiObject") and not o.Visible then return false end
		o = o.Parent
	end
	return o ~= nil and o.Enabled and container.AbsolutePosition.X + container.AbsoluteSize.X > 0
end

-- Screen point of a menu object, or nil if it is hidden, scrolled out of view or off the screen. (`although`: an object that may be hidden.)
local function clickPoint(btn, although)
	if btn.AbsoluteSize.X < 4 or btn.AbsoluteSize.Y < 4 then return nil end
	local c = btn.AbsolutePosition + btn.AbsoluteSize / 2
	local o = btn
	while o and not o:IsA("ScreenGui") do
		if o:IsA("GuiObject") then
			if not o.Visible and o ~= although then return nil end
			if o ~= btn and o.ClipsDescendants then
				local p, s = o.AbsolutePosition, o.AbsoluteSize
				if c.X < p.X or c.Y < p.Y or c.X > p.X + s.X or c.Y > p.Y + s.Y then return nil end
			end
		end
		o = o.Parent
	end
	if not o or not o.Enabled then return nil end
	-- AbsolutePosition starts below the top bar even when the ScreenGui ignores the inset
	local at = c + GuiService:GetGuiInset()
	-- never click off the screen (that is how Roblox's own menu got hit)
	local vp = workspace.CurrentCamera.ViewportSize
	if at.X < 0 or at.Y < 0 or at.X > vp.X or at.Y > vp.Y then return nil end
	return at
end

-- Scrolls every scrolling list around `obj` so that it sits in the middle of the visible part.
local function reveal(obj)
	local o = obj.Parent
	while o and not o:IsA("ScreenGui") do
		if o:IsA("ScrollingFrame") then
			local inCanvas = obj.AbsolutePosition - o.AbsolutePosition + o.CanvasPosition
			local want = inCanvas + obj.AbsoluteSize / 2 - o.AbsoluteWindowSize / 2
			local limit = o.AbsoluteCanvasSize - o.AbsoluteWindowSize
			o.CanvasPosition = Vector2.new(
				math.clamp(want.X, 0, math.max(0, limit.X)), math.clamp(want.Y, 0, math.max(0, limit.Y)))
			task.wait()
		end
		o = o.Parent
	end
	task.wait(0.05)
end

-- A collapsed category clips its tiles: click its header to open it.
local function expandCategory(obj)
	local o = obj.Parent
	while o and not o:IsA("ScreenGui") do
		local header = o:FindFirstChild("Header")
		if header and header:IsA("GuiButton") and o:IsA("GuiObject") and o.ClipsDescendants
			and obj.AbsolutePosition.Y + obj.AbsoluteSize.Y / 2 > o.AbsolutePosition.Y + o.AbsoluteSize.Y then
			reveal(header)
			local p = clickPoint(header)
			if p then
				click(p.X, p.Y)
				task.wait(0.6)
			end
			return
		end
		o = o.Parent
	end
end

local function findTile(tiles, id)
	for _, d in ipairs(tiles:GetDescendants()) do
		if d:IsA("GuiButton") and d.Name == tostring(id) and d:FindFirstChildWhichIsA("ViewportFrame", true) then
			return d
		end
	end
end

-- True if the tile shows a lock or a purchase/event text. Every tile also holds hidden "Event" labels, so
-- anything inside an invisible frame is ignored. The number on a tile is how many of that block you may still place: with none left it counts as
-- locked too (a click on the tile of a block that is sold one by one then opens the buy window).
local function lockedTile(tile)
	local left = tile:FindFirstChild("BlockCount", true)
	left = left and tonumber(left.Text)
	if left and left <= 0 then return true end
	for _, d in ipairs(tile:GetDescendants()) do
		local shown, o = true, d
		while o and o ~= tile do
			if o:IsA("GuiObject") and not o.Visible then shown = false break end
			o = o.Parent
		end
		if shown then
			if d.Name:sub(1, 12) == "LockedWindow" then return true end
			if d:IsA("TextLabel") or d:IsA("TextButton") then
				local text = d.Text:lower()
				for _, word in ipairs(CFG.SKIP_TILE_WORDS) do
					if text:find(word, 1, true) then return true end
				end
			end
		end
	end
	return false
end

-- The tab of the build menu that lists block `id`: a button in BuildMenu.LeftNavigation that is named after the block's category.
function FIX.menuTab(id)
	local container = menuParts()
	local nav = container and container.Parent and container.Parent:FindFirstChild("LeftNavigation")
	local category = blockDefs[id] and blockDefs[id].Category
	if not (nav and type(category) == "string") then return nil end
	category = category:lower()
	-- MEASURED (7629): a click on the Gamepasses tab alone opens Roblox's buy window (for the Tips Jar, when you do not own it). So that tab is
	-- never clicked: its blocks are looked for with the search box, and a locked tile is never clicked either.
	if category == "gamepasses" then return nil end
	for _, b in ipairs(nav:GetDescendants()) do
		if b:IsA("GuiButton") and b.Name:lower() == category then return b end
	end
end

-- The quick way to a tile: through the menu's own tabs. (A search takes 0.2 to 0.4 s every time.) MEASURED: after a click on a tab the game fills
-- the list at once, but it hides it for 0.2 s and takes no click on it before it shows it again; then the list slides in for another 0.25 s. So
-- while it is hidden the pointer already goes to where the tile is going to be, and once it shows, it is held where it belongs instead of
-- waiting for the slide: 0.37 s from the click on the tab to the block in the hand. A block of the tab that is open takes 0.1 s.
-- Returns the tile's spot on the screen, false when it is locked, or nil when the tabs do not lead to it (the search box finds it then);
-- the second result is called after the click.
function FIX.tabTile(tiles, box, id)
	local rest, hold = UDim2.new(), nil
	local function done() if hold then hold:Disconnect() end end
	local function pin()
		tiles.Position = rest
		hold = hold or RunService.RenderStepped:Connect(function() tiles.Position = rest end)
	end
	if box.Text ~= "" then -- (a search is still in the list)
		box.Text = ""
		task.wait()
	end
	local tile = tiles.Visible and findTile(tiles, id)
	if not tile then
		local tab = FIX.menuTab(id)
		local at = tab and clickPoint(tab)
		if not at then return nil, done end
		local function there() return findTile(tiles, id) end
		click(at.X, at.Y, FIX.TAB_PACE)
		tile = FIX.await(FIX.WATCH.TAB, there)
		if not tile then -- (the click was not taken: again, slower)
			click(at.X, at.Y, FIX.TILE_PACE)
			tile = FIX.await(FIX.WATCH.NO_TILE, there)
		end
		if not tile then return nil, done end
		if lockedTile(tile) then return false, done end
		if not tiles.Visible then
			local early = clickPoint(tile, tiles)
			if not early then
				reveal(tile)
				early = clickPoint(tile, tiles)
			end
			if early then move(early.X, early.Y) end
			FIX.await(FIX.WATCH.NO_TILE, function() return tiles.Visible end)
			pin()
			task.wait()
			local p = tile.Parent and clickPoint(tile)
			if early and p and (p - early).Magnitude < 1 then return p, done end
		end
	end
	if lockedTile(tile) then return false, done end
	if tiles.Position ~= rest then
		pin()
		task.wait()
	end
	if hold or not clickPoint(tile) then
		if not clickPoint(tile) then reveal(tile) end
		tile = FIX.tileReady(tiles, id, false) or tile
	end
	local p = clickPoint(tile)
	if not p then -- (its group is folded up)
		expandCategory(tile)
		reveal(tile)
		tile = FIX.tileReady(tiles, id, false) or tile
		p = clickPoint(tile)
	end
	return p, done
end

-- How little it takes to go from one kind of block to another: 2 = a size of the same tile (no click at all), 1 = the same tab, 0 = another one.
function FIX.pickNear(from, to)
	local a, b = routes and routes[from], routes and routes[to]
	if not (a and b) then return 0 end
	if a.tile == b.tile then return 2 end
	local da, db = blockDefs[a.tile], blockDefs[b.tile]
	return da and db and da.Category ~= nil and da.Category == db.Category and 1 or 0
end

-- Brings up the build menu and clicks the tile of block `id`: through the tabs, or (when they do not lead to it, or on a careful second
-- try) by typing the block's name into the Search box, which lists the blocks of every tab. Returns true, or false and the reason.
local LOCKED = "its tile is locked, an event item, a purchase, or you have none of it left"
local function clickTile(id, careful)
	keepIdentity()
	FIX.tileId, FIX.tileAt = id, os.clock() -- (see FIX.mayClick)
	local watched = FIX.watching() and not careful
	local container, tiles, box = menuParts()
	if not (tiles and box) then return false, "the build menu was not found in your PlayerGui" end
	if not menuShown(container) then
		tap(CFG.BUILD_TOOL_KEY) -- the key toggles the tool, so only while the menu is off screen
		task.wait(0.5)
		if not menuShown(container) then return false, "pressing 1 did not bring up the build menu" end
	end
	if watched then
		local p, done = FIX.tabTile(tiles, box, id)
		local at = UIS:GetMouseLocation()
		if p then click(p.X, p.Y, math.abs(at.X - p.X) + math.abs(at.Y - p.Y) < 1 and FIX.READY_PACE or FIX.TILE_PACE) end
		done()
		if p then return true end
		if p == false then return false, LOCKED end
	end
	local def = blockDefs[id]
	local ok, result = false, ("no tile %d after searching for %s"):format(id, tostring(def.FixedName))
	local queries = { def.FixedName, def.Name }
	FIX.searchName = FIX.searchName or {}
	if FIX.searchName[id] then table.insert(queries, 1, FIX.searchName[id]) end -- (the one of the two names that found it before)
	for _, query in ipairs(queries) do
		local fresh = box.Text ~= query
		box.Text = query
		local tile
		if watched then
			tile = FIX.tileReady(tiles, id, fresh)
		else
			task.wait(CFG.SEARCH_WAIT)
			tile = findTile(tiles, id)
		end
		if tile then
			if lockedTile(tile) then
				result = LOCKED
			else
				FIX.searchName[id] = query
				local p = watched and clickPoint(tile)
				if not p then
					expandCategory(tile)
					reveal(tile)
					p = clickPoint(tile)
				end
				if p then
					click(p.X, p.Y, watched and FIX.TILE_PACE or nil)
					if not watched then task.wait(0.3) end
					ok, result = true, nil
				else
					result = "its tile could not be scrolled into view"
				end
			end
			break
		end
	end
	-- (emptying the box makes the game list every block again: while blocks are being placed the text stays until the next pick, a pause or
	-- the end of the run)
	if watched then FIX.searchBox = box else box.Text = "" end
	return ok, result
end
function FIX.searchClear()
	local box = FIX.searchBox
	FIX.searchBox = nil
	if box then pcall(function() box.Text = "" end) end
end

-- After a search or a change of tab: the tile of block `id` once it is there and has stopped moving (FIX.WATCH.STILL frames in a row on one
-- spot), or nil. The list is filled within a few frames, so one without the tile a little later will not get it.
function FIX.tileReady(tiles, id, fresh)
	local at, still, tile, began = nil, 0, nil, os.clock()
	if fresh then task.wait() end
	local got = FIX.await(FIX.WATCH.TILE, function()
		if not (tile and tile.Parent and tile:IsDescendantOf(tiles)) then tile, still = findTile(tiles, id), 0 end
		if not tile then return os.clock() - began > FIX.WATCH.NO_TILE and "none" or nil end -- (in seconds: a fast PC draws 20 frames in no time)
		local now = tile.AbsolutePosition
		if at and (now - at).Magnitude < 0.5 and tile.AbsoluteSize.X > 4 then still = still + 1 else still = 0 end
		at = now
		return still >= FIX.WATCH.STILL and tile or nil
	end)
	return got ~= "none" and got or nil
end

-- Looks down at your plot, so that resting the mouse on the screen always points at something buildable.
local function lookAtPlot()
	if activeZone then
		local p = activeZone.Position
		setView(CFrame.lookAt(p + CFG.OVERVIEW, p), 8)
	end
end

-- Raycast settings that skip the preview and every character.
local function rayParams(extra)
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	local ignore = { extra }
	local objects = workspace.CurrentCamera:FindFirstChild(GAME.PREVIEW)
	if objects then ignore[#ignore + 1] = objects end
	for _, p in ipairs(Players:GetPlayers()) do
		if p.Character then ignore[#ignore + 1] = p.Character end
	end
	params.FilterDescendantsInstances = ignore
	return params
end

-- Screen spots where the mouse can rest to make a preview appear, found by casting rays first, so the mouse
-- goes straight to a spot that really points at your plot. `good` points at your plot or your build, `fair` at
-- anything else solid.
local function parkSpots()
	local cam = workspace.CurrentCamera
	local vp = cam.ViewportSize
	local container = menuParts()
	local edge = container and menuShown(container) and container.AbsolutePosition.X + container.AbsoluteSize.X or 0
	local params = rayParams()
	local mine = current()
	local good, fair = {}, {}
	for _, s in ipairs(CFG.PARK_SPOTS) do
		local x, y = vp.X * s[1], vp.Y * s[2]
		if x > edge + 30 and y > 70 then
			local ray = cam:ViewportPointToRay(x, y)
			local hit = workspace:Raycast(ray.Origin, ray.Direction * 800, params)
			if hit then
				local onPlot = (mine and hit.Instance:IsDescendantOf(mine))
					or (activeZone and insidePlot(activeZone, hit.Position, Vector3.new(0, 0, 0)))
				table.insert(onPlot and good or fair, { x, y })
			end
		end
	end
	return { good = good, fair = fair }
end

-- Rests the mouse on your plot, clear of the menu, until a preview is showing. At most three resting spots are
-- tried, and the camera only turns to your plot when no spot on screen points at it.
local function showPreview()
	local spots = parkSpots()
	if #spots.good == 0 then
		lookAtPlot()
		spots = parkSpots()
	end
	local order = {}
	for _, s in ipairs(spots.good) do order[#order + 1] = s end
	for _, s in ipairs(spots.fair) do order[#order + 1] = s end
	for n = 1, math.min(#order, 3) do
		if cancel or skip or paused or outOfTime() then break end
		local x, y = order[n][1], order[n][2]
		local quick = FIX.watching()
		move(x, y)
		task.wait(quick and 0 or 0.05)
		move(x + 3, y + 3) -- a second move, so the game updates the preview
		local stop = os.clock() + CFG.PICK_WAIT
		repeat
			if previewId() then return true end
			task.wait(quick and 0 or 0.1)
		until os.clock() > stop or cancel or skip or paused or outOfTime()
	end
	return false
end

-- Position of a block ID in the Z / C list behind a tile.
local function variantIndex(tile, id)
	for i, e in ipairs(blockDefs[tile].ModelSizes or {}) do
		if (e.ID or (e.Name and FIX.nameIds and FIX.nameIds[e.Name]) or tile) == id then return i end
	end
	return id == tile and 1 or nil
end

-- C steps forward through the list and Z back; neither wraps around.
local function stepTo(tile, id)
	local want = variantIndex(tile, id)
	for _ = 1, 2 * #(blockDefs[tile].ModelSizes or {}) + 2 do
		if cancel or skip or paused or outOfTime() then return false end
		local now = previewId()
		if now == id then return true end
		local at = now and variantIndex(tile, now)
		if not (at and want) then return false end
		local key = at < want and CFG.NEXT_VARIANT_KEY or CFG.PREVIOUS_VARIANT_KEY
		if FIX.watching() then
			FIX.keysFree()
			FIX.handGap()
			keepIdentity()
			FIX.sent(true)
			VIM:SendKeyEvent(true, key, false, game)
			task.wait()
			VIM:SendKeyEvent(false, key, false, game)
			FIX.await(FIX.WATCH.SIZE, function() -- (the old preview goes and the next size comes)
				local new = previewId()
				return new ~= nil and new ~= now
			end)
			FIX.handAt = os.clock()
		else
			tap(key)
		end
		if not previewId() then showPreview() end
	end
	return previewId() == id
end

-- True once the preview is the wanted block. It never waits for you, and gives up after CFG.PICK_BUDGET seconds.
local function hold(name)
	loadDefs()
	local began, had = os.clock(), previewId()
	pickDeadline = began + CFG.PICK_BUDGET
	lastPickWhy = nil
	local route = routes[name]
	local got = false
	if not route then
		lastPickWhy = "the game's block table has no build menu route to it"
	elseif (FIX.shopFor[route.tile] or 0) >= 2 then
		lastPickWhy = "picking it opens Roblox's buy window, so it counts as locked"
	else
		for round = 1, CFG.PICK_ROUNDS do
			if cancel or skip or paused or outOfTime() then break end
			keepIdentity(); hud.Text = ("Picking %s (try %d of %d)"):format(name, round, CFG.PICK_ROUNDS)
			local now = previewId()
			if now ~= route.id then
				-- already holding a block from the same Z / C list: stepping is enough on the first try
				if round > 1 or not (now and variantIndex(route.tile, now)) then
					-- (the camera is no longer moved here: showPreview does it only if nothing on screen points at the plot)
					local ok, why = clickTile(route.tile, round > 1) -- (a second round takes its time)
					if not ok then
						lastPickWhy = why
					elseif not showPreview() then
						lastPickWhy = "no preview appeared after clicking the tile"
					elseif FIX.watching() then
						local function came() -- (the block that was in the hand before can still be showing)
							local new = previewId()
							return new ~= nil and variantIndex(route.tile, new) ~= nil
						end
						if not FIX.await(FIX.WATCH.HAND_SOON, came) then
							FIX.trace(("  the click on the tile of %s was not taken (%.2f s): again"):format(name, os.clock() - began))
							if clickTile(route.tile, false) and showPreview() then FIX.await(FIX.WATCH.HAND, came) end
						end
						FIX.handAt = os.clock()
					end
				end
			end
			if stepTo(route.tile, route.id) then
				got = true
				break
			end
			lastPickWhy = lastPickWhy or ("the preview is block %s, wanted %d"):format(tostring(previewId()), route.id)
			task.wait(0.5)
		end
	end
	local timedOut = outOfTime()
	pickDeadline = math.huge
	if got then
		everPicked = true
		if had ~= route.id then
			FIX.over = nil -- (see placeExact)
			FIX.trace(("pick %s: %.2f s"):format(name, os.clock() - began))
		end
	else
		if timedOut then
			lastPickWhy = (lastPickWhy or "unknown") .. (" (gave up after %d s)"):format(CFG.PICK_BUDGET)
		end
		note(("%s: %s"):format(name, lastPickWhy or "stopped"))
	end
	return got
end

---------------------------------------------------------------- aiming
local DIRS = {
	Vector3.new(0, -1, 0), Vector3.new(1, 0, 0), Vector3.new(-1, 0, 0),
	Vector3.new(0, 0, 1), Vector3.new(0, 0, -1), Vector3.new(0, 1, 0),
}
local SPOTS = { { 0, 0 }, { 0.7, 0.7 }, { -0.7, 0.7 }, { 0.7, -0.7 }, { -0.7, -0.7 } }

-- True if a ray hit belongs to `container`. Never raises, in case the hit object cannot be read.
local function inside(hit, container)
	local ok, result = pcall(function() return hit.Instance:IsDescendantOf(container) end)
	return ok and result
end

-- Faces around the empty target that can be clicked: your blocks on any side, or the ground right under it.
-- Blocks that follow the game's exact rule (FIX.plans) get their exact faces, and nothing else: when there is none, no pointer can put the
-- block there. (Measured: the old search over the faces around the box found nothing for them in 476 of 476 tries.) Only one that has missed
-- twice gets the old search as well, in case the block table is wrong about it, and so does scaffold, which may also stand a cell over.
-- `relaxed` (used once nothing with an exact face is left to place): the old search comes in after the first miss already.
-- `held`: how the preview in the hand is turned (see FIX.planHits).
local function surfaces(mine, it, relaxed, held)
	local params, h, found = rayParams(), it.half, {}
	local planned = FIX.planHits(it, mine, held)
	if planned then
		for _, hit in ipairs(planned) do found[#found + 1] = hit end
		if not it.free and (it.attempts or 0) < (relaxed and 1 or 2) then return found end
		-- it came out whole cells off before: the older face search cannot fix that, only a face next to its first cell can
		if #planned == 0 and (it.deferrals or 0) > 0 and not it.towered then return found end
	end
	for _, d in ipairs(DIRS) do
		local reach = math.abs(d.X) * h.X + math.abs(d.Y) * h.Y + math.abs(d.Z) * h.Z + CFG.TOUCH_GAP
		for _, s in ipairs(SPOTS) do
			local offset
			if d.X ~= 0 then
				offset = Vector3.new(0, s[1] * h.Y, s[2] * h.Z)
			elseif d.Y ~= 0 then
				offset = Vector3.new(s[1] * h.X, 0, s[2] * h.Z)
			else
				offset = Vector3.new(s[1] * h.X, s[2] * h.Y, 0)
			end
			local hit = workspace:Raycast(it.center + offset, d * reach, params)
			if hit and (d.Y < 0 or (mine and inside(hit, mine))) then
				found[#found + 1] = hit
				break
			end
		end
	end
	-- A block resting on the plot still has a surface if the ray misses the plot part (e.g. CanQuery is off).
	if activeZone then
		local top = plotTop(activeZone)
		local point = Vector3.new(it.center.X, top, it.center.Z)
		if math.abs(it.bottom - top) <= CFG.TOUCH_GAP and insidePlot(activeZone, point, Vector3.new(0, 0, 0))
			and not workspace:Raycast(it.center, Vector3.new(0, -(h.Y + CFG.TOUCH_GAP), 0), params) then
			found[#found + 1] = { Position = point, Normal = Vector3.new(0, 1, 0), Instance = activeZone }
		end
	end
	return found
end

-- True if nothing stands between the eye and the point.
local function clearLine(eye, point, params)
	local seen = workspace:Raycast(eye, (point - eye) * 1.05, params)
	return not seen or (seen.Position - eye).Magnitude >= (point - eye).Magnitude - 0.2
end

local function screen(p)
	local v = workspace.CurrentCamera:WorldToViewportPoint(p)
	return Vector2.new(v.X, v.Y)
end

-- True if `p` falls well inside the screen for a camera at `cf` (assumes the default vertical field of view).
local function inView(cf, p)
	local cam = workspace.CurrentCamera
	local rel = cf:PointToObjectSpace(p)
	if rel.Z >= -0.5 then return false end
	local vs = cam.ViewportSize
	local vfov = math.rad(cam.FieldOfView) / 2
	local hfov = math.atan(math.tan(vfov) * vs.X / math.max(vs.Y, 1))
	return math.abs(math.atan2(rel.Y, -rel.Z)) < vfov * 0.7 and math.abs(math.atan2(rel.X, -rel.Z)) < hfov * 0.7
end

-- A camera that looks exactly toward -Z and can see a surface point, so the mouse can rest on that point and the
-- preview exists while it is rotated. The click point is tried first, then spots on your plot.
local function rotationView(hit)
	local params = rayParams()
	local points = { hit.Position }
	if activeZone then
		local z = activeZone
		for _, dz in ipairs({ 1, 0, -1 }) do
			for _, dx in ipairs({ 0, 1, -1 }) do
				points[#points + 1] = z.CFrame * Vector3.new(dx * z.Size.X * 0.4, z.Size.Y / 2, dz * z.Size.Z * 0.4)
			end
		end
	end
	for _, point in ipairs(points) do
		for _, dist in ipairs(CFG.ROT_CAM_DIST) do
			for _, height in ipairs(CFG.ROT_CAM_HEIGHT) do
				local eye = point + Vector3.new(0, height, dist)
				local cf = CFrame.lookAt(eye, eye + ROT_LOOK)
				if inView(cf, point) then
					if clearLine(eye, point, params) then return cf, point end
				end
			end
		end
	end
end

-- Turns the preview if the block needs it. The keys are worked out for the camera as it is, so it does not have to move for them; only when it looks
-- halfway between two axes, or when the keys did not do it, does it go to a spot from where it looks exactly toward -Z.
-- `extraOk(rot)` (optional) asks for a different turn than the one the preview has, among the accepted ones.
local function orient(it, hit, aimCF, extraOk)
	local g = ghost(it.name)
	if not g then return false, "the preview disappeared" end
	local now = g:GetPivot()
	if rotOk(it, now) and (not extraOk or extraOk(now)) then return true end
	if FIX.turnsFor(aimCF or view).sure and rotateTo(it, extraOk) then return true end
	if cancel or skip or paused then return false, "skipped" end
	local cf, point = rotationView(hit)
	if not cf then return false, "no camera looking toward -Z could see a surface to rotate on" end
	FIX.trace("  turning from a camera that looks toward -Z")
	setView(cf, CFG.AIM_FRAMES)
	task.wait(FIX.watching() and 0 or 0.1)
	local p = screen(point)
	move(p.X + 2, p.Y + 2)
	move(p.X, p.Y)
	task.wait(FIX.watching() and 0.05 or FIX.pace.aim * 3)
	FIX.await(0.3, function() return ghost(it.name) end)
	if not rotateTo(it, extraOk) then
		local want = rotOf(it.wantRot or it.target)
		return false, ("could not rotate it to match (wanted up %s look %s)"):format(vec(want.UpVector), vec(want.LookVector))
	end
	return true
end

-- Is the preview where the block should go? `centre` is where the block's middle would be if placed now.
-- Scaffold blocks only need the right height and the right grid cell; loose blocks only need to be close.
local function aimed(it, gcf, centre)
	if it.free then
		local d = gcf.Position - it.target.Position
		return math.abs(d.Y) < CFG.POS_TOL and Vector3.new(d.X, 0, d.Z).Magnitude <= CFG.FREE_RADIUS
	end
	if it.loose then return (centre - it.center).Magnitude < CFG.APPROX_RADIUS end
	return (centre - it.center).Magnitude < CFG.POS_TOL
end

-- True if `a` is (nearly) a whole number of grid cells.
local function wholeCells(a)
	local r = math.abs(a) % CFG.GRID
	return math.min(r, CFG.GRID - r) < 0.2
end

local function cellKey(p)
	return ("%d,%d,%d"):format(math.floor(p.X * 2 + 0.5), math.floor(p.Y * 2 + 0.5), math.floor(p.Z * 2 + 0.5))
end

-- Middle of the grid cell holding `p`, kept on the face plane. Aiming at a cell edge makes the preview jump.
local function cellPoint(p, normal)
	if not activeZone then return p end
	local g = CFG.GRID
	local origin = Vector3.new(activeZone.Position.X, plotTop(activeZone) + g / 2, activeZone.Position.Z)
	local r = (p - origin) / g
	local s = origin + Vector3.new(math.floor(r.X + 0.5), math.floor(r.Y + 0.5), math.floor(r.Z + 0.5)) * g
	return s - normal * (s - p):Dot(normal)
end

-- A camera looking at `point` on a face, or nil if that face cannot be seen there. Order of tries:
--   1. head-on from far away to near (CFG.VIEW_DIST),
--   2. angled views from CFG.TILT_DIST away (CFG.TILT_ANGLES degrees off head-on, 6 directions around the face),
--   3. last of all, from inside the empty spot (`depth` studs deep, about 1 stud from the face), where nothing can
--      be in the way but the view is very close.
-- `skip` (optional) is a set of view numbers that read the face wrongly before; they are tried last. So are views from farther away than
-- `reach` (optional), for a spot too small to hit from there.
-- Returns the camera and the number of the view used. FIX.lastView says which kind it was (shown in miss reports).
local function faceView(point, normal, depth, skip, reach)
	local side = math.abs(normal.Y) > 0.9 and Vector3.zAxis or Vector3.yAxis
	local params = rayParams()
	local ref = math.abs(normal.Y) < 0.9 and Vector3.yAxis or Vector3.xAxis
	local u = normal:Cross(ref).Unit
	local v = normal:Cross(u).Unit
	local cands = {}
	local n = #CFG.VIEW_DIST
	for i, dist in ipairs(CFG.VIEW_DIST) do
		cands[#cands + 1] = { id = i, dist = dist, dir = (normal + side * 0.02).Unit, kind = "head-on" }
	end
	local id = n + 1 -- number n + 1 is the inside-the-spot view, as before
	for _, deg in ipairs(CFG.TILT_ANGLES) do
		local a = math.rad(deg)
		for k = 0, 5 do
			local phi = k * math.pi / 3
			local dir = (normal * math.cos(a) + (u * math.cos(phi) + v * math.sin(phi)) * math.sin(a)).Unit
			for _, dist in ipairs(CFG.TILT_DIST) do
				id = id + 1
				cands[#cands + 1] = { id = id, dist = dist, dir = dir, kind = ("angled %d deg"):format(deg) }
			end
		end
	end
	cands[#cands + 1] = {
		id = n + 1, dist = math.clamp(depth - 0.1, 0.6, 1.2), dir = (normal + side * 0.02).Unit, kind = "inside the spot",
	}
	for pass = 1, 2 do
		for _, c in ipairs(cands) do
			if pass == 2 or not (skip and skip[c.id] or reach and c.dist > reach) then
				local eye = point + c.dir * c.dist
				local seen = workspace:Raycast(eye, (point - eye) * 1.05, params)
				local good = false
				if seen and (seen.Position - point).Magnitude < 0.15 and seen.Normal:Dot(normal) > 0.9 then
					good = true
				elseif not seen and activeZone and normal.Y > 0.9 and math.abs(point.Y - plotTop(activeZone)) < 0.05 then
					-- the plot itself may not answer rays (CanQuery off): accept the ground if nothing else is in the way
					good = true
				end
				if good then
					FIX.lastView = ("%.0f studs, %s"):format(c.dist, c.kind)
					return CFrame.lookAt(eye, point), c.id
				end
			end
		end
		if not reach and (not skip or next(skip) == nil) then break end
	end
end

-- Moves the camera, then the mouse. Tries again if your real mouse dragged the pointer away.
local function aimAt(cf, point)
	local watched, last = FIX.watching(), FIX.aimedAt
	if watched and last and view == cf and last.cf == cf and last.point == point and (UIS:GetMouseLocation() - last.p).Magnitude <= 1 then
		return last.p -- (camera and pointer are there already: nothing was turned since)
	end
	setView(cf, FIX.pace.cam or CFG.AIM_FRAMES)
	local p
	for _ = 1, 3 do
		p = screen(point)
		move(p.X + 2, p.Y + 2) -- a second move, so the game updates the preview
		move(p.X, p.Y)
		if watched then break end -- (FIX.settle waits for the preview, and a pointer that was dragged away does not bring it to the spot)
		task.wait(FIX.pace.aim)
		if (UIS:GetMouseLocation() - p).Magnitude <= 3 then break end
	end
	FIX.aimedAt = watched and { cf = cf, point = point, p = p } or nil
	return p
end

-- Grid cells on one face that really have a surface under them. The cell under the mouse is the one the preview
-- snaps to, so these are the only cells worth aiming at.
function FIX.faceCells(base, normal, hit, range)
	local ref = math.abs(normal.Y) < 0.9 and Vector3.yAxis or Vector3.xAxis
	local u = normal:Cross(ref).Unit
	local v = normal:Cross(u).Unit
	local params = rayParams()
	local mine = current()
	local origin = cellPoint(base, normal)
	local found, seen = {}, {}
	local function consider(p)
		local key = cellKey(p)
		if seen[key] then return end
		seen[key] = true
		local onGround = activeZone ~= nil and normal.Y > 0.9 and math.abs(p.Y - plotTop(activeZone)) < 0.3
			and insidePlot(activeZone, p, Vector3.zero)
		local got = workspace:Raycast(p + normal * 0.6, -normal * 1.2, params)
		local good
		if got then
			good = got.Normal:Dot(normal) > 0.9 and math.abs((got.Position - p):Dot(normal)) < 0.3
				and ((mine ~= nil and inside(got, mine)) or onGround)
		else
			good = onGround
		end
		if good then found[#found + 1] = { point = p, key = key } end
	end
	consider(cellPoint(hit.Position, normal))
	for i = -range, range do
		for j = -range, range do
			consider(cellPoint(origin + (u * i + v * j) * CFG.GRID, normal))
		end
	end
	return found
end

-- MEASURED: after the mouse moves, the preview slides to its snapped spot (in 0.08 s with a soft start and end, however far it is; it used to
-- take some 20 frames). Reading it earlier gives a made-up error. This waits until it has stopped moving (4 still frames in a row, at least
-- FIX.pace.aim, at most 2.5 s). Returns it and its CFrame.
-- With `lined` (a function: would a block at this CFrame be right?) one still frame is enough when it stands where it should: what it does in
-- the first frames, before the slide begins, is to stand where the last block went, and that is never right for this one.
-- A preview that stands somewhere else may just not have been shown the last move (see FIX.sent), so the pointer is nudged once before such a
-- reading is believed: without that, whole searches went by a reading of the spot before.
-- `near` is only given for a block that goes where the pointer says every time (see FIX.sureShot): near(cf) is how far the preview is from the
-- spot, or nil when it is turned another way. The game places by the pointer, not by what it shows (MEASURED: 36 of 36 clicks in the middle of
-- a slide went to the right cell), so once the pointer has been there for 0.06 s, a preview that is closing in and nearer to the spot than to any
-- other cell will do. The third result is then true.
function FIX.settle(name, lined, near)
	local t0 = os.clock()
	local stop = t0 + 2.5
	local last, still, from = nil, 0, t0
	local quick = lined ~= nil and FIX.pace.quick and FIX.watching()
	local nudgeAt, sure = FIX.unshown and FIX.shownAt + FIX.WATCH.SHOWN or nil, lined == nil
	local g, cf, rest, gap, closing
	repeat
		task.wait()
		if nudgeAt and os.clock() >= nudgeAt then
			FIX.nudge()
			nudgeAt, sure, still, from = nil, true, 0, os.clock()
		end
		g = ghost(name)
		if not g then
			FIX.lastSettle = os.clock() - t0
			return nil
		end
		cf = g:GetPivot()
		if last and (cf.Position - last.Position).Magnitude < 0.004 and FIX.turnedTo(last, cf) then
			still = still + 1
		else
			still = 0
		end
		last = cf
		if quick and near then
			local d = near(cf)
			closing = d ~= nil and d < CFG.GRID / 2 and gap ~= nil and d <= gap + 0.004 and not FIX.unshown and os.clock() - FIX.shownAt >= 0.06
			gap = d
		end
		rest = still >= 4 and os.clock() - from >= FIX.pace.aim and not nudgeAt
		if rest and not sure and not lined(cf) then
			rest, nudgeAt = false, math.max(os.clock(), FIX.sentAt + FIX.WATCH.SHOWN)
		end
	until rest or closing or (quick and still >= 1 and lined(cf)) or os.clock() > stop or cancel
	FIX.lastSettle = os.clock() - t0
	return g, cf, closing
end

-- A block that goes where the pointer says every time: in the game's block table, of a kind that has been placed before, and nothing wrong lately.
function FIX.sureShot(it) return FIX.def(it.name) ~= nil and FIX.canGoOn(it) end

-- The camera as it is now, if it can already see `point` on this face from roughly the front. Moving only the mouse
-- (not the camera) between neighbouring cells is what stops the screen from jumping around. `reach`: as in faceView.
function FIX.keepView(point, normal, reach)
	if not view or not inView(view, point) then return nil end
	local eye = view.Position
	if reach and (eye - point).Magnitude > reach then return nil end
	if (eye - point).Unit:Dot(normal) < 0.7 then return nil end
	local seen = workspace:Raycast(eye, (point - eye) * 1.05, rayParams())
	if seen and (seen.Position - point).Magnitude < 0.15 and seen.Normal:Dot(normal) > 0.9 then return view end
	if not seen and activeZone and normal.Y > 0.9 and math.abs(point.Y - plotTop(activeZone)) < 0.05 then return view end
end

-- The check after a read that already lined up: the preview must still be where it was. At the quicker speeds one frame
-- is enough to see that; a full settle only when it moved.
-- Blocks that are still on their way are waited for first: false when one went wrong, nil when one has come to stand between the camera and the
-- spot (the preview does not show that by itself: the game only looks again when the pointer moves). Else the preview and its CFrame.
-- `near`: as in FIX.settle, when that said the preview was closing in on the spot. Up to FIX.WATCH.AHEAD such blocks may be on their way at the
-- same time, as long as none of them is going to stand in the way.
function FIX.recheck(name, gcf, lined, near)
	local at = FIX.aimedAt
	local keep = near and at and not FIX.inTheWay(at.cf.Position, at.point) and FIX.WATCH.AHEAD - 1 or 0
	local ok, waited = FIX.land(keep)
	if not ok then return false end
	if at and not clearLine(at.cf.Position, at.point, rayParams()) then
		FIX.trace("  the block before this one stands in the way now: looking from somewhere else")
		return nil
	end
	local g = ghost(name)
	if near and g and (near(g:GetPivot()) or math.huge) < CFG.GRID / 2 then return g, g:GetPivot(), true end
	if FIX.pace.quick and gcf then
		if not (FIX.watching() and lined and not waited) then task.wait() end -- (it was read in this very frame otherwise)
		g = ghost(name)
		local cf = g and g:GetPivot()
		if cf and (cf.Position - gcf.Position).Magnitude < 0.004 and FIX.turnedTo(cf, gcf) then return g, cf end
	end
	return FIX.settle(name, lined)
end

FIX.WRONG = "landed in the wrong spot"

-- Does the part `m` of your build count as the block `it`? The same rule as exists(): the same block type, on the spot,
-- turned the right way (a block that looks the same turned any way is judged by its box). nil = cannot tell (yet).
function FIX.fits(it, m)
	local name = identify(m)
	if not name then return nil end
	if name ~= it.name then return false end
	local tol = it.loose and CFG.APPROX_RADIUS or CFG.POS_TOL
	local cf = m:GetPivot()
	if sameRot(cf, it.target) then return (cf.Position - it.target.Position).Magnitude < tol end
	if it.anyRot and rotOk(it, cf) then return (m:GetBoundingBox().Position - it.center).Magnitude < tol end
	return false
end

-- Is `m` the right block for ANY spot of the build being copied? Such a block is never taken out, even when it is not the
-- spot that was being filled (it only means the click landed one spot over).
function FIX.fitsAny(m)
	local grid = FIX.itemGrid
	if not grid then return false end
	local cf, size = m:GetBoundingBox()
	return FIX.gridFind(grid, cf.Position, halfExtent(cf, size), 0.6, function(item) return FIX.fits(item, m) == true end) ~= nil
end

-- The blocks in the list `now` that were not in the older list `prior`.
function FIX.newSince(prior, now)
	local seen, fresh, from = {}, {}, #prior
	if from > 0 and now[from] ~= prior[from] then -- (something was taken away meanwhile, so the places in the list do not match)
		from = 0
		for _, m in ipairs(prior) do seen[m] = true end
	end
	for i = from + 1, #now do
		if not seen[now[i]] then fresh[#fresh + 1] = now[i] end
	end
	return fresh
end

-- Blocks that are never called wrong: scaffold, loose and nearest-spot placements (they are not meant to be exact), and types that never land
-- where the preview says.
function FIX.asItLands(it)
	return it.free or it.loose or it.slack or (FIX.typeLenient ~= nil and FIX.typeLenient[it.name] == true)
end

-- Writes down that a block of this type landed in the wrong spot. One that lands away from the preview's spot every time (three wrong, none
-- ever right) is not going to get better by trying again: from here on its blocks are taken as they land.
function FIX.noteWrong(it)
	FIX.typeWrong = FIX.typeWrong or {}
	FIX.typeWrong[it.name] = (FIX.typeWrong[it.name] or 0) + 1
	if FIX.typeWrong[it.name] >= 3 and not (FIX.typeOk and FIX.typeOk[it.name]) then
		FIX.typeLenient = FIX.typeLenient or {}
		FIX.typeLenient[it.name] = true
		FIX.notes = FIX.notes or {}
		FIX.notes[#FIX.notes + 1] = ("%s keeps landing away from the spot the preview showed (3 times, none right): the rest are kept as they land"):format(it.name)
	end
end

-- How long to wait for a block after the click. The game answers a click it accepts within a fraction of a second; a click
-- it refuses gets no answer at all, so waiting the full 3 s every time was most of the time lost on refused blocks. The wait
-- is 4 times the slowest of the last answers (plus 0.4 s), never under 1.2 s and never over 3 s; 3 s until 3 answers were seen.
FIX.REFUSED = "clicked, but no matching part appeared"
function FIX.noteLatency(dt)
	local L = FIX.latencies or {}
	FIX.latencies = L
	L[#L + 1] = dt
	if #L > 12 then table.remove(L, 1) end
end
function FIX.commitWait()
	local L = FIX.latencies
	if not L or #L < 3 then return 3 end
	local worst = 0
	for _, v in ipairs(L) do if v > worst then worst = v end end
	return math.clamp(worst * 4 + 0.4, 1.2, 3)
end
-- A block the game refused at least twice (the preview was on its spot, nothing came) and that never failed in any other way
-- is not short of support, so scaffold paths and slow extra rounds are not built for it.
function FIX.refusedOnly(it)
	return (it.refused or 0) >= 2 and not it.otherFail
end

-- A click and the block it makes are two things: the block arrives a moment later (one trip to the server and back). A block that can be
-- counted on (see FIX.canGoOn) is left to arrive while the pointer already goes to the next spot, and the next one may be clicked before it is
-- there (MEASURED: 84 of 84 such clicks were taken). The others are waited for, as before.
--   FIX.trips  the blocks that are on their way, in the order of the clicks: { it, at, stop }
--   FIX.falls  the ones that did not arrive, or arrived in the wrong spot: { it, why, wrong = what arrived instead } (the main loop books them)
--   FIX.before what stood before the first of those clicks: { list, done = the new blocks that are accounted for, since = when others were first seen }
FIX.trips, FIX.falls = {}, {}
FIX.BEHIND = "the block before this one has to be seen to first"

-- Looks which of the blocks on their way have come. A new block is right when it is right for any of them. One that is not right for any is
-- looked at again for a quarter of a second (its parts can still be arriving) before it is called wrong, and a click that nothing comes from
-- was refused when its time is over.
function FIX.arrivals()
	local trips, B, t = FIX.trips, FIX.before, os.clock()
	if #trips == 0 then return end
	local _, now = FIX.countMine(true)
	local strays, unsure = {}, nil
	local function fall(i, why, wrong)
		local it = table.remove(trips, i).it
		for _, m in ipairs(wrong or {}) do B.done[m] = true end
		if wrong then FIX.noteWrong(it) end
		FIX.falls[#FIX.falls + 1] = { it = it, why = why, wrong = wrong }
	end
	for _, m in ipairs(FIX.newSince(B.list, now)) do
		if not B.done[m] and m.Parent then
			local at
			for i, trip in ipairs(trips) do
				local fits = FIX.asItLands(trip.it) or FIX.fits(trip.it, m)
				if fits then at = i break end
				if fits == nil then unsure = unsure or i end
			end
			B.since[m] = B.since[m] or t
			if not at and unsure and t - B.since[m] > 0.5 then at = unsure end -- (it cannot be told what it is: taken as good)
			if at then
				local trip = table.remove(trips, at)
				B.done[m] = true
				if trip.missing then FIX.noteLatency(t - trip.at) end -- (one that had come before anybody looked says nothing about how long it took)
				unsure = nil
			else
				strays[#strays + 1] = m
			end
		end
	end
	if #strays > 0 and not unsure and #strays >= #trips and t - B.since[strays[1]] >= 0.25 then
		while #trips > 0 do -- every click has been answered, so each of them has one of these (the last one all that are left)
			local wrong = {}
			repeat wrong[#wrong + 1] = table.remove(strays, 1) until #strays < #trips or #strays == 0
			while #trips == 1 and #strays > 0 do wrong[#wrong + 1] = table.remove(strays, 1) end
			fall(1, FIX.WRONG, wrong)
		end
	end
	for i = #trips, 1, -1 do
		local trip = trips[i]
		trip.missing = true
		if t > trip.stop then
			local mine = current()
			if #strays > 0 then
				fall(i, FIX.WRONG, { table.remove(strays, 1) })
			elseif mine and exists(snapshot(mine), trip.it) then
				table.remove(trips, i)
			else
				fall(i, FIX.REFUSED)
			end
		end
	end
end

-- Waits until no more than `keep` blocks (none, if not given) are on their way. Returns true, or false when one of them went wrong; the second
-- result is true when it had to wait. With `all` it waits for every one of them, whatever happens to the others and also after a stop (at the
-- end of a run, so that the count is right).
function FIX.land(keep, all)
	local waited = false
	while #FIX.trips > 0 and (all or #FIX.falls == 0) do
		FIX.arrivals()
		if #FIX.trips <= (keep or 0) or not all and (cancel or #FIX.falls > 0) then break end
		waited = true
		task.wait(FIX.watching() and #FIX.before.list < FIX.WATCH.COUNT_EACH_FRAME and 0 or FIX.pace.poll)
	end
	return #FIX.falls == 0, waited
end

-- May the run go on before this block has arrived? Only at a pace that watches, for a block that goes where it goes every time: its type has
-- been placed before, it has not been in trouble itself, and there has been no trouble for the last few blocks (FIX.wary counts them down).
-- `it.sure` marks the ones that something else stands on: a scaffold, and the block a scaffold is for.
function FIX.canGoOn(it)
	return FIX.WATCH.AHEAD > 0 and FIX.watching() and (FIX.wary or 0) <= 0 and FIX.typeOk ~= nil and FIX.typeOk[it.name] == true
		and not (it.careful or it.sure or it.free or it.loose or it.slack or it.failed or it.reopened)
		and not (FIX.typeLenient and FIX.typeLenient[it.name])
end

-- May this block be aimed at while others are still on their way? Where a block of one cell goes only depends on the face under the pointer. A
-- longer one is moved a cell over by the game when some part of another block reaches into its cells (MEASURED: on free ground 72 of 72 readings
-- were right, wherever the pointer came from), so next to it nothing may still be arriving.
function FIX.aimAhead(it)
	if #FIX.trips == 0 then return true end
	local def = FIX.def(it.name)
	if def and #def.voxels == 1 then return true end
	local room = Vector3.one * CFG.GRID * 0.7
	for _, trip in ipairs(FIX.trips) do
		if overlaps(it.center, it.half + room, trip.it.center, trip.it.half) then return false end
	end
	return true
end

-- Is one of the blocks on their way going to stand between the camera and the spot the pointer is on?
function FIX.inTheWay(eye, point)
	local d = point - eye
	for _, trip in ipairs(FIX.trips) do
		local c, h = trip.it.center, trip.it.half
		local from, to = 0, 1
		for _, axis in ipairs({ "X", "Y", "Z" }) do -- (the stretch of the line that is inside the box, cut down axis by axis)
			local lo, hi = c[axis] - h[axis] - 0.05 - eye[axis], c[axis] + h[axis] + 0.05 - eye[axis]
			if math.abs(d[axis]) < 1e-6 then
				if lo > 0 or hi < 0 then from, to = 1, 0 end
			else
				local a, b = lo / d[axis], hi / d[axis]
				from, to = math.max(from, math.min(a, b)), math.min(to, math.max(a, b))
			end
		end
		if from <= to then return true end
	end
	return false
end

-- Clicks. Returns true once the block stands (or when it can be left to arrive by itself), or false and the reason.
function FIX.commit(it, p)
	local px = p.X
	local pushed = FIX.sabotage and FIX.sabotage > 0
	if pushed then -- (test option: miss the spot on purpose, to watch the wrong-block repair work)
		FIX.sabotage = FIX.sabotage - 1
		px = px + (FIX.sabotageShift or 75)
	end
	local goOn = FIX.canGoOn(it)
	if not goOn and not FIX.land() then return false, FIX.BEHIND end -- (one that has to be waited for is clicked on its own)
	local watched = FIX.watching()
	if watched then
		local early = (FIX.clickedAt or 0) + FIX.WATCH.CLICK_GAP - os.clock()
		if early > 0 then task.wait(early) end
	end
	if #FIX.trips == 0 then
		local _, list = FIX.countMine(true)
		FIX.before = { list = list, done = {}, since = {} }
	end
	FIX.clickedAt, FIX.lastSpot = os.clock(), it.center
	local _, barred = click(px, p.Y, watched and not pushed and FIX.PLACE_PACE or FIX.pace, true)
	if barred then return false, barred end -- (nothing was clicked)
	local now = os.clock()
	FIX.trips[#FIX.trips + 1] = { it = it, at = now, stop = now + FIX.commitWait() }
	if goOn then return true end
	FIX.land()
	local f = table.remove(FIX.falls)
	if not f then return true end
	FIX.wrong = f.wrong
	return false, f.why
end

---------------------------------------------------------------- taking a wrong block out again
-- The game's Delete tool is hotbar key 2. The active tool on the toolbar shows a tall strip, the others a thin one.
function FIX.toolIs(name)
	local g = lp.PlayerGui:FindFirstChild("BuildGUI2")
	local bar = g and g:FindFirstChild("Toolbar")
	local btn = bar and bar:FindFirstChild(name .. "Button")
	local group = btn and btn:FindFirstChild("CanvasGroup")
	local strip = group and group:FindFirstChild("Strip")
	return strip ~= nil and strip.Size.Y.Scale > 0.5
end

-- Switches the Delete tool on or off (off = back to the build tool). True once the toolbar shows it.
function FIX.deleteMode(on)
	for _ = 1, 3 do
		if FIX.toolIs("Delete") == on then return true end
		if cancel or paused then return false end
		keepIdentity()
		tap(on and Enum.KeyCode.Two or CFG.BUILD_TOOL_KEY, 0.3)
		local stop = os.clock() + 0.8
		repeat task.wait(0.05) until FIX.toolIs("Delete") == on or os.clock() > stop or cancel
	end
	return FIX.toolIs("Delete") == on
end

-- Back to the build tool, whatever else is going on (a stop or a pause does not hold it back): used wherever the Delete tool
-- was kept on, so that a click in the game afterwards cannot delete anything. True once the toolbar shows the tool is off.
function FIX.leaveDelete()
	for _ = 1, 3 do
		if not FIX.toolIs("Delete") then return true end
		keepIdentity()
		tap(CFG.BUILD_TOOL_KEY, 0.3)
		local stop = os.clock() + 0.8
		repeat task.wait(0.05) until not FIX.toolIs("Delete") or os.clock() > stop
	end
	return not FIX.toolIs("Delete")
end

-- Nothing of your build is inside this spot (a camera inside a block would see through it).
function FIX.eyeFree(eye)
	local mine = current()
	local ok, parts = pcall(function()
		local op = OverlapParams.new()
		op.FilterType = Enum.RaycastFilterType.Include
		op.FilterDescendantsInstances = { mine }
		return workspace:GetPartBoundsInRadius(eye, 0.8, op)
	end)
	return not ok or #parts == 0
end

-- A camera spot and a point on the block `m` that a ray from there hits FIRST, so a click on that point lands on this block
-- and on no other. `skip` holds the views already tried. Returns the camera, the point and the view's number.
FIX.ERASE_DIRS = {
	Vector3.new(0, 1, 0), Vector3.new(0, 1, 1), Vector3.new(0, 1, -1), Vector3.new(1, 1, 0), Vector3.new(-1, 1, 0),
	Vector3.new(1, 1, 1), Vector3.new(-1, 1, 1), Vector3.new(1, 1, -1), Vector3.new(-1, 1, -1),
	Vector3.new(0, 0, 1), Vector3.new(0, 0, -1), Vector3.new(1, 0, 0), Vector3.new(-1, 0, 0), Vector3.new(0, -1, 0),
}
FIX.RING = { { 1, 0 }, { -1, 0 }, { 0, 1 }, { 0, -1 }, { 1, 1 }, { 1, -1 }, { -1, 1 }, { -1, -1 } }
-- Is the spot `hit` on the block `m` well inside a free part of one face? Rays from the camera to eight points around it, `margin`
-- studs away in the plane of the face, must all hit this block first, on the same face. Then the click lands on this block even
-- when the pointer is a pixel off, and no plate or neighbour lies right next to the spot (a ray to the middle of the block from 45
-- degrees enters it exactly at an edge, and a plate lying there took the click once).
function FIX.clearAround(eye, hit, m, params, margin)
	local normal = hit.Normal
	local ref = math.abs(normal.Y) < 0.9 and Vector3.yAxis or Vector3.xAxis
	local u = normal:Cross(ref).Unit
	local v = normal:Cross(u).Unit
	for _, o in ipairs(FIX.RING) do
		local p = hit.Position + (u * o[1] + v * o[2]) * margin
		local to = p - eye
		local seen = workspace:Raycast(eye, to.Unit * (to.Magnitude + 3), params)
		if not (seen and inside(seen, m) and seen.Normal:Dot(normal) > 0.9) then return false end
	end
	return true
end

-- What the game itself finds under the pointer: true when that is this block, false when it is another part, nil when that cannot be
-- told (nothing found, or the pointer information is not there).
function FIX.pointerSees(m)
	local okT, target = pcall(function() return lp:GetMouse().Target end)
	if not okT or target == nil then return nil end
	local okD, inM = pcall(function() return target:IsDescendantOf(m) end)
	if not okD then return nil end
	return inM
end

function FIX.eraseView(m, params, skip)
	local cf, size = m:GetBoundingBox()
	local c = cf.Position
	local reach = math.max(size.X, size.Y, size.Z) / 2
	local n = 0
	-- (a thin block has no room for the wide margin; one like a Trail, 0.2 studs thick, only for one that takes a camera close by)
	for _, look in ipairs({ { CFG.ERASE_MARGIN, { 12, 7, 18 } }, { CFG.ERASE_MARGIN_THIN, { 12, 7, 18 } }, { 0.05, { 7, 4 } } }) do
		local margin = look[1]
		for _, dist in ipairs(look[2]) do
			for _, d in ipairs(FIX.ERASE_DIRS) do
				n = n + 1
				if not (skip and skip[n]) then
					local eye = c + d.Unit * (reach + dist)
					local hit = workspace:Raycast(eye, (c - eye).Unit * (reach + dist + 3), params)
					if hit and inside(hit, m) and FIX.eyeFree(eye) then
						local look = CFrame.lookAt(eye, hit.Position)
						if inView(look, hit.Position) and FIX.clearAround(eye, hit, m, params, margin) then
							return look, hit.Position, n
						end
					end
				end
			end
		end
	end
end

-- Removes the block `m` of your build with the game's own Delete tool: the camera looks at it, the pointer rests on it
-- (checked with a ray: the first thing under the pointer must be this block), one click, then it must be gone. The build tool
-- is switched back on afterwards. Returns true, or false and the reason.
function FIX.erase(m, keep)
	local mine = current()
	if not (m and m.Parent) then return true end
	if not (mine and m:IsDescendantOf(mine)) then return false, "that block is not on your plot" end
	if FIX.eraseBroken then return false, "the Delete tool did not work earlier in this run" end
	keepIdentity()
	local began, params = os.clock(), rayParams()
	local skip, why, entered = {}, "the block was still there after the click", false
	for try = 1, 3 do
		if cancel or paused then why = "stopped" break end
		local look, point, idx = FIX.eraseView(m, params, skip)
		if not look then why = "no camera spot can see that block" break end
		skip[idx] = true
		if not FIX.deleteMode(true) then why = "the Delete tool did not open" break end
		entered = true
		local p = aimAt(look, point)
		local ray = workspace.CurrentCamera:ViewportPointToRay(p.X, p.Y)
		local over = workspace:Raycast(ray.Origin, ray.Direction * 400, params)
		local mineOk = over ~= nil and inside(over, m)
		local sees = FIX.pointerSees(m) -- what the game itself puts under the pointer
		if mineOk and sees == false then
			task.wait(0.12) -- (it may only be a frame behind the camera)
			sees = FIX.pointerSees(m)
		end
		if FIX.eraseLog then
			local at = m:GetPivot().Position
			FIX.eraseLog[#FIX.eraseLog + 1] = ("cube (%.1f,%.1f,%.1f) view %d: my ray %s, the game %s"):format(at.X, at.Y, at.Z, idx,
				over and (mineOk and "finds the cube" or "finds " .. tostring(over.Instance and over.Instance.Name)) or "finds nothing",
				sees == nil and "cannot tell" or sees and "finds the cube" or "finds another part")
		end
		if mineOk and sees ~= false and FIX.eraseDry then
			why = "dry run, no click"
			break
		end
		if mineOk and sees ~= false then
			local before = #mine:GetChildren()
			local quick = keep and FIX.pace.watch and try == 1 -- (scaffold, first try: the pointer is known to be on it already)
			local _, barred = click(p.X, p.Y, quick and FIX.ERASE_PACE or nil, true)
			if barred then why = barred break end -- (nothing was clicked)
			local stop = os.clock() + (quick and 1.2 or 3)
			local function gone() return not (m.Parent and m:IsDescendantOf(mine)) end
			repeat task.wait(quick and 0 or 0.1) until gone() or os.clock() > stop or cancel or paused
			if paused then FIX.await(0.3, gone) end -- (a click made right before the pause gets its answer; then the Delete tool leaves your hand)
			local after = #mine:GetChildren()
			if gone() then
				if after < before - 1 then
					-- more than this one block went: nothing else is deleted until somebody has looked
					FIX.eraseBroken, FIX.eraseWhy = true, "more than one block disappeared at once"
					FIX.trace(("  erase: %d blocks disappeared at once, deleting stopped"):format(before - after))
				end
				why = nil
				break
			elseif after < before then
				-- a block went, but not this one: the game's pointer was not where the ray said, so stop at once
				FIX.eraseBroken, FIX.eraseWhy = true, "the Delete tool removed a different block"
				FIX.trace("  erase: a different block disappeared, deleting stopped")
				why = FIX.eraseWhy
				break
			end
		else
			why = mineOk and "the game puts another block under the pointer" or "the pointer was not over that block"
		end
	end
	if entered and not keep then FIX.deleteMode(false) end
	if why then
		-- (a stop, a pause or something that lies over the plot is no fault of the Delete tool)
		if why == "stopped" or why == FIX.SHOP or why:find(FIX.OVERLAID, 1, true) then return false, why end
		-- (with `keep`, a cube that cannot be seen or reached says nothing about the Delete tool itself)
		if keep and why ~= "the Delete tool did not open" and why ~= "the block was still there after the click" then
			return false, why
		end
		FIX.eraseFails = (FIX.eraseFails or 0) + 1
		if FIX.eraseFails >= 3 then FIX.eraseBroken = true end
		return false, why
	end
	FIX.eraseFails = 0
	FIX.countMine(true)
	FIX.trace(("take out %s: %.2f s"):format(tostring(m.Name), os.clock() - began))
	return true
end

-- May this part be taken out? Only a part of your build that is not the seat and is not the right block for any spot of the
-- build being copied.
function FIX.safeToErase(m)
	local mine = current()
	if not (mine and m and m.Parent and m:IsDescendantOf(mine)) then return false end
	if m.Name == GAME.SEAT or identify(m) == GAME.SEAT then return false end
	return not FIX.fitsAny(m)
end

-- Takes out the parts that landed in the wrong spot (FIX.wrong, see FIX.arrivals). Returns how many were removed, how many
-- were kept because they are right for another spot, and the reason for the last one that would not come out.
function FIX.clear()
	local list = FIX.wrong or {}
	FIX.wrong = nil
	local gone, kept, why = 0, 0, nil
	for _, m in ipairs(list) do
		if m.Parent then
			if FIX.safeToErase(m) then
				local ok, e = FIX.erase(m)
				while not ok and paused and not cancel do -- (paused in the middle of it: the wrong block still comes out afterwards)
					FIX.io.pause()
					if not cancel then ok, e = FIX.erase(m) end
				end
				if ok then gone = gone + 1 else why = e end
			else
				kept = kept + 1
			end
		end
	end
	return gone, kept, why
end

---------------------------------------------------------------- repairing a floor before the next one goes on top
-- The lowest floor that still has a block that missed (and has not used up its repair rounds), or nil.
function FIX.lowestFailed(items)
	for _, it in ipairs(items) do
		if it.failed and (not it.state or it.state == "missed") and (FIX.repairs[it.floor] or 0) < CFG.FLOOR_REPAIRS then
			return it.floor
		end
	end
end

-- Puts every missed block of the floor back in the queue, to be placed slowly from fresh faces. False when there is none.
function FIX.repair(items, floor, report)
	FIX.repairs[floor] = (FIX.repairs[floor] or 0) + 1
	local again = 0
	for _, it in ipairs(items) do
		if it.floor == floor and it.failed and (not it.state or it.state == "missed") and not FIX.refusedOnly(it) then
			it.state, it.tries, it.failContacts, it.bridged = nil, 0, nil, nil
			it.careful = true
			again = again + 1
		end
	end
	if again > 0 then
		report[#report + 1] = ("floor %d: %d missed block(s) tried again, slowly, before the next floor goes on top (round %d)"):format(
			floor, again, FIX.repairs[floor])
	end
	return again > 0
end

-- Is everything that was marked as built on floors up to `upTo` really standing? What is not goes back in the queue (slowly).
-- Returns how many were put back.
function FIX.audit(items, upTo)
	local snap, back = snapshot(current(), true), 0
	for _, it in ipairs(items) do
		if it.floor <= upTo and (it.state == "placed" or it.state == "there") and not it.free and not it.reopened
			and not (FIX.typeLenient and FIX.typeLenient[it.name]) and not exists(snap, it) then
			it.state, it.tries, it.failContacts, it.failed, it.careful, it.reopened = nil, 0, nil, nil, true, true
			back = back + 1
		end
	end
	return back
end

-- For the last resorts, when everything else is done: a block that missed is put back as "nothing to attach to" (it gets a tower or a short path of
-- scaffold and is tried slowly), and one that nothing reached so far starts over the way a new run would (pressing Build once more used to place most
-- of those). Returns how many.
function FIX.putBack(items)
	local back = 0
	for _, it in ipairs(items) do
		if it.state == "missed" and not it.free and not FIX.refusedOnly(it) then
			it.state, it.tries, it.attempts, it.failContacts = nil, 0, 0, nil
			it.bridged, it.pathTries, it.deferrals = nil, nil, 0
			it.nested, it.nestedAt, it.careful = true, stats.placed + stats.scaffold, true
			back = back + 1
		elseif not it.state and not it.free then
			it.tries, it.attempts, it.failContacts, it.failed, it.bridged, it.pathTries = 0, 0, nil, nil, nil, nil
			it.nested, it.nestedAt, it.bare, it.bareRelaxed, it.deferrals = nil, nil, nil, nil, 0
			back = back + 1
		end
	end
	return back
end

---------------------------------------------------------------- the game's exact placement rule
-- Read from the game's block table (BlockDef) and checked against 2,196 blocks in other players' builds (every
-- anchor on the plot's grid, no two blocks ever share a cell):
--   * the pointer picks an ANCHOR CELL, the empty cell next to the face under it,
--   * the block's pivot then sits at  anchor + turn * Offset,
--   * and it fills the cells  anchor + turn * (voxel * 2.5)  for every voxel in VoxelsUsed.
-- So for every block that is not a plain one-cell box, the exact turn, cell and face to click are worked out
-- instead of searched for.

-- True if `x` is a whole number of grid cells, give or take `tol` of a cell.
function FIX.whole(x, tol)
	local r = x / CFG.GRID
	return math.abs(r - math.floor(r + 0.5)) <= tol
end

-- A spot on the cell face centred at `f` (outward normal `n`) where the pointer really lands on your block: the
-- centre when a small patch around it is all flat face, else a quarter of the face. (A triangular face has its centre
-- right on its edge, so a pointer there lands on the block or misses it depending on a pixel.)
-- Returns the spot (on the surface itself: a CompressionBlock is only 2.25 studs tall, so its top lies 0.25 below the face of its cell, and
-- the camera check asks for the exact spot) and the part that is there, or nil.
function FIX.solidSpot(f, n, mine, ray)
	local ref = math.abs(n.Y) < 0.9 and Vector3.yAxis or Vector3.xAxis
	local u = n:Cross(ref).Unit
	local v = n:Cross(u).Unit
	local function flat(p)
		local got = workspace:Raycast(p + n * 0.6, -n * 1.2, ray)
		if got and inside(got, mine) and got.Normal:Dot(n) > 0.9 and math.abs((got.Position - p):Dot(n)) < 0.3 then
			return got
		end
	end
	local function solid(p)
		local first = flat(p)
		if not first then return nil end
		for _, o in ipairs({ u * 0.3, -u * 0.3, v * 0.3, -v * 0.3 }) do
			if not flat(p + o) then return nil end
		end
		return first
	end
	local tries = {
		Vector3.zero, (u + v) * 0.7, (u - v) * 0.7, (v - u) * 0.7, -(u + v) * 0.7,
		u * 0.8, -u * 0.8, v * 0.8, -v * 0.8,
	}
	for _, o in ipairs(tries) do
		local got = solid(f + o)
		if got then return got.Position, got.Instance end
	end
end

-- MEASURED (PlaceVersion 7626, 10 of 10 tries): the game takes the cell of the block under the pointer and goes one cell on, the way the
-- surface there faces. So every surface in the neighbour's cell will do, however narrow it is (a plate on edge shows a strip of a tenth of the
-- face) and however deep in the cell it lies (a plate at the far side, the dip of a compression block).
-- `f` is the middle of the face between the neighbour's cell and the free one, `n` points at the free one. Returns the spot, the part that is
-- there and how much room there is around the spot (studs), or nil.
function FIX.cellSpot(f, n, mine, ray)
	local g = CFG.GRID
	local ref = math.abs(n.Y) < 0.9 and Vector3.yAxis or Vector3.xAxis
	local u = n:Cross(ref).Unit
	local v = n:Cross(u).Unit
	local op = OverlapParams.new()
	op.FilterType = Enum.RaycastFilterType.Include
	op.FilterDescendantsInstances = { mine }
	local parts = workspace:GetPartBoundsInBox(CFrame.new(f - n * (g / 2)), Vector3.new(g - 0.06, g - 0.06, g - 0.06), op)
	if #parts == 0 then return nil end
	local function at(a, b)
		local got = workspace:Raycast(f + u * a + v * b + n * 0.6, -n * (g + 0.5), ray)
		return got and got.Normal:Dot(n) > 0.9 and inside(got, mine) and got or nil
	end
	local function try(a, b, ra, rb)
		local got = at(a, b)
		if got and at(a + ra, b) and at(a - ra, b) and at(a, b + rb) and at(a, b - rb) then return got end
	end
	-- the middle of what each part shows of itself inside the cell, the widest first
	local spots = {}
	for _, p in ipairs(parts) do
		local d, h = p.Position - f, halfExtent(p.CFrame, p.Size)
		local function span(axis)
			local c, e = d:Dot(axis), math.abs(h.X * axis.X) + math.abs(h.Y * axis.Y) + math.abs(h.Z * axis.Z)
			local lo, hi = math.max(c - e, 0.05 - g / 2), math.min(c + e, g / 2 - 0.05)
			return (lo + hi) / 2, (hi - lo) / 2
		end
		local a, ra = span(u)
		local b, rb = span(v)
		if ra > 0.05 and rb > 0.05 then spots[#spots + 1] = { a, b, math.min(ra * 0.6, 0.3), math.min(rb * 0.6, 0.3), math.min(ra, rb) } end
	end
	table.sort(spots, function(x, y) return x[5] > y[5] end)
	for i = 1, math.min(#spots, 6) do
		local s = spots[i]
		local got = try(s[1], s[2], s[3], s[4])
		if got then return got.Position, got.Instance, s[5] end
	end
	-- (a slope or a curve: its middle may face another way while some other bit of it faces this one)
	for _, a in ipairs({ 0, 0.55, -0.55, 1, -1 }) do
		for _, b in ipairs({ 0, 0.55, -0.55, 1, -1 }) do
			local got = try(a, b, 0.15, 0.15)
			if got then return got.Position, got.Instance, 0.15 end
		end
	end
end

-- A spot to point at on the face `f` of a block of yours, so that the game picks the free cell in front of it: the middle of a flat face when
-- there is one, else any surface in that cell that faces the right way. Returns the spot, the part, and (only for the second kind) the room.
function FIX.spotOn(f, n, mine, ray)
	local point, inst = FIX.solidSpot(f, n, mine, ray)
	if point then return point, inst end
	return FIX.cellSpot(f, n, mine, ray)
end

-- How far away the camera may be for a spot with `room` studs around it, so that the pointer can be 3 pixels off and still be on it.
function FIX.viewReach(room)
	if not room or room >= 0.3 then return nil end
	local cam = workspace.CurrentCamera
	return math.max(6, room * cam.ViewportSize.Y / (6 * math.tan(math.rad(cam.FieldOfView) / 2)))
end

-- Ways to put `it` on its spot, best first. Each plan is
--   { rot, any, anchor, dir, normal, point, inst, room, attachOk }
--   rot      the turn the preview must have,
--   any      true for a cube: any turn will do,
--   anchor   centre of the cell the pointer has to select,
--   dir      from the anchor toward the cell it rests against (normal = -dir),
--   point    where to point: a spot on that cell's block, or the plot's surface,
--   room     only for a narrow or a deep spot: how much of it there is around the point,
--   attachOk the block attaches with the side that faces that neighbour.
-- nil means this block has no exact rule here (off-angle or off-grid blocks, or not in the block table): the old
-- search is used. With `prospective` the neighbour may still be empty, to say where a support would have to go.
function FIX.plans(it, mine, prospective, every)
	local def = FIX.def(it.name)
	local zone = activeZone
	if not def or not zone or (it.free and not it.scaffold) or it.loose or not it.target or not it.off then return nil end
	local S = FIX.cellMap(mine)
	local version = S and S.version or 0
	if not prospective and it.planStamp == version and it.planCache then return it.planCache end

	local g = CFG.GRID
	local top = plotTop(zone)
	local want = rotOf(it.target)
	local star = it.target.Position - want:VectorToWorldSpace(def.offset) -- the anchor the original block had
	local _, _, _, off = FIX.cellAt(zone, star)
	if off > 0.12 then return nil end -- its anchor is not on this plot's grid, so the rule cannot place it exactly
	local rots = { want }
	if not def.plain then
		for _, r in ipairs(CARDINALS) do
			if not sameRot(r, want) and rotOk(it, r) then rots[#rots + 1] = r end
		end
	end
	local ray = rayParams()
	local offset = it.off.Position

	-- what is in the cell at `c`: true when it is inside the plot, above the ground and empty, else false and the block of yours that is there
	local function cellFree(c)
		local lc = zone.CFrame:PointToObjectSpace(c)
		if c.Y - g / 2 < top - 0.3
			or math.abs(lc.X) + g / 2 > zone.Size.X / 2 + 0.2 or math.abs(lc.Z) + g / 2 > zone.Size.Z / 2 + 0.2 then
			return false
		end
		if not S then return true end
		local i, j, k = FIX.cellAt(zone, c)
		local e = S.cells[FIX.cellKey(i, j, k)]
		return e == nil, e
	end
	local function whole3(v)
		return math.abs(v.X - math.floor(v.X + 0.5)) < 0.08 and math.abs(v.Y - math.floor(v.Y + 0.5)) < 0.08
			and math.abs(v.Z - math.floor(v.Z + 0.5)) < 0.08
	end

	local plans = {}
	for ri, R in ipairs(rots) do
		local pivot = it.center - R:VectorToWorldSpace(offset) -- where the pivot must be for the box to be where it is
		local A = pivot - R:VectorToWorldSpace(def.offset)
		if whole3((A - star) / g) then
			local free = true
			for _, v in ipairs(def.voxels) do
				if not cellFree(A + R:VectorToWorldSpace(v * g)) then free = false break end
			end
			if free then
				-- MEASURED (7632, the large and the huge rocket engine turned four ways): a block that has cells of its own under its anchor does not
				-- go into the ground, the game lifts it until it stands on it. The anchor is that many cells over the one the pointer is on.
				local low = 0
				for _, v in ipairs(def.voxels) do low = math.min(low, R:VectorToWorldSpace(v).Y) end
				for di, dir in ipairs(DIRS) do
					local n = -dir
					local point, inst, room
					local onGround = dir.Y < -0.5 and math.abs(A.Y + low * g - g / 2 - top) < 0.3
					if prospective then
						if not onGround and cellFree(A + dir * g) then point, inst = A + dir * (g / 2), false end
					elseif onGround then
						point, inst = Vector3.new(A.X, top, A.Z), zone
					elseif mine then
						local _, there = cellFree(A + dir * g)
						if there then point, inst, room = FIX.spotOn(A + dir * (g / 2), n, mine, ray) end
					end
					if point then
						local ok = #def.sides == 0
						for _, s in ipairs(def.sides) do
							if R:VectorToWorldSpace(s):Dot(dir) > 0.99 then ok = true break end
						end
						plans[#plans + 1] = {
							rot = R, any = def.plain or nil, anchor = A, dir = dir, normal = n, point = point, inst = inst, attachOk = ok, room = room,
							rank = (ri == 1 and 0 or 100) + (ok and 0 or 20) + (room and 10 or 0) + di,
						}
					end
				end
			end
		end
	end
	table.sort(plans, function(a, b) return a.rank < b.rank end)
	if every then return plans end -- (planning a tower: any side will do, the game does not check which side attaches)
	-- a plan that attaches with a side the block really attaches with is better than any that does not
	local good = {}
	for _, p in ipairs(plans) do
		if p.attachOk then good[#good + 1] = p end
	end
	if #good > 0 then plans = good end
	while #plans > 6 do table.remove(plans) end
	if not prospective then it.planStamp, it.planCache = version, plans end
	return plans
end

-- The plans as faces to click, shaped like the hits `surfaces` finds. nil when the block has no exact rule.
-- `held` is how the preview in your hand is turned: a block that looks the same turned another way goes in as it is, without a turn.
function FIX.planHits(it, mine, held)
	local plans = FIX.plans(it, mine)
	if not plans then return nil end
	local hits, turned = {}, {}
	for _, p in ipairs(plans) do
		local list = held and not p.any and not sameRot(p.rot, held) and turned or hits
		list[#list + 1] = { Position = p.point, Normal = p.normal, Instance = p.inst, plan = p }
	end
	for _, h in ipairs(turned) do hits[#hits + 1] = h end
	return hits
end
-- Can the first of these faces be clicked with the preview turned the way it is now?
function FIX.asHeld(it, hits, held)
	local first = hits and hits[1]
	local plan = type(first) == "table" and first.plan or nil
	if held == nil then return true end
	if plan then return plan.any or sameRot(plan.rot, held) end
	return rotOk(it, held)
end

-- A scaffold tower whose top fills the cell this block would rest against, so that its exact plan has a face to
-- click. `solid` is every box a new tower must stay out of. Returns the tower, or nil.
function FIX.towerFor(it, mine, zone, solid)
	local cands = FIX.plans(it, mine, true, true)
	if not cands then return nil end
	-- A column straight under the block first. MEASURED with a seat two cells tall: placed against the side of a column
	-- that stops at the seat's first cell, the preview lands a whole cell lower (the game keeps both of its cells
	-- against the column). Under the block there is nothing to shift along.
	table.sort(cands, function(a, b)
		local da, db = a.dir.Y < -0.5, b.dir.Y < -0.5
		if da ~= db then return da end
		return a.rank < b.rank
	end)
	local g = CFG.GRID
	local def = FIX.def(it.name)
	local cellHalf = Vector3.new(g / 2 - 0.1, g / 2 - 0.1, g / 2 - 0.1)
	-- everything a new tower has to stay out of: all the boxes except the block it is for
	local others = {}
	for _, other in ipairs(solid) do
		if other ~= it then others[#others + 1] = other end
	end
	for _, c in ipairs(cands) do
		local cell = c.anchor + c.dir * g
		local usable = true
		-- the cell it rests against cannot be one the block itself fills
		for _, v in ipairs(def and def.voxels or {}) do
			if (c.anchor + c.rot:VectorToWorldSpace(v * g) - cell).Magnitude < g / 2 then usable = false break end
		end
		for _, other in ipairs(others) do
			if not usable then break end
			if overlaps(cell, cellHalf, other.center, other.half) then usable = false end
		end
		if usable then
			-- A column beside the block reaches the top of the highest cell the block fills, so that the block is held
			-- along its whole height (see above).
			local top = cell.Y + g / 2
			if c.dir.Y > -0.5 then
				for _, v in ipairs(def and def.voxels or {}) do
					top = math.max(top, (c.anchor + c.rot:VectorToWorldSpace(v * g)).Y + g / 2)
				end
			end
			local proxy = {
				name = it.name, center = cell + Vector3.new(0, g, 0), half = Vector3.new(g / 2, g / 2, g / 2),
				bottom = top,
			}
			local tower = planTower(proxy, zone, others, rotOf(zone.CFrame))
			if tower and #tower > 0 then return tower end
		end
	end
end

-- MEASURED with beams of seven cells (PlaceVersion 7626, some ninety readings): a block longer than one cell does not always go where the cell
-- under the pointer says. When it would touch just one other block there, and a cell further along its own length it would touch a second one as
-- well (one that stands a cell away from its end, or beside or under the cell next to its end), the game puts it a cell over, against that one.
-- When that is so at both ends it stays in the middle. The game then keeps it that cell over, also at the next spots, for as long as the same
-- block is in the hand and is not turned, until a spot calls for something else.
-- It never depends on where inside the cell the pointer is, but pointing at the cell that many cells over brings the block to its spot.

-- How far over the face the preview came out: `err` (plan minus preview) when that is a whole number of cells along the face, else nil.
function FIX.cellsOver(normal, err)
	local g = CFG.GRID
	if math.abs(err:Dot(normal)) > 0.4 then return nil end
	local ref = math.abs(normal.Y) < 0.9 and Vector3.yAxis or Vector3.xAxis
	local u = normal:Cross(ref).Unit
	local v = normal:Cross(u).Unit
	local shift = Vector3.zero
	for _, axis in ipairs({ u, v }) do
		local d = err:Dot(axis)
		local k = math.floor(d / g + 0.5)
		if math.abs(d - k * g) > 0.4 or math.abs(k) > 3 then return nil end
		shift = shift + axis * (k * g)
	end
	return shift.Magnitude >= g - 0.4 and shift or nil
end

-- The spot to point at on the cell of a face whose middle is `cell` (on the ground, for a plan that has the block on the ground), or nil when
-- there is nothing to point at.
function FIX.faceSpot(plan, cell, normal)
	local zone = activeZone
	if zone and plan.inst == zone then
		local lc = zone.CFrame:PointToObjectSpace(cell)
		if math.abs(lc.X) < zone.Size.X / 2 - 0.5 and math.abs(lc.Z) < zone.Size.Z / 2 - 0.5 then return cell end
		return nil
	end
	local mine = current()
	return mine and FIX.spotOn(cell, normal, mine, rayParams()) or nil
end

-- Points at the exact face a plan names, turns the block the way the plan says, and clicks once the preview
-- really sits on the block's spot. Nothing is searched for: if the preview is somewhere else, it gives up and the
-- next face (or the old search) takes over.
function FIX.placeExact(it, hit)
	local plan = hit.plan
	local normal, point = plan.normal, plan.point
	local h = it.half
	local depth = 2 * (math.abs(normal.X) * h.X + math.abs(normal.Y) * h.Y + math.abs(normal.Z) * h.Z)
	it.wantRot = not plan.any and plan.rot or nil
	FIX.trace(("  exact plan: anchor=(%s) face=(%s) normal=(%.0f,%.0f,%.0f) attach-side=%s%s%s"):format(
		vec(plan.anchor), vec(point), normal.X, normal.Y, normal.Z, tostring(plan.attachOk), plan.room and (" room=%.2f"):format(plan.room) or "",
		plan.any and "" or (" turn up=(%s) look=(%s)"):format(vec(plan.rot.UpVector), vec(plan.rot.LookVector))))

	local reach = FIX.viewReach(plan.room)
	local cf = FIX.keepView(point, normal, reach) or faceView(point, normal, depth, nil, reach)
	if not cf then return false, "the camera could not see the face" end
	aimAt(cf, point)
	local turned, whyTurn = orient(it, hit, cf)
	if not turned then return false, whyTurn end

	local function lined(cf) return rotOk(it, cf) and aimed(it, cf, (cf * it.off).Position) end
	local near = FIX.sureShot(it) and function(cf) return rotOk(it, cf) and ((cf * it.off).Position - it.center).Magnitude or nil end or nil
	local badView, closest, fresh, off = {}, math.huge, false, 0
	-- where the pointer really goes (a spot on the face cell, or on the ground), the middle of that face cell, how many
	-- times it was moved over, and the cells it has been on
	local aim, cell, moved = point, point, 0
	if plan.inst ~= activeZone then cell = plan.anchor + plan.dir * (CFG.GRID / 2) end
	local home, missing = cell, nil -- (missing: where a surface would have to be to point at)
	if FIX.over and not plan.any then -- (the last one of these was kept some cells over by the game, and so is this one, most likely)
		local spot = math.abs(FIX.over:Dot(normal)) < 0.1 and FIX.faceSpot(plan, cell + FIX.over, normal)
		if spot then cell, aim = cell + FIX.over, spot end
	end
	local been = { [cellKey(cell)] = true }
	local function shoot(p)
		FIX.over = (cell - home).Magnitude > 0.1 and cell - home or nil
		return FIX.commit(it, p)
	end
	for round = 1, 6 do
		if cancel or skip or paused then return false, "skipped" end
		local viewIdx
		cf = nil
		if not fresh then cf = FIX.keepView(aim, normal, reach) end
		if not cf then cf, viewIdx = faceView(aim, normal, depth, badView, reach) end
		fresh = false
		if not cf then return false, "the camera could not see the face" end
		local p = aimAt(cf, aim)
		local g, gcf, shot = FIX.settle(it.name, lined, near)
		if not g then
			task.wait(0.15)
			g, gcf = FIX.settle(it.name, lined)
		end
		if not g then return false, "the preview disappeared" end
		if shot then
			g, gcf, shot = FIX.recheck(it.name, gcf, lined, near)
			if g == false then return false, FIX.BEHIND end
			if g and (shot or lined(gcf)) then
				FIX.trace(("  exact shot: %.2f studs to go, cam=[%s] settle=%.2fs"):format(near(gcf) or 0, tostring(FIX.lastView), FIX.lastSettle or 0))
				return shoot(p)
			end
		elseif not rotOk(it, gcf) then
			-- the turn did not stay: turn it again, then read it again
			local again, whyAgain = orient(it, hit, cf)
			if not again then return false, whyAgain end
		else
			local centre = (gcf * it.off).Position
			local err = it.center - centre
			closest = math.min(closest, err.Magnitude)
			FIX.trace(("  exact read %d: err=(%.2f,%.2f,%.2f) cam=[%s] settle=%.2fs"):format(
				round, err.X, err.Y, err.Z, tostring(FIX.lastView), FIX.lastSettle or 0))
			if aimed(it, gcf, centre) then
				g, gcf = FIX.recheck(it.name, gcf, lined) -- once more after it has sat still
				if g == false then return false, FIX.BEHIND end
				if g and lined(gcf) then
					if it.free then it.target, it.center = gcf, (gcf * it.off).Position end
					return shoot(p)
				end
			else
				-- A block longer than one cell can come out whole cells along the face from the plan (see above). Pointing at the face
				-- cell that many cells over moves the preview by exactly that much, so this is tried
				-- (twice at most, and never on a cell it has already been on) before the reading is believed.
				local shift = FIX.cellsOver(normal, err)
				local spot = shift and moved < 2 and not been[cellKey(cell + shift)] and FIX.faceSpot(plan, cell + shift, normal)
				if spot then
					cell, aim = cell + shift, spot
					been[cellKey(cell)] = true
					moved = moved + 1
					FIX.trace(("  off by whole cells along the face: pointing at the cell that far over, (%s)"):format(vec(spot)))
				else
					missing = shift and cell + shift + plan.dir * (CFG.GRID / 2) or nil
					off = off + 1
					if off >= 2 then break end
					if viewIdx then badView[viewIdx] = true end
					fresh = true -- one more reading from a freshly chosen camera before believing it
				end
			end
		end
	end
	it.gapAt = missing
	return false, ("the preview did not land on the spot (closest %.2f studs)%s"):format(closest, missing and FIX.WHOLE_OFF or "")
end

-- Look head-on at the face, rotate if needed, then find the cell that makes the preview land on the block's spot:
--   1. work out the corner cell the block needs (see the note at the top), keep only cells with a surface,
--   2. rest the mouse in the middle of the best cell, read where the preview really snapped,
--   3. if it is a whole number of cells off, aim exactly that far over (only onto cells that have a surface),
--   4. if it is off by a half cell, turn the block to an equivalent orientation that snaps to the other side,
--   5. otherwise try the next nearest cell. At most CFG.MAX_MOVES mouse moves are made on a face.
--   6. from the third try on (CFG.SLACK_AFTER) the nearest spot the grid allows is used if no exact one exists.
function FIX.placeCore(it, hit)
	if type(hit) == "table" and hit.plan then return FIX.placeExact(it, hit) end -- (a RaycastResult has no `plan`)
	local normal = hit.Normal
	local base = it.center - normal * (it.center - hit.Position):Dot(normal) -- block centre dropped onto the face
	local h = it.half
	local depth = 2 * (math.abs(normal.X) * h.X + math.abs(normal.Y) * h.Y + math.abs(normal.Z) * h.Z)
	local K = Vector3.new((it.dims.X - CFG.GRID) / 2, (it.dims.Y - CFG.GRID) / 2, (it.dims.Z - CFG.GRID) / 2)
	local reach = math.min(8, math.ceil(math.max(it.dims.X, it.dims.Y, it.dims.Z) / CFG.GRID) + 1)

	local cells = FIX.faceCells(base, normal, hit, reach)
	if #cells == 0 then return false, "no grid cell on that face has a surface under it" end
	local valid = {}
	for _, c in ipairs(cells) do valid[c.key] = c end

	local guess = base
	local function resort(rot)
		local corner = rot:VectorToWorldSpace(K)
		corner = corner - normal * corner:Dot(normal)
		guess = base - corner
		table.sort(cells, function(a, b) return (a.point - guess).Magnitude < (b.point - guess).Magnitude end)
	end
	resort(rotOf(it.target))

	local cf, first
	for _, c in ipairs(cells) do
		cf = faceView(c.point, normal, depth)
		if cf then first = c break end
	end
	if not first then return false, "the camera could not see the spot" end
	aimAt(cf, first.point)
	local turned, whyTurn = orient(it, hit, cf)
	if not turned then return false, whyTurn end
	do
		local g0 = ghost(it.name)
		if g0 then resort(rotOf(g0:GetPivot())) end
	end

	local point = cells[1].point
	local tried, sigs = {}, {}
	local moves, flips, closest, reoriented = 0, 0, math.huge, false
	local closestWhole = false -- was the closest reading a whole number of cells from the spot (at least one cell)?
	local badView, wrongTries, viewIdx = {}, 0, nil
	local slack = (it.attempts or 0) >= CFG.SLACK_AFTER
	local lined -- (a block that may land anywhere near its spot is read where it stops, because its spot is then moved there)
	if not (it.free or it.loose) then
		lined = function(cf) return rotOk(it, cf) and aimed(it, cf, (cf * it.off).Position) end
	end
	local best
	local fresh = false

	local function advance(predicted)
		if predicted then
			local key = cellKey(cellPoint(predicted, normal))
			local c = valid[key]
			if c and not tried[key] then return c.point end
		end
		for _, c in ipairs(cells) do
			if not tried[c.key] then return c.point end
		end
	end

	while moves < CFG.MAX_MOVES do
		if cancel or skip or paused then return false, "skipped" end
		local pointKey = cellKey(point)
		tried[pointKey] = true
		viewIdx, cf = nil, nil
		if not fresh then cf = FIX.keepView(point, normal) end
		if not cf then cf, viewIdx = faceView(point, normal, depth, badView) end
		fresh = false
		if not cf then
			point = advance()
			if not point then break end
			continue
		end
		moves = moves + 1
		local p = aimAt(cf, point)
		local g, gcf = FIX.settle(it.name, lined)
		if not g then
			task.wait(0.15)
			g, gcf = FIX.settle(it.name, lined)
		end
		if not g then return false, "the preview disappeared" end
		if not rotOk(it, gcf) then
			if reoriented then return false, "the preview would not stay rotated" end
			reoriented = true
			local again, whyAgain = orient(it, hit, cf)
			if not again then return false, whyAgain end
			moves = moves - 1 -- same spot again, not a new move
			tried[pointKey] = nil
			continue
		end

		-- Work out the centre from the pivot: the preview's own bounding box includes its SelectionBoxPart.
		local centre = (gcf * it.off).Position
		local err = it.center - centre
		if err.Magnitude < closest then
			closestWhole = err.Magnitude > CFG.GRID * 0.8 and wholeCells(err.X) and wholeCells(err.Y) and wholeCells(err.Z)
		end
		closest = math.min(closest, err.Magnitude)
		FIX.trace(("  move %d cell=%s cam=[%s] err=(%.2f,%.2f,%.2f) along-normal=%.2f settle=%.2fs"):format(moves, cellKey(point),
			tostring(FIX.lastView), err.X, err.Y, err.Z, err:Dot(normal), FIX.lastSettle or 0))
		if aimed(it, gcf, centre) then
			g, gcf = FIX.recheck(it.name, gcf, lined) -- check again once it has sat still
			if g == false then return false, FIX.BEHIND end
			if g and rotOk(it, gcf) and aimed(it, gcf, (gcf * it.off).Position) then
				if it.free or it.loose then it.target, it.center = gcf, (gcf * it.off).Position end
				return FIX.commit(it, p)
			end
			tried[pointKey] = nil -- it moved while settling: measure again at the same spot
			continue
		end

		-- Not lined up. Which way is the error?
		local errN = err:Dot(normal) -- along the face's normal: the preview always sits flush against the face
		local plane = err - normal * errN
		if not (it.free or it.loose) and math.abs(errN) > 0.6 then
			-- the mouse may not have been over this face at all: look again from another distance before believing it
			if wrongTries < CFG.WRONG_SIDE_RETRIES then
				wrongTries = wrongTries + 1
				if viewIdx then badView[viewIdx] = true end
				fresh = true -- one more reading from a freshly chosen camera
				tried[pointKey] = nil
				continue
			end
			return false, ("wrong side of this face (closest %.2f studs)"):format(closest)
		end
		sigs[latticeSig(it, rotOf(gcf))] = true
		if math.abs(errN) < 0.3 and plane.Magnitude <= CFG.SLACK_TOL and (not best or plane.Magnitude < best.err) then
			best = { point = point, err = plane.Magnitude }
		end
		if plane.Magnitude > 0.5 and wholeCells(plane.X) and wholeCells(plane.Y) and wholeCells(plane.Z) then
			-- a whole number of grid cells away: aim exactly that far over, if there is a surface there
			point = advance(point + plane)
		elseif it.anyRot and flips < 3 then
			-- off by a half cell: the same block turned the other way snaps to the other side of the grid line
			flips = flips + 1
			local ok = orient(it, hit, cf, function(rot) return not sigs[latticeSig(it, rot)] end)
			if not ok then break end
			local g2 = ghost(it.name)
			if g2 then resort(rotOf(g2:GetPivot())) end
			tried = {}
			point = cells[1].point
		else
			point = advance()
		end
		if not point then break end
	end

	-- Last resort: no exact spot on this face, so use the nearest one the grid allows (never off the face).
	if slack and best and not (cancel or skip or paused) then
		if not FIX.land() then return false, FIX.BEHIND end
		cf = faceView(best.point, normal, depth)
		if cf then
			local p = aimAt(cf, best.point)
			local g, gcf = FIX.settle(it.name)
			if gcf and rotOk(it, gcf) then
				local e = it.center - (gcf * it.off).Position
				local en = e:Dot(normal)
				if math.abs(en) < 0.3 and (e - normal * en).Magnitude <= CFG.SLACK_TOL then
					it.slack = true -- a nearest-spot placement is not judged against the exact spot
					local ok, why = FIX.commit(it, p)
					if ok then it.target, it.center = gcf, (gcf * it.off).Position else it.slack = nil end
					return ok, why
				end
			end
		end
	end
	return false, ("the preview never lined up (closest %.2f studs)%s"):format(closest, closestWhole and FIX.WHOLE_OFF or "")
end

local function place(it, hit)
	FIX.trace(("PLACE %s dims=(%.2f,%.2f,%.2f) normal=(%.0f,%.0f,%.0f) attempt=%d"):format(it.name, it.dims.X, it.dims.Y, it.dims.Z,
		hit.Normal.X, hit.Normal.Y, hit.Normal.Z, it.attempts or 0))
	local fine, ok, why = xpcall(FIX.placeCore, function(e) return tostring(e) .. "\n" .. debug.traceback() end, it, hit)
	it.wantRot = nil -- the turn a plan asked for only lasts for that one try
	if not fine then
		FIX.trace("  -> ERROR: " .. tostring(ok):match("^[^\n]*"))
		error(ok, 0)
	end
	FIX.trace(("  -> %s%s"):format(ok and "PLACED" or "MISS: ", ok and "" or tostring(why)))
	return ok, why
end

-- The next block on the lowest unfinished floor that has something to attach to.
-- On that floor, the block type already in your hand goes first, and of those one that is already turned the way the preview in
-- your hand is (so the preview is not turned back and forth between blocks of the same kind).
-- When another kind has to be picked, one that is close in the build menu goes first: `near(name)` says how close (see FIX.pickNear). (Tried on
-- 31 saved builds with 20,492 blocks: counting first which kind can be finished on the floor saves 2 % of the picks, so that is not done.)
-- `look(it, eligible)` is asked about every block not yet done: it may mark it as already there, and for an eligible one returns the
-- faces it can be placed against (or nil).
-- With `choose` a few blocks that need nothing but the click are collected, and choose(list of { it, hits }) says which one goes first.
FIX.CHOICE = 8
function FIX.pickNext(items, held, heldRot, look, near, choose)
	local best, bestHits, bestNear = nil, nil, -1
	local turned, turnedHits -- (the first block of the held type that needs the preview turned)
	local ready = {}
	local function asHeld(it, hits)
		if hits then return FIX.asHeld(it, hits, heldRot) end
		return heldRot == nil or rotOk(it, heldRot)
	end
	for _, it in ipairs(items) do
		local first = ready[1] and ready[1][1] or best or turned
		if first and it.floor ~= first.floor then break end
		if not it.state then
			local mine, closer = it.name == held, 0
			local eligible
			if ready[1] then
				eligible = mine and asHeld(it)
			else
				if not mine and near and not turned and bestNear < 2 then closer = near(it.name) end
				eligible = not turned and (mine or closer > bestNear) or turned ~= nil and mine and asHeld(it)
			end
			local hits = look(it, eligible)
			if eligible and hits and #hits > 0 then
				if mine then
					if asHeld(it, hits) then
						if not choose then return it, hits end
						ready[#ready + 1] = { it, hits }
						if #ready >= FIX.CHOICE then break end
					end
					turned, turnedHits = turned or it, turnedHits or hits
				else
					best, bestHits, bestNear = it, hits, closer
				end
			end
		end
	end
	if ready[1] then
		local r = ready[#ready > 1 and choose(ready) or 1]
		return r[1], r[2]
	end
	if turned then return turned, turnedHits end
	return best, bestHits
end

-- Of a few blocks that could go next: one that the camera can see from where it is now (only the pointer has to move then), and of those the
-- one closest to the last block placed.
function FIX.closest(ready)
	local last, best, bestScore = FIX.lastSpot, 1, math.huge
	for i, r in ipairs(ready) do
		local hit = r[2][1]
		local plan = type(hit) == "table" and hit.plan or nil -- (a RaycastResult has no `plan`)
		local score = last and (r[1].center - last).Magnitude or i
		if view and not FIX.keepView(hit.Position, hit.Normal, plan and FIX.viewReach(plan.room)) then score = score + 1000 end
		if not FIX.aimAhead(r[1]) then score = score + 100 end -- (it would have to wait for the last one to arrive)
		if score < bestScore - 0.01 then best, bestScore = i, score end
	end
	return best
end

-- Is the preview in the hand (`held`) already turned the way this block needs it for the face it is going to be clicked on?
function FIX.turnedFor(it, hits, held)
	local ok, fine = pcall(function() return FIX.asHeld(it, hits, rotOf(held:GetPivot())) end)
	return ok and fine
end

-- A block that missed before is skipped until a new block has been placed touching it.
local function nextBlock(items, mine, held, relaxed)
	local S = mine and FIX.look(mine) or nil
	local slot = relaxed and "bareRelaxed" or "bare"
	local g = held and ghost(held)
	local okR, heldRot = pcall(function() return g and rotOf(g:GetPivot()) end)
	if not okR then heldRot = nil end
	local slice = os.clock()
	return FIX.pickNext(items, held, heldRot, function(it, eligible)
		if not eligible then return nil end -- (looked at when its turn comes)
		if S and exists(S.snap, it) then
			it.state = "there"
			return nil
		end
		if it.tries >= CFG.TRIES_PER_BLOCK then return nil end
		if it.nestedAt and it.nestedAt == stats.placed + stats.scaffold then return nil end
		if it.overNear then
			if it.overNear == FIX.around(it) then return nil end
			it.overNear = nil
		end
		local touch, near, fresh = 0, 0, false
		if S then touch, near, fresh = FIX.contacts(S, it) end
		if it.failContacts and touch <= it.failContacts then return nil end
		-- Nothing to place it against the last time, and the same blocks next to it as then: the answer is still the same.
		-- (Looking for its faces takes some thirty rays, and a floor can have hundreds of blocks that wait for a neighbour.)
		local key = near * 1024 + math.min(it.attempts or 0, 7) * 64 + (it.nested and 32 or 0) + (it.towered and 16 or 0)
			+ ((it.deferrals or 0) > 0 and 8 or 0)
		if it[slot] == key then return nil end
		if os.clock() - slice > 0.05 then -- looking at many blocks at once must not freeze the game
			task.wait()
			slice = os.clock()
		end
		local hits = surfaces(mine, it, relaxed, heldRot)
		it[slot] = #hits == 0 and not fresh and key or nil -- (the parts of a block that has just arrived may not all be there yet)
		return hits
	end, held and function(name) return FIX.pickNear(held, name) end, FIX.pace.watch and FIX.closest or nil)
end

---------------------------------------------------------------- pause and resume
local savedCamType, savedCamSubject

local function holdCamera()
	local cam = workspace.CurrentCamera
	savedCamType, savedCamSubject = cam.CameraType, cam.CameraSubject
	view = cam.CFrame
	RunService:BindToRenderStep(BIND, Enum.RenderPriority.Camera.Value + 1, function()
		cam.CameraType = Enum.CameraType.Scriptable
		cam.CFrame = view
	end)
end

local function releaseCamera()
	pcall(function() RunService:UnbindFromRenderStep(BIND) end)
	if savedCamType then
		local cam = workspace.CurrentCamera
		cam.CameraType, cam.CameraSubject = savedCamType, savedCamSubject
		savedCamType = nil
	end
end

-- Waits here while paused with the camera handed back, then takes it again after a short countdown.
local function waitWhilePaused()
	if not paused then return end
	local began = os.clock() -- (the time spent paused is kept, so that the time left does not count it)
	FIX.leaveDelete() -- (you have the mouse now: a click of yours must not delete a block)
	releaseCamera()
	FIX.searchClear()
	while paused and not cancel do
		keepIdentity(); hud.Text = "Paused. Home goes on"
		while paused and not cancel do task.wait(0.1) end
		for i = 3, 1, -1 do
			if paused or cancel then break end
			keepIdentity(); hud.Text = "Going on in " .. i .. ". Keep your mouse still"
			task.wait(1)
		end
	end
	FIX.pausedTotal = (FIX.pausedTotal or 0) + (os.clock() - began)
	FIX.stand = nil -- (what stands on your plot is read from the beginning again: you may have changed something)
	if cancel then return end
	holdCamera()
	local container = menuParts()
	if container and not menuShown(container) then
		tap(CFG.BUILD_TOOL_KEY) -- you may have switched tools while paused
		task.wait(0.5)
	end
end

local function togglePause()
	if not running then return end
	keepIdentity()
	paused = not paused
	if paused then pauses = pauses + 1 end
	FIX.ui.pauseLook()
	skipB.Visible = not paused
end

---------------------------------------------------------------- one block
-- Something landed in the wrong spot. It comes out (only a part this click made, and never one that is right for another spot of the
-- build), then the block it was meant to be is placed again, slowly. Returns "wrong", what happened, and whether the spot is clear again.
function FIX.takeOut()
	FIX.placing = false -- (taking a block out keeps its own timing)
	local gone, kept, why = FIX.clear()
	if gone > 0 then return "wrong", "landed in the wrong spot and was removed", true end
	if kept > 0 then return "wrong", "landed on another spot of the build that it fits, so it stays there", true end
	return "wrong", "landed in the wrong spot and could not be removed (" .. tostring(why) .. ")", false
end

-- Picks the block in the menu and places it on the first surface that works.
-- Returns "placed", "missed", "wrong", "nopick", "skipped", "cancel", "paused" or "unattached", plus the reason for a miss.
-- "wrong" = the block landed in the wrong spot; what landed has been taken out again (third value true) or could not be.
-- "again" = nothing was clicked, because the block before this one did not arrive the way it should (FIX.falls says how).
-- On every later try of the same block the list of faces starts from a different one.
local function tryBlock(it, hits, label)
	local pausesBefore = pauses
	if paused then return "paused" end
	hits = hits or surfaces(current(), it, true)
	if #hits == 0 then return "unattached", "nothing to attach it to" end
	local turn = ((it.attempts or 0) + (it.wrongs or 0)) % #hits
	if turn > 0 then
		local rotated = {}
		for i = 1, #hits do rotated[i] = hits[(i - 1 + turn) % #hits + 1] end
		hits = rotated
	end
	skip, it.gapAt = false, nil
	if not hold(it.name) then
		if cancel then return "cancel" end
		if paused or pauses ~= pausesBefore then return "paused" end
		if skip then return "skipped" end
		return "nopick", lastPickWhy or "unknown"
	end
	keepIdentity(); hud.Text = label
	local success, failure = false, nil
	local stop = os.clock() + CFG.PLACE_BUDGET
	local over = {} -- the faces where the game puts this block whole cells over: it does that whichever way round the block is held
	for _, hit in ipairs(hits) do
		-- the first face is always tried; more faces only while there is time left
		if cancel or skip or paused or (failure and os.clock() > stop) then break end
		local plan = type(hit) == "table" and hit.plan or nil -- (a RaycastResult has no `plan`)
		local face = plan and cellKey(plan.anchor + plan.dir * (CFG.GRID / 2))
		if not (face and over[face]) then
			success, failure = place(it, hit)
			if success or failure == FIX.WRONG or failure == FIX.BEHIND then break end -- (a wrong block has to come out before anything else is tried)
			if face and FIX.wholeOff(failure) then over[face] = true end
		end
	end
	if success then return "placed" end
	if failure == FIX.WRONG then return FIX.takeOut() end
	if failure == FIX.BEHIND then return "again" end
	if cancel then return "cancel" end
	if paused or pauses ~= pausesBefore then return "paused" end
	if skip then return "skipped" end
	return "missed", failure
end

-- tryBlock, but a pause is waited out and the same block is then done again from the start.
-- A block marked `careful` (it was wrong or missed before) is placed at the careful pace, never faster than the speed picked.
local function attempt(it, hits, label)
	FIX.pace = FIX.blockPace(it)
	FIX.placing, FIX.aimedAt = true, nil
	local ok, status, failure, cleared = pcall(function()
		while true do
			local status, failure, cleared = tryBlock(it, hits, label)
			if status ~= "paused" then return status, failure, cleared end
			waitWhilePaused()
			if cancel then return "cancel" end
			-- things may have changed while paused: the block may be there now, and the old surfaces may be gone
			if exists(snapshot(current()), it) then return "placed" end
			hits = nil
		end
	end)
	FIX.placing = false
	FIX.pace = FIX.basePace() -- (what the speed setting asks for now: right also when the speed button was used in the middle of this block)
	if not ok then error(status, 0) end
	return status, failure, cleared
end

---------------------------------------------------------------- skies and the gallery
-- Every build is shown in a piece of sky, as on the website: a time of day that its colours stand out from. (The same rule as there, web/lib/sky.ts.)
FIX.SKIES = { -- the sky from top to bottom, the ground from the line to the bottom, the number behind the build
	noon = { up = 0x0B74DC, mid = 0x49ABF6, low = 0xC4E9FF, ground = 0x2B78BD, deep = 0x134A8C, number = 0xFFD54A },
	gold = { up = 0xE4652F, mid = 0xFFA64F, low = 0xFFE6A8, ground = 0xB45541, deep = 0x742F43, number = 0xFFF2CC },
	rose = { up = 0x4F73EE, mid = 0xBD80E0, low = 0xFFA99C, ground = 0xA05EB3, deep = 0x5A40A0, number = 0xFFD54A },
	dusk = { up = 0x32238C, mid = 0x9F4AAE, low = 0xFF8D80, ground = 0x72368C, deep = 0x3A2672, number = 0xFFC19C },
	night = { up = 0x0B1046, mid = 0x2A40AA, low = 0x7C93F0, ground = 0x222B7C, deep = 0x11164D, number = 0xA9C0FF },
	lagoon = { up = 0x077087, mid = 0x39B8AA, low = 0xD3F6C8, ground = 0x1A7F80, deep = 0x0D4F62, number = 0xECFCC2 },
}
do
	-- a colour as brightness and two tint numbers, spaced the way eyes see it
	local function lab(n)
		local r, g, b = FIX.colRGB(n)
		local function lin(v) v = v / 255 return v <= 0.04045 and v / 12.92 or ((v + 0.055) / 1.055) ^ 2.4 end
		r, g, b = lin(r), lin(g), lin(b)
		local l, m, s = (0.4122 * r + 0.5363 * g + 0.0515 * b) ^ (1 / 3), (0.2119 * r + 0.6807 * g + 0.1074 * b) ^ (1 / 3), (0.0883 * r + 0.2817 * g + 0.63 * b) ^ (1 / 3)
		return { 0.2105 * l + 0.7936 * m - 0.0041 * s, 1.978 * l - 2.4286 * m + 0.4506 * s, 0.0259 * l + 0.7828 * m - 0.8087 * s }
	end
	local behind = {} -- (what is right behind the build)
	for name, s in pairs(FIX.SKIES) do
		local a, b = lab(s.mid), lab(s.low)
		behind[name] = { a[1] * 0.6 + b[1] * 0.4, a[2] * 0.6 + b[2] * 0.4, a[3] * 0.6 + b[3] * 0.4 }
	end
	-- The sky for a build: `colors` = { { colour, share in percent }, ... }, `seed` = any whole number (of the skies that fit it takes one).
	function FIX.skyOf(colors, seed)
		local list = {}
		for name, b in pairs(behind) do
			local sum = 0
			for _, c in ipairs(colors) do
				local a = lab(c[1])
				sum = sum + c[2] / 100 * math.min(0.5, math.sqrt((a[1] - b[1]) ^ 2 + ((a[2] - b[2]) * 2.2) ^ 2 + ((a[3] - b[3]) * 2.2) ^ 2))
			end
			list[#list + 1] = { name = name, sum = sum }
		end
		table.sort(list, function(a, b)
			if a.sum ~= b.sum then return a.sum > b.sum end
			return a.name < b.name
		end)
		local good = 0
		for i, e in ipairs(list) do if e.sum > list[1].sum * 0.72 then good = i end end
		return list[good > 0 and seed % good + 1 or 1].name
	end
end
-- The colours most of a saved build has: { { colour, share in percent }, ... }. (Every block counts the same; of a very big one some blocks are left out.)
function FIX.mainColors(snap)
	local n, list, all = {}, {}, 0
	local step = math.max(1, math.floor(#snap.records / 1500))
	for i = 1, #snap.records, step do
		local r = snap.records[i]
		local c = r.cols and r.cols[1] or 0xA3A2A5
		if type(c) == "number" then
			-- (colours that are nearly the same count as one)
			local a, g, b = FIX.colRGB(c)
			local k = math.floor(a / 24) * 65536 + math.floor(g / 24) * 256 + math.floor(b / 24)
			if not n[k] then
				n[k] = { c, 0 }
				list[#list + 1] = n[k]
			end
			n[k][2], all = n[k][2] + 1, all + 1
		end
	end
	table.sort(list, function(a, b)
		if a[2] ~= b[2] then return a[2] > b[2] end
		return a[1] < b[1]
	end)
	local out = {}
	for i = 1, math.min(6, #list) do out[i] = { list[i][1], list[i][2] / all * 100 } end
	return out
end
-- The sky of a saved build, of one from the website (b = what its list says) or of a player's build (`seed` then).
FIX.skyKnown = setmetatable({}, { __mode = "k" })
function FIX.skyFor(x, seed)
	if FIX.skyKnown[x] then return FIX.skyKnown[x] end
	local known = FIX.web and FIX.web.known
	local there = x.records and known and known[x.id] or x
	local id = type(x.id) == "string" and tonumber(x.id:sub(3, 8), 16) or seed or 0
	local ok, name = pcall(function() return FIX.skyOf(type(there.colors) == "table" and there.colors or FIX.mainColors(x), id) end)
	name = ok and name or "dusk"
	if known or not x.records then FIX.skyKnown[x] = name end -- (before the website's list is here it may still get the sky it has there)
	return name
end
-- A sky as the colours of a UIGradient from top to bottom, with the ground from `line` (0..1) on.
function FIX.skyColors(name, line)
	local s, K = FIX.SKIES[name] or FIX.SKIES.dusk, ColorSequenceKeypoint.new
	local function c(n) return Color3.fromRGB(FIX.colRGB(n)) end
	return ColorSequence.new({ K(0, c(s.up)), K(line * 0.64, c(s.mid)), K(line - 0.004, c(s.low)), K(line, c(s.ground)), K(1, c(s.deep)) })
end
-- How big the letters of a number (or a word in capitals) can be in `wide` x `cap` pixels: the size of the font.
FIX.HEAVY = { [","] = 0.289, S = 0.578, K = 0.609, Y = 0.59, P = 0.612, R = 0.617, I = 0.292, N = 0.688, T = 0.519, ["%"] = 0.666 } -- (widths of the heavy letters; a digit: 0.55)
function FIX.heavySize(str, wide, cap)
	local ems = 0
	for c in str:gmatch(".") do ems = ems + (FIX.HEAVY[c] or 0.55) end
	return math.min(cap / 0.67, wide / math.max(ems, 0.1))
end

-- Where a picture from the website goes (4:3; `at` = the part of it that the build fills: left, top, right, bottom), so that the build is as big as it can be in
-- `wide` x `tall`, its middle at x and its foot on the line y. Returns left, top and width of the picture (it is three quarters as high), and where the
-- build begins and ends.
function FIX.lay(at, x, y, wide, tall)
	local q = type(at) == "table" and #at == 4 and at or { 0.08, 0.14, 0.92, 0.86 }
	if q[3] - q[1] < 0.05 or q[4] - q[2] < 0.05 then q = { 0.08, 0.14, 0.92, 0.86 } end
	local w = math.min(wide / (q[3] - q[1]), tall / (0.75 * (q[4] - q[2])), wide * 2.2)
	local left = x - (q[1] + q[3]) / 2 * w
	return left, y - q[4] * 0.75 * w, w, left + q[1] * w, left + q[3] * w
end

-- The builds of the Library and of the website as posters with a big picture, over the whole window. Pick one and the window shows it.
-- (PARTS: most blocks in one picture; KEEP: in all pictures that are kept; LINE: where the ground begins; FOOT: where a build stands; CAP: how high the number is)
FIX.GALLERY = { W = 188, H = 174, GAP = 10, LINE = 0.69, FOOT = 131, CAP = 62, PARTS = 1500, KEEP = 24000 }

-- What a saved build is called in the lists, and who it was copied from: the name you gave it, or the one it has on the website, or its owner's.
function FIX.buildTitle(s)
	local name = tostring(s.name)
	local who = name:match("^(.+)'s build$")
	if not who then return name, nil end
	local there = FIX.web.known and FIX.web.known[s.id]
	return there and there.title or who, there and who or nil
end
-- The same for a sentence ("Building ..."): there it says whose build it is when it has no other name.
function FIX.titleIn(x)
	if type(x) ~= "table" then return x.Name end
	local title, who = FIX.buildTitle(x)
	return (who or title == x.name) and title or x.name
end
-- Are all words of `words` in `text` (lower case)?
function FIX.hasWords(text, words)
	for w in words:lower():gmatch("%S+") do
		if not text:find(w, 1, true) then return false end
	end
	return true
end
-- Is this text a build code, a link to a build or its number, and not something to look for?
function FIX.isCode(text)
	return text:match("^%s*PCB%d:") ~= nil or FIX.webId(text) ~= nil
end
-- The items in the order that is wanted: "new" (as they come), "big" (most blocks first) or "name".
function FIX.sortItems(items, how)
	local list = {}
	for i, it in ipairs(items) do list[i] = { it = it, i = i } end
	table.sort(list, function(a, b)
		if how == "big" and a.it.count ~= b.it.count then return a.it.count > b.it.count end
		if how == "name" and a.it.title:lower() ~= b.it.title:lower() then return a.it.title:lower() < b.it.title:lower() end
		return a.i < b.i
	end)
	for i, e in ipairs(list) do list[i] = e.it end
	return list
end

-- Draws pictures one after another, the ones in sight first and only while somebody can see them. o: scroll = the list they are in,
-- rows = function returning them (each with a card and, once it has its picture, drawn = true), seen = function, draw = function(row),
-- many = function: how many at a time (one, when there is none).
-- Returns the function that wakes it up (after scrolling, or when something new is in the list).
function FIX.drawInSight(o)
	local busy = false
	local function nearest()
		local top, high = o.scroll.AbsolutePosition.Y, o.scroll.AbsoluteSize.Y
		local best, away
		for _, row in ipairs(o.rows()) do
			if not row.drawn and row.card.Visible then
				local y = row.card.AbsolutePosition.Y - top
				local d = y < 0 and -y or y > high and y - high or 0
				if d < high * 0.7 and (not away or d < away) then best, away = row, d end
			end
		end
		return best
	end
	return function()
		if busy or not o.seen() then return end
		busy = true
		task.spawn(function()
			local going = 0
			while o.seen() and not FIX.dead do
				local ok, row = pcall(nearest)
				if not ok or not row then break end
				row.drawn, going = true, going + 1
				task.spawn(function()
					pcall(o.draw, row)
					going = going - 1
				end)
				repeat task.wait() until going < (o.many and o.many() or 1) or FIX.dead
			end
			busy = false
		end)
	end
end

-- The picture of a saved build in a ViewportFrame: vf gets the model and a camera (foot, head: see FIX.orbitCamera). Returns { cam, points, model, x0, x1 }
-- for turning it, or nil.
function FIX.drawBuild(vf, snap, cap, aspect, yaw, pitch, foot, head)
	local ok, model = pcall(FIX.previewModel, snap, cap, true) -- (spawned, when it was seen that way)
	if not (ok and model and #model:GetChildren() > 0) then ok, model = pcall(FIX.previewModel, snap, cap) end
	if not (ok and model) then return nil end
	if not vf.Parent then model:Destroy() return nil end
	keepIdentity()
	local cam = Instance.new("Camera")
	cam.FieldOfView = 32
	local points = FIX.outlineOf(model, 40)
	local at, x0, x1 = FIX.orbitCamera(points, cam.FieldOfView, aspect, yaw, pitch, foot, head)
	cam.CFrame = at
	cam.Parent = vf
	vf.CurrentCamera = cam
	model.Parent = vf
	return { cam = cam, points = points, model = model, x0 = x0, x1 = x1 }
end

-- Makes the gallery. k: the window's sizes, colors and small makers.
function FIX.galleryUI(k)
	local ui, C, G = FIX.ui, k.C, FIX.GALLERY
	local new, box, label, button, press = k.new, k.box, k.label, k.button, k.press
	local ACROSS = 4
	local SIDE = math.floor((k.W - ACROSS * G.W - (ACROSS - 1) * G.GAP) / 2)

	---- the line at the top: search, order
	local strip = box(k.body, k.LEFT, 0, k.PW, 46, C.ink, { Name = "GalleryTop", Visible = false, Active = true })
	box(strip, 0, 36, k.PW, 1, C.ink2)
	local frame = box(strip, 6, 5, 268, 27, C.ink)
	k.corner(frame, 4)
	k.stroke(frame, C.rule, 1)
	local find = new("TextBox", { Name = "Search", Text = "", PlaceholderText = "Search", PlaceholderColor3 = k.rgb(0x7FA6BE), ClearTextOnFocus = false, TextSize = k.px(13.5), TextColor3 = C.paper,
		TextXAlignment = Enum.TextXAlignment.Left, BackgroundTransparency = 1, BorderSizePixel = 0, ClipsDescendants = true, TextWrapped = false,
		Position = UDim2.fromOffset(10, 0), Size = UDim2.fromOffset(190, 27) }, nil)
	k.face(find, "regular")
	find.Parent = frame
	local take = button(frame, "Import", 204, 2, 62, 23, 13, "next", { Visible = false })
	local sort, sortB = "new", {}
	for i, s in ipairs({ { "new", "Newest", 66 }, { "big", "Biggest", 66 }, { "name", "A to Z", 60 } }) do
		sortB[s[1]] = button(strip, s[2], ({ 336, 404, 472 })[i], 6, s[3], 25, 13.5, "head")
	end

	---- the cards
	local page = box(k.body, 0, 37, k.W, k.PH - 37, C.ink, { Name = "Gallery", Visible = false, Active = true })
	k.corner(page, 6)
	local scroll = k.scroller(page, 0, 8, k.W - 4, k.PH - 37 - 14)
	scroll.AutomaticCanvasSize = Enum.AutomaticSize.None
	local note = label(page, "", 0, 150, k.W, 14, "regular", C.haze, { Name = "Note", TextXAlignment = Enum.TextXAlignment.Center, TextWrapped = true, Size = UDim2.fromOffset(k.W, 60), TextTruncate = Enum.TextTruncate.None })
	local decks, shown, tab = { library = {}, website = {} }, {}, "library" -- (every card there is, by its key; the ones that are up now, in order)
	local over -- the card under the pointer: it turns
	local VIEW = G.FOOT + 16 -- (how high a picture is that is drawn here)

	local function look(card)
		local on = card.key == (type(selected) == "table" and selected.id or nil)
		card.edge.Enabled = on or card == over
		card.edge.Color = on and C.trace or C.paper
		card.sub.TextTransparency = card.item and card.item.late and 0 or 0.12
	end
	-- The shadow under the build: x0..x1 is where the build is (pixels), nil: no build, no shadow.
	local function shade(card, x0, x1)
		card.shadow.Visible = x0 ~= nil
		if x0 then card.shadow.Position, card.shadow.Size = UDim2.fromOffset((x0 + x1) / 2, G.FOOT + 1), UDim2.fromOffset((x1 - x0) * 0.92, 9) end
	end
	local function makeCard(item)
		local o = new("TextButton", { Name = "Card", Text = "", AutoButtonColor = false, BackgroundColor3 = k.rgb(0xFFFFFF), BorderSizePixel = 0, Size = UDim2.fromOffset(G.W, G.H) }, nil)
		k.corner(o, 6)
		local sky = FIX.skyFor(item.snap or item.online)
		new("UIGradient", { Rotation = 90, Color = FIX.skyColors(sky, G.LINE) }, o)
		local card = { card = o, key = item.key, item = item, edge = k.stroke(o, C.paper, 2) }
		card.sheet = box(o, 0, 0, G.W, G.H, nil, { ClipsDescendants = true })
		card.big, card.say = k.giant(card.sheet, G.W / 2, 12 + G.CAP / 2, G.W - 20, G.CAP, k.rgb(FIX.SKIES[sky].number))
		card.shadow = box(card.sheet, 0, 0, 10, 9, k.rgb(0x0A0628), { AnchorPoint = Vector2.new(0.5, 0.5), Visible = false })
		new("UICorner", { CornerRadius = UDim.new(0.5, 0) }, card.shadow)
		local K = NumberSequenceKeypoint.new
		new("UIGradient", { Transparency = NumberSequence.new({ K(0, 1), K(0.3, 0.62), K(0.7, 0.62), K(1, 1) }) }, card.shadow)
		card.title = label(o, "", 10, G.H - 40, G.W - 20, 15, "heavy")
		card.sub = label(o, "", 10, G.H - 20, G.W - 20, 12, "semi", C.paper)
		o.MouseEnter:Connect(function()
			local was = over
			over = card
			if was then look(was) end
			look(card)
		end)
		o.MouseLeave:Connect(function()
			if over == card then over = nil end
			look(card)
		end)
		press(o, function() card.item.pick() end)
		o.Parent = scroll
		return card
	end
	local function drop(card)
		if card.view then card.view.model:Destroy() end
		if card.pic then card.pic:Destroy() end
		card.view, card.pic, card.drawn = nil, nil, false
		shade(card)
	end
	-- (a very big build of yours that is on the website: the picture from there has all of it)
	local function online(item) return item.online or item.count > G.PARTS and FIX.web.known and FIX.web.known[item.key] or nil end
	local function draw(card)
		local asset = online(card.item) and FIX.webPicture(online(card.item), true)
		if asset then
			if not card.card.Parent then return end
			keepIdentity()
			local x, y, w, x0, x1 = FIX.lay(online(card.item).at, G.W / 2, G.FOOT, G.W - 16, G.FOOT - 24)
			card.pic = new("ImageLabel", { BackgroundTransparency = 1, BorderSizePixel = 0, Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(w, 0.75 * w),
				Image = asset, ScaleType = Enum.ScaleType.Stretch }, card.sheet)
			shade(card, x0, x1)
		elseif card.item.snap then
			card.pic = new("ViewportFrame", { Size = UDim2.fromOffset(G.W, VIEW), BackgroundTransparency = 1, BorderSizePixel = 0, Ambient = Color3.fromRGB(158, 164, 174),
				LightColor = Color3.fromRGB(255, 252, 244), LightDirection = Vector3.new(-1, -2, 0.6) }, card.sheet)
			card.yaw = k.YAW
			card.view = FIX.drawBuild(card.pic, card.item.snap, G.PARTS, G.W / VIEW, k.YAW, k.PITCH, 1 - G.FOOT / VIEW, 20 / VIEW)
			if card.view then shade(card, card.view.x0 * G.W, card.view.x1 * G.W) end
			-- (when there are too many, the ones furthest away go)
			local have, sum, at = {}, 0, 0
			for i, c in ipairs(shown) do
				if c == card then at = i end
				if c.view then
					have[#have + 1] = { c = c, i = i }
					sum = sum + math.min(c.item.count, G.PARTS)
				end
			end
			table.sort(have, function(a, b) return math.abs(a.i - at) > math.abs(b.i - at) end)
			for _, h in ipairs(have) do
				if sum <= G.KEEP or h.c == card then break end
				sum = sum - math.min(h.c.item.count, G.PARTS)
				drop(h.c)
			end
		end
	end
	local wake = FIX.drawInSight({ scroll = scroll, rows = function() return shown end, seen = function() return page.Visible and ui.win.Visible end, draw = draw,
		many = function() return tab == "website" and 6 or 1 end })
	scroll:GetPropertyChangedSignal("CanvasPosition"):Connect(wake)

	-- What there is on this tab: { key, title, who, sub, count, words, pick, snap or online }
	local function libraryItems()
		local list = {}
		for i, s in ipairs(FIX.libList()) do
			local title, who = FIX.buildTitle(s)
			local job = ui.job and ui.job.id == s.id and ui.job or nil
			list[i] = { key = s.id, title = title, count = s.count, snap = s, code = FIX.libCode[s.id], pick = function() FIX.pick(s) ui.reveal() end, late = job ~= nil,
				sub = job and ("Stopped at %s of %s"):format(FIX.commas(job.done or 0), FIX.commas(job.total or 0)) or (who and who .. ", " or "") .. os.date("%b %d", s.stamp),
				words = (title .. " " .. s.name .. " " .. s.id):lower() }
		end
		return list
	end
	local function websiteItems()
		local list = {}
		for i, b in ipairs(FIX.web.list or {}) do
			local with = {}
			if (tonumber(b.colored) or 0) > 0 then with[#with + 1] = "colors" end
			if (tonumber(b.settings) or 0) > 0 then with[#with + 1] = "settings" end
			local kind = k.KINDS[b.type] or "Build"
			list[i] = { key = b.id, title = b.title, count = tonumber(b.blocks) or 0, online = b, code = b.rev, pick = function() FIX.pickOnline(b) ui.reveal() end,
				sub = table.concat({ kind, table.unpack(with) }, ", "), words = (b.title .. " " .. kind .. " " .. b.id):lower() }
		end
		return list
	end
	local function fill()
		local items = tab == "library" and libraryItems() or websiteItems()
		local deck, words = decks[tab], FIX.isCode(find.Text) and "" or find.Text
		local all = #items
		for _, d in pairs(decks) do for _, c in pairs(d) do c.card.Visible = false end end
		local there, list = {}, {}
		for _, it in ipairs(items) do
			there[it.key] = true
			if FIX.hasWords(it.words, words) then list[#list + 1] = it end
		end
		for key, c in pairs(deck) do
			if not there[key] then
				drop(c)
				c.card:Destroy()
				deck[key] = nil
			end
		end
		list = FIX.sortItems(list, sort)
		shown = {}
		for i, it in ipairs(list) do
			local card = deck[it.key]
			if not card then
				card = makeCard(it)
				deck[it.key] = card
			elseif card.item.code ~= it.code then
				drop(card) -- (the build changed: a new picture)
			end
			card.item = it
			card.title.Text, card.sub.Text, card.sub.TextColor3 = it.title, it.sub, it.late and C.trace or C.paper
			card.say(FIX.commas(it.count))
			card.card.Position = UDim2.fromOffset(SIDE + (i - 1) % ACROSS * (G.W + G.GAP), 2 + math.floor((i - 1) / ACROSS) * (G.H + G.GAP))
			card.card.Visible = true
			look(card)
			shown[i] = card
		end
		scroll.CanvasSize = UDim2.fromOffset(0, math.ceil(#list / ACROSS) * (G.H + G.GAP) + 6)
		note.Text = #list > 0 and "" or all > 0 and "Nothing here is called that." or tab == "library" and "Nothing saved yet.\nSave a player's build, or paste a build code above."
			or ui.webWhy or "Loading the builds"
		wake()
	end

	---- open and close
	local toggle = button(k.left, "", 242, 8, 24, 24, 13, "head", { Name = "GalleryButton", Visible = false })
	local squares, lines = {}, {}
	for i = 0, 3 do squares[i] = box(toggle, 6 + i % 2 * 7, 6 + math.floor(i / 2) * 7, 5, 5, C.haze) end
	for i = 0, 2 do lines[i] = box(toggle, 6, 7 + i * 5, 12, 2, C.haze, { Visible = false }) end
	local function sortLook() for name, b in pairs(sortB) do k.style(b, name == sort and "headOn" or "head") end end
	sortLook()
	for name, b in pairs(sortB) do
		press(b, function()
			sort = name
			sortLook()
			scroll.CanvasPosition = Vector2.new(0, 0)
			fill()
		end)
	end
	-- Shows the gallery of the tab that is open (or puts it away).
	function ui.gallery(on)
		keepIdentity()
		local which = ui.currentTab()
		on = on == true and which ~= "players"
		if on and which ~= tab then
			tab = which
			find.Text = ""
			scroll.CanvasPosition = Vector2.new(0, 0)
		end
		page.Visible, strip.Visible, ui.galleryOn = on, on, on
		toggle.Visible = which ~= "players"
		for _, b in pairs(squares) do b.Visible = not on end
		for _, b in pairs(lines) do b.Visible = on end
		over = nil
		find.PlaceholderText = tab == "library" and "Search, or paste a build code" or "Search the website"
		if on then fill() elseif ui.wakeLists then ui.wakeLists() end -- (the list under it draws its small pictures now)
	end
	-- Something on it changed (a build was saved, deleted, renamed; the website's list came).
	function ui.galleryLook()
		if ui.galleryOn then fill() end
	end
	press(toggle, function()
		FIX.settings.gallery = not ui.galleryOn
		FIX.settingsSave()
		ui.gallery(FIX.settings.gallery)
	end)
	find:GetPropertyChangedSignal("Text"):Connect(function()
		keepIdentity()
		take.Visible = FIX.isCode(find.Text)
		if ui.galleryOn then fill() end
	end)
	local function import()
		if not FIX.isCode(find.Text) then return end
		ui.importBox.Text = find.Text
		find.Text = ""
		if FIX.on.import then FIX.on.import() end
	end
	press(take, import)
	find.FocusLost:Connect(function(enter)
		if enter then keepIdentity() import() end
	end)
	-- the one under the pointer turns
	k.connect(RunService.RenderStepped, function(dt)
		local c = over
		if not (c and c.view and page.Visible) then return end
		c.yaw = c.yaw + math.min(dt, 0.1) * 0.9
		local at, x0, x1 = FIX.orbitCamera(c.view.points, c.view.cam.FieldOfView, G.W / VIEW, c.yaw, k.PITCH, 1 - G.FOOT / VIEW, 20 / VIEW)
		c.view.cam.CFrame = at
		shade(c, x0 * G.W, x1 * G.W)
	end)
end

---------------------------------------------------------------- window
-- The window is a drawing sheet. On the left the list (players, or your library); on the right the picked build, drawn on the sheet with
-- its title block, and under it the route it takes: Blocks, Colors, Settings. Yellow is only used for what comes next.
local function connect(signal, fn) conns[#conns + 1] = signal:Connect(fn) end

FIX.on = {} -- what each button does; filled in further down, once run() and the rest exist
FIX.ui = {}

function FIX.commas(n)
	local s = tostring(math.floor(n + 0.5))
	while true do
		local new, k = s:gsub("^(%-?%d+)(%d%d%d)", "%1,%2")
		s = new
		if k == 0 then return s end
	end
end
local function plural(n, one, many) return ("%s %s"):format(FIX.commas(n), n == 1 and one or (many or one .. "s")) end

-- The three stops of the route for the picked build: { state = "done", "now" or "", fact, button, force }, in order.
-- kind = "none" (nothing picked), "own" (your plot), "player" or "library"; s = what FIX.study found (nil while it is looking);
-- job = the note of an unfinished build of it; read = what is known about the player's settings (FIX.setState).
function FIX.route(kind, s, job, read)
	local blocks, colors, sets = { state = "" }, { state = "" }, { state = "" }
	local route = { blocks, colors, sets }
	if kind == "none" then
		blocks.fact, colors.fact, sets.fact = "Built floor by floor", "Every painted part", "Motors, texts and more"
		return route
	elseif kind == "own" then
		blocks.fact, colors.fact, sets.fact = "This is your own plot", "Saved with it", "Saved with it"
		return route
	end
	blocks.button, colors.button, sets.button = "Build", "Paint fast", "Copy settings"
	if not s then
		blocks.fact, colors.fact, sets.fact = "Looking at your plot", "Looking at your plot", "Looking at your plot"
		return route
	end
	local left = math.max(0, s.total - s.have - s.locked)
	if s.have == 0 then
		blocks.fact = ("%s to build"):format(FIX.commas(s.total))
	elseif left > 0 then
		blocks.fact = ("%s of %s placed"):format(FIX.commas(s.have), FIX.commas(s.total))
		blocks.button = job and "Resume build" or "Carry on"
	else
		blocks.state, blocks.button = "done", "Build again"
		blocks.fact = s.locked > 0 and ("%s placed, %d locked"):format(FIX.commas(s.have), s.locked) or ("All %s placed"):format(FIX.commas(s.have))
	end
	if s.high > 0 and blocks.state ~= "done" then blocks.fact = blocks.fact .. (", %d too high"):format(s.high) end
	if s.colored == 0 then
		colors.fact = "None saved"
	elseif s.have == 0 then
		colors.fact = plural(s.colors, "color") .. " saved"
	elseif s.paint > 0 then
		colors.fact = plural(s.paint, "part") .. " to paint"
	elseif left > 0 then
		colors.fact = plural(s.colors, "color") .. " saved" -- (what stands has its colors; the rest is not there yet)
	else
		colors.state, colors.fact, colors.button, colors.force = "done", "All colors match", "Paint again", true
	end
	if s.sets == 0 then
		if kind == "player" and read and read.total > 0 then
			sets.fact = ("%d of %d read"):format(read.done, read.total)
		else
			sets.fact = kind == "player" and "Read when they fly" or s.snap and s.snap.full and "All standard" or "None saved"
		end
	elseif s.have == 0 then
		sets.fact = plural(s.sets, "block") .. " to set"
	elseif s.setTodo > 0 then
		sets.fact = plural(s.setTodo, "block") .. " to set"
	elseif s.setRight > 0 then
		sets.state, sets.fact = "done", (s.texts or 0) > 0 and ("%s on the way"):format(plural(s.texts, "text")) or ("All %d set"):format(s.setRight)
	else
		sets.fact = plural(s.sets, "block") .. " to set"
	end
	if blocks.state ~= "done" then
		blocks.state = "now"
	elseif s.paint > 0 then
		colors.state = "now"
	elseif s.setTodo > 0 then
		sets.state = "now"
	end
	return route
end

-- What the window says about a picked build: { snap, blocks, floors, colored, colors, sets, total, have, high, locked, paint, setTodo,
-- setRight }. A player's build is read off their plot first. nil and a reason when it cannot be read.
function FIX.study(x)
	local snap, why = x, nil
	if type(x) ~= "table" then
		snap, why = FIX.capture(x)
		if not snap then return nil, why end
	end
	pcall(FIX.bookApply, snap)
	if type(x) ~= "table" then pcall(FIX.poseApply, snap) end
	local s = { snap = snap, blocks = snap.count, sets = FIX.setCount(snap), colored = 0, colors = 0, total = snap.count, have = 0, high = 0, locked = 0,
		paint = 0, setTodo = 0, setRight = 0 }
	local seen = {}
	for _, r in ipairs(snap.records) do
		if r.cols then
			s.colored = s.colored + 1
			for _, c in ipairs(r.cols) do
				if not seen[c] then
					seen[c] = true
					s.colors = s.colors + 1
				end
			end
		end
	end
	local mine = zoneOf(lp.Name) and myBuild() or nil
	local anchor, items, _, floors = FIX.io.prepare(snap, mine)
	if not anchor then
		s.note = items
		return s
	end
	s.floors = floors
	local shot, cap = snapshot(mine, true), FIX.heightCap(anchor.zone)
	for _, it in ipairs(items) do
		if exists(shot, it) then
			s.have = s.have + 1
		elseif cap and FIX.isHigh(it, cap) then
			s.high = s.high + 1
		end
	end
	s.total, s.cap = #items - s.high, cap
	-- (when something else stands there, a few of its blocks can happen to be in the right spots: that is not the beginning of this build)
	if s.have < math.max(3, s.total * 0.02) and mine and #mine:GetChildren() > s.have * 4 + 4 then s.have = 0 end
	local locks = FIX.lastLocked
	if locks and locks.id == snap.id and s.have > 0 then s.locked = math.min(locks.n, s.total - s.have) end
	if s.have > 0 then
		local okP, jobs = pcall(FIX.paintJobs, items, mine)
		if okP then s.paint = #jobs end
		local okS, todo, tally = pcall(FIX.setJobs, items, mine)
		if okS then s.setTodo, s.setRight, s.texts = #todo, tally.right, FIX.textWaiting() end
	end
	return s
end

-- The points of a model that stick out the most, seen from `n` sides: what a picture has to have inside. `parts` = { { cf, size }, ... }.
function FIX.outline(parts, n)
	local points = {}
	for k = 0, n - 1 do
		local y = 1 - 2 * (k + 0.5) / n -- (directions spread evenly over a ball)
		local r, a = math.sqrt(1 - y * y), k * 2.399963
		local d = Vector3.new(r * math.cos(a), y, r * math.sin(a))
		local best, most = nil, -math.huge
		for _, p in ipairs(parts) do
			local cf, h = p[1], p[2] / 2
			local x, u, z = cf.RightVector, cf.UpVector, cf.LookVector
			local dx, du, dz = x:Dot(d), u:Dot(d), z:Dot(d)
			local reach = cf.Position:Dot(d) + math.abs(dx) * h.X + math.abs(du) * h.Y + math.abs(dz) * h.Z
			if reach > most then
				most = reach
				best = cf.Position + x * (dx < 0 and -h.X or h.X) + u * (du < 0 and -h.Y or h.Y) + z * (dz < 0 and -h.Z or h.Z)
			end
		end
		if best then points[#points + 1] = best end
	end
	return points
end

-- The same for a model made of parts.
function FIX.outlineOf(model, n)
	local parts = {}
	for i, p in ipairs(model:GetChildren()) do parts[i] = { p.CFrame, p.Size } end
	return FIX.outline(parts, n)
end

-- Where a camera has to be to show all of `points`: `yaw` and `pitch` in radians around them, `aspect` = width / height of the picture.
-- With `foot` they stand on a line: that share of the picture's height is left free under them, and `head` over them.
-- Behind the camera's place it returns from where to where they reach in the picture (0 = its left edge, 1 = its right one).
function FIX.orbitCamera(points, fov, aspect, yaw, pitch, foot, head)
	local dir = Vector3.new(math.cos(pitch) * math.sin(yaw), math.sin(pitch), -math.cos(pitch) * math.cos(yaw))
	local look = -dir
	local right = look:Cross(Vector3.new(0, 1, 0)).Unit
	local up = right:Cross(look)
	local big = math.huge
	local x0, x1, y0, y1, z0, z1 = big, -big, big, -big, big, -big
	for _, p in ipairs(points) do
		local x, y, z = p:Dot(right), p:Dot(up), p:Dot(look)
		x0, x1, y0, y1, z0, z1 = math.min(x0, x), math.max(x1, x), math.min(y0, y), math.max(y1, y), math.min(z0, z), math.max(z1, z)
	end
	if x0 > x1 then return CFrame.new() end
	local target = right * ((x0 + x1) / 2) + up * ((y0 + y1) / 2) + look * ((z0 + z1) / 2)
	local tanY = math.tan(math.rad(fov / 2))
	local tanX = tanY * aspect
	local dist, room = 2, foot and 1 - foot - (head or 0) or 1
	for _, p in ipairs(points) do
		local c = p - target
		dist = math.max(dist, math.max(math.abs(c:Dot(right)) / tanX, math.abs(c:Dot(up)) / (tanY * room)) - c:Dot(look))
	end
	local at, shift = target + dir * (dist * 1.05), big
	local left, wide = big, -big
	for _, p in ipairs(points) do
		local c = p - at
		local d = math.max(0.1, c:Dot(look))
		local x = c:Dot(right) / d / tanX
		left, wide = math.min(left, x), math.max(wide, x)
		if foot then shift = math.min(shift, c:Dot(up) + (1 - 2 * foot) * tanY * d) end -- (the camera goes up or down until the lowest point is on the line)
	end
	if shift == big then shift = 0 end
	return CFrame.lookAt(at + up * shift, target + up * shift), 0.5 + left / 2, 0.5 + wide / 2
end

-- The board with the picture of the picked build: its height, where the ground begins (0..1), how high the picture is, where the build stands in it and how
-- much stays free over it, the middle and the height of the number behind it, the height of the shadow.
FIX.BOARD = { H = 282, LINE = 0.72, PIC = 236, STAND = 216, FREE = 26, NUMBER = 92, CAP = 118, SHADOW = 16 }

-- Builds the whole window. The pieces other parts of the script use are kept on FIX.ui; buttons call FIX.on[name].
function FIX.buildUI()
	local TweenService = game:GetService("TweenService")
	local ui = FIX.ui
	local W, H, HEAD, LEFT = 820, 540, 46, 270
	local PW, PH = W - LEFT, H - HEAD -- the right side
	local function rgb(n) return Color3.fromRGB(FIX.colRGB(n)) end
	local C = {
		ink = rgb(0x0C092C), ink2 = rgb(0x1D1756), sheet = rgb(0x14103F), plum = rgb(0x221B63), faint = rgb(0x322987), rule = rgb(0x4A40A3),
		line = rgb(0x9A8FE6), haze = rgb(0xC0B8F2), paper = rgb(0xF6F3FF), trace = rgb(0xFFD54A), red = rgb(0xFF8F8F), done = rgb(0x8DF0B4),
	}
	local HAZE, RED = "#C0B8F2", "#FF8F8F"

	---- small makers
	local function tween(o, props, t)
		TweenService:Create(o, TweenInfo.new(t or 0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props):Play()
	end
	local function new(class, props, parent)
		local o = Instance.new(class)
		for k, v in pairs(props) do o[k] = v end
		o.Parent = parent
		return o
	end
	local function box(parent, x, y, w, h, color, props)
		local o = new("Frame", { Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(w, h), BorderSizePixel = 0 }, nil)
		if color then o.BackgroundColor3 = color else o.BackgroundTransparency = 1 end
		for k, v in pairs(props or {}) do o[k] = v end
		o.Parent = parent
		return o
	end
	local function corner(o, r) return new("UICorner", { CornerRadius = UDim.new(0, r) }, o) end
	local function stroke(o, color, thickness)
		return new("UIStroke", { Color = color, Thickness = thickness or 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, o)
	end
	local FACES = {}
	for name, weight in pairs({ regular = "Regular", semi = "SemiBold", bold = "Bold", heavy = "Heavy" }) do
		pcall(function() FACES[name] = Font.new("rbxasset://fonts/families/TitilliumWeb.json", Enum.FontWeight[weight]) end)
	end
	local function face(o, name)
		if FACES[name] then o.FontFace = FACES[name] else o.Font = (name == "bold" or name == "heavy") and Enum.Font.GothamBold or Enum.Font.GothamMedium end
	end
	local function px(size) return math.floor(size * 1.52 + 0.5) end -- (Roblox counts the height of the whole line)
	-- One line of text: `size` as on the drawing, `weight` = "regular", "semi", "bold" or "heavy".
	local function label(parent, str, x, y, w, size, weight, color, props)
		local o = new("TextLabel", { BackgroundTransparency = 1, BorderSizePixel = 0, Text = str, TextSize = px(size), TextColor3 = color or C.paper,
			Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(w, math.ceil(size * 1.3)), TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Enum.TextYAlignment.Center, TextTruncate = Enum.TextTruncate.AtEnd }, nil)
		face(o, weight or "regular")
		for k, v in pairs(props or {}) do o[k] = v end
		o.Parent = parent
		return o
	end
	-- Letters as big as they can be in `wide` x `cap` pixels, their middle at x, y. (The game draws no letters over 100, so the label itself is made
	-- bigger.) Returns the label and a function that writes on it.
	local function giant(parent, x, y, wide, cap, color, props)
		local o = label(parent, "", x, y, wide, 10, "heavy", color, { Name = "Giant", AnchorPoint = Vector2.new(0.5, 0.5), TextXAlignment = Enum.TextXAlignment.Center,
			TextTruncate = Enum.TextTruncate.None, TextSize = 100 })
		local zoom = new("UIScale", { Name = "Zoom", Scale = 1 }, o)
		for k, v in pairs(props or {}) do o[k] = v end
		return o, function(str)
			local k = FIX.heavySize(str, wide, cap) * 1.52 / 100
			zoom.Scale = k
			o.Size = UDim2.fromOffset(math.ceil(wide / k) + 30, 120)
			o.Text = str
		end
	end
	local STYLE = {
		next = { bg = C.trace, over = rgb(0xFFE68C), text = C.ink, face = "bold" }, -- what comes next
		line = { bg = C.plum, over = C.faint, text = C.paper, face = "semi" },
		quiet = { bg = C.sheet, over = C.sheet, text = C.haze, textOver = C.paper, face = "semi", clear = true, still = true },
		link = { bg = C.ink, over = C.ink, text = C.paper, textOver = C.trace, face = "semi", clear = true, still = true },
		head = { bg = C.faint, over = C.faint, text = C.haze, textOver = C.paper, face = "semi", clear = true },
		headOn = { bg = C.faint, over = C.faint, text = C.paper, face = "semi" },
		pick = { bg = C.rule, over = C.rule, text = C.paper, face = "bold" }, -- the chosen one of a few
		small = { bg = C.faint, over = C.rule, text = C.paper, face = "semi" },
		stop = { bg = C.ink, over = rgb(0x3A1B45), text = C.red, face = "semi", edge = C.red, clear = true },
		dark = { bg = C.plum, over = C.faint, text = C.paper, face = "semi" },
	}
	local styleOf, edgeOf = setmetatable({}, { __mode = "k" }), setmetatable({}, { __mode = "k" })
	local function style(b, kind)
		local s = STYLE[kind]
		if styleOf[b] == s then return end
		styleOf[b] = s
		b.BackgroundColor3, b.TextColor3, b.BackgroundTransparency = s.bg, s.text, s.clear and 1 or 0
		face(b, s.face)
		local edge = edgeOf[b]
		edge.Enabled = s.edge ~= nil
		if s.edge then edge.Color = s.edge end
	end
	local function button(parent, str, x, y, w, h, size, kind, props)
		local b = new("TextButton", { Text = str, TextSize = px(size), AutoButtonColor = false, BorderSizePixel = 0, Position = UDim2.fromOffset(x, y),
			Size = UDim2.fromOffset(w, h) }, nil)
		corner(b, 4)
		edgeOf[b] = stroke(b, C.rule, 1)
		style(b, kind)
		for k, v in pairs(props or {}) do b[k] = v end
		b.MouseEnter:Connect(function()
			local s = styleOf[b]
			if not s.still then tween(b, { BackgroundColor3 = s.over, BackgroundTransparency = 0 }) end
			if s.textOver then b.TextColor3 = s.textOver end
		end)
		b.MouseLeave:Connect(function()
			local s = styleOf[b]
			if not s.still then tween(b, { BackgroundColor3 = s.bg, BackgroundTransparency = s.clear and 1 or 0 }) end
			b.TextColor3 = s.text
		end)
		b.Parent = parent
		return b
	end
	local function press(b, fn) b.MouseButton1Click:Connect(function() keepIdentity() fn() end) end
	local function act(b, id) press(b, function() if FIX.on[id] then FIX.on[id]() end end) end
	local function scroller(parent, x, y, w, h)
		return new("ScrollingFrame", { Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(w, h), BackgroundTransparency = 1, BorderSizePixel = 0,
			ScrollBarThickness = 3, ScrollBarImageColor3 = C.rule, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
			ScrollingDirection = Enum.ScrollingDirection.Y }, parent)
	end
	-- The plane of the logo, made of five bars, turned by `turn` degrees. Returns it and a function that colors it.
	local BARS = { { 0, 0, 3.2, 21, 0 }, { -5.2, 1.2, 11.5, 3.2, -24 }, { 5.2, 1.2, 11.5, 3.2, 24 }, { -2.6, 8.2, 5.6, 2.4, -24 }, { 2.6, 8.2, 5.6, 2.4, 24 } }
	local function plane(parent, x, y, size, turn, color)
		local holder = box(parent, x, y, size, size, nil)
		local k, a, bars = size / 24, math.rad(turn), {}
		for i, b in ipairs(BARS) do
			local cx, cy = b[1] * k, b[2] * k
			bars[i] = box(holder, size / 2 + cx * math.cos(a) - cy * math.sin(a), size / 2 + cx * math.sin(a) + cy * math.cos(a), b[3] * k, b[4] * k, color,
				{ AnchorPoint = Vector2.new(0.5, 0.5), Rotation = b[5] + turn })
			corner(bars[i], math.max(1, math.floor(math.min(b[3], b[4]) * k / 2 + 0.5)))
		end
		return holder, function(c) for _, b in ipairs(bars) do b.BackgroundColor3 = c end end
	end
	-- A dashed line; returns the holder (its width can be changed, it cuts the dashes off).
	local function dashes(parent, x, y, w, color)
		local holder = box(parent, x, y, w, 2, nil, { ClipsDescendants = true })
		for i = 0, math.ceil(w / 11) do box(holder, i * 11, 0, 6, 2, color) end
		return holder
	end

	---- the window
	gui = new("ScreenGui", { Name = "Skyprint", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 1000,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling }, nil)
	gui.Parent = gethui and gethui() or game:GetService("CoreGui")
	local win = box(gui, 0, 0, W, H, C.ink, { Name = "Window", Active = true, Position = UDim2.new(1, -W - 18, 0, 64) })
	corner(win, 8)
	stroke(win, rgb(0x322987), 1)
	ui.win = win
	-- One scale for the window and one for the card. A UIScale grows its window from the top-left corner and leaves the position alone.
	local scaleObj = new("UIScale", { Name = "Scale", Scale = 1 }, win)
	local cardScale -- (made with the card)
	do
		local okS, screenY = pcall(function() return gui.AbsoluteSize.Y end)
		local s = FIX.fitScale(FIX.settings.scale, okS and screenY or nil, H)
		scaleObj.Scale = s
		if s ~= 1 then win.Position = UDim2.new(1, -math.floor(W * s + 0.5) - 18, 0, 64) end
	end

	---- header: name, speed, options
	local header = box(win, 0, 0, W, HEAD, nil, { Name = "Header", Active = true })
	plane(header, 13, 11, 24, 45, C.trace)
	ui.nameTag = label(header, "Skyprint", 44, 11, 80, 18.5, "heavy") -- (the last word of the intro lands on it)
	label(header, FIX.VERSION, 123, 16, 60, 12.5, "regular", C.haze)
	label(header, "Speed", 322, 15, 44, 13, "regular", C.haze)
	corner(box(header, 366, 9, 232, 28, C.ink2), 5)
	local speedB = {}
	for i = 0, 7 do
		local b = button(header, i == 0 and "Auto" or tostring(i), i == 0 and 368 or 389 + i * 26, 11, i == 0 and 46 or 25, 24, 13.5, "head")
		speedB[i] = b
		press(b, function()
			FIX.setSpeed(i == 0 and "auto" or i)
			ui.toast(FIX.speedToast())
			if ui.restudy then ui.restudy(true) end -- (the estimate changes with the speed)
		end)
	end
	function ui.speedLook()
		local m = FIX.speed.mode
		for i = 0, 7 do style(speedB[i], ((i == 0 and m == "auto") or i == m) and "pick" or "head") end
	end
	ui.speedB = speedB
	ui.speedLook()
	local optionsB = button(header, "Options", 650, 11, 74, 24, 13.5, "head")
	optionsB.TextColor3 = C.paper
	local minB = button(header, "", 742, 11, 26, 24, 14, "head")
	box(minB, 7, 12, 12, 2, C.haze)
	local minCross = box(minB, 12, 7, 2, 12, C.haze, { Visible = false }) -- (a plus while the window is small)
	local closeB = button(header, "", 776, 11, 26, 24, 14, "head")
	for _, turn in ipairs({ 45, -45 }) do box(closeB, 13, 12, 14, 2, C.haze, { AnchorPoint = Vector2.new(0.5, 0.5), Rotation = turn }) end
	act(closeB, "close")

	local body = box(win, 0, HEAD, W, PH, nil, { Name = "Body" })

	---- left side: Players and Library
	local left = box(body, 0, 0, LEFT, PH, nil, { Name = "List" })
	local tabB, tabLine = {}, {}
	for i, name in ipairs({ "players", "library", "website" }) do
		local x = ({ 14, 88, 160 })[i]
		tabB[name] = button(left, "", x, 6, 78, 28, 14.5, "head", { TextXAlignment = Enum.TextXAlignment.Left, RichText = true })
		styleOf[tabB[name]] = STYLE.quiet
		tabLine[name] = box(left, x, 34, ({ 62, 62, 72 })[i], 3, C.trace, { Visible = false })
	end
	box(left, 0, 36, LEFT, 1, C.ink2)
	local counted = { players = 0, library = 0, website = "" }
	local TABS = { players = "Players", library = "Library", website = "Website" }
	local tab = "players"
	local function tabLook()
		for name, b in pairs(tabB) do
			local on = name == tab
			b.Text = ("%s <font size=\"%d\" color=\"%s\">%s</font>"):format(TABS[name], px(13), HAZE, tostring(counted[name]))
			face(b, on and "bold" or "semi")
			b.TextColor3 = on and C.paper or C.haze
			tabLine[name].Visible = on
		end
	end
	local pageP = box(left, 0, 44, LEFT, PH - 50, nil, { Name = "Players" })
	local pageL = box(left, 0, 44, LEFT, PH - 50, nil, { Name = "Library", Visible = false })
	local pageO = box(left, 0, 44, LEFT, PH - 50, nil, { Name = "Website", Visible = false })
	local listP = scroller(pageP, 0, 0, LEFT, PH - 54)
	local listL = scroller(pageL, 0, 0, LEFT, 392)
	local listO = scroller(pageO, 0, 0, LEFT, 392)
	for _, l in ipairs({ listP, listL, listO }) do new("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }, l) end
	box(pageL, 0, 394, LEFT, 1, C.ink2)
	local importFrame = box(pageL, 12, 405, 246, 34, C.ink)
	corner(importFrame, 4)
	stroke(importFrame, C.rule, 1)
	local importBox = new("TextBox", { Text = "", PlaceholderText = "Paste a code, or a short one like 22DE8935", PlaceholderColor3 = rgb(0x9388D6), ClearTextOnFocus = false,
		TextSize = px(13.5), TextColor3 = C.paper, TextXAlignment = Enum.TextXAlignment.Left, BackgroundTransparency = 1, BorderSizePixel = 0,
		ClipsDescendants = true, TextWrapped = false, Position = UDim2.fromOffset(12, 0), Size = UDim2.fromOffset(164, 34) }, nil)
	face(importBox, "regular")
	importBox.Parent = importFrame
	local importB = button(importFrame, "Import", 182, 4, 60, 26, 13.5, "small")
	act(importB, "import")
	importBox.FocusLost:Connect(function(enter)
		if enter then keepIdentity() if FIX.on.import then FIX.on.import() end end
	end)
	ui.importBox = importBox
	-- the website: search it, and (when it is yours) whether your library goes there
	box(pageO, 0, 394, LEFT, 1, C.ink2)
	local findFrame = box(pageO, 12, 405, 246, 34, C.ink)
	corner(findFrame, 4)
	stroke(findFrame, C.rule, 1)
	local findBox = new("TextBox", { Text = "", PlaceholderText = "Search the website", PlaceholderColor3 = rgb(0x9388D6), ClearTextOnFocus = false,
		TextSize = px(13.5), TextColor3 = C.paper, TextXAlignment = Enum.TextXAlignment.Left, BackgroundTransparency = 1, BorderSizePixel = 0,
		ClipsDescendants = true, TextWrapped = false, Position = UDim2.fromOffset(12, 0), Size = UDim2.fromOffset(222, 34) }, nil)
	face(findBox, "regular")
	findBox.Parent = findFrame
	local mineL = label(pageO, "", 12, 375, 106, 12.5, "regular", C.haze, { Visible = false })
	local mineB = button(pageO, "", 194, 370, 64, 24, 13, "small", { Visible = false })
	local botB = button(pageO, "Discord", 122, 370, 66, 24, 13, "small", { Visible = false })

	---- right side: the picked build in its sky, the steps under it
	local pane = box(body, LEFT, 0, PW, PH, nil, { Name = "Sheet" })
	local main = box(pane, 0, 0, PW, PH, nil, { Name = "Build" })
	local B = FIX.BOARD
	local BH, PICH, STAND = B.H, B.PIC, B.STAND
	box(main, 0, BH, PW, 426 - BH, C.sheet)
	local board = box(main, 0, 0, PW, BH, C.sheet, { Name = "Board", ClipsDescendants = true })
	-- two skies: a new one comes slowly over the old one
	local skies = {}
	for i = 1, 2 do
		local o = box(board, 0, 0, PW, BH, rgb(0xFFFFFF), { Name = "Sky" .. i })
		skies[i] = { o = o, colors = new("UIGradient", { Rotation = 90, Color = FIX.skyColors("dusk", B.LINE) }, o) }
	end
	local bigL, bigSay = giant(board, PW / 2, B.NUMBER, PW - 40, B.CAP, C.trace, { Name = "Number" })
	local skyNow = "dusk"
	local function setSky(name, color) -- (color: of the letters, when they are not a number)
		tween(bigL, { TextColor3 = color or rgb(FIX.SKIES[name].number) }, 0.6)
		if name == skyNow then return end
		skyNow = name
		local under, over = skies[1], skies[2]
		under.colors.Color, over.colors.Color = over.colors.Color, FIX.skyColors(name, B.LINE)
		over.o.BackgroundTransparency = 1
		tween(over.o, { BackgroundTransparency = 0 }, 0.6)
	end
	-- the shadow a build throws on the ground
	local function shadow()
		local o = box(board, 0, 0, 10, B.SHADOW, rgb(0x0A0628), { Name = "Shadow", AnchorPoint = Vector2.new(0.5, 0.5), Visible = false })
		new("UICorner", { CornerRadius = UDim.new(0.5, 0) }, o)
		local K = NumberSequenceKeypoint.new
		new("UIGradient", { Transparency = NumberSequence.new({ K(0, 1), K(0.3, 0.62), K(0.7, 0.62), K(1, 1) }) }, o)
		return o
	end
	local shade, shade2 = shadow(), shadow()
	local function picture(name)
		return new("ViewportFrame", { Name = name, Size = UDim2.fromOffset(PW, PICH), BackgroundTransparency = 1, BorderSizePixel = 0,
			Ambient = Color3.fromRGB(158, 164, 174), LightColor = Color3.fromRGB(255, 252, 244), LightDirection = Vector3.new(-1, -2, 0.6) }, board)
	end
	-- (a build that was seen spawned has two pictures side by side: parked and spawned)
	local pic, pic2 = picture("Picture"), picture("Spawned")
	pic2.Position, pic2.Size, pic2.Visible = UDim2.fromOffset(PW / 2, 0), UDim2.fromOffset(PW / 2, PICH), false
	local function tag(str, x, w)
		local o = label(board, str, x, 10, w, 12.5, "semi", C.paper, { Visible = false, BackgroundTransparency = 0.45, BackgroundColor3 = C.ink, Size = UDim2.fromOffset(w, 21), TextXAlignment = Enum.TextXAlignment.Center })
		corner(o, 4)
		return o
	end
	local tagP, tagS = tag("Parked", 12, 58), tag("Spawned", PW - 80, 68)
	local hint = label(board, "", 60, STAND - 9, PW - 120, 13.5, "semi", C.paper, { Name = "Hint", TextXAlignment = Enum.TextXAlignment.Center })
	local turner = new("TextButton", { Name = "Turn", Text = "", AutoButtonColor = false, BackgroundTransparency = 1, Size = UDim2.fromOffset(PW, PICH) }, board)
	local nameL = label(board, "", 16, BH - 51, 336, 22, "heavy", nil, { Name = "BuildName" })
	local factL = label(board, "", 16, BH - 24, 336, 13, "semi", C.paper, { Name = "Facts" })
	local subL = label(board, "", 352, BH - 24, PW - 352 - 16, 12.5, "regular", C.paper, { Name = "Sub", TextXAlignment = Enum.TextXAlignment.Right })
	local nameBox = new("TextBox", { Name = "Rename", Text = "", ClearTextOnFocus = false, TextSize = px(20), TextColor3 = C.paper, BackgroundColor3 = C.ink, BorderSizePixel = 0,
		TextXAlignment = Enum.TextXAlignment.Left, ClipsDescendants = true, Position = UDim2.fromOffset(11, BH - 53), Size = UDim2.fromOffset(330, 30), Visible = false, ZIndex = 5 }, board)
	face(nameBox, "bold")
	corner(nameBox, 4)
	new("UIPadding", { PaddingLeft = UDim.new(0, 5), PaddingRight = UDim.new(0, 5) }, nameBox)

	---- the three steps: a line over each says how far it is, and what comes next has the most room
	local stops = {}
	local STEP = { Y = BH + 14, GAP = 12, WIDE = 218 }
	for i, name in ipairs({ "Blocks", "Colors", "Settings" }) do
		local w = (PW - 32 - 2 * STEP.GAP) / 3
		local o = box(main, 16 + (i - 1) * (w + STEP.GAP), STEP.Y, w, 124, nil, { Name = name })
		local stop = { o = o, line = box(o, 0, 0, 0, 3, C.rule, { Size = UDim2.new(1, 0, 0, 3) }) }
		label(o, name, 0, 10, 100, 16, "bold")
		stop.fact = label(o, "", 0, 32, 0, 13, "regular", C.haze, { Size = UDim2.new(1, 6, 0, 17) })
		-- (a tick when it is done)
		stop.tick = box(o, 0, 12, 16, 16, nil, { Position = UDim2.new(1, -16, 0, 12), Visible = false })
		box(stop.tick, 4, 9.5, 2.5, 7, C.done, { AnchorPoint = Vector2.new(0.5, 0.5), Rotation = -45 })
		box(stop.tick, 9.5, 7.2, 2.5, 13, C.done, { AnchorPoint = Vector2.new(0.5, 0.5), Rotation = 40 })
		stop.button = button(o, "", 0, 56, 0, 42, 14.5, "line", { Size = UDim2.new(1, 0, 0, 42) })
		stops[i] = stop
	end
	local altB = button(stops[2].o, "Paint with the camera", 0, 101, 160, 22, 13, "quiet", { TextXAlignment = Enum.TextXAlignment.Left })
	local laterB = button(stops[1].o, "Not now", 0, 101, 100, 22, 13, "quiet", { TextXAlignment = Enum.TextXAlignment.Left })
	local keysL = label(main, "", 16, STEP.Y + 68, PW - 32, 13, "regular", C.haze, { Name = "Keys", RichText = true, TextWrapped = true, TextTruncate = Enum.TextTruncate.None,
		TextYAlignment = Enum.TextYAlignment.Top, Size = UDim2.fromOffset(PW - 32, 62) })
	local function key(k, does) return ("<b><font color=\"#F6F3FF\">%s</font></b> %s"):format(k, does) end
	function ui.keysLook() -- (and, while the website's owner has the list of starts on, that there is one)
		keepIdentity()
		keysL.Text = "While it builds: " .. key("Home", "pauses and goes on") .. ", " .. key("End", "stops") .. ", " .. key("Page Down", "skips this block") .. ".\n" .. key("Insert", "hides this window and brings it back") .. "."
			.. (FIX.web and FIX.web.log and "\nThe Skyprint staff can see that you use it, and which server you are in." or "")
	end
	ui.keysLook()
	-- `now`: the number of the step that comes next (nil: they are all the same width)
	local function setRoom(now, quick)
		local all, x = PW - 32 - 2 * STEP.GAP, 16
		for i, stop in ipairs(stops) do
			local w = not now and all / 3 or i == now and STEP.WIDE or (all - STEP.WIDE) / 2
			local to = { Position = UDim2.fromOffset(x, STEP.Y), Size = UDim2.fromOffset(w, 124) }
			if quick then stop.o.Position, stop.o.Size = to.Position, to.Size else tween(stop.o, to, 0.25) end
			x = x + w + STEP.GAP
		end
	end

	---- links and the message line
	local links = box(main, 16, 434, PW - 32, 22, nil)
	new("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 21), SortOrder = Enum.SortOrder.LayoutOrder }, links)
	local function link(order, str, id)
		local b = button(links, str, 0, 0, 0, 22, 13.5, "link", { LayoutOrder = order, AutomaticSize = Enum.AutomaticSize.X })
		if id then act(b, id) end
		return b
	end
	local saveB = link(1, "Save to library", "save")
	-- a tick that goes with Save: this build is sent to the website too
	local tickB = new("TextButton", { Name = "Tick", Text = "", AutoButtonColor = false, BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.fromOffset(97, 22), LayoutOrder = 2, Visible = false }, links)
	local tickBox = box(tickB, 1, 4, 14, 14, C.ink)
	corner(tickBox, 3)
	local tickEdge = stroke(tickBox, C.haze, 1.5)
	local tickMark = box(tickBox, 0, 0, 14, 14, nil, { Visible = false })
	box(tickMark, 4.5, 8.5, 2, 5, C.ink, { AnchorPoint = Vector2.new(0.5, 0.5), Rotation = -45 })
	box(tickMark, 8, 6.8, 2, 9, C.ink, { AnchorPoint = Vector2.new(0.5, 0.5), Rotation = 38 })
	label(tickB, "Website too", 22, 2, 76, 13.5, "regular", C.paper)
	local sendB = link(3, "Send to website") -- (without saving it)
	local copyB, plotB = link(4, "Copy code", "copy"), link(5, "Show on plot", "ghost")
	local listB, renameB, deleteB = link(6, "Block list"), link(7, "Rename"), link(8, "Delete", "delete")
	local webB = link(9, "")
	ui.deleteB, ui.plotB = deleteB, plotB
	local sayL = label(main, "", 16, 463, PW - 98, 13, "regular", C.haze, { Name = "Message" })
	local detailsB = button(main, "Details", PW - 16 - 50, 461, 50, 22, 13, "link", { TextXAlignment = Enum.TextXAlignment.Right })

	---- a question, or a small form, over the lower half: the build on top stays in sight
	do
		local ask = box(main, 0, BH, PW, PH - BH, C.sheet, { Name = "Ask", Visible = false, Active = true })
		corner(ask, 8)
		box(ask, 0, 0, PW, 10, C.sheet) -- (only the lower right corner is round)
		box(ask, 0, 0, 10, PH - BH, C.sheet)
		local title = label(ask, "", 16, 14, PW - 32, 17, "bold", nil, { Name = "Question" })
		local text = label(ask, "", 16, 41, PW - 32, 13.5, "regular", C.haze, { Name = "Why", TextWrapped = true, TextTruncate = Enum.TextTruncate.None,
			TextYAlignment = Enum.TextYAlignment.Top, Size = UDim2.fromOffset(PW - 32, 84) })
		local field = new("TextBox", { Name = "Answer", Text = "", PlaceholderText = "", PlaceholderColor3 = rgb(0x9388D6), ClearTextOnFocus = false, TextSize = px(14.5), TextColor3 = C.paper,
			TextXAlignment = Enum.TextXAlignment.Left, BackgroundColor3 = C.ink, BorderSizePixel = 0, ClipsDescendants = true, Size = UDim2.fromOffset(PW - 32, 36) }, ask)
		face(field, "regular")
		corner(field, 4)
		stroke(field, C.rule, 1)
		new("UIPadding", { PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12) }, field)
		local yes, no = button(ask, "", 16, 0, 150, 38, 15, "next"), button(ask, "", 174, 0, 110, 38, 14.5, "line")
		local now, waits
		-- o = { title, text, field = what stands in the empty field (nil: no field), yes, no, even = both buttons look the same, done = function(yes, what was typed),
		-- stay = it is closed by whoever opened it (ui.askOff), about = the build it is about: gone when another one is picked }
		function ui.ask(o)
			keepIdentity()
			now, waits = o, false
			title.Text, text.Text, yes.Text, no.Text = o.title, o.text, o.yes, o.no
			field.Visible, field.Text, field.PlaceholderText = o.field ~= nil, "", o.field or ""
			style(yes, o.even and "line" or "next")
			local y = o.field and 88 or 128
			field.Position = UDim2.fromOffset(16, y)
			y = o.field and y + 48 or y
			yes.Position, no.Position = UDim2.fromOffset(16, y), UDim2.fromOffset(174, y)
			ask.Visible = true
		end
		function ui.askOff(about) -- (about: only when it is not about this build)
			keepIdentity()
			if about ~= nil and (not now or now.about == nil or now.about == about) then return end
			now, waits, ask.Visible = nil, false, false
		end
		local function answer(on)
			local o = now
			if not o or waits then return end
			if on and o.busy then waits, yes.Text = true, o.busy else ui.askOff() end
			task.spawn(function()
				o.done(on, field.Text)
				keepIdentity()
				if now == o then waits, yes.Text = false, o.yes end -- (it did not work: once more)
			end)
		end
		press(yes, function() answer(true) end)
		press(no, function() answer(false) end)
		field.FocusLost:Connect(function(enter) if enter then keepIdentity() answer(true) end end)
	end

	---- details: the whole message, and the report
	local details = box(pane, 0, 0, PW, PH, C.sheet, { Name = "Details", Visible = false, Active = true })
	corner(details, 8)
	box(details, 0, 0, PW, 10, C.sheet) -- (only the lower right corner is round)
	box(details, 0, 0, 10, PH, C.sheet)
	label(details, "Details", 20, 12, 200, 19, "heavy")
	local detailsList = scroller(details, 20, 44, PW - 36, PH - 104)
	out = label(detailsList, "", 0, 0, PW - 52, 13.5, "regular", C.paper, { AutomaticSize = Enum.AutomaticSize.Y, TextWrapped = true,
		TextYAlignment = Enum.TextYAlignment.Top, TextTruncate = Enum.TextTruncate.None })
	act(button(details, "Copy report", 20, PH - 48, 130, 32, 14, "line"), "report")
	press(button(details, "Close", PW - 20 - 110, PH - 48, 110, 32, 14, "line"), function() ui.page("build") end)
	-- the message line shows the first line of what the script has to say; Details has all of it
	out:GetPropertyChangedSignal("Text"):Connect(function()
		sayL.Text = out.Text:match("^[^\n]*") or ""
	end)

	---- toast: a short note over the message line
	local toast = box(pane, 10, 458, PW - 20, 28, C.faint, { Name = "Toast", Visible = false, ZIndex = 50 })
	corner(toast, 5)
	local toastBar = box(toast, 0, 0, 5, 28, C.done, { ZIndex = 51 })
	corner(toastBar, 2)
	local toastText = label(toast, "", 16, 5, PW - 50, 13.5, "semi", C.paper, { ZIndex = 51 })
	local toastGen = 0
	function ui.toast(str, kind, secs)
		keepIdentity()
		toastGen = toastGen + 1
		local gen = toastGen
		toastText.Text = str
		toastBar.BackgroundColor3 = kind == "bad" and C.red or kind == "warn" and C.trace or C.done
		toast.Visible = true
		task.delay(secs or 3.2, function()
			if gen == toastGen then toast.Visible = false end
		end)
	end
	function ui.toastOff() toast.Visible = false end

	---- options
	local options = box(pane, 0, 0, PW, PH, C.sheet, { Name = "Options", Visible = false, Active = true })
	corner(options, 8)
	box(options, 0, 0, PW, 10, C.sheet)
	box(options, 0, 0, 10, PH, C.sheet)
	local looks = {} -- what has to be brought up to date when the page opens
	local rowY = 10
	local function option(title, note)
		local y = rowY
		rowY = rowY + 44
		label(options, title, 20, note and y + 3 or y + 12, 260, 14.5, "semi")
		if note then label(options, note, 20, y + 22, 440, 12.5, "regular", C.haze) end
		box(options, 20, y + 43, PW - 40, 1, C.plum)
		return y
	end
	-- a switch for one entry of settings.json that is on unless it was switched off
	local function switch(title, note, key, onText, offText, unless) -- (unless: it is off until somebody turns it on; it gets the new value)
		local y = option(title, note)
		local b = new("TextButton", { Text = "", AutoButtonColor = false, BorderSizePixel = 0, Position = UDim2.fromOffset(490, y + 11), Size = UDim2.fromOffset(40, 22) }, options)
		corner(b, 11)
		local edge, knob = stroke(b, C.rule, 1), box(b, 3, 3, 16, 16, C.haze)
		corner(knob, 8)
		local function is()
			if unless then return FIX.settings[key] == true end
			return FIX.settings[key] ~= false
		end
		local function look()
			local on = is()
			b.BackgroundColor3, edge.Color = on and C.done or C.ink, on and C.done or C.rule
			knob.BackgroundColor3 = on and C.ink or C.haze
			knob.Position = UDim2.fromOffset(on and 21 or 3, 3)
		end
		look()
		looks[#looks + 1] = look
		press(b, function()
			local to = not is()
			if unless then
				unless(to)
			else
				FIX.settings[key] = to
				FIX.settingsSave()
			end
			look()
			ui.toast(FIX.settings[key] and onText or offText, not FIX.settings[key] and "warn" or nil)
		end)
		return b, look
	end
	local _, autoLook = switch("Copy settings after a build", "Starts by itself when settings were read for that plane.", "autoSets",
		"Copy settings starts by itself after a build", "Copy settings runs only when you press it")
	ui.autoSetsLook = autoLook
	switch("Take scaffold out while building", "Off: it stays until the build is done.", "tidy", "Scaffold is taken out while the build goes on", "Scaffold stays until the build is done")
	ui.seeB, ui.seeLook = switch("Paint covered parts too", "Blocks in front turn click-through for a moment, only on your screen.", "see",
		"Covered parts are painted too", "Covered parts are left alone")
	ui.soundB = switch("Sound when it finishes", "Plays once when a build, paint or settings run ends.", "sound", "Finish sound on", "Finish sound off")
	switch("Intro with sound at the start", "A short film with your own builds. A click ends it.", "intro", "The intro plays when you start it", "No intro any more")
	-- build height limit
	do
		local y = option("Build height limit", "Blocks above it are left out.")
		local note = label(options, "Blocks above it are left out.", 20, y + 22, 300, 12.5, "regular", C.haze)
		note.BackgroundTransparency, note.BackgroundColor3 = 0, C.sheet
		local auto = button(options, "From the game", 344, y + 8, 100, 27, 13, "pick")
		local field = new("TextBox", { Text = "", PlaceholderText = "studs", PlaceholderColor3 = rgb(0x9388D6), ClearTextOnFocus = false, TextSize = px(13),
			TextColor3 = C.paper, BackgroundColor3 = C.ink, BorderSizePixel = 0, ClipsDescendants = true, Position = UDim2.fromOffset(452, y + 8), Size = UDim2.fromOffset(78, 27) }, options)
		face(field, "regular")
		corner(field, 3)
		stroke(field, C.rule, 1)
		local function look()
			local set = FIX.settings.heightLimit
			local ok, cap = pcall(function() return FIX.heightCap(findZone(lp.Name)) end)
			style(auto, set == nil and "pick" or "line")
			field.Text = type(set) == "number" and ("%g"):format(set) or ""
			note.Text = type(set) == "number" and ("Your number: %g studs. Higher blocks are left out."):format(set)
				or ok and cap and ("The game allows %d studs. Higher blocks are left out."):format(math.floor(cap.over + 0.5))
				or "Blocks above it are left out."
		end
		looks[#looks + 1] = function() pcall(look) end
		press(auto, function()
			FIX.settings.heightLimit = nil
			FIX.settingsSave()
			pcall(look)
			ui.toast("Height limit: from the game")
		end)
		field.FocusLost:Connect(function()
			keepIdentity()
			local n = tonumber(field.Text)
			if n and n >= 1 and n <= 500 then
				FIX.settings.heightLimit = n
				FIX.settingsSave()
				ui.toast(("Height limit: %g studs"):format(n))
			elseif field.Text ~= "" then
				ui.toast("Type a number of studs, like 30", "warn")
			end
			pcall(look)
		end)
	end
	-- window size
	do
		local y = option("Window size")
		local SIZES, sizeB = { 0.85, 1, 1.25, 1.5 }, {}
		local function look()
			for i, v in ipairs(SIZES) do style(sizeB[i], math.abs(v - (FIX.settings.scale or 1)) < 0.01 and "pick" or "line") end
		end
		for i, v in ipairs(SIZES) do
			sizeB[i] = button(options, ("%d%%"):format(v * 100), 318 + (i - 1) * 54, y + 8, 50, 27, 13, "line")
			press(sizeB[i], function() ui.setScale(v) end)
		end
		look()
		looks[#looks + 1] = look
		function ui.setScale(v)
			keepIdentity()
			local okA, abs = pcall(function() return win.AbsolutePosition - gui.AbsolutePosition end)
			local okS, screen_ = pcall(function() return gui.AbsoluteSize end)
			local s = FIX.fitScale(v, okS and screen_.Y or nil, H)
			local old = scaleObj.Scale
			scaleObj.Scale = s
			if cardScale then cardScale.Scale = s end
			FIX.settings.scale = v
			FIX.settingsSave()
			if okA and okS and type(abs.X) == "number" and type(screen_.X) == "number" then -- the window stays where it was, and on the screen
				local x, y_ = FIX.windowSpot(abs.X, abs.Y, screen_.X, screen_.Y, W, s, old)
				win.Position = UDim2.fromOffset(x, y_)
			end
			look()
			ui.toast(("Window size: %d%%"):format(math.floor(s * 100 + 0.5)) .. (s < v - 0.01 and " (the most that fits this screen)" or ""))
		end
		function ui.resetWindow()
			keepIdentity()
			ui.setScale(1)
			win.Position = UDim2.new(1, -W - 18, 0, 64)
		end
		FIX.on.resetWindow = function() ui.resetWindow() end
	end
	-- tools, keys, version
	do
		local y = option("Tools")
		press(button(options, "Check setup", 210, y + 7, 104, 29, 13.5, "line"), function()
			if FIX.on.checkSetup then FIX.on.checkSetup() end
			ui.page("details")
		end)
		press(button(options, "Remove scaffold", 322, y + 7, 124, 29, 13.5, "line"), function()
			ui.page("build")
			if FIX.on.cleanup then FIX.on.cleanup() end
		end)
		act(button(options, "Reset size", 454, y + 7, 76, 29, 13.5, "line"), "resetWindow")
		press(button(options, "Trolling panel", 20, rowY + 7, 150, 29, 13.5, "line"), function()
			local ok, open = pcall(FIX.trollPanel)
			if not ok then
				warn("[skyprint] " .. tostring(open))
				ui.toast("Could not open the panel", "bad")
			elseif open then
				ui.toast("The panel is on the left side of your screen")
			end
		end)
		label(options, "Words behind you and microbots, made of small parts, and the dragon base", 180, rowY + 14, PW - 200, 12.5, "regular", C.haze)
		rowY = rowY + 44
		box(options, 20, rowY - 1, PW - 40, 1, C.plum)
		label(options, table.concat({ key("Home", "pause or go on"), key("End", "stop"), key("Page Down", "skip this block"), key("Insert", "show or hide") }, "     "),
			20, rowY + 12, PW - 40, 12.5, "regular", C.haze, { RichText = true })
		local about = label(options, "", 20, rowY + 36, PW - 40, 12.5, "regular", C.haze)
		looks[#looks + 1] = function()
			about.Text = ("Version %s for game version %d. %s in %s."):format(FIX.VERSION, game.PlaceVersion, plural(#FIX.libList(), "saved build"), FIX.ROOT)
		end
	end
	function ui.settingsLook()
		keepIdentity()
		for _, look in ipairs(looks) do pcall(look) end
	end

	-- Which page the right side shows: "build", "options" or "details".
	local shownPage = "build"
	function ui.page(name)
		keepIdentity()
		shownPage = name
		main.Visible, options.Visible, details.Visible = name == "build", name == "options", name == "details"
		style(optionsB, name == "options" and "headOn" or "head")
		optionsB.TextColor3 = C.paper
		if name == "options" then task.spawn(ui.settingsLook) end
		if name ~= "build" and ui.toastOff then ui.toastOff() end -- (it would cover the buttons at the bottom)
		if ui.gallery then ui.gallery(false) end -- (it lies over this side)
	end
	press(optionsB, function() ui.page(shownPage == "options" and "build" or "options") end)
	press(detailsB, function() ui.page("details") end)
	press(listB, function()
		if FIX.on.map then FIX.on.map() end
		ui.page("details")
	end)

	---- the picture on the sheet: drag it to turn it
	local cam, cam2 = new("Camera", { FieldOfView = 30 }, pic), new("Camera", { FieldOfView = 30 }, pic2)
	pic.CurrentCamera, pic2.CurrentCamera = cam, cam2
	local YAW, PITCH = math.rad(38), math.rad(22)
	local view3 = { yaw = YAW, pitch = PITCH }
	local function aim(points, camera, sh, x, wide)
		sh.Visible = points ~= nil
		if not points then return end
		local at, x0, x1 = FIX.orbitCamera(points, camera.FieldOfView, wide / PICH, view3.yaw, view3.pitch, 1 - STAND / PICH, B.FREE / PICH)
		camera.CFrame = at
		sh.Position, sh.Size = UDim2.fromOffset(x + wide * (x0 + x1) / 2, STAND + 1), UDim2.fromOffset(wide * (x1 - x0) * 0.92, B.SHADOW)
	end
	local function aimPicture()
		local wide = view3.points2 and PW / 2 or PW
		aim(view3.points, cam, shade, 0, wide)
		aim(view3.points2, cam2, shade2, PW / 2, wide)
	end
	local function twoPictures(on)
		pic.Size = UDim2.fromOffset(on and PW / 2 or PW, PICH)
		pic2.Visible, tagP.Visible, tagS.Visible = on, on, on
	end
	local pictureGen = 0
	local shown = { x = false } -- the build that is up (false: nothing was yet)
	local function clearPicture()
		pictureGen = pictureGen + 1
		if view3.model then view3.model:Destroy() end
		if view3.model2 then view3.model2:Destroy() end
		view3.model, view3.points, view3.model2, view3.points2 = nil, nil, nil, nil
		twoPictures(false)
		shade.Visible, shade2.Visible = false, false
	end
	local function drawPicture(snap)
		clearPicture()
		local gen = pictureGen
		if not (snap and snap.records) then return end
		view3.yaw, view3.pitch = YAW, PITCH
		setSky(FIX.skyFor(snap, shown.seed))
		task.spawn(function()
			local okM, model = pcall(FIX.previewModel, snap, FIX.PREVIEW.SHEET)
			if not okM or not model then return end
			keepIdentity()
			if gen ~= pictureGen then model:Destroy() return end
			view3.points = FIX.outlineOf(model, 72)
			view3.model = model
			local turns = #model:GetChildren() <= 1500 -- (it turns into place; a very big one just appears)
			if turns then view3.yaw = YAW - 1 end
			aimPicture()
			model.Parent = pic
			hint.Text = ""
			if turns then
				task.spawn(function()
					local t0 = os.clock()
					while gen == pictureGen and not view3.drag do
						local left_ = 1 - math.min(1, (os.clock() - t0) / 0.8)
						view3.yaw = YAW - left_ ^ 3
						aimPicture()
						if left_ <= 0 then break end
						task.wait()
					end
				end)
			end
			view3.drawn = snap.pose
			local ok2, second = pcall(FIX.previewModel, snap, FIX.PREVIEW.SHEET, true)
			if not ok2 or not second then return end
			keepIdentity()
			if gen ~= pictureGen or #second:GetChildren() == 0 then second:Destroy() return end
			view3.points2 = FIX.outlineOf(second, 72)
			view3.model2 = second
			twoPictures(true)
			aimPicture()
			second.Parent = pic2
		end)
	end

	---- the build that is picked
	-- Brings the right side up to date. x = the build (a player's Model, a saved build, or nil), s = what FIX.study found.
	function ui.show(x, s)
		keepIdentity()
		local other = x ~= shown.x
		if other then ui.askOff(x or false) end
		shown.x, shown.s = x, s or (not other and shown.s or nil)
		s = shown.s
		local kind = x == nil and "none" or type(x) == "table" and (FIX.lib[x.id] == x and "library" or "online") or FIX.isMine(x) and "own" or "player"
		local owner = kind == "player" and FIX.ownerOf(x) or nil
		local job = kind == "library" and ui.job and ui.job.id == x.id and ui.job or nil
		if other then
			clearPicture()
			hint.Text = kind == "none" and "" or "Drawing it"
			shown.seed = owner and #owner * 7 + owner:byte(-1) or 0
			if kind == "none" then setSky("dusk", C.trace) end
			if type(x) == "table" then drawPicture(x) end
		end
		if s and s.snap and type(x) ~= "table" and not view3.model and shown.drawn ~= s.snap then
			shown.drawn = s.snap
			drawPicture(s.snap)
		end
		nameL.Text = kind == "none" and "Pick a build" or kind == "own" and "My plot" or kind == "player" and owner .. "'s build" or kind == "library" and FIX.buildTitle(x) or x.name
		if kind == "none" then
			subL.Text = ""
		elseif kind == "library" then
			subL.Text = job and ("Stopped at %s of %s, %s"):format(FIX.commas(job.done or 0), FIX.commas(job.total or 0), FIX.ago(job.updated))
				or (select(2, FIX.buildTitle(x)) or "Saved") .. os.date(select(2, FIX.buildTitle(x)) and ", %b %d" or " %b %d, %I:%M %p", x.stamp)
		elseif kind == "online" then
			subL.Text = "From the website"
		else
			subL.Text = kind == "own" and "Save it to keep a copy" or "On their plot now"
		end
		subL.TextColor3 = job and C.trace or C.paper
		-- the number behind the build, and what else there is to know under its name
		local n = s and s.blocks or (type(x) == "table" and x.count) or shown.count or 0
		bigSay(kind == "none" and "SKYPRINT" or n > 0 and FIX.commas(n) or "")
		if kind == "none" then
			factL.Text = "Players in this server, your library or the website"
		else
			local facts = { plural(n, "block") }
			if s and s.floors then facts[2] = plural(s.floors, "floor") end
			if s and s.sets > 0 then facts[#facts + 1] = FIX.commas(s.sets) .. " with settings" end
			factL.Text = table.concat(facts, ", ")
		end
		local okR, read = pcall(FIX.setState, owner)
		local route, now = FIX.route(kind, s, job, okR and read or nil), nil
		for i, r in ipairs(route) do
			local stop = stops[i]
			stop.fact.Text = r.fact
			stop.button.Visible = r.button ~= nil
			if r.button then stop.button.Text = r.button end
			style(stop.button, r.state == "now" and "next" or "line")
			stop.button.TextSize = px(r.state == "now" and 17 or 14.5)
			stop.force = r.force
			stop.line.BackgroundColor3 = r.state == "done" and C.done or r.state == "now" and C.trace or C.rule
			stop.tick.Visible = r.state == "done"
			if r.state == "now" and s then now = i end
		end
		keysL.Visible = kind == "none"
		setRoom(now, shown.room == nil)
		shown.room = true
		altB.Visible = route[2].button ~= nil
		laterB.Visible = job ~= nil
		saveB.Visible = kind == "player" or kind == "own" or kind == "online"
		copyB.Visible = kind ~= "none"
		plotB.Visible = kind == "player" or type(x) == "table"
		listB.Visible, renameB.Visible, deleteB.Visible = plotB.Visible, kind == "library", kind == "library"
		if other then nameBox.Visible = false end
		ui.kind = kind
		ui.webLink()
	end
	-- The link that says whether this build is on the website, and changes that; and the tick next to Save.
	local WEB = { on = "On the website", waiting = "Going to the website", look = "Waiting for a look", off = "Put it on the website", refused = "Not on the website" }
	function ui.webLink()
		local w, kind = FIX.web or {}, ui.kind -- (nothing is known yet while the window is being made)
		local okW, state = pcall(FIX.webState, kind == "library" and shown.x.id or nil)
		webB.Visible = okW and state ~= nil
		webB.Text = okW and WEB[state] or ""
		tickB.Visible = (kind == "player" or kind == "own") and (w.key ~= nil or w.open == true)
		sendB.Visible = tickB.Visible
		-- (there is no room for both)
		plotB.Visible = plotB.Visible and not tickB.Visible
		local okT, on = pcall(FIX.webTick)
		on = okT and on
		tickMark.Visible = on
		tickBox.BackgroundColor3, tickEdge.Color = on and C.trace or C.ink, on and C.trace or C.haze
	end
	press(tickB, function()
		FIX.settings.webSave = not FIX.webTick()
		FIX.settingsSave()
		ui.webLink()
		ui.toast(not FIX.settings.webSave and "Builds you save stay with you" or FIX.web.key and "Builds you save go on the website too" or "Saved builds are sent in. Somebody looks at them first")
	end)
	-- to the website without a place in the library: it only asks for a name
	press(sendB, function()
		local x, w = shown.x, FIX.web
		ui.ask({ title = "Send it to the website", field = "Name it, or leave this empty and the website makes one up", yes = "Send it", no = "Cancel", busy = "Sending", about = x,
			text = (w.key and "It is on the website right away." or "Somebody looks at it first, and then it is on the website for everyone.") .. " It is not saved in your library"
				.. (ui.kind == "player" and ", and the player's name does not go with it." or "."),
			done = function(yes, name)
				if yes and shown.x == x and FIX.on.send then FIX.on.send(name) end
			end })
	end)
	press(webB, function()
		if ui.kind ~= "library" then return end
		local w, id = FIX.web, shown.x.id
		local state = FIX.webState(id)
		if state == "refused" and not (w.key and tostring(w.no[id] and w.no[id].why):find("no to this one", 1, true)) then
			ui.toast(w.no[id] and w.no[id].why or "The website does not take this build", "warn")
			return
		end
		if state == "look" then ui.toast("It was sent. It is on the website when somebody looked at it") return end
		if not w.key and state == "on" then
			local put = setclipboard or toclipboard
			if put then put(FIX.webUrl("/b/" .. id)) end
			ui.toast(put and "Link copied" or "It is on " .. FIX.webUrl("/"):gsub("^https://", ""))
			return
		end
		local on = state == "off" or state == "refused"
		FIX.webSet(id, on)
		ui.webLook()
		ui.toast(not on and (w.key and "It is taken off the website" or "It is not sent") or w.key and "It goes on the website now" or "It is sent in. Somebody looks at it first", not on and "warn" or nil)
	end)
	press(stops[1].button, function()
		local job = ui.job
		if job and type(selected) == "table" and job.id == selected.id and FIX.on.resume then FIX.on.resume() elseif FIX.on.build then FIX.on.build() end
	end)
	press(stops[2].button, function() if FIX.on.paint then FIX.on.paint("fast", stops[2].force == true) end end)
	press(stops[3].button, function() if FIX.on.settings then FIX.on.settings() end end)
	press(altB, function() if FIX.on.paint then FIX.on.paint("camera", stops[2].force == true) end end)
	act(laterB, "dismiss")
	-- a new name for a saved build: typed right where the name is, Enter keeps it
	press(renameB, function()
		if ui.kind ~= "library" then return end
		nameBox.Text, nameBox.Visible = shown.x.name, true
		nameBox:CaptureFocus()
	end)
	nameBox.FocusLost:Connect(function(enter)
		keepIdentity()
		nameBox.Visible = false
		local s = shown.x
		if enter and type(s) == "table" and FIX.libRename(s.id, nameBox.Text) then
			ui.libLook()
			ui.show(s)
			ui.toast("Renamed")
		end
	end)
	ui.stops = stops

	turner.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 and view3.model then
			view3.drag = { mouse = UIS:GetMouseLocation(), yaw = view3.yaw, pitch = view3.pitch }
		end
	end)

	---- the card shown while a build runs: the plane flies along the route, one tick for every floor
	local CW, CH, X0, X1 = 680, 156, 138, 658
	local runCard = box(gui, 0, 10, CW, CH, C.ink, { Name = "RunCard", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 10), Visible = false })
	corner(runCard, 8)
	stroke(runCard, C.faint, 1.5)
	-- how far it is, in big numbers
	local _, rShare = giant(runCard, 70, 53, 104, 44, C.trace, { Name = "Share" })
	local rTitle = label(runCard, "", X0, 11, 340, 16.5, "bold")
	local rEta = label(runCard, "", X1 - 180, 14, 180, 14, "regular", C.haze, { TextXAlignment = Enum.TextXAlignment.Right })
	local rDash = dashes(runCard, X0, 52, X1 - X0, rgb(0x6A5FC2))
	local rCover = box(runCard, X0, 45, 0, 17, C.ink) -- (hides the dashes behind the plane)
	local rSolid = box(runCard, X0, 51, 0, 4, C.trace)
	local ticks = {}
	local rPlane, planeColor = plane(runCard, X0 - 13, 40, 26, 90, C.trace)
	local rCount = label(runCard, "", X0, 69, X1 - X0, 14, "regular", C.haze, { RichText = true, Name = "Counts" })
	hud = label(runCard, "", X0, 89, X1 - X0, 13.5, "regular", C.haze, { Name = "Status" })
	local function named(str, key, color) return ("%s  <font color=\"%s\" weight=\"400\">%s</font>"):format(str, color, key) end
	pauseB = button(runCard, named("Pause", "Home", HAZE), 16, 118, 122, 28, 13.5, "dark", { RichText = true })
	skipB = button(runCard, named("Skip this block", "Page Down", HAZE), 146, 118, 190, 28, 13.5, "dark", { RichText = true })
	stopB = button(runCard, named("Stop", "End", RED), CW - 16 - 104, 118, 104, 28, 13.5, "stop", { RichText = true })
	act(pauseB, "pause")
	act(skipB, "skipType")
	act(stopB, "stop")
	skipB.Visible, stopB.Visible, pauseB.Visible = false, false, false
	ui.runCard = runCard
	cardScale = new("UIScale", { Name = "Scale", Scale = scaleObj.Scale }, runCard)
	function ui.pauseLook()
		pauseB.Text = named(paused and "Go on" or "Pause", "Home", HAZE)
	end
	-- Where the floors end, as shares of the whole build (nil: no ticks).
	function ui.floors(list)
		keepIdentity()
		for _, t in ipairs(ticks) do t.o:Destroy() end
		ticks = {}
		for _, f in ipairs(list or {}) do
			if f > 0.01 and f < 0.995 then
				ticks[#ticks + 1] = { at = f, o = box(runCard, X0 + (X1 - X0) * f, 48, 1.5, 11, rgb(0x6A5FC2)) }
			end
		end
	end
	function ui.toggle() -- the Insert / Right Ctrl key (the window is hidden by itself while a build runs)
		keepIdentity()
		if running then return end
		win.Visible = not win.Visible
	end
	function ui.mode(on)
		keepIdentity()
		win.Visible = not on
		runCard.Visible = on
		if on then
			rCount.Text, rEta.Text, hud.Text = "", "", ""
			rShare("0%")
			ui.floors(nil)
		end
	end
	-- done of total, `eta` a text, unit = "blocks" or "parts"; tally = { left, missed, locked } for a build.
	function ui.progress(title, done, total, eta, unit, tally)
		local frac = total > 0 and math.clamp(done / total, 0, 1) or 0
		local x = X0 + (X1 - X0) * math.clamp(frac, 0.02, 0.98)
		local color = frac >= 1 and C.done or C.trace
		rTitle.Text, rEta.Text = title, eta or ""
		rShare(("%d%%"):format(math.floor(frac * 100)))
		tween(rPlane, { Position = UDim2.fromOffset(x - 13, 40) }, 0.3)
		tween(rSolid, { Size = UDim2.fromOffset(math.max(0, x - X0 - 16), 4) }, 0.3)
		tween(rCover, { Size = UDim2.fromOffset(x - X0 + 16, 17) }, 0.3)
		rSolid.BackgroundColor3 = color
		planeColor(color)
		for _, t in ipairs(ticks) do
			t.o.BackgroundColor3 = t.at <= frac and color or rgb(0x6A5FC2)
			t.o.Visible = math.abs(X0 + (X1 - X0) * t.at - x) > 18
		end
		local bits = { ("<font color=\"#F6F3FF\"><b>%s</b></font> of %s %s"):format(FIX.commas(done), FIX.commas(tally and total + tally.locked or total),
			tally and "placed" or unit == "parts" and "painted" or "done") }
		if tally then
			bits[#bits + 1] = FIX.commas(tally.left) .. " to go"
			bits[#bits + 1] = tally.missed > 0 and ("<font color=\"%s\">%d missed</font>"):format(RED, tally.missed) or "0 missed"
			if tally.locked > 0 then bits[#bits + 1] = tally.locked .. " locked" end
		end
		rCount.Text = table.concat(bits, "      ")
	end

	---- rows
	local playerRows, libRows, webRows, ownRow = {}, {}, {}, nil
	local ROW = 58
	local function skyUnder(o, x) -- the build's sky behind its small picture
		o.BackgroundColor3 = rgb(0xFFFFFF)
		new("UIGradient", { Rotation = 90, Color = FIX.skyColors(FIX.skyFor(x), 0.72) }, o)
	end
	local function rowLook(row)
		row.card.BackgroundColor3 = row.on and C.plum or C.ink
		row.card.BackgroundTransparency = row.on and 0 or 1
		row.bar.Visible = row.on
	end
	local function makeRow(parent, title, onClick)
		local card = new("TextButton", { Text = "", AutoButtonColor = false, BackgroundColor3 = C.ink, BackgroundTransparency = 1, BorderSizePixel = 0,
			Size = UDim2.fromOffset(LEFT, ROW) }, nil)
		local row = { card = card, on = false }
		row.bar = box(card, 0, 0, 4, ROW, C.trace, { Visible = false })
		row.picture = box(card, 14, 6, 46, 46, C.plum, { ClipsDescendants = true })
		corner(row.picture, 5)
		row.title = label(card, title, 70, 9, 128, 15, "semi")
		row.sub = label(card, "", 70, 31, 188, 12.5, "regular", C.haze)
		row.number = label(card, "", 194, 9, 64, 15, "bold", C.paper, { TextXAlignment = Enum.TextXAlignment.Right })
		function row.setCount(n)
			row.number.Text = FIX.commas(n)
			row.title.Size = UDim2.fromOffset(182 - #row.number.Text * 8.5, 20)
		end
		card.MouseEnter:Connect(function() if not row.on then card.BackgroundColor3, card.BackgroundTransparency = C.ink2, 0 end end)
		card.MouseLeave:Connect(function() rowLook(row) end)
		card.MouseButton1Click:Connect(function() keepIdentity() onClick() end)
		card.Parent = parent
		return row
	end
	local function clear(list)
		for _, c in ipairs(list:GetChildren()) do
			if c:IsA("GuiObject") then c:Destroy() end
		end
	end
	local function empty(parent, str)
		return label(parent, str, 0, 0, LEFT, 13, "regular", C.haze, { Name = "Empty", LayoutOrder = 1000, Size = UDim2.fromOffset(LEFT, 120), TextWrapped = true,
			TextXAlignment = Enum.TextXAlignment.Center, TextTruncate = Enum.TextTruncate.None })
	end
	function ui.highlight()
		for _, list in ipairs({ playerRows, libRows, { ownRow } }) do
			for _, row in ipairs(list) do
				row.on = row.key ~= nil and row.key == selected
				rowLook(row)
			end
		end
		for _, row in ipairs(webRows) do
			row.on = type(selected) == "table" and selected.id == row.id
			rowLook(row)
		end
	end

	-- Other players' builds: one row for each player, kept up to date one row at a time (the rules are in FIX.scanBuilds and FIX.rowSync).
	-- A row changes only when that player's build is on their plot and changes, when it comes back onto the plot, or when a different
	-- build replaces it. While their plane is spawned the row stays as it was. Rows come and go one by one, so the list never jumps.
	local emptyNote -- the text that stands in for an empty list
	local empties = {} -- players whose build has nothing in it: name -> { model, sig } (an empty plot is not counted again and again)
	-- What a player's row says, and its color.
	local function rowText(row)
		if row.loading then return "Loading another build", C.haze end
		if row == ownRow then return "Your own build", C.haze end
		local where = row.where == "plot" and "On their plot" or "Flying"
		local okS, st = pcall(FIX.setState, row.name)
		if not (okS and st) or st.total == 0 then return where, C.haze end
		if st.ready then return where .. ". Settings ready", C.done end
		return ("%s. %d of %d settings read"):format(where, st.done, st.total), C.haze
	end
	local function rowSay(row)
		row.sub.Text, row.sub.TextColor3 = rowText(row)
		row.setCount(row.count)
	end
	-- What was read off a player's plane changed, or their plane landed.
	function ui.setsLook(owner)
		keepIdentity()
		for _, row in ipairs(playerRows) do
			if row.name == owner then rowSay(row) end
		end
		if not running and selected ~= nil and type(selected) ~= "table" and FIX.ownerOf(selected) == owner then ui.restudy() end
	end
	local function addRow(data, own)
		local row
		row = makeRow(listP, own and "My plot" or data.name, function()
			if not FIX.alive(row.model) then
				out.Text = row.loading and (row.name .. " is loading another build onto their plot. Try again in a few seconds.")
					or "That build is not in the game any more."
				return
			end
			FIX.pick(row.model, row.count)
		end)
		for k, v in pairs(data) do row[k] = v end
		row.key = row.model
		local okP, person = pcall(function() return Players:FindFirstChild(row.name) end)
		if okP and person and person.UserId then
			local head = new("ImageLabel", { BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.fromScale(1, 1),
				Image = ("rbxthumb://type=AvatarHeadShot&id=%d&w=48&h=48"):format(person.UserId) }, row.picture)
			corner(head, 5)
		end
		return row
	end
	-- Looks at everybody once and changes only the rows that need it. Called every couple of seconds while the window is open.
	function ui.counts()
		keepIdentity()
		local ok, scan, loading, here = pcall(FIX.scanBuilds)
		if not ok then return end
		local changed, touched, picked = false, false, false -- (a row came or went / a row was changed / the picked one was)
		-- The build of somebody who is still in the game that cannot be found for one look is not gone yet (the game moves it around
		-- when a plane is spawned): it gets one more look. Somebody who left the game takes the row with them at once.
		local function leaves(row, info)
			if info or not here[row.name] or (row.missed or 0) >= 1 then return true end
			row.missed = (row.missed or 0) + 1
			return false
		end
		-- true when the row stays
		local function sync(row, info)
			local what = FIX.rowSync(row, info, loading[row.name])
			if what == "gone" and leaves(row, info) then
				row.card:Destroy()
				touched = true
				return false
			end
			if what ~= "gone" then
				row.missed = nil
				if what then
					if row.key == selected and what == "new" then selected = row.model end -- (the same player, another build: the pick follows)
					row.key = row.model
					rowSay(row)
					touched = true
					if row.key == selected and what ~= "tag" then picked = true end
				end
			end
			return true
		end
		local i = 1
		while i <= #playerRows do
			local row = playerRows[i]
			if sync(row, scan[row.name]) then
				i = i + 1
			else
				table.remove(playerRows, i)
				changed = true
			end
		end
		if ownRow and not sync(ownRow, scan[lp.Name]) then ownRow = nil end
		local have = {}
		for _, row in ipairs(playerRows) do have[row.name] = true end
		if ownRow then have[lp.Name] = true end
		for name, info in pairs(scan) do -- players with a build and no row yet
			if not have[name] then
				local e = empties[name]
				if not (e and e.model == info.model and e.sig == info.sig) then
					local data = FIX.rowNew(name, info, loading[name])
					if data then
						empties[name] = nil
						local own = name == lp.Name
						local row = addRow(data, own)
						if own then
							ownRow = row
							row.card.LayoutOrder = 0
						else
							playerRows[#playerRows + 1] = row
							changed = true
						end
						rowSay(row)
						touched = true
					else
						empties[name] = { model = info.model, sig = info.sig }
					end
				end
			end
		end
		for name in pairs(empties) do
			if not scan[name] then empties[name] = nil end -- (that player left)
		end
		if changed then
			table.sort(playerRows, function(a, b) return a.name:lower() < b.name:lower() end)
			for n, row in ipairs(playerRows) do row.card.LayoutOrder = n end
		end
		if #playerRows == 0 then
			if not emptyNote then emptyNote = empty(listP, "No other player has a build\non their plot right now.\nThis list updates by itself.") end
		elseif emptyNote then
			emptyNote:Destroy()
			emptyNote = nil
		end
		if counted.players ~= #playerRows then
			counted.players = #playerRows
			tabLook()
		end
		if touched then ui.highlight() end
		if picked and not running then ui.restudy() end
	end
	-- Starts the list again from nothing (once, when the window opens; after that ui.counts is enough).
	function ui.refreshPlayers()
		keepIdentity()
		clear(listP)
		playerRows, ownRow, emptyNote = {}, nil, nil
		for k in pairs(empties) do empties[k] = nil end
		ui.counts()
		return playerRows
	end
	function ui.rows() return playerRows, ownRow end

	-- What a saved build's row says, and its color.
	local function libText(s)
		local job = ui.job
		if job and job.id == s.id then return ("Stopped at %s of %s"):format(FIX.commas(job.done or 0), FIX.commas(job.total or 0)), C.trace end
		local colors, sets = FIX.colorCount(s) > 0, FIX.setCount(s) > 0
		local okW, state = pcall(FIX.webState, s.id)
		return (colors and sets and "Colors, settings" or colors and "Colors" or sets and "Settings" or "Blocks") .. (okW and (state == "on" and ", online" or state == "look" and ", sent in") or ""), C.haze
	end
	-- (settings were added to saved builds, or one was left unfinished: their rows say so, without building the list again)
	function ui.libLook()
		keepIdentity()
		for _, row in ipairs(libRows) do
			row.title.Text = FIX.buildTitle(row.snap)
			row.sub.Text, row.sub.TextColor3 = libText(row.snap)
		end
		if ui.galleryLook then ui.galleryLook() end
	end
	-- The small pictures of the library: the ones in sight first, and none while nobody looks at the list.
	local wakeLib = FIX.drawInSight({ scroll = listL, rows = function() return libRows end, seen = function() return tab == "library" and win.Visible and not ui.galleryOn and gui.Parent ~= nil end,
		draw = function(row) FIX.drawBuild(row.pic, row.snap, FIX.PREVIEW.ROW, 1, YAW, PITCH, 0.14, 0.06) end })
	listL:GetPropertyChangedSignal("CanvasPosition"):Connect(wakeLib)
	function ui.refreshLibrary()
		keepIdentity()
		clear(listL)
		libRows = {}
		local list = FIX.libList()
		counted.library = #list
		tabLook()
		for i, s in ipairs(list) do
			local row = makeRow(listL, FIX.buildTitle(s), function() FIX.pick(s) end)
			row.card.LayoutOrder, row.key, row.snap = i, s, s
			row.setCount(s.count)
			skyUnder(row.picture, s)
			row.pic = new("ViewportFrame", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, Ambient = Color3.fromRGB(165, 165, 170),
				LightColor = Color3.fromRGB(255, 255, 255), LightDirection = Vector3.new(-1, -2, 0.6) }, row.picture)
			libRows[i] = row
		end
		ui.libLook()
		wakeLib()
		if #list == 0 then empty(listL, "Nothing saved yet.\nSave a player's build,\nor paste a code below.") end
		ui.highlight()
	end
	function ui.refresh()
		ui.refreshPlayers()
		ui.refreshLibrary()
	end
	-- The build on the sheet was seen spawned: its second picture is added.
	function ui.poseLook()
		keepIdentity()
		local snap = type(shown.x) == "table" and shown.x or shown.s and shown.s.snap
		if snap and type(shown.x) ~= "table" then pcall(FIX.poseApply, snap) end
		if snap and snap.pose and snap.pose ~= view3.drawn and view3.model then drawPicture(snap) end
	end

	---- the website's builds
	local KINDS = { plane = "Plane", helicopter = "Helicopter", car = "Car or truck", tank = "Tank", mech = "Mech", boat = "Boat", train = "Train", building = "Building" }
	local webWords = ""
	local wakeWeb -- (draws the small pictures of that list)
	local function webFilter()
		local n = 0
		for _, row in ipairs(webRows) do
			local on = true
			for w in webWords:gmatch("%S+") do
				if not row.words:find(w, 1, true) then on = false break end
			end
			row.card.Visible = on
			if on then n = n + 1 end
		end
		return n
	end
	findBox:GetPropertyChangedSignal("Text"):Connect(function()
		keepIdentity()
		webWords = findBox.Text:lower()
		webFilter()
		if wakeWeb then wakeWeb() end
	end)
	-- What is known about your own builds there.
	function ui.webLook()
		keepIdentity()
		ui.keysLook()
		ui.libLook()
		ui.webLink()
		local mine = FIX.web.key ~= nil
		mineL.Visible, mineB.Visible, botB.Visible = mine, mine, mine
		listO.Size = UDim2.fromOffset(LEFT, mine and 362 or 392)
		if mine then
			local on, all = 0, 0
			for id in pairs(FIX.lib) do
				local st = FIX.webState(id)
				if st == "on" then on = on + 1 end
				if st == "on" or st == "waiting" then all = all + 1 end
			end
			mineL.Text = FIX.web.on == false and "Nothing is sent" or (FIX.web.say or "") ~= "" and FIX.web.say or on < all and ("%d of your %d sent"):format(on, all)
				or ("%d of yours on it"):format(on)
			mineB.Text = FIX.web.on == false and "Send it" or "Stop"
		end
	end
	press(mineB, function()
		FIX.webLoad()
		FIX.web.on = FIX.web.on == false
		FIX.webSave()
		FIX.webNow = true
		ui.webLook()
		ui.toast(FIX.web.on and "Your library goes to the website by itself" or "Nothing new goes to the website", not FIX.web.on and "warn" or nil)
	end)
	press(botB, function()
		botB.Text = "Wait"
		task.spawn(function()
			local ok, url, why = pcall(FIX.webOwnerLink)
			keepIdentity()
			botB.Text = "Discord"
			local put = setclipboard or toclipboard
			if ok and url and put then put(url) end
			out.Text = ok and url and "The link to your website's page for the Discord bot is copied. Open it in your browser within 15 minutes: there you connect the bot and pick the channel."
				or ("The link could not be made: %s"):format(tostring(ok and why or url))
			ui.toast(ok and url and "Link copied. Paste it in your browser" or "That did not work", not (ok and url) and "bad" or nil)
		end)
	end)
	wakeWeb = FIX.drawInSight({ scroll = listO, rows = function() return webRows end, seen = function() return tab == "website" and win.Visible and not ui.galleryOn and gui.Parent ~= nil end,
		many = function() return 6 end, draw = function(row)
			local asset = FIX.webPicture(row.online)
			if not (asset and row.card.Parent) then return end
			keepIdentity()
			local x, y, w = FIX.lay(row.online.at, 23, 40, 42, 35)
			new("ImageLabel", { BackgroundTransparency = 1, BorderSizePixel = 0, Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(w, 0.75 * w), Image = asset, ScaleType = Enum.ScaleType.Stretch }, row.picture)
		end })
	listO:GetPropertyChangedSignal("CanvasPosition"):Connect(wakeWeb)
	function ui.wakeLists() wakeLib() wakeWeb() end
	local webGen = 0
	function ui.refreshWebsite(again)
		webGen = webGen + 1
		local gen = webGen
		keepIdentity()
		ui.webLook()
		if #webRows == 0 then
			clear(listO)
			empty(listO, "Loading the builds")
		end
		task.spawn(function()
			local list, why = FIX.webList(again)
			keepIdentity()
			if gen ~= webGen or not listO.Parent then return end
			if not list then
				if #webRows == 0 then
					clear(listO)
					ui.webWhy = why .. "\nOpen this tab again to try once more."
					empty(listO, ui.webWhy)
					if ui.galleryLook then ui.galleryLook() end
				end
				return
			end
			if webRows.list == list then return end
			clear(listO)
			webRows = { list = list }
			counted.website = #list
			tabLook()
			ui.libLook() -- (your builds have names now)
			for i, b in ipairs(list) do
				local row = makeRow(listO, b.title, function() FIX.pickOnline(b) end)
				row.id, row.online, row.words = b.id, b, (b.title .. " " .. (KINDS[b.type] or "") .. " " .. b.id):lower()
				row.card.LayoutOrder = i
				row.setCount(tonumber(b.blocks) or 0)
				skyUnder(row.picture, b)
				local with = {}
				if (tonumber(b.colored) or 0) > 0 then with[#with + 1] = "colors" end
				if (tonumber(b.settings) or 0) > 0 then with[#with + 1] = "settings" end
				row.sub.Text = table.concat({ KINDS[b.type] or "Build", table.unpack(with) }, ", ")
				webRows[i] = row
			end
			if #list == 0 then empty(listO, "There are no builds on it yet.") end
			webFilter()
			ui.highlight()
			wakeWeb()
		end)
	end

	---- tabs, the unfinished build, size, dragging
	local small = false
	function ui.look() -- one look at everybody's build now
		task.spawn(function()
			keepIdentity()
			pcall(ui.counts)
		end)
	end
	function ui.tab(name)
		keepIdentity()
		tab = name
		pageP.Visible, pageL.Visible, pageO.Visible = name == "players", name == "library", name == "website"
		tabLook()
		if name == "players" and not small then ui.look() end
		if name == "library" then
			task.spawn(function()
				local okS, n = pcall(FIX.libSync) -- (what another account on this computer saved)
				if okS and n > 0 then ui.refreshLibrary() end
			end)
		elseif name == "website" then
			ui.refreshWebsite()
		end
		if ui.gallery then ui.gallery(false) end
		wakeLib()
		wakeWeb()
	end
	function ui.currentTab() return tab, small end
	FIX.galleryUI({ W = W, LEFT = LEFT, PW = PW, PH = PH, C = C, KINDS = KINDS, YAW = YAW, PITCH = PITCH, body = body, left = left, new = new, box = box, label = label, button = button, press = press, style = style,
		corner = corner, stroke = stroke, scroller = scroller, face = face, px = px, rgb = rgb, connect = connect, giant = giant })
	for _, name in ipairs({ "players", "library", "website" }) do
		press(tabB[name], function()
			ui.tab(name)
			ui.gallery(FIX.settings.gallery ~= false)
		end)
	end
	-- Scrolls the list to the build that is picked.
	function ui.reveal()
		local list, rows = tab == "library" and listL or listO, tab == "library" and libRows or webRows
		for i, row in ipairs(rows) do
			if row.on then list.CanvasPosition = Vector2.new(0, math.max(0, (i - 3) * ROW * scaleObj.Scale)) end
		end
		wakeLib()
		wakeWeb()
	end

	-- The note of an unfinished build (nil when there is none): it is picked by itself, with Resume build as the next thing to do.
	-- (After a run it is picked already: picking it again would wipe out what the run has just said.)
	function ui.banner(job)
		keepIdentity()
		ui.job = job
		ui.libLook()
		local snap = job and FIX.lib[job.id]
		if snap and selected == nil then
			ui.tab("library")
			FIX.pick(snap)
		elseif shown.x ~= nil then
			ui.show(shown.x)
		end
	end

	press(minB, function()
		small = not small
		body.Visible = not small
		minCross.Visible = small
		win.Size = UDim2.fromOffset(W, small and HEAD or H)
		if not small and tab == "players" then ui.look() end
	end)
	local drag
	header.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			drag = { mouse = UIS:GetMouseLocation(), pos = win.AbsolutePosition - gui.AbsolutePosition } -- (relative to the gui: the top bar offsets it)
		end
	end)
	connect(UIS.InputChanged, function(input)
		if input.UserInputType ~= Enum.UserInputType.MouseMovement then return end
		local m = UIS:GetMouseLocation()
		if drag then
			local screen_, sc = gui.AbsoluteSize, scaleObj.Scale -- (a scaled window is wider; its position is in plain screen pixels)
			win.Position = UDim2.fromOffset(math.clamp(drag.pos.X + m.X - drag.mouse.X, 60 - W * sc, screen_.X - 60),
				math.clamp(drag.pos.Y + m.Y - drag.mouse.Y, 0, screen_.Y - 40))
		elseif view3.drag then
			local d = view3.drag
			view3.yaw = d.yaw - (m.X - d.mouse.X) * 0.011
			view3.pitch = math.clamp(d.pitch + (m.Y - d.mouse.Y) * 0.009, -1.35, 1.35)
			aimPicture()
		end
	end)
	connect(UIS.InputEnded, function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then drag, view3.drag = nil, nil end
	end)

	-- Keeps the player list current while the window is open.
	task.spawn(function()
		while gui and gui.Parent do
			task.wait(2)
			if win.Visible and tab == "players" and not small and not running then
				keepIdentity()
				pcall(ui.counts)
			end
		end
	end)

	-- Looks at the picked build again: after a run, when more of its settings are known, when its owner changed it.
	-- `say`: the message line gets the estimate again.
	local studies = 0
	function ui.restudy(say)
		local x = selected
		if x == nil or running or (type(x) ~= "table" and FIX.isMine(x)) then return end
		studies = studies + 1
		local mine = studies
		task.spawn(function()
			task.wait() -- (the row is marked first)
			keepIdentity()
			local ok, s, why = pcall(FIX.study, x)
			if mine ~= studies or selected ~= x or running then return end
			if ok and s then
				ui.show(x, s)
				if view3.model then hint.Text = "" end
				if say then out.Text = FIX.studyText(x, s) end
			elseif say then
				out.Text = tostring(ok and why or s)
				if not view3.model then hint.Text = "This build cannot be read" end
			end
		end)
	end
	function ui.count(n) shown.count = n end
	-- (the small makers, for a window of its own that looks like this one: FIX.trollPanel)
	ui.kit = { new = new, box = box, corner = corner, stroke = stroke, label = label, button = button, press = press, style = style, C = C }

	ui.tab("players")
	ui.show(nil)
	out.Text = "Pick a player's build, or one from your library."
end

-- True when a simulated click at x, y would land on the run card's buttons.
function FIX.overRunCard(x, y)
	local card = FIX.ui.runCard
	if not (card and card.Visible) then return false end
	local p, s = card.AbsolutePosition, card.AbsoluteSize
	local inset = GuiService:GetGuiInset().Y
	return x >= p.X - 12 and x <= p.X + s.X + 12 and y >= p.Y - 12 - inset and y <= p.Y + s.Y + 12 + inset
end

-- What the script has to say about a picked build: the first line shows under the build, the rest under Details.
function FIX.studyText(x, s)
	local lines = {}
	local left = math.max(0, s.total - s.have - s.locked)
	local okE, note = pcall(FIX.estimateText, s.blocks, FIX.picksOf(s.snap.records), left)
	if s.note then
		lines[1] = s.note
	elseif left == 0 and s.have > 0 then
		lines[1] = "This build stands on your plot."
	else
		local first, rest = tostring(okE and note or "Ready to build."):match("^(.-%.)%s+(.*)$")
		lines[1], lines[2] = first or okE and note or "Ready to build.", rest -- (one short line under the build, the rest under Details)
	end
	if s.have > 0 and left > 0 then lines[#lines + 1] = ("Already on your plot: %d of %d blocks. Build carries on from there."):format(s.have, s.total) end
	if s.high > 0 and s.cap then
		lines[#lines + 1] = ("%d block(s) are above the height limit (%.1f studs over your plot) and will be left out."):format(s.high, s.cap.over)
	end
	if (s.snap.unknown or 0) > 0 then lines[#lines + 1] = FIX.gapNote(s.snap):gsub("^ ", "") end
	local okS, line = pcall(function() return type(x) == "table" and FIX.setsSavedText(x) or type(x) ~= "table" and FIX.setStateText(FIX.ownerOf(x)) or nil end)
	if okS and line then lines[#lines + 1] = line end
	if type(x) == "table" and not x.online and not x.pose then
		local who = tostring(x.source or "")
		lines[#lines + 1] = ("No picture of it spawned yet. It comes when %s flies it while you are here, or when you build it and fly your copy."):format(#who > 2 and who ~= "old script" and who ~= lp.Name and who or "its owner")
	end
	return table.concat(lines, "\n")
end

-- Gets a build from the website and picks it (the one in your library, when it is there already).
function FIX.pickOnline(b)
	local have = FIX.lib[b.id]
	if have then FIX.pick(have) return end
	FIX.webWish = b.id
	FIX.ui.toast("Getting " .. b.title)
	task.spawn(function()
		local ok, snap, why = pcall(FIX.webGet, b.id, b.rev)
		keepIdentity()
		if FIX.webWish ~= b.id then return end
		if not ok or not snap then
			FIX.ui.toast(ok and why or "Could not get that build", "bad")
			return
		end
		FIX.pick(snap)
	end)
end

-- Picks a build (a Model of another player, a saved build or one from the website), marks it in the list and puts it on the sheet.
function FIX.pick(x, count)
	FIX.webWish = nil
	selected = x
	FIX.showPlanOff()
	FIX.ui.highlight()
	FIX.ui.page("build")
	FIX.ui.count(count)
	FIX.ui.show(x)
	if x == nil then
		out.Text = "Pick a player's build, or one from your library."
	elseif type(x) ~= "table" and FIX.isMine(x) then
		out.Text = "Your own plot. Save it to keep a copy, or copy its code."
		task.spawn(function()
			local ok, snap = pcall(FIX.capture, x)
			if ok and snap and selected == x then
				keepIdentity()
				FIX.ui.show(x, { snap = snap, blocks = snap.count, sets = FIX.setCount(snap) })
			end
		end)
	else
		out.Text = "Looking at your plot."
		FIX.ui.restudy(true)
	end
end

-- Show on plot: the picked build as a see-through model where it is going to stand, for a few seconds (only on your screen).
FIX.SHOWPLAN = { MAX = 2500, SECONDS = 12 }
function FIX.showPlanOff()
	local g = FIX.planModel
	FIX.planModel = nil
	if g then pcall(function() g:Destroy() end) end
	if FIX.ui.plotB then FIX.ui.plotB.Text = "Show on plot" end
end
FIX.on.ghost = function()
	if FIX.planModel then FIX.showPlanOff() return end
	if running or not FIX.alive(selected) then return end
	local x = selected
	task.spawn(function()
		keepIdentity()
		local snap, why = x, nil
		if type(x) ~= "table" then snap, why = FIX.capture(x) end
		local anchor, text
		if snap then anchor, text = FIX.io.prepare(snap, myBuild()) end
		if not (snap and anchor) then
			out.Text = tostring(why or text)
			FIX.ui.toast("It cannot be shown on your plot", "warn")
			return
		end
		local model = FIX.previewModel(snap, FIX.SHOWPLAN.MAX)
		if selected ~= x or running or FIX.planModel then model:Destroy() return end
		local move = anchor.to * anchor.from:Inverse()
		for _, p in ipairs(model:GetChildren()) do
			p.CFrame = move * p.CFrame
			p.Transparency, p.Material = 0.55, Enum.Material.SmoothPlastic
		end
		model.Parent = workspace.CurrentCamera
		FIX.planModel = model
		FIX.ui.plotB.Text = "Hide it"
		task.delay(FIX.SHOWPLAN.SECONDS, function() if FIX.planModel == model then keepIdentity() FIX.showPlanOff() end end)
	end)
end

FIX.settingsLoad()
-- The window of 4.3 is new. Should it fail to open (an update of Roblox, an executor that misses something), the version before opens instead.
FIX.BEFORE = "https://raw.githubusercontent.com/dagimthepro/Plane/893d5afb76fc8777b8478d7e245463d1fbb6dcca/Skyprint.lua" -- 4.2
do
	local ok, err = xpcall(FIX.buildUI, function(e) return tostring(e) .. " " .. debug.traceback() end)
	if not ok then
		pcall(function() gui:Destroy() end)
		warn("[skyprint] The new window did not open, so version 4.2 opens. What went wrong: " .. tostring(err))
		local okL, run = pcall(function() return env.__SKYPRINT_BEFORE == nil and loadstring(game:HttpGet(FIX.BEFORE)) or nil end)
		env.__SKYPRINT_BEFORE = true -- (once: it must not go round in circles)
		if okL and type(run) == "function" then run() end
		error("[skyprint] Version " .. FIX.VERSION .. " has ended.", 0)
	end
	env.__SKYPRINT_BEFORE = nil
end

local function summary()
	if not FIX.alive(selected) then out.Text = "Pick a build first: a player on the Players tab, or a saved build on the Library tab." return end
	if typeof(selected) == "Instance" and FIX.isMine(selected) then
		out.Text = "That is your own plot. Press Save or Copy code to back it up, or pick another build."
		return
	end
	local mine = myBuild()
	local anchor, items, unknown, floors, lineUp = prepare(selected, mine)
	if not anchor then out.Text = items return end
	lastUnknown = unknown
	if #items == 0 then out.Text = "No block in that build could be identified. Copy report (under Details) says more." return end
	local plan = supportPlan(items, anchor, mine)
	local counts, names, painted, guessed, boxes, loose = {}, {}, 0, 0, 0, 0
	for _, it in ipairs(items) do
		if not counts[it.name] then names[#names + 1] = it.name end
		counts[it.name] = (counts[it.name] or 0) + 1
		if it.painted then painted = painted + 1 end
		if it.others then guessed = guessed + 1 end
		if it.anyRot then boxes = boxes + 1 end
		if it.loose then loose = loose + 1 end
	end
	local parts = {}
	for _, n in ipairs(names) do parts[#parts + 1] = n .. " x" .. counts[n] end
	local crowd = crowded(items, mine)
	local cannot = ""
	do -- blocks that can never be placed: above the height limit, or off the plot / under the ground (each block counted once)
		local zone = anchor.zone
		local cap, top, off, high = FIX.heightCap(zone), zone and plotTop(zone) or 0, 0, 0
		for _, it in ipairs(zone and items or {}) do
			if cap and FIX.isHigh(it, cap) then
				high = high + 1
			elseif it.bottom < top - 0.3 or not insidePlot(zone, it.center, it.half) then
				off = off + 1
			end
		end
		if off + high > 0 then
			local why = {}
			if off > 0 then why[#why + 1] = off .. " off your plot or underground" end
			if high > 0 then why[#why + 1] = ("%d above the height limit (%.1f studs over the plot)"):format(high, cap.over) end
			cannot = ("\n%d of these blocks CANNOT be built here: %s."):format(off + high, table.concat(why, ", "))
		end
	end
	local est = FIX.estimateText(#items, FIX.picksOf(items), #items)
	out.Text = ("%d blocks, %d floors. Plain boxes %d, unknown %d, lookalike guesses %d, painted %d (placed plain), off-angle %d (placed at the nearest 90 degrees).\n%s%s%s\n%s"):format(
		#items, floors, boxes, #unknown + (type(selected) == "table" and selected.unknown or 0), guessed, painted, loose, lineUp and (lineUp .. "\n") or "", planText(plan),
		(crowd > 0 and ("\n" .. crowd .. " spot(s) already hold your own plain blocks and cannot be filled.") or "") .. cannot,
		(est and (est .. "\n") or "") .. table.concat(parts, ", "))
end

---------------------------------------------------------------- report
-- What happened on the last build and how the game stores parts, to paste into the chat.
local function describe(label, container, lines)
	lines[#lines + 1] = ("== %s: %s (%s)"):format(label, container.Name, container.ClassName)
	local order, groups = {}, {}
	for _, c in ipairs(container:GetChildren()) do
		local key = c.ClassName .. " " .. c.Name
		if groups[key] then
			groups[key].n = groups[key].n + 1
		else
			local inner = {}
			for _, d in ipairs(c:GetChildren()) do
				local text = d.ClassName .. ":" .. d.Name
				if d:IsA("ValueBase") then text = text .. "=" .. tostring(d.Value) end
				if #inner < 12 then inner[#inner + 1] = text end
			end
			for k, v in pairs(c:GetAttributes()) do inner[#inner + 1] = "@" .. k .. "=" .. tostring(v) end
			if c:IsA("Model") then
				local boxCF, size = c:GetBoundingBox()
				inner[#inner + 1] = ("size=(%s) pivotToCentre=(%s) primary=%s"):format(tostring(size),
					tostring(c:GetPivot():ToObjectSpace(boxCF).Position), c.PrimaryPart and c.PrimaryPart.Name or "none")
			end
			groups[key] = { n = 1, inner = table.concat(inner, ", ") }
			order[#order + 1] = key
		end
	end
	for i = 1, math.min(#order, 40) do
		local g = groups[order[i]]
		lines[#lines + 1] = ("%s x%d { %s }"):format(order[i], g.n, g.inner)
	end
end

-- Where the build menu is right now and what the game's block table covers, so a failed pick can be explained.
local function menuLines(lines)
	local container, tiles, box = menuParts()
	if not container then
		lines[#lines + 1] = "build menu: NOT FOUND at PlayerGui." .. table.concat(GAME.MENU, ".")
		return
	end
	local count = 0
	if tiles then
		for _, d in ipairs(tiles:GetDescendants()) do
			if d:IsA("GuiButton") and tonumber(d.Name) and d:FindFirstChildWhichIsA("ViewportFrame", true) then
				count = count + 1
			end
		end
	end
	lines[#lines + 1] = ("build menu: %s, %s, %d tiles now, search box %s"):format(
		container:GetFullName(), menuShown(container) and "on screen" or "off screen", count, box and "found" or "MISSING")
	lines[#lines + 1] = "block in your hand (preview ID): " .. tostring(previewId())
end

local function copyReport()
	local lines = { ("== Skyprint %s, place version %d (script written for %d)"):format(FIX.VERSION, game.PlaceVersion, GAME.PLACE_VERSION), "== last build" }
	lines[#lines + 1] = ("== saved builds: %d in the library, files %s"):format(#FIX.libList(), FIX.canSave() and "available" or "NOT available")
	local okC, setup = pcall(FIX.checkSetup)
	lines[#lines + 1] = "== setup check"
	for _, l in ipairs(okC and setup or { "[FAIL] the check itself failed: " .. tostring(setup) }) do lines[#lines + 1] = l end
	for i = 1, math.min(#lastReport, 25) do lines[#lines + 1] = lastReport[i] end
	for i = 1, math.min(#lastUnknown, 15) do lines[#lines + 1] = "unknown block: " .. lastUnknown[i] end
	for _, n in ipairs(rotationNotes) do lines[#lines + 1] = "rotation: " .. n end
	lines[#lines + 1] = "== picking"
	for _, l in ipairs(pickLog) do lines[#lines + 1] = l end
	local okDefs, errDefs = pcall(function()
		loadDefs()
		local c = loadCatalog()
		local total, missing = 0, {}
		for name in pairs(c.byName) do
			total = total + 1
			if not routes[name] then missing[#missing + 1] = name end
		end
		table.sort(missing)
		lines[#lines + 1] = ("block table: %d block types in the templates, %d have no build menu route: %s"):format(
			total, #missing, table.concat(missing, " ", 1, math.min(#missing, 80)))
	end)
	if not okDefs then lines[#lines + 1] = "block table: " .. tostring(errDefs) end
	pcall(menuLines, lines)
	if typeof(selected) == "Instance" and selected.Parent then describe("their build", selected, lines) end
	local mine = current()
	if mine then describe("my build", mine, lines) end
	local previews = workspace.CurrentCamera:FindFirstChild(GAME.PREVIEW)
	if previews then describe("preview", previews, lines) end
	local text = table.concat(lines, "\n")
	print(text)
	if setclipboard then
		setclipboard(text)
		out.Text = "Report copied. Paste it in the chat."
	else
		out.Text = "Report printed. Open the F9 console and copy it."
	end
end

-- "Check setup": looks at what a build needs and says, line by line, whether it is there. Every line starts with OK, WARN or FAIL.
-- Returns the lines, the number of FAIL lines and the number of WARN lines. It changes nothing in the game.
function FIX.checkSetup()
	local lines, bad, warn = {}, 0, 0
	local function add(level, text)
		lines[#lines + 1] = ("[%s] %s"):format(level, text)
		if level == "FAIL" then bad = bad + 1 elseif level == "WARN" then warn = warn + 1 end
	end
	-- (one look that goes wrong is a line of its own, never an error that hides the rest)
	local function look(label, fn)
		local ok, err = pcall(fn)
		if not ok then add("FAIL", ("%s: could not be checked (%s)."):format(label, tostring(err):match("[^\n]*"))) end
	end
	look("Files", function()
		if FIX.canSave() then
			add("OK", ("Files: saving works (%d saved builds in the library)."):format(#FIX.libList()))
		else
			add("FAIL", "Files: your executor cannot read and write files, so nothing is saved and a build cannot be resumed.")
		end
	end)
	look("Mouse and keys", function()
		if okVim and VIM then
			add("OK", "Mouse and keys: the executor can press them for the script.")
		else
			add("FAIL", "Mouse and keys: VirtualInputManager is missing, so the script cannot place a block.")
		end
	end)
	look("Clipboard", function()
		if setclipboard or toclipboard then
			add("OK", "Clipboard: Copy code and Copy report can copy.")
		else
			add("WARN", "Clipboard: your executor cannot copy text, so Copy code and Copy report print in the console (F9) instead.")
		end
	end)
	look("Game version", function()
		if game.PlaceVersion == GAME.PLACE_VERSION then
			add("OK", ("Game version: %d, the one this script was written for."):format(game.PlaceVersion))
		else
			add("WARN", ("Game version: %d, the script was written for %d. The game has been updated; if a build fails, press Copy report under Details."):format(
				game.PlaceVersion, GAME.PLACE_VERSION))
		end
	end)
	look("Plot", function()
		local zone = findZone(lp.Name)
		if zone then
			add("OK", "Plot: your building plot is found.")
			local cap = FIX.heightCap(zone)
			if cap then
				add("OK", ("Height limit: %g studs over your plot (%s)."):format(cap.over, cap.why or "the game"))
			else
				add("WARN", "Height limit: the game did not say how high you may build, so no block is left out for being too high.")
			end
		else
			add("FAIL", "Plot: you have no building plot. Walk to a free plot and claim it first.")
		end
	end)
	look("Build menu", function()
		local container, tiles, box = menuParts()
		if not container then
			add("FAIL", "Build menu: not found where the script looks (PlayerGui." .. table.concat(GAME.MENU, ".") .. "). The game may have moved it; press Copy report under Details.")
		elseif not (tiles and box) then
			add("WARN", ("Build menu: found, but its %s is missing, so picking a block can fail."):format(tiles and "search box" or "block list"))
		else
			add("OK", "Build menu: found, with its block list and search box.")
		end
	end)
	look("Block table", function()
		local cat = loadCatalog()
		local n = 0
		for _ in pairs(cat and cat.byName or {}) do n = n + 1 end
		if n > 0 then
			add("OK", ("Block table: %d block types are known."):format(n))
		else
			add("FAIL", "Block table: the game's block list is empty or could not be read; press Copy report under Details.")
		end
	end)
	look("Paint menu", function()
		if FIX.paintGui() then
			add("OK", "Paint menu: found.")
		else
			add("WARN", "Paint menu: not found, so colors cannot be painted. Building is not affected.")
		end
	end)
	if running then add("WARN", "A build is running right now.") end
	return lines, bad, warn
end

---------------------------------------------------------------- building
-- One block of a scaffold, or the block it is for: at the speed picked, and once more the slow way when that did not place it.
-- (These used to go the slow way always; on a build with much scaffold that was most of the time.)
function FIX.placeSupport(it, label, try)
	try = try or attempt
	it.sure = true -- (something is going to stand on it, so it is waited for)
	local status, failure, cleared = try(it, nil, label)
	if status == "missed" and FIX.wholeOff(failure) then return status, failure end -- (that has nothing to do with the speed)
	if it.careful or not FIX.pace.watch or not (status == "missed" or (status == "wrong" and cleared)) then
		it.careful = true
		return status, failure
	end
	it.careful = true
	return try(it, nil, label)
end
-- Scaffold tower, then the seat (or the lowest hanging block) on top of it.
local function startSupport(plan, report)
	local tower = plan.tower
	for i, sc in ipairs(tower) do
		if cancel then return false end
		local status, failure = FIX.placeSupport(sc, ("Scaffold %d of %d: %s"):format(i, #tower, sc.name))
		if status ~= "placed" then
			report[#report + 1] = ("scaffold block %d of %d (%s) not placed: %s"):format(i, #tower, sc.name, tostring(failure or status))
			return false
		end
		stats.scaffold = stats.scaffold + 1
		if tower[i + 1] and not plan.path then restack(sc, tower[i + 1]) end -- (a path turns corners: its cells are fixed)
	end
	local t = plan.target
	t.towered = true -- a tower stands under it now, so the faces around its box are worth trying even without an exact plan
	local status, failure = FIX.placeSupport(t, ("Placing the %s%s"):format(t.name, #tower > 0 and " on the scaffold" or ""))
	if status == "placed" then
		t.state = "placed"
		stats.placed = stats.placed + 1
		return true
	end
	t.tries = t.tries + 1
	report[#report + 1] = ("%s not placed on its scaffold: %s"):format(t.name, tostring(failure or status))
	return false
end

-- A block longer than one cell came out whole cells over on its scaffold, and there was no surface to point at that many cells further on (see
-- placeExact; `it.gapAt` is the cell that would need one). One more scaffold block goes there: with two under it the block mostly stays where it
-- belongs, and if not there is now something to point at. True when the block stands.
function FIX.widen(it, zone, solid, report)
	local at = it.gapAt
	it.gapAt = nil
	local okPath, path = pcall(FIX.pathFor, it, current(), zone, solid, at)
	if not (okPath and path and #path > 0 and #path <= 2) then return false end
	for _, sc in ipairs(path) do table.insert(solid, sc) end
	return startSupport({ tower = path, target = it, path = true }, report)
end

-- What the script thinks the ground is, against what a ray really hits under the lowest block.
local function groundCheck(items, zone)
	local top, low = plotTop(zone), nil
	for _, it in ipairs(items) do
		if not low or it.bottom < low.bottom then low = it end
	end
	local hit = workspace:Raycast(low.center, Vector3.new(0, -(low.half.Y + 20), 0), rayParams())
	return ("ground check: CanQuery=%s size=(%s) top=%.2f, lowest %s gap=%.2f, hit %s at Y=%s"):format(
		tostring(zone.CanQuery), tostring(zone.Size), top, low.name, low.bottom - top,
		hit and hit.Instance:GetFullName() or "nothing", hit and ("%.2f"):format(hit.Position.Y) or "-")
end

function FIX.cellOfPlot(zone, p)
	local g = CFG.GRID
	local o = Vector3.new(zone.Position.X, plotTop(zone) + g / 2, zone.Position.Z)
	return math.floor((p.X - o.X) / g + 0.5) .. "," .. math.floor((p.Y - o.Y) / g + 0.5) .. "," .. math.floor((p.Z - o.Z) / g + 0.5)
end
FIX.badStart = {} -- cells where a path's first scaffold block could not be placed (keyed "i,j,k"); the next path avoids them
-- A path of scaffold blocks over the plot's grid. `goals` is a list of cells {i, j, k} (whole numbers); `isFree(i, j, k)` says
-- whether a block may go in a cell; `canStart(i, j, k)` whether a block there would touch something standing (or the plot).
-- Searches outward from the goals, nearest first, and returns the cells from the one that touches something to a goal
-- (the order to build them in), or nil when there is none within `maxLen` cells (or after looking at `limit` cells).
function FIX.cellPath(goals, isFree, canStart, maxLen, limit)
	local queue, head, parent, depth, looked = {}, 1, {}, {}, 0
	local function key(c) return c[1] .. "," .. c[2] .. "," .. c[3] end
	for _, c in ipairs(goals) do
		local k = key(c)
		if parent[k] == nil and isFree(c[1], c[2], c[3]) then
			parent[k], depth[k] = false, 1
			queue[#queue + 1] = c
		end
	end
	local steps = { { 0, -1, 0 }, { 1, 0, 0 }, { -1, 0, 0 }, { 0, 0, 1 }, { 0, 0, -1 }, { 0, 1, 0 } }
	while head <= #queue do
		local c = queue[head]
		head = head + 1
		local ck = key(c)
		if canStart(c[1], c[2], c[3]) then
			local found, at = {}, c
			while at do
				found[#found + 1] = at
				at = parent[key(at)] or nil
			end
			return found
		end
		looked = looked + 1
		if looked > limit then return nil end
		if depth[ck] < maxLen then
			for _, st in ipairs(steps) do
				local n = { c[1] + st[1], c[2] + st[2], c[3] + st[3] }
				local nk = key(n)
				if parent[nk] == nil and isFree(n[1], n[2], n[3]) then
					parent[nk], depth[nk] = c, depth[ck] + 1
					queue[#queue + 1] = n
				end
			end
		end
	end
	return nil
end

-- A tower is a straight column down to the plot, and in a dense build nothing is free that far down. A path is shorter: scaffold
-- blocks from something that already stands (or the plot) to a free cell next to the piece, around everything the plan fills
-- (`solid`, every box of the plan and of earlier scaffold) and everything of yours that is physically there. Returns the
-- scaffold items to place in order (like planTower), or nil. With `goal` (the middle of a cell) the path goes to that cell.
function FIX.pathFor(it, mine, zone, solid, goal)
	local g = CFG.GRID
	local rot = rotOf(zone.CFrame)
	local kind
	for _, k in ipairs(scaffoldKinds(rot)) do
		if math.abs(k.half.X * 2 - g) < 0.05 and math.abs(k.half.Y * 2 - g) < 0.05 and math.abs(k.half.Z * 2 - g) < 0.05 then
			kind = k
			break
		end
	end
	if not kind then return nil end
	local origin = Vector3.new(zone.Position.X, plotTop(zone) + g / 2, zone.Position.Z) -- middle of the cell on the plot's middle
	local function centre(i, j, k) return origin + Vector3.new(i * g, j * g, k * g) end
	local function cellAt(p)
		return math.floor((p.X - origin.X) / g + 0.5), math.floor((p.Y - origin.Y) / g + 0.5), math.floor((p.Z - origin.Z) / g + 0.5)
	end
	-- the cells of everything the plan still fills (the block table knows them; worked out once for each block)
	local taken = {}
	for _, o in ipairs(solid) do
		if o.center and o.half and o.target then
			if not o.fills or o.fillsAt ~= o.target then o.fills, o.fillsAt = FIX.cellsOf(zone, o.name, o.target, o.center, o.half), o.target end
			for _, key in ipairs(o.fills) do taken[key] = true end
		end
	end
	local own = FIX.cellsOf(zone, it.name, it.target, it.center, it.half)
	for _, key in ipairs(own) do taken[key] = true end

	local S = FIX.cellMap(mine)
	local function standing(i, j, k) return S ~= nil and S.cells[FIX.cellKey(i, j, k)] ~= nil end -- is a block of yours in that cell?
	local cap = FIX.heightCap(zone)
	local function isFree(i, j, k)
		if j < 0 or taken[FIX.cellKey(i, j, k)] then return false end
		local c = centre(i, j, k)
		if not insidePlot(zone, c, kind.half) then return false end
		if cap and c.Y + g / 2 > cap.y + FIX.HEIGHT_SLACK then return false end
		return not standing(i, j, k)
	end
	local params = rayParams()
	local bad = FIX.badStart or {}
	local function canStart(i, j, k)
		if bad[i .. "," .. j .. "," .. k] then return false end
		if j == 0 then return true end
		-- something is next to it, with a face to click?
		local c = centre(i, j, k) - Vector3.new(0, 0.1, 0)
		for _, d in ipairs(DIRS) do
			if standing(i + d.X, j + d.Y, k + d.Z) and FIX.spotOn(c + d * (g / 2), -d, mine, params) then return true end
		end
		return false
	end

	-- the cells the piece can rest against: next to its first cell for a block with an exact rule, else beside any of its cells
	local goals = {}
	local cands = not goal and FIX.plans(it, mine, true, true)
	if goal then
		goals[1] = { cellAt(goal) }
	elseif cands and #cands > 0 then
		local def = FIX.def(it.name)
		for _, c in ipairs(cands) do
			local cell = c.anchor + c.dir * g
			local usable = true
			for _, v in ipairs(def and def.voxels or {}) do
				if (c.anchor + c.rot:VectorToWorldSpace(v * g) - cell).Magnitude < g / 2 then usable = false break end
			end
			if usable then
				local i, j, k = cellAt(cell)
				goals[#goals + 1] = { i, j, k }
			end
		end
	else
		for _, key in ipairs(own) do
			local i, j, k = key % 1024 - 512, math.floor(key / 1024) % 1024 - 512, math.floor(key / 1048576) - 512
			for _, d in ipairs(DIRS) do goals[#goals + 1] = { i + d.X, j + d.Y, k + d.Z } end
		end
	end
	if #goals == 0 then return nil end
	local cells = FIX.cellPath(goals, isFree, canStart, CFG.TOWER_MAX, 20000)
	if not cells then return nil end
	local tower = {}
	for n, c in ipairs(cells) do
		local pos = centre(c[1], c[2], c[3])
		local centerCF = CFrame.new(pos) * rot
		tower[n] = {
			name = kind.name, size = kind.size, half = kind.half, off = kind.off, free = true, scaffold = true,
			dims = halfExtent(kind.off, kind.size) * 2, anyRot = anyRotation(kind.name),
			tries = 0, floor = 0, level = 0,
			center = pos, boxCF = centerCF, bottom = pos.Y - kind.half.Y,
			target = centerCF * kind.off:Inverse(),
		}
	end
	return tower
end

-- Nothing left touches the build: put scaffold under an unreachable block (a tower, or a path from what stands, whichever is
-- shorter), then carry on. False when there is nothing left it can help with.
local function bridge(items, anchor, report)
	if not anchor.zone then return false end
	items.towers = items.towers or 0
	items.solid = items.solid or table.clone(items) -- everything a new tower must not run into
	-- (one tower per 6 blocks was not enough: a 1,169 block build used all 195 with 330 blocks still waiting.
	-- Every block is bridged at most once, plus up to 3 more tries for its path, so this cannot loop.)
	if items.towers >= math.max(CFG.MAX_TOWERS, #items) then return false end
	local mine = current()
	for _, it in ipairs(items) do
		if not it.state and not it.bridged and (it.nested or #surfaces(mine, it, true) == 0) then
			it.bridged = true
			-- blocks with an exact rule get a tower up to the cell they rest against, the rest one under their box
			local tower = FIX.towerFor(it, mine, anchor.zone, items.solid)
				or planTower(it, anchor.zone, items.solid, rotOf(anchor.zone.CFrame))
			local isPath = false
			local okPath, path = pcall(FIX.pathFor, it, mine, anchor.zone, items.solid)
			if okPath and path and #path > 0 and (not (tower and #tower > 0) or #path < #tower) then
				tower, isPath = path, true
			elseif not okPath then
				warn("[skyprint] scaffold path: " .. tostring(path))
			end
			if tower and #tower > 0 then
				items.towers = items.towers + 1
				for _, sc in ipairs(tower) do table.insert(items.solid, sc) end
				if isPath then report[#report + 1] = ("%s on floor %d: a scaffold path of %d block(s) from what stands"):format(it.name, it.floor, #tower) end
				local before = stats.scaffold
				it.gapAt = nil
				if not startSupport({ tower = tower, target = it, path = isPath }, report) and it.gapAt and not cancel then
					FIX.widen(it, anchor.zone, items.solid, report)
				end
				if isPath and stats.scaffold == before and (it.pathTries or 0) < 3 then
					-- not even its first block could be placed: remember that cell and look for another way in
					local first = tower[1].center
					local c = FIX.cellOfPlot(anchor.zone, first)
					FIX.badStart[c] = true
					it.pathTries = (it.pathTries or 0) + 1
					it.bridged = nil
				end
				return true
			end
		end
	end
	return false
end

---------------------------------------------------------------- taking the scaffold out again
-- The scaffold cubes that still stand: cubes of the scaffold kind that are not the right block for any spot of the build.
-- Needs FIX.items and FIX.itemGrid (made by run()); without them the build's own cubes could not be told apart, so the
-- second result is false and nothing is listed.
-- keep(m) (optional) says which cubes to leave alone; quiet leaves out the cubes that could not be taken out earlier in this run
-- (FIX.stuck). Cubes that stood on the plot before a fresh run started (FIX.theirs) are never listed.
function FIX.scaffoldLeft(keep, quiet)
	local list = {}
	local mine = current()
	if not (mine and FIX.items and FIX.itemGrid) then return list, false end
	local kind = CFG.SCAFFOLD[1]
	for _, m in ipairs(mine:GetChildren()) do
		if m.Name == kind and not (FIX.theirs and FIX.theirs[m]) and not (quiet and FIX.stuck and FIX.stuck[m])
			and FIX.safeToErase(m) and not (keep and keep(m)) then
			list[#list + 1] = m
		end
	end
	return list, true
end

-- Is the taking-out-while-building switched on? (CFG.TIDY, and the switch in the status box)
function FIX.tidyOn() return CFG.TIDY and FIX.settings.tidy ~= false end

-- Is a block that is still to be placed (or that missed and may be tried again) close to this scaffold cube? Then the cube may
-- still be what that block is placed against, and it stays. "Close" = CFG.TIDY_REACH studs between the two boxes.
function FIX.stillNeeded(m)
	local grid = FIX.itemGrid
	if not grid then return true end
	local cf, size = m:GetBoundingBox()
	local pos, half, reach = cf.Position, halfExtent(cf, size), CFG.TIDY_REACH
	return FIX.gridFind(grid, pos, half, reach, function(it)
		if it.state and it.state ~= "missed" then return false end -- placed, there, skipped, not pickable, above the limit: done
		local c, h = it.center, it.half
		local dx = math.max(math.abs(pos.X - c.X) - h.X - half.X, 0)
		local dy = math.max(math.abs(pos.Y - c.Y) - h.Y - half.Y, 0)
		local dz = math.max(math.abs(pos.Z - c.Z) - h.Z - half.Z, 0)
		return dx * dx + dy * dy + dz * dz <= reach * reach
	end) ~= nil
end

-- The spots of the build that was built last (the saved copy of the last job, else the saved build that is picked), read the way
-- a run reads them, so that the cleaning can tell the build's own cubes from scaffold without starting a run. Returns true, or
-- false and what to tell the person.
function FIX.loadPlan()
	local src
	local job = FIX.pending or FIX.jobRead()
	if job and FIX.lib[job.id] then src = FIX.lib[job.id] end
	if not src and type(selected) == "table" then src = selected end
	if not src then return false, "Pick a saved build on the Library tab first, so the script knows which blocks belong to it." end
	local anchor, items = prepare(src, myBuild())
	if not anchor then return false, tostring(items) end
	activeZone = anchor.zone
	FIX.items, FIX.itemGrid = items, {}
	for _, item in ipairs(items) do FIX.gridAdd(FIX.itemGrid, item) end
	FIX.planName = src.name
	return true
end

-- How many of the build's blocks stand on your plot right now, and how many it has.
function FIX.planStanding()
	local mine = current()
	if not (mine and FIX.items) then return 0, 0 end
	local shot, have = snapshot(mine, true), 0
	for _, it in ipairs(FIX.items) do
		if exists(shot, it) then have = have + 1 end
	end
	return have, #FIX.items
end

-- Takes the scaffold cubes out with the Delete tool, the highest first (the view from above is free by then). The tool stays on
-- between cubes. A cube that cannot be reached waits for a second go once its neighbours are gone. Returns how many went, how
-- many are still there, and the reason for the last one that could not be taken out.
-- With `keep` (a function) the cubes it says yes to stay. With `quiet` (used while the build goes on): one pass, a few cubes in a row
-- that cannot be reached end it, the progress card is left alone, and a cube that could not be taken out is not tried again until
-- the cleaning at the end.
function FIX.cleanScaffold(keep, quiet)
	local list, known = FIX.scaffoldLeft(keep, quiet)
	if not known then return 0, 0, "no build is loaded" end
	local total = #list
	if total == 0 then return 0, 0, nil end
	table.sort(list, function(a, b)
		local pa, pb = a:GetPivot().Position, b:GetPivot().Position
		if math.abs(pa.Y - pb.Y) > 0.5 then return pa.Y > pb.Y end
		if math.abs(pa.X - pb.X) > 0.5 then return pa.X < pb.X end
		return pa.Z < pb.Z
	end)
	local gone, why, started = 0, nil, os.clock()
	local okLoop, errLoop = pcall(function()
		for pass = 1, (quiet and 1 or 2) do
			local later, streak = {}, 0
			for _, m in ipairs(list) do
				if cancel or FIX.eraseBroken or streak >= (quiet and 3 or CFG.CLEAN_UNREACHED)
					or (quiet and gone >= CFG.TIDY_BATCH) then
					if m.Parent then later[#later + 1] = m end
				else
					waitWhilePaused()
					if m.Parent and not cancel and FIX.safeToErase(m) and not (keep and keep(m)) then
						hud.Text = quiet and ("Taking out scaffold that is not needed any more: %d of %d"):format(gone, total)
							or ("Removing the scaffold: %d of %d  (%d to try again)"):format(gone, total, #later)
						local ok, e = FIX.erase(m, true)
						if ok then
							gone, streak = gone + 1, 0
						else
							why = e
							streak = streak + 1
							later[#later + 1] = m
							if quiet and FIX.stuck then FIX.stuck[m] = true end
						end
						if not quiet then
							local mins = (os.clock() - started) / math.max(gone, 1) * (total - gone) / 60
							FIX.ui.progress("Removing the scaffold", gone, total,
								gone >= 5 and (mins < 1 and "under a minute left" or ("about %d min left"):format(math.ceil(mins))) or nil)
						end
					end
				end
			end
			list = later
			if cancel or FIX.eraseBroken or #list == 0 then break end
		end
	end)
	-- whatever happened (stop, error, done) the build tool is back on, so a click in the game cannot delete anything
	pcall(FIX.leaveDelete)
	if not okLoop then
		warn("[skyprint] scaffold cleaning error: " .. tostring(errLoop))
		why = "script error: " .. tostring(errLoop):match("^[^\n]*")
	end
	if FIX.eraseBroken and not why then why = FIX.eraseWhy or "the Delete tool did not work as expected" end
	return gone, #list, why
end

-- While the build goes on: the scaffold cubes that nothing is placed against any more come out. Called from step(); only picks up
-- the Delete tool when at least CFG.TIDY_MIN cubes can go. Returns how many went.
function FIX.tidy(report)
	if not FIX.tidyOn() or FIX.eraseBroken or not FIX.items then return 0 end
	local list, known = FIX.scaffoldLeft(FIX.stillNeeded, true)
	if not known or #list < CFG.TIDY_MIN then return 0 end
	local gone, left, why = FIX.cleanScaffold(FIX.stillNeeded, true)
	if gone > 0 then
		stats.scaffold = math.max(0, stats.scaffold - gone)
		for _, it in ipairs(FIX.items) do
			if it.nestedAt then it.nestedAt = it.nestedAt - gone end -- (those stamps count the scaffold too)
		end
		FIX.tidied = (FIX.tidied or 0) + gone
		local line = ("scaffold taken out while building: %d cube(s)"):format(FIX.tidied)
		if FIX.tidyLine and tostring(report[FIX.tidyLine]):find("^scaffold taken out") then
			report[FIX.tidyLine] = line
		else
			report[#report + 1] = line
			FIX.tidyLine = #report
		end
	end
	if FIX.eraseBroken then
		report[#report + 1] = ("scaffold cleaning stopped for this run: %s"):format(tostring(FIX.eraseWhy or why))
	end
	return gone
end

---------------------------------------------------------------- copying colours
-- Painting is its own step (the Copy colors button): it goes over the blocks that stand on your plot and paints every part whose colour
-- is not the colour the saved build has. Building never paints.
-- Measured in the live game (Plane Crazy Arena): the Paint tool is hotbar key 5. Its colour is the Hex box of the colour menu: with the
-- box focused, the text is set and the focus released with enter, and the preview square follows at once. A click colours ONLY the part
-- under the pointer (a block with two differently coloured parts takes two clicks, each aimed at its own part), the colour shows about
-- 0.06 s after the click, and nothing else changes. The brush has two modes, Paint and Material; it has to be in Paint.
FIX.PAINT = {
	TRIES = 3, GIVEUP = 4, STUCK = 12, GUARD = 6, CALM = 10, REDO = 4,
	SWEEPS = 4, -- rounds over the plot: what is still wrong after a round is painted again, up to this many rounds
	RECOVER = 2, -- STUCK misses in a row switch the Paint tool off and on again; the run ends only when that happens this often without one paint in between
	SEE = true, SEE_MAX = 10, -- a part that is covered gets the (at most SEE_MAX) blocks in front of it made unclickable for the moment of one click
}
FIX.paintGuard = 0 -- (how many more paints are checked for damage to other blocks)
-- The ways the script reaches into the game (keys, mouse, camera). They hang here so that a test can replace them.
FIX.io = { aim = aimAt, click = click, tap = tap, params = rayParams, hold = holdCamera, release = releaseCamera, pause = waitWhilePaused, prepare = prepare,
	spawn = function(fn) task.spawn(fn) end }

-- The pieces of the game's colour menu, or nil when they are not there.
function FIX.paintGui()
	local g = lp.PlayerGui:FindFirstChild("BuildGUI2")
	local menu = g and g:FindFirstChild("ColorMenu")
	local box = menu and menu:FindFirstChild("Container")
	local field = box and box:FindFirstChild("Hex")
	field = field and field:FindFirstChild("Field")
	local hex = field and field:FindFirstChild("Input")
	local preview = box and box:FindFirstChild("Preview")
	if not (hex and hex:IsA("TextBox") and preview) then return nil end
	return { menu = menu, hex = hex, preview = preview, brush = g:FindFirstChild("BrushMenu") }
end

-- Switches the Paint tool on or off (off = back to the build tool). True once the toolbar shows it.
function FIX.paintMode(on)
	for _ = 1, 3 do
		if FIX.toolIs("Paint") == on then return true end
		if cancel then return false end
		keepIdentity()
		FIX.io.tap(on and Enum.KeyCode.Five or CFG.BUILD_TOOL_KEY, 0.4)
		local stop = os.clock() + 1
		repeat task.wait(0.05) until FIX.toolIs("Paint") == on or os.clock() > stop or cancel
	end
	return FIX.toolIs("Paint") == on
end

-- Back to the build tool whatever else is going on (a stop or a pause does not hold it back), so that a click in the game afterwards
-- cannot paint anything. True once the toolbar shows the Paint tool is off.
function FIX.leavePaint()
	for _ = 1, 3 do
		if not FIX.toolIs("Paint") then return true end
		keepIdentity()
		FIX.io.tap(CFG.BUILD_TOOL_KEY, 0.4)
		local stop = os.clock() + 1
		repeat task.wait(0.05) until not FIX.toolIs("Paint") or os.clock() > stop
	end
	return not FIX.toolIs("Paint")
end

-- true when the brush is in its Paint mode, false in another mode (Material), nil when that cannot be told
function FIX.brushIsPaint()
	local gui = FIX.paintGui()
	local box = gui and gui.brush and gui.brush:FindFirstChild("Container")
	local inner = box and box:FindFirstChild("Inner")
	local cur = inner and inner:FindFirstChild("CurrentMode")
	for _, d in ipairs(cur and cur:GetDescendants() or {}) do
		if d:IsA("TextLabel") and d.Text ~= "" then return d.Text:lower():find("paint", 1, true) ~= nil end
	end
	return nil
end

-- Puts the brush in Paint mode (Z is "previous mode" and Paint is the first one). False when it would not go.
function FIX.brushPaint()
	for _ = 1, 3 do
		if FIX.brushIsPaint() ~= false then return true end
		FIX.io.tap(Enum.KeyCode.Z, 0.4)
	end
	return FIX.brushIsPaint() ~= false
end

-- The colour the brush has now (a number), or nil.
function FIX.brushColor()
	local gui = FIX.paintGui()
	return gui and FIX.col8(gui.preview.BackgroundColor3) or nil
end

-- Sets the brush colour (a number, 0xRRGGBB) and waits until the colour menu's preview shows it. Returns true, or false and why.
function FIX.setBrush(n)
	local gui = FIX.paintGui()
	if not gui then return false, "the game's color menu is not there" end
	local want = FIX.colHex(n)
	for _ = 1, 3 do
		keepIdentity()
		pcall(function()
			gui.hex:CaptureFocus()
			task.wait(0.1)
			gui.hex.Text = want
			task.wait(0.05)
			gui.hex:ReleaseFocus(true)
			FIX.typed = true
		end)
		local stop = os.clock() + 0.8
		repeat
			task.wait(0.05)
			if FIX.colNear(gui.preview.BackgroundColor3, n, 0.6) then return true end
		until os.clock() > stop or cancel
		if cancel then return false, "stopped" end
	end
	return false, "the color box of the Paint tool did not take " .. want
end

-- What the game itself finds under the pointer: true when that is this part, false when it is something else, nil when that cannot be told.
function FIX.pointerIsPart(part)
	local okT, target = pcall(function() return lp:GetMouse().Target end)
	if not okT or target == nil then return nil end
	return target == part
end

-- A camera spot and a point on `part` that a ray from there hits FIRST, with room around the point: rays to four spots `margin` studs
-- around it (as the camera sees them) must hit the same part too, so a click a pixel off still lands on it. The faces of the part's box
-- are sampled from above first, then from the sides. `skip` holds the views already tried. Returns the camera, the point and the view's
-- number, or nil when no spot can reach the part (it is hidden inside the build).
FIX.PAINT_FACES = { { 2, 1 }, { 1, 1 }, { 1, -1 }, { 3, 1 }, { 3, -1 }, { 2, -1 } } -- (axis 1 = x, 2 = y, 3 = z; side)
FIX.PAINT_SAMPLES = { { 0, 0 }, { 0.5, 0.5 }, { -0.5, 0.5 }, { 0.5, -0.5 }, { -0.5, -0.5 }, { 0.8, 0 }, { -0.8, 0 }, { 0, 0.8 }, { 0, -0.8 } }
FIX.PAINT_TILTS = { Vector3.zero, Vector3.new(0, 1, 0), Vector3.new(1, 1, 0), Vector3.new(-1, 1, 0), Vector3.new(0, 1, 1), Vector3.new(0, 1, -1) }
FIX.PAINT_DISTS = { 9, 6, 13 }
-- (the second search, for a part that is only partly uncovered: finer spots, seen from closer in, the middle of a face first)
FIX.PAINT_FINE = {}
for _, a in ipairs({ 0, 0.3, -0.3, 0.6, -0.6, 0.9, -0.9 }) do
	for _, b in ipairs({ 0, 0.3, -0.3, 0.6, -0.6, 0.9, -0.9 }) do FIX.PAINT_FINE[#FIX.PAINT_FINE + 1] = { a, b } end
end
table.sort(FIX.PAINT_FINE, function(p, q)
	local dp, dq = p[1] * p[1] + p[2] * p[2], q[1] * q[1] + q[2] * q[2]
	if dp ~= dq then return dp < dq end
	if p[1] ~= q[1] then return p[1] < q[1] end
	return p[2] < q[2]
end)
FIX.PAINT_NEAR = { 5, 9, 14 }
function FIX.paintView(part, params, skip)
	local cf, half = part.CFrame, part.Size / 2
	local axes = { Vector3.xAxis, Vector3.yAxis, Vector3.zAxis }
	local halves = { half.X, half.Y, half.Z }
	local nth, casts = 0, 0
	-- Two searches. First the spots with room all around them (rays to points `margin` studs away must hit the part too, so a click a pixel
	-- off still lands on it). Then, for a part that is only partly uncovered: finer spots from closer in, with no room asked for (the pointer
	-- is checked again just before the click, by our own ray and by what the game itself finds under it).
	local stages = {
		{ margins = { 0.1, 0.03 }, samples = FIX.PAINT_SAMPLES, dists = FIX.PAINT_DISTS },
		{ margins = { false }, samples = FIX.PAINT_FINE, dists = FIX.PAINT_NEAR },
	}
	for _, stage in ipairs(stages) do
		for _, margin in ipairs(stage.margins) do
			for _, face in ipairs(FIX.PAINT_FACES) do
				local k, sign = face[1], face[2]
				local n, u, v = axes[k] * sign, axes[k % 3 + 1], axes[(k + 1) % 3 + 1]
				local hn, hu, hv = halves[k], halves[k % 3 + 1], halves[(k + 1) % 3 + 1]
				local wn = cf:VectorToWorldSpace(n)
				for _, s in ipairs(stage.samples) do
					local point = cf:PointToWorldSpace(n * hn + u * (s[1] * hu) + v * (s[2] * hv))
					for _, tilt in ipairs(FIX.PAINT_TILTS) do
						local dir = (wn + tilt * 0.8).Unit
						for _, dist in ipairs(stage.dists) do
							local eye = point + dir * dist
							casts = casts + 1
							if casts % 1500 == 0 then task.wait() end -- (a part nobody can reach takes thousands of rays: let frames pass)
							local hit = workspace:Raycast(eye, (point - eye).Unit * (dist + 2), params)
							if hit and hit.Instance == part and hit.Normal:Dot(-(hit.Position - eye).Unit) > 0.3 then
								local roomy = true
								if margin then
									local look = (hit.Position - eye).Unit
									local right = look:Cross(Vector3.yAxis)
									if right.Magnitude < 0.2 then right = look:Cross(Vector3.xAxis) end
									right = right.Unit
									local up = right:Cross(look).Unit
									for _, o in ipairs(FIX.RING) do
										local q = hit.Position + (right * o[1] + up * o[2]) * margin
										local seen = workspace:Raycast(eye, (q - eye).Unit * (dist + 3), params)
										if not (seen and seen.Instance == part) then roomy = false break end
									end
								end
								if roomy and FIX.eyeFree(eye) then
									nth = nth + 1
									if not (skip and skip[nth]) then return CFrame.lookAt(eye, hit.Position), hit.Position, nth end
								end
							end
						end
					end
				end
			end
		end
	end
end

-- The colours of the parts near `part` (to see afterwards that nothing else was painted).
function FIX.paintNear(part)
	local mine = current()
	local ok, found = pcall(function()
		local op = OverlapParams.new()
		op.FilterType = Enum.RaycastFilterType.Include
		op.FilterDescendantsInstances = { mine }
		return workspace:GetPartBoundsInRadius(part.Position, 7, op)
	end)
	local snap = {}
	for _, p in ipairs(ok and found or {}) do
		if p ~= part then snap[p] = FIX.col8(p.Color) end
	end
	return snap
end

-- One click at a part from one camera spot: the camera and the pointer go there, the pointer must be on this part by our own ray and by what
-- the game itself finds under it, then one click and a wait (`wait` seconds at most) for the colour. Returns true, or false and why.
function FIX.paintClick(job, want, look, point, params, wait)
	local part = job.part
	local p = FIX.io.aim(look, point)
	local ray = workspace.CurrentCamera:ViewportPointToRay(p.X, p.Y)
	local over = workspace:Raycast(ray.Origin, ray.Direction * 400, params)
	local mineOk = over ~= nil and over.Instance == part
	local sees = FIX.pointerIsPart(part) -- what the game itself puts under the pointer
	if mineOk and sees == false then
		task.wait(0.12) -- (it may only be a frame behind the camera)
		sees = FIX.pointerIsPart(part)
	end
	if not (mineOk and sees ~= false) then
		return false, mineOk and "the game puts another part under the pointer" or "the pointer was not over that part"
	end
	-- never click with anything but the Paint tool in Paint mode (another tool would place or delete a block instead)
	if not FIX.toolIs("Paint") then return false, "toolOff" end
	if FIX.brushIsPaint() == false then return false, "modeOff" end
	local guard = FIX.paintGuard > 0 and FIX.paintNear(part) or nil
	local _, barred = FIX.io.click(p.X, p.Y, FIX.pace, true)
	if barred then return false, barred end -- (nothing was clicked)
	local stop = os.clock() + wait
	repeat task.wait(FIX.pace.poll) until FIX.col8(part.Color) == want or os.clock() > stop or cancel
	if FIX.col8(part.Color) ~= want then return false, "the color did not change after the click" end
	if guard then
		FIX.paintGuard = FIX.paintGuard - 1
		for q, c in pairs(guard) do
			if q.Parent and not q:IsDescendantOf(job.m) and FIX.col8(q.Color) ~= c then
				FIX.paintBroken = "painting changed a part of a different block"
				FIX.trace("  paint: a part of a different block changed color, painting stopped")
				break
			end
		end
	end
	return true
end

-- A part is passed over by every ray and by the game's pointer only when BOTH its CanQuery and its CanCollide are off (checked in the live game:
-- with CanQuery off alone a ray still stops at it; CanTouch makes no difference). Both are switched on your screen only (nothing is sent to the
-- server) and put back afterwards.
-- Blocks of yours that are unclickable for a moment (part -> what its CanQuery and CanCollide were). They are put back after each try, at the end of
-- a run and when the window closes. The list lives in getgenv(), so a copy of the script that is loaded later can still put them back.
env.__PC_BLOCKERS = env.__PC_BLOCKERS or setmetatable({}, { __mode = "k" })
FIX.queryOff = env.__PC_BLOCKERS
-- While blocks of yours are click-through (CanCollide off too) the avatar would fall through the one it stands on, so it is held still (anchored,
-- on your screen) until they are put back. An avatar that is seated rides on its seat and is left alone; one that was anchored already is not touched.
-- The root part is kept in getgenv(), so a copy of the script that is loaded later can let it go again.
function FIX.freeze()
	if env.__PC_FROZEN then return end
	local char = lp.Character
	local root = char and char:FindFirstChild("HumanoidRootPart")
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if not (root and hum) or hum.SeatPart then return end
	local ok, was = pcall(function() return root.Anchored end)
	if ok and was == false then
		env.__PC_FROZEN = { root = root, was = was }
		pcall(function() root.Anchored = true end)
	end
end
function FIX.thaw()
	local held = env.__PC_FROZEN
	if held then
		env.__PC_FROZEN = nil
		pcall(function() held.root.Anchored = held.was end)
	end
end
function FIX.hideBlockers(list)
	if #list > 0 then FIX.freeze() end
	for _, b in ipairs(list) do
		if FIX.queryOff[b] == nil then
			local ok, q, c = pcall(function() return b.CanQuery, b.CanCollide end)
			if ok and type(q) == "boolean" and type(c) == "boolean" then
				FIX.queryOff[b] = { q = q, c = c }
				pcall(function() b.CanQuery = false; b.CanCollide = false end)
			end
		end
	end
end
function FIX.showBlockers()
	for b, was in pairs(FIX.queryOff) do
		pcall(function() b.CanQuery = was.q; b.CanCollide = was.c end)
		FIX.queryOff[b] = nil
	end
	if not next(FIX.ghostOff or {}) then FIX.thaw() end -- (still held while invisible parts that collide are click-through)
end
pcall(FIX.showBlockers) -- (anything an earlier copy of the script left unclickable)

-- The invisible parts of your build are made unclickable for a whole colour run (CanQuery and CanCollide off, on your screen only), so that no ray
-- of ours and no click of the game's pointer stops at one of them. They are put back after the run, when it is stopped and when the window is
-- closed. The list lives in getgenv(), so a copy of the script that is loaded later can still put them back.
env.__PC_GHOSTS = env.__PC_GHOSTS or setmetatable({}, { __mode = "k" })
FIX.ghostOff = env.__PC_GHOSTS
function FIX.hideGhosts()
	local mine = current()
	if not mine then return 0 end
	local n = 0
	local okM, blocks = pcall(partsOf, mine)
	for _, m in ipairs(okM and blocks or {}) do
		for _, d in ipairs(FIX.partsList(m)) do
			if FIX.ghostOff[d] == nil and FIX.ghost(d) then
				local okQ, q, c = pcall(function() return d.CanQuery, d.CanCollide end)
				if okQ and (q == true or c == true) then -- (one that has both off already is passed over by every ray as it is)
					if c == true then FIX.freeze() end -- (an invisible part that collides may be what holds the avatar up)
					FIX.ghostOff[d] = { q = q == true, c = c == true }
					pcall(function() d.CanQuery = false; d.CanCollide = false end)
					n = n + 1
				end
			end
		end
	end
	return n
end
function FIX.showGhosts()
	for d, was in pairs(FIX.ghostOff) do
		pcall(function()
			if type(was) == "table" then d.CanQuery, d.CanCollide = was.q, was.c else d.CanQuery = true end -- (a list made by 2.18 holds `true`)
		end)
		FIX.ghostOff[d] = nil
	end
	if not next(FIX.queryOff) then FIX.thaw() end
end
pcall(FIX.showGhosts) -- (anything an earlier copy of the script left unclickable)

-- Where could the camera be to click a covered part if the blocks of yours in front of it were not in the way? Camera spots (free of your
-- build) whose line to the part meets nothing but blocks of your build (at most FIX.PAINT.SEE_MAX of them) before it reaches the part. The line
-- aims a little off the middle of the part (blocks on the game's grid leave hair-thin cracks between them, which only look like a way in when
-- the line runs exactly along them). Returns a list of { eye, aim, len, blockers }, the spots with the fewest blockers first.
FIX.SEE_DISTS = { 9, 14, 22, 32 }
function FIX.throughViews(part)
	local mine = current()
	if not mine then return {} end
	local P = FIX.PAINT
	local size = part.Size
	local aim = part.Position + part.CFrame:VectorToWorldSpace(Vector3.new(0.13 * size.X, 0.09 * size.Y, 0.07 * size.Z))
	local found, n = {}, 0
	for _, dist in ipairs(FIX.SEE_DISTS) do
		for _, d in ipairs(FIX.ERASE_DIRS) do
			local eye = aim + d.Unit * dist
			if FIX.eyeFree(eye) then
				local ray = aim - eye
				local len = ray.Magnitude + 1
				local pr = FIX.io.params()
				local passed = {}
				pcall(function() for _, v in ipairs(pr.FilterDescendantsInstances) do passed[#passed + 1] = v end end)
				local blockers, reached = {}, false
				for _ = 1, P.SEE_MAX + 1 do
					local hit = workspace:Raycast(eye, ray.Unit * len, pr)
					if not hit then break end
					local inst = hit.Instance
					if inst == part then reached = true break end
					local okMine, isMine = pcall(function() return inst:IsDescendantOf(mine) end)
					if not (okMine and isMine) then break end
					blockers[#blockers + 1] = inst
					passed[#passed + 1] = inst
					pr.FilterDescendantsInstances = passed
				end
				if reached then
					n = n + 1
					found[#found + 1] = { eye = eye, aim = aim, len = len, blockers = blockers, n = n }
				end
			end
		end
	end
	table.sort(found, function(a, b)
		if #a.blockers ~= #b.blockers then return #a.blockers < #b.blockers end
		return a.n < b.n
	end)
	return found
end

-- A part no plain view reaches (other blocks of yours cover it): the blocks in front of it are made unclickable for the moment of one click, so
-- the click goes through to the part (the best three camera spots are tried). When the game never lets a click through (twice in a row, never
-- once the other way) the idea is dropped for the rest of the run. Returns true, or false and why ("hidden" when it cannot be done).
function FIX.paintThrough(job, want, params)
	if not FIX.PAINT.SEE or FIX.settings.see == false or FIX.seeBroken then return false, "hidden" end
	local part = job.part
	local views = FIX.throughViews(part)
	FIX.seeWhy = FIX.seeWhy or {}
	if #views == 0 then
		FIX.seeWhy["no clear line to it"] = (FIX.seeWhy["no clear line to it"] or 0) + 1
		return false, "hidden"
	end
	for i = 1, math.min(#views, FIX.PAINT.TRIES) do
		local view = views[i]
		FIX.seeTried = (FIX.seeTried or 0) + 1
		FIX.hideBlockers(view.blockers)
		local ok, good, why = pcall(function()
			local hit = workspace:Raycast(view.eye, (view.aim - view.eye).Unit * view.len, params)
			if not (hit and hit.Instance == part) then
				local okN, what = pcall(function() return hit.Instance.Parent.Name end)
				return false, "a ray still stops at " .. tostring(okN and what or "nothing")
			end
			return FIX.paintClick(job, want, CFrame.lookAt(view.eye, hit.Position), hit.Position, params, 2.5)
		end)
		FIX.showBlockers()
		if not ok then error(good, 0) end
		if cancel or paused then return false, "stopped" end
		if good then
			FIX.seeOk, FIX.seeFails = (FIX.seeOk or 0) + 1, 0
			return true
		end
		local w = tostring(why or "?")
		FIX.seeWhy[w] = (FIX.seeWhy[w] or 0) + 1
		if why == "toolOff" or why == "modeOff" then return false, why end
		if why == "the game puts another part under the pointer" then
			FIX.seeFails = (FIX.seeFails or 0) + 1
			if FIX.seeFails >= 2 and (FIX.seeOk or 0) == 0 then
				FIX.seeBroken = true
				break
			end
		end
	end
	return false, "hidden"
end

-- Paints one part: the camera looks at a spot where the first thing under the pointer is this part, one click, then the part must have
-- the colour (the Paint tool is on and its colour is `want`). Up to three views, one after the other. Returns true, or false and a reason;
-- "hidden" means that no click can reach the part from anywhere (even through the blocks in front of it).
function FIX.paintPart(job, want)
	local part = job.part
	local params = FIX.io.params()
	local skip, why = {}, "the color did not change after the click"
	for attempt = 1, FIX.PAINT.TRIES do
		if cancel or paused then return false, "stopped" end
		if not part.Parent then return false, "gone" end
		if not job.force and FIX.col8(part.Color) == want then return true end -- (an earlier click arrived late)
		local look, point, idx = FIX.paintView(part, params, skip)
		if not look then
			if attempt == 1 then return FIX.paintThrough(job, want, params) end
			break
		end
		skip[idx] = true
		local ok, reason = FIX.paintClick(job, want, look, point, params, attempt == 1 and 1.5 or 2.5)
		if ok then return true end
		if reason == "toolOff" or reason == "modeOff" then return false, reason end
		why = reason
	end
	return false, why
end

-- The standing blocks of your build, filed by type and by spot (the same way exists() files them), with the model of each.
function FIX.paintIndex(mine)
	local index = {}
	for _, m in ipairs(mine and partsOf(mine) or {}) do
		local name = identify(m) or m.Name
		local g = index[name]
		if not g then
			g = { cf = {}, center = {} }
			index[name] = g
		end
		local boxCF = m:GetBoundingBox()
		local ent = { m = m, cf = m:GetPivot(), center = boxCF.Position }
		filePut(g.cf, ent.cf.Position, ent)
		filePut(g.center, ent.center, ent)
	end
	return index
end

-- The standing block that is this item (the same rule as exists(): its spot and turn, or for blocks that look the same turned any way,
-- its box), the closest one that has not been given to another item. Returns its entry, or nil.
function FIX.paintFind(index, it, used)
	local g = index[it.name]
	if not g then return nil end
	local tol = it.loose and CFG.APPROX_RADIUS or CFG.POS_TOL
	local reach = math.max(1, math.ceil(tol / FILE_CELL))
	local target, best, bestD = it.target, nil, math.huge
	local at = target.Position
	fileFind(g.cf, at, reach, function(p)
		if not used[p.m] and sameRot(p.cf, target) then
			local d = (p.cf.Position - at).Magnitude
			if d < tol and d < bestD then best, bestD = p, d end
		end
		return false
	end)
	if best then return best end
	local aimed = FIX.AIMED[it.name]
	if it.anyRot or aimed then
		local centre = it.center
		fileFind(g.center, centre, reach, function(p)
			if not used[p.m] and not sameRot(p.cf, target) and (aimed or rotOk(it, p.cf)) then
				local d = (p.center - centre).Magnitude
				if d < tol and d < bestD then best, bestD = p, d end
			end
			return false
		end)
	end
	return best
end

-- Which parts of your build have to be painted. `items` are the blocks of the saved build as prepare() made them (with their spots on
-- your plot and, for painted ones, the colour of each part). Returns the list of parts to paint (each { m = block, part, idx = part number,
-- want = colour, name, at }) and the counts: items = blocks that have colours, right = blocks that already have them, absent = not on your
-- plot, odd = a block with another number of parts than the saved one (cannot be compared).
function FIX.paintJobs(items, mine, force)
	local index, used = FIX.paintIndex(mine), {}
	local jobs, tally = {}, { items = 0, right = 0, absent = 0, odd = 0 }
	for _, it in ipairs(items) do
		if it.cols then
			tally.items = tally.items + 1
			local ent = FIX.paintFind(index, it, used)
			if not ent then
				tally.absent = tally.absent + 1
			else
				used[ent.m] = true
				local parts = FIX.partsList(ent.m)
				if #parts ~= #it.cols then
					-- (the colours are of the visible parts: the invisible hitboxes the game adds are not counted. A save made from an older model
					-- of the block has its other invisible parts, but not the hitboxes added since: then the hitboxes alone are left out)
					local seen = FIX.visibleParts(ent.m)
					if #seen == #it.cols then
						parts = seen
					else
						local bare = FIX.withoutBoxes(ent.m)
						if #bare == #it.cols then parts = bare end
					end
				end
				if #parts ~= #it.cols then
					tally.odd = tally.odd + 1
				else
					local wrong = false
					for i, p in ipairs(parts) do
						-- (a part the mouse goes through, like the inside of a jet engine, cannot be painted by anybody: it is never asked for)
						local solid = not (p.CanQuery == false and p.CanCollide == false)
						if solid and not FIX.ghost(p) and (force or FIX.col8(p.Color) ~= it.cols[i]) then
							jobs[#jobs + 1] = { m = ent.m, part = p, idx = i, want = it.cols[i], name = it.name, at = p.Position, force = force or nil }
							wrong = true
						end
					end
					if not wrong then tally.right = tally.right + 1 end
				end
			end
		end
	end
	return jobs, tally
end

-- The order of a list of parts: columns 12 studs wide along x, each walked the other way from the one before, so the camera travels little.
function FIX.paintOrder(list)
	table.sort(list, function(a, b)
		local ca, cb = math.floor(a.at.X / 12), math.floor(b.at.X / 12)
		if ca ~= cb then return ca < cb end
		if a.at.Z ~= b.at.Z then
			if ca % 2 == 0 then return a.at.Z < b.at.Z end
			return a.at.Z > b.at.Z
		end
		return a.at.Y < b.at.Y
	end)
end

-- The parts to paint, grouped by colour (the brush is set once per colour), the colour with most parts first.
function FIX.paintGroups(jobs)
	local by, groups = {}, {}
	for _, j in ipairs(jobs) do
		local g = by[j.want]
		if not g then
			g = { color = j.want, list = {} }
			by[j.want] = g
			groups[#groups + 1] = g
		end
		g.list[#g.list + 1] = j
	end
	table.sort(groups, function(a, b)
		if #a.list ~= #b.list then return #a.list > #b.list end
		return a.color < b.color
	end)
	for _, g in ipairs(groups) do FIX.paintOrder(g.list) end
	return groups
end

-- The live build of a player that is still here (by the name a saved build has as its source), or nil.
function FIX.sourceBuild(name)
	name = tostring(name):gsub(" Aircraft$", "")
	if name == lp.Name then return nil end
	local ok, model = pcall(FIX.plotOf, name)
	return ok and model or nil
end

-- The saved build whose colours are copied: the selected build (a player's live build is read now and kept in the library, which also
-- adds the colours to an earlier copy of the same blocks), or else the build of the last run. Returns it, or nil and a reason.
function FIX.paintSource(given)
	local src = given or selected
	if src == nil then
		local job = FIX.pending or FIX.jobRead()
		src = job and FIX.lib[job.id]
		if not src then
			return nil, "Pick the build whose colors you want first."
		end
	end
	if typeof(src) == "Instance" then
		if not FIX.alive(src) then return nil, "That build is not in the game any more." end
		if FIX.isMine(src) then return nil, "That is your own plot. Pick the build whose colors you want to copy." end
		local read, why = FIX.capture(src)
		if not read then return nil, why end
		src = FIX.libSave(read) -- (kept in the library; the same blocks saved before get the colors added)
		pcall(FIX.ui.refreshLibrary)
	end
	if FIX.colorCount(src) == 0 then
		-- a build saved before colors were kept: the player may still be here with the very same blocks
		local live = src.source and FIX.sourceBuild(src.source)
		local read = live and FIX.capture(live)
		if read then
			local _, id = FIX.encode(read)
			if id == src.id and FIX.colorCount(read) > 0 then
				src = FIX.libSave(read)
				pcall(FIX.ui.refreshLibrary)
			elseif FIX.colorCount(read) > 0 then
				return nil, ("%s has built something else since \"%s\" was saved, so their colors do not line up with it any more. Pick their build under Players to copy what they have now."):format(src.source, src.name)
			end
		end
		if FIX.colorCount(src) == 0 then
			return nil, ("\"%s\" has no colors saved (it was saved before colors were kept, or its blocks are not painted). If %s is still in the game, pick them under Players and paint again."):format(
				src.name, (src.source and src.source ~= "") and src.source or "the player")
		end
	end
	return src
end

-- Builds the build that is picked, or `given` (one that FIX.make laid out).
local function run(given)
	local picked = given or selected
	if not FIX.alive(picked) then out.Text = "Pick a build first." return end
	if typeof(picked) == "Instance" and FIX.isMine(picked) then
		out.Text = "That is your own plot, so there is nothing to copy onto it. Press Save or Copy code to back it up, then pick another build."
		return
	end
	if not VIM or not pcall(function() VIM:SendMouseMoveEvent(0, 0, game) end) then
		out.Text = "Your executor cannot use VirtualInputManager."
		return
	end
	mark(nil)
	stats = { placed = 0, scaffold = 0, fixed = 0 }
	FIX.typeFails, FIX.typeOk, FIX.deferred = {}, {}, 0
	FIX.badStart = {}
	cancel, skip = false, false
	mineRef = myBuild() -- may still be nil: it appears when the first block is placed
	-- A live build is read once into a saved build first (and kept in the library). The run then works from that copy, so it
	-- does not matter if the player leaves, and a crashed run can be resumed from the file.
	local src, saveNote = picked, nil
	if typeof(src) == "Instance" and not FIX.only then
		local snap = FIX.capture(src)
		if snap then
			local entry, _, err = FIX.libSave(snap)
			src = entry
			saveNote = err and ("Could not write the library file (" .. err .. "), so this build cannot be resumed after a crash.") or nil
		end
	end
	local anchor, items, unknown, floors, lineUp = prepare(src, mineRef)
	if not anchor then out.Text = items return end
	lastUnknown = unknown
	if #items == 0 then out.Text = "No block in that build could be identified. Copy report (under Details) says more." return end
	local capturedUnknown = type(src) == "table" and src.unknown or 0
	local title = FIX.titleIn(src)
	local made = type(src) == "table" and src.made or nil

	-- (in the fill, and with the letter pieces, everything stands on what is under it, the seat too: no scaffold)
	local plan = (made == "fill" or made == "letters") and { tower = {}, notes = {}, loose = 0 } or supportPlan(items, anchor, mineRef)
	activeZone = anchor.zone
	local premarked = true
	do -- blocks that already stand on your plot (a resumed build) count as done from the start
		local shot = snapshot(mineRef, true)
		local limit = os.clock() + 2.5 -- (the build loop finds any that this leaves out, one by one)
		for i, it in ipairs(items) do
			-- (a block that stands is proof that its type can be placed: the give-up rule for a type leaves it alone)
			if not it.state and exists(shot, it) then it.state = "there" FIX.typeOk[it.name] = true end
			if i % 50 == 0 then
				if os.clock() > limit then premarked = false break end
				task.wait()
			end
		end
	end
	-- Other blocks on your plot? Resuming a build is fine (its own blocks are "there"); anything else asks first. (FIX.make has asked already.)
	if not made and not (FIX.pending and type(src) == "table" and FIX.pending.id == src.id) then
		local warning = FIX.plotWarning(type(src) == "table" and src.id or tostring(src), items, premarked)
		if warning then
			out.Text = warning
			FIX.ui.toast("Plot is not empty", "warn")
			return
		end
	end

	local tooHigh, heightCap = FIX.markHigh(items, anchor.zone)
	local total = #items - tooHigh -- what can be built: the progress and the time left count only these
	local report = { ("unknown blocks left out: %d"):format(#unknown + capturedUnknown), planText(plan) }
	if saveNote then report[#report + 1] = saveNote end
	if lineUp then report[#report + 1] = lineUp end
	if FIX.snapped and FIX.snapped.n > 0 then
		local list = {}
		for name, n in pairs(FIX.snapped.names) do list[#list + 1] = ("%s x%d"):format(name, n) end
		table.sort(list)
		report[#report + 1] = ("%d block(s) (%s) sit half a cell off the game's grid in this build, so no click can put them exactly there. They are placed %.1f studs over, the nearest spot the game allows."):format(
			FIX.snapped.n, table.concat(list, ", "), FIX.snapped.move)
	end
	if tooHigh > 0 then
		report[#report + 1] = ("%d block(s) are above the height limit (%.1f studs over the plot, from %s) and are left out."):format(
			tooHigh, heightCap.over, heightCap.why)
	elseif heightCap then
		report[#report + 1] = ("Height limit: %.1f studs over the plot (from %s). No block is above it."):format(heightCap.over, heightCap.why)
	end
	local crowd = crowded(items, mineRef)
	if crowd > 0 then
		report[#report + 1] = ("%d spot(s) already hold your own plain blocks, so they cannot be filled."):format(crowd)
	end
	FIX.showPlanOff()
	FIX.ui.mode(true)
	FIX.ui.floors(FIX.floorShares(items))
	running, paused = true, false
	pcall(FIX.guardStart)
	FIX.ui.pauseLook()
	skipB.Visible, stopB.Visible, pauseB.Visible = true, true, true
	rotationNotes = {}
	-- every spot of the build in a grid, so a part that landed in the wrong spot can be asked "are you right for any spot?"
	FIX.items, FIX.itemGrid = items, {}
	for _, item in ipairs(items) do FIX.gridAdd(FIX.itemGrid, item) end
	FIX.repairs, FIX.audited, FIX.finalAudits, FIX.wrong, FIX.eraseBroken, FIX.eraseFails = {}, 0, 0, nil, nil, 0
	FIX.planName = title
	FIX.lastResorts, FIX.lastResortAt = 0, -1
	FIX.cleans, FIX.eraseBroken, FIX.eraseFails = 0, nil, 0
	FIX.tidied, FIX.tidyLine, FIX.theirs, FIX.openMiss = 0, nil, nil, nil
	FIX.tidyEvery = math.max(CFG.TIDY_EVERY, math.floor(#items / 100))
	FIX.tidyAt = FIX.tidyEvery
	FIX.stuck = setmetatable({}, { __mode = "k" })
	-- Cubes of the scaffold kind that stand on your plot before a fresh run starts are yours, not scaffold: they are never taken out.
	-- (A resumed build and the "Remove scaffold" button see what stands as the scaffold of the earlier run.)
	if not FIX.cleanFirst and not (FIX.pending and type(src) == "table" and FIX.pending.id == src.id) then
		local theirs = {}
		for _, m in ipairs((FIX.scaffoldLeft())) do
			if not (made and FIX.make.scaffold(src, m, anchor.zone)) then theirs[m] = true end -- (left by a run of it that was stopped)
		end
		if next(theirs) then FIX.theirs = theirs end
	end
	FIX.typeWrong, FIX.typeLenient, FIX.notes = {}, {}, {}
	FIX.trips, FIX.falls, FIX.wary, FIX.lastSpot = {}, {}, 0, nil
	FIX.speedStart(total)
	lastPickWhy, everPicked, pickLog = nil, false, {}
	pickDeadline = math.huge
	local swept, noPick, reason = false, 0, "Finished"
	local misses, errors, lastIt, retries = 0, 0, nil, 0

	-- Progress: the bar on the card, and the job file a resume reads (written at most every couple of seconds).
	local job = type(src) == "table" and src.id and not FIX.only and {
		id = src.id, name = src.name, total = total, done = 0, scaffold = 0, status = "running",
		started = os.time(), updated = os.time(),
	} or nil
	FIX.pausedTotal = 0
	local startClock, startDone, lastWrite, lastDone, lastTick = os.clock(), nil, -10, -1, -1
	local function tick(force)
		if not force and os.clock() - lastTick < 0.15 then return end -- (often enough for the eye; it goes through every block of the build)
		lastTick = os.clock()
		-- built = standing; to go = still to be placed (open or missed); missed = those that were tried and missed so far;
		-- locked = could not be picked (gamepass / event tiles), which no run can place and the bar does not count
		local done, open, locked, left = 0, 0, 0, 0
		for _, it in ipairs(items) do
			local state = it.state
			if state == "placed" or state == "there" then
				done = done + 1
			elseif state == "nopick" then
				locked = locked + 1
			elseif not state or state == "missed" then
				left = left + 1
				if it.failed then open = open + 1 end
			end
		end
		FIX.openMiss = open
		FIX.tally = { built = done, left = left, missed = open, locked = locked }
		startDone = startDone or done
		local eta, made = nil, done - startDone
		if made >= 3 and os.clock() - startClock > 20 then
			eta = FIX.etaText(os.clock() - startClock - (FIX.pausedTotal or 0), made, math.max(total - locked - done, 0))
		end
		FIX.ui.progress("Building " .. title, done, total - locked, eta, nil, FIX.tally)
		if job and (force or (done ~= lastDone and os.clock() - lastWrite > 2)) then
			job.done, job.scaffold, job.updated = done, stats.scaffold, os.time()
			FIX.jobWrite(job)
			lastWrite, lastDone = os.clock(), done
		end
		return done
	end
	tick(true)

	-- Writes down how one block went. Returns a reason string when the run should end.
	local function book(it, status, failure, cleared)
		for _, note in ipairs(FIX.notes or {}) do report[#report + 1] = note end
		FIX.notes = {}
		if status == "placed" then
			it.state = "placed"
			it.careful = nil
			FIX.wary = math.max(0, (FIX.wary or 0) - 1)
			FIX.typeOk[it.name] = true
			stats.placed = stats.placed + 1
			FIX.speedGood()
		elseif status == "wrong" then
			-- It landed in the wrong spot and was taken out again (see tryBlock). This block now waits to be placed
			-- once more, slowly, and everything else carries on at the normal speed. Three wrong tries in a row, or
			-- a wrong block that will not come out, count as a miss.
			it.wrongs = (it.wrongs or 0) + 1
			it.otherFail = true
			it.careful = true
			stats.fixed = stats.fixed + 1
			FIX.speedBad()
			report[#report + 1] = ("wrong spot: %s on floor %d %s"):format(it.name, it.floor, tostring(failure))
			warn("[skyprint] " .. report[#report])
			if not cleared or it.wrongs >= 3 then
				misses = misses + 1
				it.tries = it.tries + 1
				it.attempts = (it.attempts or 0) + 1
				it.failed = true
				it.failContacts = FIX.touches(it)
				if it.attempts >= CFG.MAX_ATTEMPTS then it.state = "missed" end
			end
		elseif (status == "missed" and (FIX.noSurface(failure) or (FIX.wholeOff(failure) and (it.deferrals or 0) < CFG.DEFER_LIMIT)))
			or status == "unattached" then
			-- Nothing stands next to this block yet, so there was nothing to place it against (or the preview came out whole
			-- cells from the spot, which means the same). That is not a miss and not a speed problem: it waits (tries) until a
			-- block lands near it, or a scaffold tower is built for it (bridge).
			it.tries = it.tries + 1
			it.nested = true
			it.nestedAt = stats.placed + stats.scaffold -- (nextBlock leaves it alone until one more block has been placed)
			if FIX.wholeOff(failure) then
				it.deferrals = (it.deferrals or 0) + 1
				it.overNear = FIX.around(it) -- (with the same blocks around it the answer stays the same)
			end
			FIX.deferred = (FIX.deferred or 0) + 1
		elseif status == "missed" or status == "unattached" then
			if failure == FIX.REFUSED then it.refused = (it.refused or 0) + 1 else it.otherFail = true end
			misses = misses + 1
			it.tries = it.tries + 1
			it.attempts = (it.attempts or 0) + 1
			it.failed = true
			if it.snaps and it.attempts % 2 == 0 then FIX.snapNext(it) end
			-- retried only when a new block touches it (see nextBlock), once more in every retry sweep, and once
			-- more, slowly, before the next floor goes on top of it (see FIX.repair)
			it.failContacts = FIX.touches(it)
			if it.attempts >= CFG.MAX_ATTEMPTS then it.state = "missed" end
			if status == "missed" and not FIX.notSpeed(failure, it) then
				FIX.speedBad()
				if type(FIX.speed.mode) == "number" then it.careful = true end -- (a fixed speed stays put; this block alone goes slowly)
			end
			report[#report + 1] = ("missed %s on floor %d: %s [camera: %s]"):format(it.name, it.floor, tostring(failure), tostring(FIX.lastView))
			warn("[skyprint] " .. report[#report])
			if not FIX.notSpeed(failure, it) then -- (a block with nothing to hang from says nothing about its type)
				FIX.typeFails[it.name] = (FIX.typeFails[it.name] or 0) + 1
			end
			if not FIX.typeOk[it.name] and (FIX.typeFails[it.name] or 0) >= CFG.GIVE_UP_TYPE then
				local n = 0
				it.state = "skipped"
				for _, other in ipairs(items) do
					if other.name == it.name and (not other.state or other.state == "missed") then
						other.state = "skipped"
						n = n + 1
					end
				end
				report[#report + 1] = ("gave up on %s: %d misses and none ever placed, so %d more were skipped"):format(
					it.name, FIX.typeFails[it.name], n)
			end
		elseif status == "skipped" or status == "nopick" then
			for _, other in ipairs(items) do
				if not other.state and other.name == it.name then other.state = status end
			end
			skip = false
			if status == "nopick" then
				-- a locked (event / purchase) tile says nothing about whether picking works at all
				if not tostring(failure):find("locked", 1, true) then noPick = noPick + 1 end
				report[#report + 1] = ("could not pick %s: %s"):format(it.name, tostring(failure))
				warn("[skyprint] " .. report[#report])
				if not everPicked and noPick >= CFG.NOPICK_LIMIT then
					return "Stopped, no block could be picked (" .. tostring(failure) .. ")"
				end
			end
		elseif status == "cancel" then
			report[#report + 1] = "stopped while placing " .. it.name
		end
	end

	-- A block the run had already gone on from did not arrive, or arrived in the wrong spot. It was counted as placed, so that is taken back
	-- and it is written down like any other miss; the next few blocks are waited for again.
	local function fallen()
		FIX.land(0, true) -- (nothing else may be on its way while a block is taken out)
		local f = table.remove(FIX.falls, 1)
		FIX.wary = 8
		f.it.state = nil
		stats.placed = stats.placed - 1
		if f.why == FIX.WRONG then
			FIX.wrong = f.wrong
			return book(f.it, FIX.takeOut())
		end
		return book(f.it, "missed", f.why)
	end

	-- One round of the main loop. Returns a reason string when the run should end, nil to carry on.
	local function step()
		if #FIX.falls > 0 then return fallen() end
		if paused and not FIX.land() then return fallen() end
		waitWhilePaused()
		if cancel then return "Stopped" end
		tick()
		if stats.placed + stats.scaffold > 0 and not current() then return "Your build went away" end
		if anchor.zone and zoneOf(lp.Name) ~= anchor.zone then return "You no longer own the plot" end

		-- scaffold that nothing is placed against any more comes out while the build goes on (fewer cubes than TIDY_MIN are left for the end)
		if FIX.tidyOn() and stats.scaffold >= CFG.TIDY_MIN and stats.placed >= (FIX.tidyAt or 0) then
			if not FIX.land() then return fallen() end
			FIX.tidyAt = stats.placed + (FIX.tidyEvery or CFG.TIDY_EVERY)
			local gone = FIX.tidy(report)
			if cancel then return "Stopped" end
			if gone > 0 then return nil end
		end

		lastIt = nil
		local held = ghost()
		local heldName = held and previewName(held)
		local it, hits = nextBlock(items, current(), heldName)
		local trip = FIX.trips[#FIX.trips]
		if trip and not (it and it.name == heldName and it.floor == trip.it.floor and FIX.turnedFor(it, hits, held) and FIX.aimAhead(it)) then
			-- The last block is still on its way, and what comes next is not simply another one of the same: wait for it and look again
			-- (the best next one may hang from it). MEASURED: another kind must not be picked meanwhile. The game looks which block it places a
			-- moment after the click, and a size key pressed 0.02 s after it had the other size placed.
			if not FIX.land() then return fallen() end
			it, hits = nextBlock(items, current(), heldName)
		end
		if not it then
			-- nothing has an exact face any more: blocks whose exact rule found no flat face to click get the old search
			it, hits = nextBlock(items, current(), heldName, true)
		end
		-- Never build the next floor on top of a hole: a floor that still has blocks that missed is gone over again first
		-- (slowly, from fresh faces), and before going up a floor everything below it is checked to still be standing.
		local low = FIX.lowestFailed(items)
		if low and (not it or it.floor > low) and FIX.repair(items, low, report) then return nil end
		if it and it.floor > FIX.audited then
			FIX.audited = it.floor
			local back = FIX.audit(items, it.floor - 1)
			if back > 0 then
				report[#report + 1] = ("%d block(s) below floor %d were not standing any more and are placed again first"):format(back, it.floor)
				return nil
			end
		end
		lastIt = it
		if it then
			local status, failure, cleared = attempt(it, hits, ("Floor %d of %d, %s, %s"):format(it.floor, floors, it.name, FIX.speedText()))
			if status == "again" then return fallen() end -- (the block before this one: this one was not clicked)
			return book(it, status, failure, cleared)
		elseif swept ~= stats.placed then
			-- another pass whenever the last one placed something: missed blocks may have better neighbours now
			swept = stats.placed
			for _, other in ipairs(items) do other.tries, other.bare, other.bareRelaxed = 0, nil, nil end
		elseif not bridge(items, anchor, report) then
			-- Nothing else can be done. Go back over every block that missed, starting from a different face.
			local again = 0
			if retries < CFG.RETRY_SWEEPS then
				for _, other in ipairs(items) do
					if other.failed and (not other.state or other.state == "missed")
						and (other.attempts or 0) < CFG.MAX_ATTEMPTS then
						other.state, other.tries, other.failContacts, other.bridged = nil, 0, nil, nil
						again = again + 1
					end
				end
			end
			if again == 0 and CFG.AUTO_CLEAN and (FIX.cleans or 0) == 0 then
				-- Everything else is done: the scaffold comes out now. It also frees the room around the blocks that no camera spot
				-- could see, so the missed blocks get another go below.
				FIX.cleans = 1
				local gone, left, why = FIX.cleanScaffold()
				if cancel then return "Stopped" end
				stats.scaffold = math.max(0, stats.scaffold - gone)
				if gone + left > 0 then
					report[#report + 1] = ("scaffold: %d cube(s) taken out%s"):format(gone,
						left > 0 and (", %d could not be reached (%s)"):format(left, tostring(why)) or "")
				end
				if gone > 0 then FIX.lastResortAt = -1 end -- there is room again
			end
			if again == 0 and (FIX.lastResorts or 0) < CFG.LAST_RESORTS and stats.placed > (FIX.lastResortAt or -1) then
				-- A block that ended up missed was never given a scaffold (bridge only looks at open blocks): one more go for all that are left.
				-- (A second round only when the first one placed something.)
				local back = FIX.putBack(items)
				if back > 0 then
					FIX.lastResorts = (FIX.lastResorts or 0) + 1
					FIX.lastResortAt = stats.placed
					FIX.badStart = {}
					report[#report + 1] = ("last resort %d of %d: %d missed block(s) put back with fresh support, for one more go"):format(
						FIX.lastResorts, CFG.LAST_RESORTS, back)
					swept = false
					return nil
				end
			end
			if again == 0 and CFG.AUTO_CLEAN and (FIX.cleans or 0) == 1 and #FIX.scaffoldLeft() > 0 then
				-- the last resorts may have built new scaffold: that comes out too
				FIX.cleans = 2
				local gone, left, why = FIX.cleanScaffold()
				if cancel then return "Stopped" end
				stats.scaffold = math.max(0, stats.scaffold - gone)
				report[#report + 1] = ("scaffold: %d more cube(s) taken out%s"):format(gone,
					left > 0 and (", %d could not be reached (%s)"):format(left, tostring(why)) or "")
			end
			if again == 0 then
				-- last look before finishing: whatever is marked as built must really be standing (up to three times)
				if (FIX.finalAudits or 0) < 3 then
					FIX.finalAudits = (FIX.finalAudits or 0) + 1
					local back = FIX.audit(items, math.huge)
					if back > 0 then
						report[#report + 1] = ("final check: %d block(s) were not standing any more and are placed again"):format(back)
						swept = false
						return nil
					end
				end
				return "Finished"
			end
			retries = retries + 1
			report[#report + 1] = ("retry sweep %d of %d: %d missed block(s) tried again"):format(retries, CFG.RETRY_SWEEPS, again)
			swept = false
		end
	end

	local ok, err = xpcall(function()
		for i = 3, 1, -1 do
			keepIdentity(); hud.Text = "Starting in " .. i .. ". Keep your mouse still"
			task.wait(1)
		end
		holdCamera()

		if plan.target then startSupport(plan, report) end
		if FIX.cleanFirst then
			-- asked for by FIX.on.cleanResume: take the scaffold of earlier runs out before anything else is placed
			FIX.cleanFirst = nil
			local gone, left, why = FIX.cleanScaffold()
			report[#report + 1] = ("scaffold of earlier runs: %d cube(s) taken out%s"):format(gone,
				left > 0 and (", %d could not be reached (%s)"):format(left, tostring(why)) or "")
		end
		-- cylinders that a version before 4.3 put half a cell over come out first: the right ones go where they are in the way
		local okOver, over = pcall(FIX.halfOver, items, current())
		if okOver and #over > 0 and not cancel then
			hud.Text = ("Taking out %d cylinder%s of the wrong kind"):format(#over, #over == 1 and "" or "s")
			FIX.wrong = over
			local gone, _, why = FIX.clear()
			report[#report + 1] = ("%d of %d block(s) that an older version put half a cell over taken out%s"):format(gone, #over,
				why and (" (" .. tostring(why) .. ")") or "")
		elseif not okOver then
			warn("[skyprint] lookalike check: " .. tostring(over))
		end

		while true do
			local okStep, result = xpcall(step, function(e) return tostring(e) .. "\n" .. debug.traceback() end)
			if not okStep then
				-- an error inside one block only costs that block, not the whole run
				errors = errors + 1
				report[#report + 1] = "script error (block skipped): " .. tostring(result):match("^[^\n]*")
				warn("[skyprint] " .. tostring(result))
				if lastIt then
					lastIt.tries = CFG.TRIES_PER_BLOCK
					lastIt.attempts = (lastIt.attempts or 0) + 1
					lastIt.failed = true
					if lastIt.attempts >= CFG.MAX_ATTEMPTS then lastIt.state = "missed" end
				end
				if errors >= CFG.ERROR_LIMIT then
					reason = "Stopped, too many script errors (last: " .. tostring(result):match("^[^\n]*") .. ")"
					break
				end
				task.wait(0.5)
			elseif result then
				reason = result
				break
			end
		end
	end, function(e) return tostring(e) .. "\n" .. debug.traceback() end)

	FIX.land(0, true) -- (stopped right after a click: the count below is of what really stands)
	for _, f in ipairs(FIX.falls) do
		f.it.state = nil
		stats.placed = stats.placed - 1
	end
	FIX.trips, FIX.falls, FIX.wrong = {}, {}, nil
	running, paused = false, false
	releaseCamera()
	keepIdentity()
	FIX.searchClear()
	if not ok then warn("[skyprint] " .. tostring(err)) end
	FIX.theirs = nil
	FIX.pace = FIX.PACES[1]
	pcall(FIX.leaveDelete)
	pickDeadline = math.huge
	FIX.ui.mode(false)
	skipB.Visible, stopB.Visible, pauseB.Visible = false, false, false

	local snap = snapshot(current(), true)
	local count = { placed = 0, there = 0, nopick = 0, skipped = 0, missed = 0, blocked = 0, left = 0, high = 0 }
	local problems, problemNames = {}, {}
	local locks, lockNames = {}, {} -- blocks that cannot be picked (a gamepass or an event item you do not have)
	for _, it in ipairs(items) do
		local state = it.state or (exists(snap, it) and "there") or (it.failed and "missed") or "left"
		count[state] = (count[state] or 0) + 1
		if state == "nopick" then
			if not locks[it.name] then lockNames[#lockNames + 1] = it.name end
			locks[it.name] = (locks[it.name] or 0) + 1
		elseif state ~= "placed" and state ~= "there" and state ~= "high" then
			if not problems[it.name] then problemNames[#problemNames + 1] = it.name end
			problems[it.name] = (problems[it.name] or 0) + 1
		end
	end
	out.Text = ("%s: %d placed, %d already there, %d not pickable, %d skipped, %d missed, %d blocked, %d not reached, %d unknown. Scaffold blocks left standing: %d.%s"):format(
		reason, count.placed, count.there, count.nopick, count.skipped, count.missed, count.blocked, count.left,
		#unknown + capturedUnknown, stats.scaffold, ok and "" or "\n" .. tostring(err))
	if count.high > 0 then
		out.Text = out.Text .. ("\n%d block(s) above the build height limit were left out."):format(count.high)
	end
	if FIX.saveSpace then
		out.Text = out.Text .. (FIX.saveSpace == "full"
			and "\nThe game says this build is too big for your save space: it is not saved any more until you make room."
			or "\nThe game says this build is close to the limit of your save space.")
	end
	if stats.fixed > 0 then
		out.Text = out.Text .. ("\nFixed along the way: %d wrong block(s) taken out and placed again."):format(stats.fixed)
	end
	if (FIX.tidied or 0) > 0 then
		out.Text = out.Text .. ("\nScaffold taken out while building: %d cube(s)."):format(FIX.tidied)
	end
	table.insert(report, 1, out.Text)
	if stats.placed + stats.scaffold == 0 and anchor.zone then
		local line = groundCheck(items, anchor.zone)
		table.insert(report, 2, line)
		out.Text = out.Text .. "\n" .. planText(plan) .. "\n" .. line
		warn("[skyprint] " .. out.Text)
	end
	lastReport = report
	print("[skyprint] " .. out.Text)
	if #problemNames > 0 then
		table.sort(problemNames, function(a, b)
			if problems[a] ~= problems[b] then return problems[a] > problems[b] end
			return a < b
		end)
		local top = {}
		for i = 1, math.min(#problemNames, 4) do top[i] = ("%s x%d"):format(problemNames[i], problems[problemNames[i]]) end
		out.Text = out.Text .. "\nNot built, by type: " .. table.concat(top, ", ") .. (#problemNames > 4 and ", ..." or "") .. "."
	end
	if #lockNames > 0 then
		table.sort(lockNames, function(a, b)
			if locks[a] ~= locks[b] then return locks[a] > locks[b] end
			return a < b
		end)
		local all, top = {}, {}
		for i, name in ipairs(lockNames) do
			all[i] = ("%s x%d"):format(name, locks[name])
			if i <= 4 then top[i] = all[i] end
		end
		out.Text = out.Text .. ("\nLocked, so no run can place them (a gamepass or an event item the game does not let you pick): %s%s."):format(
			table.concat(top, ", "), #lockNames > 4 and ", ..." or "")
		report[#report + 1] = "locked blocks (no tile to pick, a gamepass or an event item): " .. table.concat(all, ", ")
	end
	if count.missed > 0 or count.left > 0 or count.blocked > 0 or count.nopick > 0 then
		out.Text = out.Text .. "\nCopy report (under Details) has all of it, ready to paste in the chat."
	end
	-- the unfinished-build note: done when nothing is left, else a Resume banner shows next time (also after a crash)
	if job then
		job.done, job.scaffold, job.updated = count.placed + count.there, stats.scaffold, os.time()
		-- (blocks that cannot be picked at all, such as locked ones, are no reason for a Resume: it would only try them again)
		job.status = (reason == "Finished" and count.left + count.missed + count.blocked + count.skipped == 0)
			and "done" or "stopped"
		FIX.jobWrite(job)
	end
	if type(src) == "table" and src.id then FIX.lastLocked = { id = src.id, n = count.nopick } end
	if reason ~= "Stopped" then -- (a build you stopped yourself needs no alert)
		local gaps = count.left + count.missed + count.blocked + count.nopick + count.skipped
		local done = count.placed + count.there
		local clean = reason == "Finished" and gaps == 0
		FIX.alert(
			clean and "Build finished" or reason == "Finished" and "Build finished with gaps" or "Build stopped",
			clean and ("%s: all %d blocks are on your plot."):format(title, #items - count.high)
				or reason == "Finished" and ("%s: %d of %d blocks built, %d missed, %d not reached, %d locked."):format(
					title, done, #items - count.high, count.missed, count.left + count.blocked, count.nopick)
				or ("%s: %d of %d blocks built. %s"):format(title, done, #items - count.high, reason),
			clean)
	end
	pcall(FIX.checkJob)
	pcall(FIX.ui.restudy)
	FIX.lastBuild = { text = out.Text, report = report, reason = reason, of = src, built = count.placed + count.there, total = #items - count.high }
	if reason == "Finished" and not made then pcall(FIX.autoSettings, src) end
end

local function guarded(fn)
	return function(...)
		keepIdentity()
		if busy then return end
		busy = true
		local ok, err = xpcall(fn, function(e)
			local text = tostring(e) .. "\n" .. debug.traceback()
			warn("[skyprint] " .. text) -- printing needs no identity, so the real error is never lost
			return text
		end, ...)
		keepIdentity()
		busy = false
		if not ok then out.Text = err end
	end
end

---- what the window's buttons do (the window calls these by name, see FIX.buildUI)
-- " (N blocks of the original could not be identified, so they are left out)" for a build that has some, else ""
function FIX.gapNote(snap)
	local n = snap and snap.unknown or 0
	if n <= 0 then return "" end
	return (" %d block%s of the original could not be identified and %s left out."):format(n, n == 1 and "" or "s", n == 1 and "is" or "are")
end

function FIX.clip(str)
	local put = setclipboard or toclipboard
	return put ~= nil and (pcall(put, str))
end

-- Looks for a build that was being made when the game or the script stopped. The window picks it by itself, with Resume build as the next
-- thing to do.
function FIX.checkJob()
	local job = FIX.jobRead()
	FIX.pending = job and job.status ~= "done" and job.status ~= "dismissed" and FIX.lib[job.id] and job or nil
	FIX.ui.banner(FIX.pending)
end

-- Where every floor of a build ends, as shares of all its blocks (the ticks on the card).
function FIX.floorShares(items)
	local per, last = {}, 0
	for _, it in ipairs(items) do
		if it.floor and it.state ~= "high" then
			per[it.floor] = (per[it.floor] or 0) + 1
			last = math.max(last, it.floor)
		end
	end
	local n, sum, out_ = 0, 0, {}
	for f = 1, last do n = n + (per[f] or 0) end
	for f = 1, last - 1 do
		sum = sum + (per[f] or 0)
		out_[f] = sum / math.max(n, 1)
	end
	return out_
end

FIX.on.map = guarded(summary)
-- A build from the website is kept in the library before anything is done with it (a build that stops goes on from there).
function FIX.keepOnline()
	local s = selected
	if type(s) ~= "table" or FIX.lib[s.id] == s or not s.records then return end
	local entry = FIX.libSave(s)
	FIX.ui.refreshLibrary()
	FIX.pick(entry)
end
FIX.on.build = guarded(function()
	FIX.keepOnline()
	run()
end)
FIX.on.report = guarded(copyReport)
FIX.on.checkSetup = guarded(function()
	local lines, bad, warn = FIX.checkSetup()
	out.Text = (bad == 0 and warn == 0 and "Setup check: everything a build needs is there.\n"
		or ("Setup check: %d problem(s), %d warning(s).\n"):format(bad, warn)) .. table.concat(lines, "\n")
	FIX.ui.toast(bad > 0 and (bad .. " problem(s) found") or warn > 0 and (warn .. " warning(s)")
		or "Setup looks good", bad > 0 and "bad" or warn > 0 and "warn" or nil)
end)
FIX.on.skipType = function() skip = true end
FIX.on.stop = function() cancel = true end
FIX.on.pause = togglePause

-- What it brought to save a build that was in the library already: "colors", "settings", both, or nil.
function FIX.savedNews(cols, sets)
	return cols and sets and "colors and settings" or cols and "colors" or sets and "settings" or nil
end
FIX.on.save = guarded(function()
	if type(selected) == "table" then
		if FIX.lib[selected.id] == selected then out.Text = "That build is already in your library." return end
		FIX.keepOnline()
		out.Text = ("Saved \"%s\" from the website: %d blocks%s."):format(selected.name, selected.count, FIX.colorNote(selected))
		FIX.ui.toast("Saved to your library")
		return
	end
	if not FIX.alive(selected) then out.Text = "Click a player's name in the list first." return end
	local snap, why = FIX.capture(selected)
	if not snap then
		out.Text = why
		FIX.ui.toast("Could not save", "bad")
		return
	end
	local entry, isNew, err, cols, sets = FIX.libSave(snap)
	local news = FIX.savedNews(cols, sets)
	local okW, web = pcall(FIX.webSaved, entry)
	web = okW and web or ""
	FIX.ui.refreshLibrary()
	if news then
		out.Text = ("\"%s\" is already in your library. The %s of its blocks are up to date now%s.%s"):format(entry.name, news,
			cols and (" (%d of %d have a color)"):format(FIX.colorCount(entry), entry.count) or "", err and (" (not written to a file: " .. err .. ")") or "")
		FIX.ui.toast(news:sub(1, 1):upper() .. news:sub(2) .. " updated")
	elseif not isNew then
		out.Text = ("\"%s\" is already in your library (the same blocks, saved %s)."):format(entry.name, FIX.ago(entry.stamp))
		FIX.ui.toast("Already saved", "warn")
	elseif err then
		out.Text = ("Saved \"%s\" (%d blocks), but only until you close Roblox: %s. Use Copy code to keep it."):format(
			entry.name, entry.count, err)
		FIX.ui.toast("Saved (memory only)", "warn")
	else
		out.Text = ("Saved \"%s\": %d blocks%s. It is in your library and in the workspace folder %s/library.%s"):format(
			entry.name, entry.count, FIX.colorNote(entry), FIX.ROOT, FIX.gapNote(entry))
		FIX.ui.toast(web ~= "" and "Saved, and sent to the website" or "Saved to your library")
	end
	out.Text = out.Text .. web
	pcall(FIX.ui.webLook)
end)

-- Straight to the website, the library stays as it is. `name`: "" lets the website make one.
FIX.on.send = guarded(function(name)
	if type(selected) == "table" or not FIX.alive(selected) then out.Text = "Click a player's name in the list first." return end
	local snap, why = FIX.capture(selected)
	local state, title, id
	if snap then state, title, id = FIX.webSend(snap, name) why = title end
	keepIdentity()
	if not state then
		out.Text = "It was not sent: " .. tostring(why)
		FIX.ui.toast(tostring(why), "bad")
		return false
	end
	FIX.ui.askOff()
	if state == "on" then
		out.Text = ("\"%s\" is on the website: %s. It is not in your library."):format(title, FIX.webUrl("/b/" .. id))
		FIX.ui.toast("It is on the website now")
	else
		out.Text = ("\"%s\" was sent. It is on the website when somebody looked at it and took it; a note here tells you. It is not in your library."):format(title)
		FIX.ui.toast(FIX.web.key and "Sent. Allow it in your Discord" or "Sent. Somebody looks at it first")
	end
	if #out.Text > 0 and FIX.ui.refreshWebsite and state == "on" then task.spawn(FIX.ui.refreshWebsite, true) end
	pcall(FIX.ui.webLook)
end)

FIX.on.copy = guarded(function()
	local snap = selected
	if type(snap) ~= "table" then
		if not FIX.alive(snap) then out.Text = "Pick a build first." return end
		local read, why = FIX.capture(snap)
		if not read then
			out.Text = why
			FIX.ui.toast("Could not read that build", "bad")
			return
		end
		snap = FIX.libSave(read) -- the copy is kept in the library too
		FIX.ui.refreshLibrary()
	end
	local code = FIX.libCode[snap.id] or FIX.encode(snap)
	if FIX.clip(code) then
		out.Text = ("Build code for \"%s\" copied (%d blocks, %d characters). Keep it anywhere. To build it later, paste it into the box under Library and press Import.%s%s"):format(
			snap.name, snap.count, #code, FIX.gapNote(snap),
			#code > 60000 and (" It is very long: if pasting is slow, save the code as %s/import.txt in your executor's workspace folder and press Import with the box empty."):format(FIX.ROOT) or "")
		FIX.ui.toast("Build code copied")
	else
		print(code)
		out.Text = "This executor cannot use the clipboard, so the code was printed to the F9 console."
		FIX.ui.toast("Code printed to the console", "warn")
	end
end)

FIX.on.import = guarded(function()
	local box = FIX.ui.importBox
	local text, fromFile = box.Text, false
	if text:gsub("%s", "") == "" then
		-- empty box: a code saved as PlaneCrazyCloner/import.txt in the executor's workspace folder is used instead
		local path = FIX.ROOT .. "/import.txt"
		local okFile, there = pcall(function() return FIX.canSave() and isfile(path) end)
		if okFile and there then
			local okRead, body = pcall(readfile, path)
			if okRead then text, fromFile = body, true end
		end
		if not fromFile then
			out.Text = ("Paste a build code — or a short code like 22DE8935, or a build's link — into the box first (click the box, then Ctrl+V). Or save a full code as %s in your executor's workspace folder and press Import."):format(path)
			return
		end
	end
	-- a link to a build on the website (or just its number) works as well as its code
	local snap, why
	local id = FIX.webId(text)
	if id then snap, why = FIX.webGet(id) else snap, why = FIX.decode(text) end
	if not snap then
		out.Text = why
		FIX.ui.toast("Could not import that code", "bad")
		return
	end
	local entry, isNew, err, cols, sets = FIX.libSave(snap)
	local news = FIX.savedNews(cols, sets)
	if not fromFile then box.Text = "" end
	FIX.ui.refreshLibrary()
	FIX.pick(entry)
	if news then isNew = true end -- (the code brought something new)
	out.Text = (isNew and "Imported \"%s\": %d blocks%s. Press Build to build it.%s"
		or "\"%s\" (%d blocks) was already in your library%s. Press Build to build it.%s"):format(
		entry.name, entry.count,
		(news and (" (it was in your library already; its %s are up to date now)"):format(news) or FIX.colorNote(entry)) .. (err and (" (not written to a file: " .. err .. ")") or ""),
		FIX.gapNote(entry))
	FIX.ui.toast(news and news:sub(1, 1):upper() .. news:sub(2) .. " updated" or isNew and "Build imported" or "Already in your library", not (isNew or news) and "warn" or nil)
end)

-- Delete asks twice: the first click turns the button into "Click again to delete" for three seconds.
FIX.on.delete = guarded(function()
	local s = selected
	if type(s) ~= "table" then out.Text = "Pick a saved build on the Library tab first." return end
	local ask = FIX.deleteAsk
	if not ask or ask.id ~= s.id or os.clock() - ask.t > 3 then
		FIX.deleteAsk = { id = s.id, t = os.clock() }
		FIX.ui.deleteB.Text = "Click again to delete"
		task.delay(3.2, function()
			if FIX.deleteAsk and FIX.deleteAsk.id == s.id then FIX.ui.deleteB.Text = "Delete" end
		end)
		return
	end
	FIX.deleteAsk = nil
	FIX.ui.deleteB.Text = "Delete"
	FIX.libRemove(s.id)
	selected = nil
	FIX.ui.refreshLibrary()
	FIX.checkJob()
	out.Text = ("Removed \"%s\" from your library."):format(s.name)
	FIX.ui.toast("Removed from library", "warn")
end)

FIX.on.resume = guarded(function()
	local job = FIX.pending
	local snap = job and FIX.lib[job.id]
	if not snap then
		out.Text = "The saved copy of that build is gone, so it cannot be resumed."
		return
	end
	FIX.pick(snap)
	run()
end)

-- Takes the scaffold out of a build that is loaded (after a run). Needs the build to have been started or resumed in this session.
FIX.on.cleanup = guarded(function()
	if running then out.Text = "A build is running. Wait until it has finished, or stop it first." return end
	if not FIX.items then
		local ok, why = FIX.loadPlan()
		if not ok then out.Text = why return end
	end
	local list, known = FIX.scaffoldLeft()
	if not known then
		out.Text = "The script does not know which blocks belong to the build yet. Press Resume build once first."
		return
	end
	-- Only with the right build in mind: the cubes that are part of it are the ones that must stay.
	local have, total = FIX.planStanding()
	if total > 0 and have < total * 0.6 then
		out.Text = ("Only %d of the %d blocks of %s are standing on your plot, so I cannot tell scaffold from the plane. Press Resume build first."):format(
			have, total, FIX.planName and ("\"" .. FIX.planName .. "\"") or "the last build")
		return
	end
	if #list == 0 then out.Text = "No scaffold blocks are left on your plot." return end
	FIX.eraseBroken, FIX.eraseFails = nil, 0
	cancel, skip = false, false
	FIX.ui.mode(true)
	running, paused = true, false
	FIX.ui.pauseLook()
	skipB.Visible, stopB.Visible, pauseB.Visible = false, true, true
	local gone, left, why, back = 0, 0, nil, 0
	local ok, err = xpcall(function()
		for i = 3, 1, -1 do
			keepIdentity(); hud.Text = "Starting in " .. i .. ". Keep your mouse still"
			task.wait(1)
		end
		holdCamera()
		gone, left, why = FIX.cleanScaffold()
		back = FIX.audit(FIX.items, math.huge)
		-- (a plan loaded by the button has no "placed" marks, so also count the build's blocks that stood before and do not now)
		back = math.max(back, have - (FIX.planStanding()))
	end, function(e) return tostring(e) .. "\n" .. debug.traceback() end)
	running, paused = false, false
	releaseCamera()
	keepIdentity()
	pcall(FIX.leaveDelete)
	FIX.ui.mode(false)
	skipB.Visible, stopB.Visible, pauseB.Visible = false, false, false
	out.Text = ("Scaffold: %d block(s) taken out%s.%s%s"):format(gone,
		left > 0 and (", %d could not be reached (%s)"):format(left, tostring(why)) or "",
		back > 0 and (" %d block(s) of the build were not standing any more: press Resume build to put them back."):format(back) or "",
		ok and "" or "\n" .. tostring(err))
	warn("[skyprint] " .. out.Text)
	if gone > 0 then FIX.ui.toast("Scaffold removed") end
end)

-- Runs the last build again (its blocks that stand are "already there"), taking the scaffold of earlier runs out first. Works
-- for a finished build too, and after the script was loaded again (the plan is read from the library).
FIX.on.cleanResume = guarded(function()
	if running then out.Text = "A build is running. Wait until it has finished, or stop it first." return end
	local job = FIX.pending or FIX.jobRead()
	local snap = job and FIX.lib[job.id]
	if not snap then
		out.Text = "The saved copy of the last build is gone. Pick the build in the library and press Build instead."
		return
	end
	FIX.pick(snap)
	FIX.cleanFirst = true
	-- (the plot holds scaffold that is about to come out, so the "plot is not empty" question is already answered)
	FIX.confirm = { key = snap.id, at = os.clock() }
	local ok, err = pcall(run)
	FIX.cleanFirst = nil -- (also after an error: the next build must not take your own cubes for scaffold)
	if not ok then error(err, 0) end
end)

-- The pace of the painting: the speed picked on the speed button (a number), else steady. For a while after a miss it is careful,
-- but never faster than the speed picked.
function FIX.paintPace(calm)
	local mode = FIX.speed.mode
	local base = type(mode) == "number" and FIX.NUMBERED[mode] or FIX.PACES[2]
	if calm then return FIX.slower(base, FIX.PACES[1]) end
	return base
end

-- Goes through the groups of parts (one brush colour each) with the Paint tool on: one round. `res` gets the counts (and, for the rounds after
-- this one, what was learnt: parts nobody can reach, block types that never took paint). Everything that can end the run early (a stop,
-- a tool that will not open) is written to res.stop; the caller always puts the tool, camera and window back.
function FIX.paintRun(groups, total, res, title, round)
	local P = FIX.PAINT
	round = round or 1
	res.given, res.keyOk, res.recoveries = res.given or {}, res.keyOk or {}, res.recoveries or 0
	res.unreachable, res.failedPart, res.skippedPart = res.unreachable or {}, res.failedPart or {}, res.skippedPart or {}
	res.paintedPart = res.paintedPart or {}
	local gaveUp, fails = {}, {} -- block type + part number -> failures in a row / given up on (in this round)
	local streak, calm, done, started, redo = 0, round > 1 and P.CALM or 0, 0, os.clock(), 0
	local label = round > 1 and ("%s (round %d)"):format(title, round) or title
	FIX.paintGuard, FIX.paintBroken = P.GUARD, nil
	local function pace() FIX.pace = FIX.paintPace(calm > 0) end -- (careful for a while after a miss, and all through the later rounds' start)
	pace()
	if not FIX.paintMode(true) then
		res.stop = "the Paint tool would not open. Go back to building (leave your plane) and paint again"
		return
	end
	task.wait(0.6) -- (the colour menu slides in)
	if not FIX.paintGui() then
		res.stop = "the game's color menu is not there (was the game updated?)"
		return
	end
	if not FIX.brushPaint() then
		res.stop = "the brush is in a mode other than Paint and would not switch back"
		return
	end
	if round == 1 then res.oldBrush = FIX.brushColor() end
	for gi, g in ipairs(groups) do
		if cancel or res.stop or FIX.paintBroken then break end
		local brushOk, i = false, 1
		while i <= #g.list do
			if cancel or res.stop or FIX.paintBroken then break end
			local job = g.list[i]
			if paused then
				-- leave the Paint tool and the camera while paused, come back (and set the colour again) when it goes on
				FIX.leavePaint()
				FIX.io.pause()
				if cancel then break end
				if not FIX.paintMode(true) then
					res.stop = "the Paint tool would not open again after the pause"
					break
				end
				task.wait(0.6)
				FIX.brushPaint()
				brushOk = false
			end
			if not brushOk then
				local okBrush, whyBrush = FIX.setBrush(g.color)
				if not okBrush then
					if not cancel then res.stop = whyBrush end
					break
				end
				brushOk = true
			end
			local key = job.name .. " part " .. job.idx
			local advance = true
			keepIdentity()
			hud.Text = ("Painting %d of %d%s: %s in %s (color %d of %d)"):format(done + 1, total, round > 1 and (", round " .. round) or "", job.name, FIX.colHex(g.color), gi, #groups)
			if not job.part.Parent then
				res.gone = res.gone + 1
			elseif not job.force and FIX.col8(job.part.Color) == g.color then
				res.right = res.right + 1 -- (an earlier click, or the game itself, already gave it this colour)
			elseif gaveUp[key] or (res.given[key] or 0) >= 2 then
				res.skipped = res.skipped + 1
				res.skippedPart[job.part] = true
			else
				local ok, why = FIX.paintPart(job, g.color)
				if ok then
					res.painted = res.painted + 1
					res.paintedPart[job.part] = true
					res.keyOk[key] = true
					res.failedPart[job.part], res.skippedPart[job.part] = nil, nil
					fails[key], streak, redo, res.recoveries = 0, 0, 0, 0
					if calm > 0 then
						calm = calm - 1
						pace()
					end
				elseif why == "hidden" then
					res.hidden = res.hidden + 1
					res.hiddenBy[job.name] = (res.hiddenBy[job.name] or 0) + 1
					res.unreachable[job.part] = true
				elseif why == "gone" then
					res.gone = res.gone + 1
				elseif why == "stopped" then
					advance = false -- (paused or stopped in the middle of it: the same part again, after the pause)
				elseif why == "toolOff" or why == "modeOff" then
					-- something switched the tool or the brush mode (a key pressed in the game): nothing was clicked; put it back and
					-- try the same part again, but not for ever
					advance = false
					redo = redo + 1
					if redo > P.REDO then
						res.stop = "the Paint tool keeps being switched off (a key pressed in the game?). Keep your hands off the keyboard while it paints"
					elseif not FIX.paintMode(true) then
						res.stop = "the Paint tool was switched off and would not come back"
					else
						task.wait(0.5)
						if not FIX.brushPaint() then
							res.stop = "the brush is in a mode other than Paint and would not switch back"
						end
						brushOk = false
					end
				else
					res.failed = res.failed + 1
					res.why[why] = (res.why[why] or 0) + 1
					res.failedBy[job.name] = (res.failedBy[job.name] or 0) + 1
					res.failedPart[job.part] = why
					fails[key] = (fails[key] or 0) + 1
					streak = streak + 1
					calm = P.CALM
					pace()
					-- a block type that took paint before has parts that are just hard to reach: it gets twice as many tries before the rest of
					-- it is left alone; one that was given up on in an earlier round gets only two
					local limit = res.keyOk[key] and P.GIVEUP * 2 or ((res.given[key] or 0) >= 1 and 2 or P.GIVEUP)
					if fails[key] >= limit then
						gaveUp[key] = true
						res.given[key] = (res.given[key] or 0) + 1
						if #res.notes < 40 then
							res.notes[#res.notes + 1] = ("%s: %s (%d in a row), the rest of them are left alone"):format(key, why, fails[key])
						end
					end
					if streak >= P.STUCK then
						-- many misses in a row: the tool may be in a bad state. Switch it off and on again and go on; only when that does
						-- not help (and not one paint has worked in between) the run ends
						res.recoveries = res.recoveries + 1
						if res.recoveries > P.RECOVER then
							res.stop = ("%d parts in a row would not take the paint, even after the Paint tool was switched off and on again (%s)"):format(streak, why)
						else
							if #res.notes < 40 then res.notes[#res.notes + 1] = ("%d misses in a row: the Paint tool was switched off and on again"):format(streak) end
							FIX.leavePaint()
							task.wait(1.5)
							if not FIX.paintMode(true) then
								res.stop = "the Paint tool was switched off and would not come back"
							else
								task.wait(0.6)
								FIX.brushPaint()
								brushOk = false
							end
							streak = 0
						end
					end
				end
			end
			if advance then
				i = i + 1
				done = done + 1
				if done % 3 == 0 or done == total then
					local eta
					if done >= 6 and os.clock() - started > 15 then
						local mins = (os.clock() - started) / done * math.max(total - done, 0) / 60
						eta = mins < 1 and "under a minute left" or ("about %d min left"):format(math.ceil(mins))
					end
					keepIdentity()
					FIX.ui.progress("Painting " .. label, done, total, eta, "parts")
				end
			end
		end
	end
	if FIX.paintBroken then res.stop = FIX.paintBroken end
end

-- The whole painting: a first round over everything that differs, then more rounds over what is still wrong (the parts no click can reach are
-- not tried again), a little slower, until nothing is left, a round gains nothing (the first repeat is always made) or FIX.PAINT.SWEEPS rounds are
-- done. Then the brush gets the colour it had before (it is the game's, not ours).
function FIX.paintSweeps(items, mine, groups, total, res, title)
	local P = FIX.PAINT
	local round, before = 1, res.painted
	res.rounds = 1
	res.paintedPart, res.roundLog = res.paintedPart or {}, res.roundLog or {}
	local function logRound(n, count, p0, h0, f0)
		res.roundLog[#res.roundLog + 1] = ("round %d: %d to paint, %d painted, %d hidden, %d missed"):format(
			n, count, res.painted - p0, res.hidden - h0, res.failed - f0)
	end
	pcall(FIX.hideGhosts)
	local p0, h0, f0 = res.painted, res.hidden, res.failed
	FIX.paintRun(groups, total, res, title, 1)
	logRound(1, total, p0, h0, f0)
	while round < P.SWEEPS do
		if cancel or res.stop or FIX.paintBroken then break end
		if round >= 2 and res.painted - before == 0 then break end
		pcall(FIX.hideGhosts) -- (the game may have added more since)
		local okJobs, jobs = pcall(FIX.paintJobs, items, mine)
		if not okJobs then break end
		local again, back = {}, 0
		for _, j in ipairs(jobs) do
			if j.part.Parent and not res.unreachable[j.part] then
				again[#again + 1] = j
				if res.paintedPart[j.part] then back = back + 1 end
			end
		end
		if #again == 0 then break end
		round = round + 1
		res.rounds, before = round, res.painted
		res.reverted = (res.reverted or 0) + back
		keepIdentity()
		hud.Text = ("Round %d: %d part%s %s still wrong, painting %s again"):format(round, #again, #again == 1 and "" or "s", #again == 1 and "is" or "are", #again == 1 and "it" or "them")
		task.wait(1) -- (the game settles)
		p0, h0, f0 = res.painted, res.hidden, res.failed
		FIX.paintRun(FIX.paintGroups(again), #again, res, title, round)
		logRound(round, #again, p0, h0, f0)
	end
	if res.oldBrush and FIX.toolIs("Paint") then
		local wasCancel = cancel
		cancel = false
		pcall(FIX.setBrush, res.oldBrush)
		cancel = wasCancel
	end
end

---------------------------------------------------------------- fast painting
-- One part is painted with a click, to see which message the game sends for a paint; that message then goes out for every other part,
-- several at a time. What does not take it is painted with the camera.
-- (START messages are on their way at once at first, up to MOST while the answers are yes. More at once is not faster: the server takes about
-- 17 parts a second either way. AHEAD: how far it may look for a part of a kind that is known to work while a new kind is tried)
FIX.FAST = { START = 6, MOST = 8, AHEAD = 40, SETTLE = 0.6 }

-- The catcher: while it is armed, the first call the GAME makes (not this script) of a RemoteFunction under ReplicatedStorage.Remotes
-- with a part and a Color3 is kept as the paint message. Hooked once per game session (kept in getgenv, so a reloaded copy of the
-- script uses the same one); it only looks while armed.
function FIX.paintCatcher()
	local env = (type(getgenv) == "function" and getgenv()) or nil
	if not env then return nil, "your executor has no getgenv" end
	local c = env.__PC_PAINT_CATCH
	if c and c.unhook then return c end
	if type(hookmetamethod) ~= "function" or type(newcclosure) ~= "function" or type(checkcaller) ~= "function" then
		return nil, "your executor cannot hook (hookmetamethod)"
	end
	local remotes = ReplicatedStorage:FindFirstChild("Remotes")
	if not remotes then return nil, "the game has no Remotes folder" end
	c = { armed = false, remote = c and c.remote or nil }
	local function seen(me, a, b)
		if c.armed and c.remote == nil and typeof(a) == "Instance" and a:IsA("BasePart") and typeof(b) == "Color3"
			and typeof(me) == "Instance" and me:IsA("RemoteFunction") and me:IsDescendantOf(remotes) then
			c.remote = me
		end
	end
	local okHook, why = pcall(function()
		local oldCall
		oldCall = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
			if c.armed and c.remote == nil and not checkcaller() and getnamecallmethod() == "InvokeServer" then pcall(seen, self, ...) end
			return oldCall(self, ...)
		end))
		local oldIndex
		oldIndex = hookmetamethod(game, "__index", newcclosure(function(self, key)
			local v = oldIndex(self, key)
			if c.armed and c.remote == nil and key == "InvokeServer" and not checkcaller() and typeof(v) == "function" then
				local f = v
				return function(me, ...)
					pcall(seen, me, ...)
					return f(me, ...)
				end
			end
			return v
		end))
		-- Measured: with the two hooks in, every property the game's scripts read costs ten times as much, so they only stay while a paint is learned.
		c.unhook = function()
			c.unhook = nil
			pcall(hookmetamethod, game, "__index", oldIndex)
			pcall(hookmetamethod, game, "__namecall", oldCall)
		end
	end)
	if not okHook then return nil, "hooking failed: " .. tostring(why) end
	env.__PC_PAINT_CATCH = c
	return c
end

-- The paint message caught earlier this session, if it is still the game's.
function FIX.paintRemoteNow()
	local env = (type(getgenv) == "function" and getgenv()) or nil
	local c = env and env.__PC_PAINT_CATCH
	local r = c and c.remote
	if r and typeof(r) == "Instance" and r.Parent and r:IsA("RemoteFunction") then return r end
	return nil
end
function FIX.paintRemoteForget()
	local env = (type(getgenv) == "function" and getgenv()) or nil
	local c = env and env.__PC_PAINT_CATCH
	if c then c.remote = nil end
end

-- A color next to `n`: far enough for the game to take it as another one.
function FIX.nextColor(n)
	local r, g, b = FIX.colRGB(n)
	return r * 65536 + g * 256 + (b >= 128 and b - 14 or b + 14)
end

-- Paints one part the normal way (camera and click) with the catcher armed, so the game shows which message it sends. Returns the
-- message, or nil and why.
function FIX.paintLearn(job, res, title)
	local c, why = FIX.paintCatcher()
	if not c then return nil, why end
	if FIX.col8(job.part.Color) == job.want then
		-- (a click with the color a part already has sends nothing: this one part gets a color next to it first, and its own with the rest)
		local copy = {}
		for k, v in pairs(job) do copy[k] = v end
		copy.want = FIX.nextColor(job.want)
		job = copy
	end
	c.remote, c.armed = nil, true
	local okRun, err = pcall(FIX.paintRun, { { color = job.want, list = { job } } }, 1, res, title .. " (learning)", 1)
	c.armed = false
	if c.unhook then c.unhook() end
	if not okRun then return nil, tostring(err) end
	local r = FIX.paintRemoteNow()
	if not r then
		if res.stop then return nil, res.stop end
		return nil, "the game sent no paint message for that click"
	end
	if FIX.col8(job.part.Color) == job.want then -- (this kind does take paint)
		local kinds = FIX.paintRefused()
		kinds[FIX.paintKind(job)] = nil
	end
	return r
end

-- What the server said no to: kinds of parts (block and part name), and single parts of a kind that takes paint otherwise. Kept for the whole
-- game session, also when the script is loaded again: none of it is asked for a second time.
function FIX.paintRefused()
	local env = (type(getgenv) == "function" and getgenv()) or FIX
	if type(env.__PC_PAINT_NO) ~= "table" then env.__PC_PAINT_NO = { kinds = {}, parts = setmetatable({}, { __mode = "k" }) } end
	return env.__PC_PAINT_NO.kinds, env.__PC_PAINT_NO.parts
end
function FIX.paintKind(job) return job.name .. "/" .. tostring(job.part.Name) end

-- Sends the paint message for every job, several at once. Counts into res (painted, right, gone, fastNo). Returns false when the message
-- itself is dead (the call fails), so that it has to be found again.
-- The server says no to a part its own Paint tool could never paint, and it kicks a player who asks for such parts twice (MEASURED). So only one
-- new kind of part is tried at a time, everything else waits for that answer or paints kinds that are known to work, and after the first
-- no nothing more is sent: the camera, which can only click what the game lets anybody click, does the rest.
function FIX.paintSend(remote, jobs, res, title)
	local F, total = FIX.FAST, #jobs
	local refused, refusedParts = FIX.paintRefused()
	local works, trying = {}, nil -- kinds that took paint in this run; the kind whose first part is on its way
	local open, head = {}, 1 -- the parts still to do, in their order
	for i, job in ipairs(jobs) do open[i] = job end
	local inFlight, done, yes, room = 0, 0, 0, F.START
	local stopped, dead = false, false
	local started = os.clock()
	local function pick()
		for i = head, math.min(head + F.AHEAD, total) do
			local job = open[i]
			if job then
				local kind = FIX.paintKind(job)
				if works[kind] or refused[kind] or not trying then
					open[i] = false
					while open[head] == false do head = head + 1 end
					return job, kind
				end
			end
		end
	end
	while head <= total and not (cancel or stopped or dead) do
		if paused then
			while inFlight > 0 do task.wait() end
			FIX.io.pause()
			if cancel then break end
		end
		local job, kind
		if inFlight < math.floor(room) then job, kind = pick() end
		if not job then
			task.wait() -- (an answer frees a place, or tells about the new kind)
		elseif not job.part.Parent then
			res.gone = res.gone + 1
			done = done + 1
		elseif not job.force and FIX.col8(job.part.Color) == job.want then
			res.right = res.right + 1
			done = done + 1
		elseif refused[kind] or refusedParts[job.part] then
			done = done + 1 -- (left for the camera)
		else
			inFlight = inFlight + 1
			if not works[kind] then trying = kind end
			local r, g, b = FIX.colRGB(job.want)
			FIX.io.spawn(function()
				local okCall, answer = pcall(function() return remote:InvokeServer(job.part, Color3.fromRGB(r, g, b), nil) end)
				if okCall and answer == true then
					yes = yes + 1
					works[kind] = true
					room = math.min(F.MOST, room + 0.5)
					res.painted = res.painted + 1
					res.paintedPart[job.part] = true
				elseif okCall then
					stopped = true
					if works[kind] then refusedParts[job.part] = true else refused[kind] = true end
					res.fastNo = (res.fastNo or 0) + 1
				else
					dead = true
				end
				if trying == kind then trying = nil end
				inFlight = inFlight - 1
				done = done + 1
			end)
		end
		if done % 10 == 0 and job then
			keepIdentity()
			hud.Text = ("%d of %d, %s"):format(done, total, job.name)
			FIX.ui.progress("Painting " .. title, done, total, nil, "parts")
		end
	end
	local stop = os.clock() + 15
	while inFlight > 0 and os.clock() < stop do task.wait() end
	FIX.ui.progress("Painting " .. title, math.min(done, total), total, nil, "parts")
	res.fastTime = (res.fastTime or 0) + (os.clock() - started)
	-- (a no to the very first part: the message may be an old one of the game, so the next run finds it again with a click)
	if stopped and yes == 0 then FIX.paintRemoteForget() end
	return not dead
end

-- Fast painting goes over the build from one end to the other along its longer side, so that you can see how far it is.
function FIX.paintWave(list)
	local x0, x1, z0, z1 = math.huge, -math.huge, math.huge, -math.huge
	for _, j in ipairs(list) do
		x0, x1, z0, z1 = math.min(x0, j.at.X), math.max(x1, j.at.X), math.min(z0, j.at.Z), math.max(z1, j.at.Z)
	end
	local alongX = x1 - x0 > z1 - z0
	table.sort(list, function(a, b)
		local pa, pb = alongX and a.at.X or a.at.Z, alongX and b.at.X or b.at.Z
		if pa ~= pb then return pa < pb end
		return a.at.Y < b.at.Y
	end)
	return list
end

-- Fast painting: learn the message with one click (unless it is known from earlier this session), send it for every other part, then
-- paint what did not take with the camera.
function FIX.paintFast(items, mine, groups, total, res, title)
	res.fast = true
	local jobs = {}
	for _, g in ipairs(groups) do for _, j in ipairs(g.list) do jobs[#jobs + 1] = j end end
	local remote = FIX.paintRemoteNow()
	for attempt = 1, 2 do
		if cancel or res.stop then break end
		if not remote then
			keepIdentity()
			hud.Text = "Painting one part with a click first"
			local why
			remote, why = FIX.paintLearn(jobs[1], res, title)
			pcall(FIX.leavePaint)
			if not remote then
				res.notes[#res.notes + 1] = "fast painting could not start: " .. tostring(why) .. "; the camera painted everything"
				res.fastFailed = tostring(why)
				break
			end
			res.learned = true
		end
		local okJobs, left = pcall(FIX.paintJobs, items, mine, res.force and attempt == 1)
		if not okJobs then break end
		local good = FIX.paintSend(remote, FIX.paintWave(left), res, title)
		if good then break end
		res.notes[#res.notes + 1] = "the paint message was gone; it was found again with a click"
		FIX.paintRemoteForget()
		remote = nil
	end
	if cancel or res.stop then return end
	task.wait(FIX.FAST.SETTLE)
	-- what did not take goes to the camera
	local okLeft, left = pcall(FIX.paintJobs, items, mine)
	if not okLeft or #left == 0 then return end
	res.toCamera = #left
	keepIdentity()
	hud.Text = ("%d left for the camera"):format(#left)
	FIX.paintSweeps(items, mine, FIX.paintGroups(left), #left, res, title)
end

-- Paints the blocks on your plot with the colors of the selected (or last) build. Needs the blocks to be built
-- first; the colors are kept with the saved build, so the player can be gone by then. `how` is "fast" (see FIX.paintFast) or anything
-- else for the camera. `given`: a build of FIX.make instead of the one that is picked.
FIX.on.paint = guarded(function(how, force, given)
	local fast = how == "fast"
	force = force == true
	if running then out.Text = "A build is running. Wait until it has finished, or stop it first." return end
	if not VIM or not pcall(function() VIM:SendMouseMoveEvent(0, 0, game) end) then
		out.Text = "Your executor cannot use VirtualInputManager."
		return
	end
	local snap, whySource = FIX.paintSource(given)
	if not snap then
		out.Text = whySource
		FIX.ui.toast("Cannot copy colors", "warn")
		return
	end
	mineRef = myBuild()
	if not mineRef or #partsOf(mineRef) == 0 then
		out.Text = "There are no blocks on your plot yet. Build the plane first, then paint it."
		return
	end
	local anchor, items = FIX.io.prepare(snap, mineRef)
	if not anchor then out.Text = items return end
	local jobs, tally = FIX.paintJobs(items, mineRef, force)
	local function notes(t)
		local extra = {}
		if t.absent > 0 then extra[#extra + 1] = ("%d colored block%s not on your plot yet (build %s first)"):format(t.absent, t.absent == 1 and " is" or "s are", t.absent == 1 and "it" or "them") end
		if t.odd > 0 then extra[#extra + 1] = ("%d block%s a different number of parts than the saved one (left alone)"):format(t.odd, t.odd == 1 and " has" or "s have") end
		return #extra > 0 and ("\n" .. table.concat(extra, ". ") .. ".") or ""
	end
	if #jobs == 0 then
		if tally.items == 0 then
			out.Text = ("\"%s\" has no colored block that I could match to your plot."):format(snap.name)
			FIX.ui.toast("Nothing to paint", "warn")
		elseif tally.right == 0 then
			out.Text = ("Nothing to paint yet: none of the colored blocks of \"%s\" are on your plot. Build it first."):format(snap.name)
				.. notes({ absent = 0, odd = tally.odd })
			FIX.ui.toast("Nothing to paint", "warn")
		else
			out.Text = ("Nothing to paint: the %d colored block%s of \"%s\" on your plot already %s the saved colors."):format(
				tally.right, tally.right == 1 and "" or "s", snap.name, tally.right == 1 and "has" or "have") .. notes(tally)
				.. "\nPaint again paints every colored part once more anyway."
			FIX.ui.toast("Colors already match")
			FIX.ui.restudy()
		end
		return
	end
	local groups = FIX.paintGroups(jobs)
	local total, title = #jobs, FIX.titleIn(snap)
	local res = { force = force or nil, painted = 0, right = 0, hidden = 0, failed = 0, skipped = 0, gone = 0, why = {}, hiddenBy = {}, failedBy = {}, notes = {},
		unreachable = {}, failedPart = {}, skippedPart = {}, given = {}, keyOk = {}, recoveries = 0, rounds = 1,
		paintedPart = {}, roundLog = {}, reverted = 0 }
	FIX.seeBroken, FIX.seeFails, FIX.seeTried, FIX.seeOk, FIX.seeWhy = false, 0, 0, 0, {}
	FIX.showBlockers()
	FIX.showGhosts()
	cancel, skip = false, false
	stats = { placed = 0, scaffold = 0 }
	FIX.pauseWhat = function() return ("%d painted"):format(res.painted) end
	FIX.showPlanOff()
	FIX.ui.mode(true)
	running, paused = true, false
	pcall(FIX.guardStart)
	FIX.ui.pauseLook()
	skipB.Visible, stopB.Visible, pauseB.Visible = false, true, true
	FIX.ui.progress("Painting " .. title, 0, total, nil, "parts")
	local oldPace = FIX.pace
	local ok, err = xpcall(function()
		for i = 3, 1, -1 do
			keepIdentity()
			hud.Text = "Starting in " .. i .. ". Keep your mouse still"
			task.wait(1)
		end
		FIX.io.hold()
		if fast then
			FIX.paintFast(items, mineRef, groups, total, res, title)
		else
			FIX.paintSweeps(items, mineRef, groups, total, res, title)
		end
	end, function(e) return tostring(e) .. "\n" .. debug.traceback() end)
	running, paused = false, false
	FIX.pauseWhat = nil
	pcall(FIX.showBlockers) -- (whatever was made unclickable for a click is clickable again)
	pcall(FIX.showGhosts)
	FIX.io.release()
	keepIdentity()
	pcall(FIX.leavePaint)
	FIX.pace = oldPace
	FIX.ui.mode(false)
	skipB.Visible, stopB.Visible, pauseB.Visible = false, false, false
	-- what is left: look at the plot again
	local okLeft, jobsLeft, tallyLeft = pcall(FIX.paintJobs, items, mineRef)
	local left = okLeft and #jobsLeft or nil
	local hiddenLeft, missedLeft = 0, 0
	for _, j in ipairs(okLeft and jobsLeft or {}) do
		if res.unreachable[j.part] then
			hiddenLeft = hiddenLeft + 1
		elseif res.failedPart[j.part] or res.skippedPart[j.part] then
			missedLeft = missedLeft + 1
		end
	end
	local lines = { ("== colors from \"%s\": %d parts in %d colors to paint, %d round%s%s%s"):format(title, total, #groups, res.rounds, res.rounds == 1 and "" or "s",
		fast and " (fast)" or "", force and " (all painted again)" or ""),
		("painted %d, already right %d, hidden %d, missed %d, left alone after repeated misses %d, blocks gone %d"):format(
			res.painted, res.right, res.hidden, res.failed, res.skipped, res.gone) }
	for why, n in pairs(res.why) do lines[#lines + 1] = ("miss reason x%d: %s"):format(n, why) end
	for name, n in pairs(res.failedBy) do lines[#lines + 1] = ("missed on %s x%d"):format(name, n) end
	for name, n in pairs(res.hiddenBy) do lines[#lines + 1] = ("hidden on %s x%d"):format(name, n) end
	for _, n in ipairs(res.notes) do lines[#lines + 1] = n end
	for _, l in ipairs(res.roundLog or {}) do lines[#lines + 1] = l end
	if (res.reverted or 0) > 0 then
		lines[#lines + 1] = ("%d part%s painted before had the wrong color again at the start of a later round"):format(res.reverted, res.reverted == 1 and "" or "s")
	end
	do
		local whys = {}
		for why, n in pairs(FIX.seeWhy or {}) do whys[#whys + 1] = ("%s x%d"):format(why, n) end
		table.sort(whys)
		if #whys > 0 then lines[#lines + 1] = "covered parts that did not work: " .. table.concat(whys, ", ") end
	end
	if FIX.settings.see == false then lines[#lines + 1] = "covered parts were left alone (switched off in Options)" end
	if (FIX.seeTried or 0) > 0 then
		lines[#lines + 1] = ("covered parts: clicked through the blocks in front %d time%s, %d painted%s"):format(
			FIX.seeTried, FIX.seeTried == 1 and "" or "s", FIX.seeOk or 0, FIX.seeBroken and " (the game did not let clicks through, so it stopped trying)" or "")
	end
	if okLeft then
		lines[#lines + 1] = ("at the end: %d part%s still differ%s (%d hidden, %d would not take the paint)"):format(
			left, left == 1 and "" or "s", left == 1 and "s" or "", hiddenLeft, missedLeft)
		for i, j in ipairs(jobsLeft) do
			if i > 12 then lines[#lines + 1] = ("... and %d more"):format(#jobsLeft - 12) break end
			local why = res.unreachable[j.part] and "hidden" or res.failedPart[j.part] or (res.skippedPart[j.part] and "left alone after repeated misses") or "not reached"
			lines[#lines + 1] = ("left: %s part %d at %.0f,%.0f,%.0f: %s"):format(j.name, j.idx, j.at.X, j.at.Y, j.at.Z, why)
		end
	end
	if fast then
		lines[#lines + 1] = ("fast: %s, %d answered no, %.1f s sending%s"):format(res.learned and "paint message found with one click" or
			(res.fastFailed and "did not start" or "paint message known from earlier"), res.fastNo or 0, res.fastTime or 0,
			(res.toCamera or 0) > 0 and (", %d left for the camera"):format(res.toCamera) or "")
	end
	if res.stop then lines[#lines + 1] = "stopped early: " .. tostring(res.stop) end
	if not ok then lines[#lines + 1] = tostring(err) end
	lastReport = lines
	local parts = { ("Colors: %d part%s painted"):format(res.painted, res.painted == 1 and "" or "s") }
	if res.rounds > 1 then parts[1] = parts[1] .. (" in %d rounds"):format(res.rounds) end
	if res.right > 0 then parts[#parts + 1] = ("%d already right"):format(res.right) end
	local text = table.concat(parts, ", ") .. "."
	if fast and res.fastFailed then
		text = text .. (" Fast painting could not start (%s), so the camera painted them."):format(res.fastFailed)
	elseif fast and (res.toCamera or 0) > 0 then
		text = text .. (" %d part%s did not take the fast paint and went to the camera."):format(res.toCamera, res.toCamera == 1 and "" or "s")
	end
	if (FIX.seeOk or 0) > 0 then text = text .. (" %d covered part%s painted through the blocks in front."):format(FIX.seeOk, FIX.seeOk == 1 and "" or "s") end
	if hiddenLeft > 0 and FIX.settings.see == false then
		text = text .. (" %d covered part%s left alone, because that is switched off in Options."):format(hiddenLeft, hiddenLeft == 1 and " was" or "s were")
	elseif hiddenLeft > 0 then
		text = text .. (" %d part%s hidden inside the build, so no click can reach %s."):format(hiddenLeft, hiddenLeft == 1 and " is" or "s are", hiddenLeft == 1 and "it" or "them")
	end
	if missedLeft > 0 then text = text .. (" %d would not take the paint."):format(missedLeft) end
	local other = (left or 0) - hiddenLeft - missedLeft
	if other > 0 and not cancel and not res.stop then text = text .. (" %d part%s still differ%s from the saved colors."):format(other, other == 1 and "" or "s", other == 1 and "s" or "") end
	if res.stop then text = text .. " Stopped: " .. tostring(res.stop) .. "." elseif cancel then text = text .. (force and " Stopped by you." or " Stopped by you. Paint again to carry on: only the parts that are still different are painted.") end
	text = text .. (okLeft and notes(tallyLeft) or "")
	if not ok then text = text .. "\n" .. tostring(err) end
	if missedLeft > 0 or (left or 0) > 0 or not ok then text = text .. "\nCopy report (under Details) has all of it, ready to paste in the chat." end
	out.Text = text
	print("[skyprint] " .. text)
	if not cancel then
		local clean = ok and not res.stop and (left or 0) == 0
		FIX.alert(clean and "Colors copied" or "Colors copied with gaps",
			("%s: %d painted, %d already right%s."):format(title, res.painted, res.right,
				(left or 0) > 0 and (", " .. left .. " still differ") or ""), clean)
	end
	FIX.ui.toast(res.stop and "Painting stopped" or "Colors copied", res.stop and "warn" or nil)
	FIX.ui.restudy()
end)

---------------------------------------------------------------- copying block settings
-- Another player's settings never come to your game as such: their Configuration folders are empty while their build is parked, and hold placeholders
-- (-99, false) while they fly; every key is blank. But the game sets up the parts of a flying plane from the real settings, and those parts are the
-- same in every player's game. MEASURED on 7632: 26 flights of one account with other random settings on 169 blocks of 80 kinds each time, the other
-- account looking on, and every value that followed a setting in all of them is read here.
--   At spawn: a motor's torque, lock and collision, a servo motor's angle, sizes, texts, signs, fonts and outlines, springs, ropes, friction, trails, smoke, horns,
--		laser gates, zone sensors, pistons (old or new kind), third person cameras.
--   0.65 s later, or when its key is used: compress blocks, angle locks, lights.
--   While it is used: a motor's speed, a servo motor's speed, a conveyor's speed, whether an engine only knows on and off.
--   In how its parts move (71_usage.lua): a piston's speed and distance, a wheel's speed, a parachute's size and length, a spring's length.
--   Never: friction and strength of joints, a hinge's angle, a servo motor's torque, a piston's force, gyros, magnets, thrusters, tanks, seats, explosives, sensors'
--		"who counts", logic boards.
-- A parked build shows its texts, fonts, outlines and whether a laser is visible (FIX.parkedSet).
-- Your own blocks show their real Configuration values, and the configure tool (hotbar key 3) edits them: a click on a block opens its
-- menu; a number is a TextBox (focus, text, enter); an on/off is a button that reacts to the mouse going down. The game then sends the
-- change itself (UpdateValue, with its own security code), the same as when you do it by hand.
FIX.SET = { WAIT = 30, AGAIN = 3, MATCH = 0.35, SWEEPS = 2, KEEP = 40,
	WATCH = 600, EVERY = 5, TICK = 0.25, BATCH = 1.5, SAVE = 10, SPAWN_DONE = 2, SPAWN_ON = 1.3, SAME = 0.5, SHELF = 5 } -- (a flying plane is looked at again every EVERY s for WATCH s, and a block the moment a key changes it; what comes in is put away every BATCH s)
-- (SPAWN_DONE: a compress block or an angle lock that is told to act up to this many seconds after its plane has loaded is Powered; see FIX.setNote. Later
-- it was a key press. SPAWN_ON is the same for lights, trails and smoke: those go on all together after 0.65 s, and a pilot is quick with their keys.)
FIX.setsLive = FIX.setsLive or {} -- [player] = their plane, while it flies and is being watched
FIX.SET_READ = {}
FIX.book = FIX.book or {} -- [player] = { at = os.time(), list = { { name, at = Vector3 from their seat, set } } }: the plane they flew last
FIX.shelf = FIX.shelf or {} -- [player] = the other planes they flew while you were here, newest first (kept in memory only)

function FIX.setNum(v) return math.floor(v * 1000 + 0.5) / 1000 end
function FIX.setChild(b, name, class)
	local x = b:FindFirstChild(name)
	return (x and x:IsA(class)) and x or nil
end
function FIX.setCopy(set)
	local c = {}
	for k, v in pairs(set or {}) do c[k] = v end
	return c
end
function FIX.setEqual(a, b)
	if type(a) == "number" and type(b) == "number" then return math.abs(a - b) <= math.max(0.0015, math.abs(b) * 0.002) end
	return a == b
end
function FIX.setSame(a, b)
	if a == nil or b == nil then return a == b end
	for k, v in pairs(a) do if not FIX.setEqual(b[k], v) then return false end end
	for k in pairs(b) do if a[k] == nil then return false end end
	return true
end
function FIX.setCount(snap)
	local n = 0
	for _, r in ipairs(snap and snap.records or {}) do
		if r.set and next(r.set) ~= nil then n = n + 1 end
	end
	return n
end
-- A number as it is typed into the game's box.
function FIX.setText(v)
	if math.abs(v - math.floor(v + 0.5)) < 1e-9 then return tostring(math.floor(v + 0.5)) end
	return (("%.3f"):format(v):gsub("0+$", ""):gsub("%.$", ""))
end

---- your own blocks: they show everything, so a save of your own plot is complete
-- What a block has when it was just placed: the game's own table, but for these. MEASURED on 7632 with 78 kinds of blocks nobody had touched. A save
-- of your own plot keeps only what differs from this, and what it does not have is read as this again. So nothing here may change any more once codes
-- are out there: another list needs another number (the mark 0xA7 in a code, see FIX.encode).
FIX.FRESH = {
	AngleLock = { Legacy = false }, PistonStd = { Legacy = false }, HalfPistonStd = { Legacy = false }, CompressionBlock = { ["New Logic"] = true },
	SuspensionBlock = { ["Length Limit"] = true }, HoverThruster = { ["Wider Detection"] = true },
	Light = { Shadows = false }, HalfLight = { Shadows = false }, SpotLight = { Shadows = false }, WingLight = { Shadows = false },
	Gyro = { ["Events/Toggle/PadKeyBind"] = "ButtonL3" }, UniversalJoint = { ["Events/Left/PadKeyBind"] = "ButtonL3", ["Events/Right/PadKeyBind"] = "" },
}
for _, name in ipairs({ "Sign1x1", "Sign1x2", "Sign1x3", "Text1x1", "Text1x2", "Text1x3", "Text2x2", "Text3x3" }) do FIX.FRESH[name] = { TextScaled = true } end
FIX.FRESH_PADS = { -- the gamepad button of a key, by the key's name
	["Decrease Power"] = "ButtonL2", ["Increase Power"] = "ButtonR2", ["Anti-Clockwise"] = "ButtonL2", Clockwise = "ButtonR2", Left = "Thumbstick1", Right = "Thumbstick1",
	OnOff = "DPadRight", Anchor = "DPadDown", Toggle = "DPadDown", Backward = "DPadDown", Forward = "DPadUp", Explode = "DPadDown", Extend = "DPadDown", Attract = "DPadUp",
	Repel = "DPadDown", Release = "DPadDown", Fire = "DPadDown", ["Decrease Length"] = "DPadDown", ["Increase Length"] = "DPadUp", ["Open/Close"] = "DPadDown",
	Float = "DPadUp", Sink = "DPadDown", Compress = "ButtonL3", Disconnect = "ButtonL3", Retract = "ButtonL3", Use = "ButtonL3",
}
FIX.freshSets = {} -- [block] = what FIX.freshOf found
function FIX.freshOf(name)
	local set = FIX.freshSets[name]
	if set then return set end
	set = {}
	local rec = loadCatalog().byName[name]
	local base = rec and rec.model:FindFirstChild("Configuration")
	for _, v in ipairs(base and base:GetChildren() or {}) do
		if v:IsA("ValueBase") then set[v.Name] = v.Value end
	end
	local okC, configs = pcall(FIX.configsOf, name)
	for _, e in pairs(okC and configs and configs.Keybinds or {}) do
		set["Events/" .. e.Name .. "/KeyBind"] = tostring(e.Value or "")
		set["Events/" .. e.Name .. "/PadKeyBind"] = FIX.FRESH_PADS[e.Name] or ""
	end
	for k, v in pairs(FIX.FRESH[name] or {}) do set[k] = v end
	if set.Board then set.Board = "" end
	FIX.freshSets[name] = set
	return set
end

-- Everything one of your own blocks has that a fresh one has not: numbers, switches, texts, a circuit and the keys. Returns the settings (nil when there
-- are none), and whether they could be read.
function FIX.ownSet(m, name)
	local cfg, keys, fresh = m:FindFirstChild("Configuration"), m:FindFirstChild("Events"), FIX.freshOf(name)
	if not (cfg or keys) then return nil, next(fresh) == nil end
	local set, text = {}, FIX.texts[m]
	local function take(k, x)
		local kind, was = type(x), fresh[k]
		if kind == "number" then x = FIX.setNum(x) end
		if type(was) == "number" then was = FIX.setNum(was) end
		if k == "Board" and x == "1||" then x = "" end -- (both are an empty circuit)
		if (kind == "number" or kind == "boolean" or kind == "string") and x ~= was then set[k] = x end
	end
	for _, v in ipairs(cfg and cfg:GetChildren() or {}) do
		if v:IsA("ValueBase") then take(v.Name, v.Name == "Text" and text and text.state == "waiting" and text.want or v.Value) end -- (see FIX.textSent)
	end
	for _, e in ipairs(keys and keys:GetChildren() or {}) do
		for _, field in ipairs({ "KeyBind", "PadKeyBind" }) do
			local v = e:FindFirstChild(field)
			if v then take("Events/" .. e.Name .. "/" .. field, v.Value) end
		end
		-- (the key for phones is the same one, unless somebody chose another; see FIX.setJobs)
		local key, phone = e:FindFirstChild("KeyBind"), e:FindFirstChild("MobileKey")
		if key and phone and phone.Value ~= key.Value then set["Events/" .. e.Name .. "/MobileKey"] = phone.Value end
	end
	return next(set) ~= nil and set or nil, true
end

-- The first part of that class in the game's own model of a block: what it shows before anybody has told it anything.
FIX.setModels = {}
function FIX.setModel(name, class)
	local key = name .. "/" .. class
	local d = FIX.setModels[key]
	if d == nil then
		local ok, c = pcall(loadCatalog)
		local rec = ok and c.byName[name]
		d = rec and rec.model and rec.model:FindFirstChildWhichIsA(class, true) or false
		FIX.setModels[key] = d
	end
	return d or nil
end
-- A value that the game's model has as well says nothing (the game may not have set it): only another one counts.
function FIX.setNews(x, model, prop)
	x = tonumber(x)
	if not (x and model) then return x end
	local ok, was = pcall(function() return model[prop] end)
	if ok and type(was) == "number" and math.abs(x - was) <= 1e-4 * math.max(1, math.abs(was)) then return nil end
	return x
end

-- Both motors: Collision is their base's CanCollide; Invisible makes both of their parts fully see-through (but not while a motor is locked).
function FIX.setReadShell(b, s, locked)
	local main, other = FIX.setChild(b, "Main", "BasePart"), FIX.setChild(b, "Other", "BasePart")
	local function gone(p) return (tonumber(p.Transparency) or 0) > 0.99 end
	if main then
		s.Collision = main.CanCollide
		local unseen = gone(main) and (other == nil or gone(other))
		if unseen or not locked then s.Invisible = unseen end
	end
	return s
end
-- A motor turns at its speed while its key is held; let go of, it holds its angle as a servo with that same speed. A locked one is welded: its weld comes
-- on in the moment after its plane has loaded (MEASURED: mostly within 0.1 s, but not always), and goes off when it is used for the first time. So it is
-- noted from the start whether the weld was ever on.
FIX.setDrove = setmetatable({}, { __mode = "k" }) -- [motor] = true: it has been used since it was spawned
FIX.setWelds = setmetatable({}, { __mode = "k" }) -- [motor] = { t0 = when its plane had loaded, on = true once its weld was seen on }
function FIX.setWeldNote(b)
	local weld = FIX.setChild(b, "WeldConstraint", "WeldConstraint")
	if not weld or FIX.setWelds[b] then return end
	local note = { t0 = os.clock(), on = weld.Enabled == true or nil }
	FIX.setWelds[b] = note
	if note.on then return end
	local conn
	conn = weld:GetPropertyChangedSignal("Enabled"):Connect(function()
		if weld.Enabled then
			note.on = true
			conn:Disconnect()
		end
	end)
end
FIX.SET_READ.MotorBlock = function(b)
	local s = {}
	local h, weld = FIX.setChild(b, "HingeConstraint", "HingeConstraint"), FIX.setChild(b, "WeldConstraint", "WeldConstraint")
	local note = FIX.setWelds[b]
	local early = note ~= nil and os.clock() - note.t0 < 1
	local locked = weld ~= nil and weld.Enabled == true or note ~= nil and note.on == true
	local servo = h and h.ActuatorType == Enum.ActuatorType.Servo
	if h and (servo or h.ActuatorType == Enum.ActuatorType.Motor) then
		if h.MotorMaxTorque > 0 then s.MaxTorque = FIX.setNum(h.MotorMaxTorque / 1e6) end
		local v = math.abs(tonumber(h.AngularVelocity) or 0)
		if v == 0 and servo then v = math.abs(tonumber(h.AngularSpeed) or 0) end
		if v > 0 then s.Speed = FIX.setNum(v) end
		if v > 0 or servo then FIX.setDrove[b] = true end
		if weld and (locked or note and not early or not note and not FIX.setDrove[b]) then s.Lock = locked end
	end
	return FIX.setUsedOn(b, FIX.setReadShell(b, s, locked or early or note == nil and FIX.setDrove[b] == true))
end
-- A servo motor shows its angle from the start. The angle can only be typed in with the servo on, so one that has an angle is taken for a servo. Its
-- speed is there once its key was used: until then it has the 1 of the game's model.
FIX.SET_READ.MotorBlock2 = function(b)
	local s = {}
	local h = FIX.setChild(b, "HingeConstraint", "HingeConstraint")
	if h and h.ActuatorType == Enum.ActuatorType.Servo then
		local torque, speed, up = tonumber(h.ServoMaxTorque) or 0, tonumber(h.AngularSpeed) or 0, tonumber(h.UpperAngle) or 0
		if torque >= 1e7 then s.MaxTorque = FIX.setNum(torque / 1e7) end -- (not shown any more since 7632)
		if h.LimitsEnabled then
			s[".MaxAngle"] = FIX.setNum(up)
			s.Servo = up > 0
		end
		local used = (tonumber(h.TargetAngle) or 0) ~= 0
		if speed > 0 and (used or FIX.setNews(speed, FIX.setModel("MotorBlock2", "HingeConstraint"), "AngularSpeed")) then
			s.Speed, s.Servo = FIX.setNum(speed), true
		end
	end
	return FIX.setUsedOn(b, FIX.setReadShell(b, s))
end
-- (Since 7632 every hinge shows the 130 degrees of the game's model.)
FIX.SET_READ.HingeBlock = function(b)
	local h = FIX.setChild(b, "HingeConstraint", "HingeConstraint")
	local up = h and h.LimitsEnabled and FIX.setNews(h.UpperAngle, FIX.setModel("HingeBlock", "HingeConstraint"), "UpperAngle")
	return up and { MaxAngle = FIX.setNum(up) } or {}
end
-- A piston: which of its two constraints is on says Legacy. Locked, its weld comes on when it has come to rest. Its speed and its force stopped
-- showing with 7632 (all have the 5 and the 500000 of the game's model); its speed and distance are measured while it moves.
function FIX.setReadPiston(b)
	local old, new, weld = FIX.setChild(b, "Prismatic", "PrismaticConstraint"), b:FindFirstChild("Prismatic2"), FIX.setChild(b, "WeldConstraint", "WeldConstraint")
	if new and not (new:IsA("PrismaticConstraint") or new:IsA("CylindricalConstraint")) then new = nil end
	local s = {}
	if new and new.Enabled then
		s.Legacy = false
		local model = FIX.setModel(b.Name, "CylindricalConstraint")
		local speed, force = FIX.setNews(new.Speed, model, "Speed"), FIX.setNews(new.ServoMaxForce, model, "ServoMaxForce")
		if speed then s.Speed = FIX.setNum(speed) end
		if force then s.MaxForce = FIX.setNum(force / 1000) end
	elseif old and old.Enabled then
		s.Legacy = true
	end
	if weld and weld.Enabled then s.Lock = true end
	return FIX.setUsedOn(b, s)
end
FIX.SET_READ.PistonStd = FIX.setReadPiston
FIX.SET_READ.HalfPistonStd = FIX.setReadPiston

-- What was found out about a block while it was used (71_usage.lua) goes with what it shows.
FIX.setUsed = setmetatable({}, { __mode = "k" }) -- [block] = { [setting] = value }
function FIX.setUsedOn(b, s)
	for k, v in pairs(FIX.setUsed[b] or {}) do s[k] = v end
	return s
end

-- A small part's Size X/Y/Z is its part's size / 2.5.
function FIX.setReadSize(b)
	local p = FIX.setChild(b, "SPart", "BasePart")
	if not p then return {} end
	return { ["Size X"] = FIX.setNum(p.Size.X / 2.5), ["Size Y"] = FIX.setNum(p.Size.Y / 2.5), ["Size Z"] = FIX.setNum(p.Size.Z / 2.5), Collision = p.CanCollide == true }
end
FIX.SET_READ.SmallPart = FIX.setReadSize
FIX.SET_READ.SmallWedge = FIX.setReadSize
FIX.SET_READ.SmallCylinder = FIX.setReadSize

-- The game's fonts and outline colours: a sign keeps their numbers. { byFamily = { ["sourcesanspro.json"] = { Id, Weight, BoldWeight } }, colors = { ["dc2828"] = 4 },
-- custom = the number that stands for a colour typed in as a hex code }, or nil when the game's list cannot be read.
function FIX.setFonts()
	if FIX.fontList ~= nil then return FIX.fontList or nil end
	FIX.fontList = false
	pcall(function()
		local folder = game:GetService("ReplicatedStorage"):FindFirstChild(GAME.MODULES)
		local list = folder and folder:FindFirstChild("SignFonts") and require(folder.SignFonts)
		if type(list) ~= "table" or type(list.List) ~= "table" then return end
		local got = { byFamily = {}, colors = {} }
		for _, f in pairs(list.List) do
			local file = tostring(f.Family):match("[^/]*$"):lower()
			if tonumber(f.Id) and got.byFamily[file] == nil then got.byFamily[file] = f end
		end
		for i, c in pairs(list.OutlineColors or {}) do
			if c.Custom then got.custom = i elseif typeof(c.Color) == "Color3" then got.colors[c.Color:ToHex():lower()] = i end
		end
		FIX.fontList = got
	end)
	return FIX.fontList or nil
end
-- The style of a label: its font, Bold and Italic, its outline and the outline's colour.
function FIX.setReadStyle(label, s)
	local fonts = FIX.setFonts()
	local okF, face = pcall(function() return label.FontFace end)
	if okF and face then
		local f = fonts and fonts.byFamily[tostring(face.Family):match("[^/]*$"):lower()]
		if f then s.Font = f.Id end
		local bold = f and f.BoldWeight or Enum.FontWeight.Bold
		if not (f and f.Weight == f.BoldWeight) then s.Bold = face.Weight == bold end
		s.Italic = face.Style == Enum.FontStyle.Italic
	end
	local stroke = label:FindFirstChildWhichIsA("UIStroke")
	s.Outline = (stroke and stroke.Enabled) and FIX.setNum(stroke.Thickness) or 0
	if s.Outline > 0 and fonts and typeof(stroke.Color) == "Color3" then
		local hex = stroke.Color:ToHex()
		s.OutlineColor = fonts.colors[hex:lower()] or fonts.custom
		if s.OutlineColor ~= nil and s.OutlineColor == fonts.custom then s.OutlineHex = hex:upper() end
	end
	return s
end
-- A text block or a sign. An empty one shows as "Configure to edit" and is left out. (With an outline the label shows # for +, the Configuration has the real text.)
function FIX.setReadText(b)
	local label = b:FindFirstChildWhichIsA("TextLabel", true)
	if not label then return {} end
	local s = { TextSize = FIX.setNum(label.TextSize), TextScaled = label.TextScaled == true }
	local text, cfg = label.Text, b:FindFirstChild("Configuration")
	local kept = cfg and cfg:FindFirstChild("Text")
	if kept and kept:IsA("StringValue") and kept.Value ~= "" then text = kept.Value end
	if type(text) == "string" and text ~= "" and text ~= "Configure to edit" then s.Text = text end
	return FIX.setReadStyle(label, s)
end
for _, n in ipairs({ "Text1x1", "Text1x2", "Text1x3", "Text2x2", "Text3x3", "Sign1x1", "Sign1x2", "Sign1x3" }) do FIX.SET_READ[n] = FIX.setReadText end

-- Logic blocks. A laser gate carries its range as an attribute, and its beam is off when it is set not to be visible; the box of a zone sensor is 2.5
-- studs high for each step of its range, less 0.3, carries its angle and shows only when it is set to be visible; a number display has the style of a text.
FIX.SET_READ.LaserGate = function(b)
	local r = tonumber(b:GetAttribute("Range"))
	if not r then return {} end
	local beam = b:FindFirstChildWhichIsA("Beam", true)
	return { Range = FIX.setNum(r), Visible = beam and beam.Enabled }
end
FIX.SET_READ.ZoneSensor = function(b)
	local z = b:FindFirstChildWhichIsA("BoxHandleAdornment", true)
	if not z then return {} end
	return { Range = FIX.setNum((z.Size.Y + 0.3) / 2.5), Angle = FIX.setNum(tonumber(z:GetAttribute("Angle")) or 0), Visible = z.Visible == true }
end
FIX.SET_READ.NumberDisplay = function(b)
	local label = b:FindFirstChildWhichIsA("TextLabel", true)
	return label and FIX.setReadStyle(label, {}) or {}
end

-- What a PARKED build of another player shows already (its parts have no names of their own there): the text blocks, signs and number displays all but
-- nothing left out, and whether a laser gate's beam is to be seen.
FIX.SET_PARKED = { NumberDisplay = FIX.SET_READ.NumberDisplay, LaserGate = function(b)
	local beam = b:FindFirstChildWhichIsA("Beam", true)
	return beam and { Visible = beam.Enabled } or {}
end }
for _, n in ipairs({ "Text1x1", "Text1x2", "Text1x3", "Text2x2", "Text3x3", "Sign1x1", "Sign1x2", "Sign1x3" }) do FIX.SET_PARKED[n] = FIX.setReadText end
function FIX.parkedSet(m, name)
	local read = FIX.SET_PARKED[name]
	if not read then return nil end
	local ok, set = pcall(read, m)
	return ok and type(set) == "table" and next(set) ~= nil and set or nil
end

-- A light has the range, brightness and shadows (and a spotlight the angle) of the game's model until the game gives it its own. MEASURED (all four
-- combinations): with Toggle on it gets them 0.5 s after the plane has loaded, and goes on at that moment if it is Powered; with Toggle off nothing
-- happens until its key is held, and Powered makes no difference.
function FIX.setLit(b)
	local l = b:FindFirstChildWhichIsA("Light", true)
	if not l then return false end
	local model = FIX.setModel(b.Name, "Light")
	local lit = l.Enabled == true
	if model and not lit then
		lit = l.Shadows ~= model.Shadows or FIX.setNews(l.Range, model, "Range") ~= nil or FIX.setNews(l.Brightness, model, "Brightness") ~= nil
	end
	return lit, l
end
function FIX.setReadLight(b)
	local s, how = {}, FIX.setDoneHow(b)
	local lit, l = FIX.setLit(b)
	if how then
		s.Toggle = how == "spawn"
		if s.Toggle and l then s.Powered = l.Enabled == true or FIX.setSeen[b].on == true end -- (one that flickers is off now and then)
	end
	if lit then
		s.Range, s.Brightness, s.Shadows = FIX.setNum(l.Range), FIX.setNum(l.Brightness), l.Shadows == true
		if l:IsA("SpotLight") then s.Angle = FIX.setNum(l.Angle) end
	end
	return s
end
for _, n in ipairs({ "Light", "HalfLight", "SpotLight", "WingLight" }) do FIX.SET_READ[n] = FIX.setReadLight end

-- A trail and a smoke emitter show everything from the start. By the game's own scripts a trail that is on right away has Toggle on (whatever Powered says,
-- which never shows), and smoke that is on right away is Powered (whatever Toggle says).
FIX.SET_READ.Trail = function(b)
	local s, how, t = {}, FIX.setDoneHow(b), b:FindFirstChildWhichIsA("Trail", true)
	if how then s.Toggle = how == "spawn" end
	if t then s.Lifetime, s.Transparency = FIX.setNum(t.Lifetime), FIX.setNum(t.Transparency.Keypoints[1].Value) end
	return s
end
FIX.SET_READ.SmokeEmitter = function(b)
	local s, e = FIX.setReadAct(b), b:FindFirstChildWhichIsA("ParticleEmitter", true)
	if not e then return s end
	local sizes = e.Size.Keypoints
	s.Length, s.Size, s.Spread = FIX.setNum(e.Lifetime.Min), FIX.setNum(sizes[#sizes].Value), FIX.setNum(e.SpreadAngle.X)
	s.Transparency, s.Locked = FIX.setNum(e.Transparency.Keypoints[1].Value), e.LockedToPart == true
	-- (once it smokes, the game changes these two together)
	local model = FIX.setModel("SmokeEmitter", "ParticleEmitter")
	if model and math.abs(e.RotSpeed.Max - model.RotSpeed.Max) < 0.01 then s.Fixed = e.VelocityInheritance < 0.1 end
	return s
end
FIX.SET_READ.Horn = function(b)
	local sound = b:FindFirstChildWhichIsA("Sound", true)
	return sound and { Pitch = FIX.setNum(sound.PlaybackSpeed) } or {}
end
-- (the one switch of all that comes over as it is)
FIX.SET_READ.Camera = function(b)
	local cfg = b:FindFirstChild("Configuration")
	local v = cfg and cfg:FindFirstChild("3rd Person")
	return v and v:IsA("BoolValue") and { ["3rd Person"] = v.Value } or {}
end

-- Suspension: its spring's stiffness (x1000), damping, coils, thickness and free length. (Every one has its length limit on, whatever its owner chose.)
FIX.SET_READ.SuspensionBlock = function(b)
	local sp = FIX.setChild(b, "Spring", "SpringConstraint")
	if not sp then return {} end
	return { Stiffness = FIX.setNum(sp.Stiffness / 1000), Damping = FIX.setNum(sp.Damping), Coils = FIX.setNum(sp.Coils),
		Thickness = FIX.setNum(sp.Thickness), ["Free Length"] = FIX.setNum(sp.FreeLength) }
end
FIX.SET_READ.Rope = function(b)
	local r = FIX.setChild(b, "Rope", "RopeConstraint")
	if not r then return {} end
	return { Thickness = FIX.setNum(r.Thickness), Restitution = FIX.setNum(r.Restitution) }
end
-- Rope 2: thickness is the width of its first section (RopeParts.Rope0), friction the square root of its ball joints' friction torque.
FIX.SET_READ.Rope2 = function(b)
	local s = {}
	local parts = b:FindFirstChild("RopeParts")
	local part = parts and FIX.setChild(parts, "Rope0", "BasePart")
	if part then s.Thickness = FIX.setNum(part.Size.Y) end
	local bs = b:FindFirstChildWhichIsA("BallSocketConstraint", true)
	local t = bs and tonumber(bs.MaxFrictionTorque)
	if t and t >= 0 then s.Friction = FIX.setNum(math.sqrt(t)) end
	return s
end
function FIX.setReadFriction(partName)
	return function(b)
		local p = FIX.setChild(b, partName, "BasePart")
		local okP, props = pcall(function() return p and p.CurrentPhysicalProperties end)
		local s = okP and props and { Friction = FIX.setNum(props.Friction) } or {}
		-- (a wheel that collides is steered by a hinge, the others by an old motor joint)
		local steer = b.Name == "Wheel" and b:FindFirstChild("SteerMotor")
		if steer then s.Collision = steer:IsA("HingeConstraint") end
		return FIX.setUsedOn(b, s)
	end
end
FIX.SET_READ.Wheel = FIX.setReadFriction("Wheel")
FIX.SET_READ.FrictionBlock = FIX.setReadFriction("BlockStd")

-- A conveyor: while it runs, the pattern on its belt moves at 3 x its speed.
function FIX.setReadBelt(b)
	local s, beam = {}, b:FindFirstChildWhichIsA("Beam", true)
	local v = beam and math.abs(tonumber(beam.TextureSpeed) or 0) or 0
	if v > 0 and b:GetAttribute("Moving") == true then s.Speed = FIX.setNum(v / 3) end
	return s
end
FIX.SET_READ.Conveyor = FIX.setReadBelt
FIX.SET_READ.ConveyorWedge = FIX.setReadBelt

-- These show nothing until they are used (see 71_usage.lua).
function FIX.setReadUsed(b) return FIX.setUsedOn(b, {}) end
FIX.SET_ENGINES = { "SmallProp", "Propeller", "WaterPropeller1x2", "WaterPropeller2", "WaterPropeller2x2", "SmallJet", "LargeJet", "RocketEngine", "LargeRocketEngine", "OPRocketEngine" }
for _, n in ipairs(FIX.SET_ENGINES) do FIX.SET_READ[n] = FIX.setReadUsed end
for _, n in ipairs({ "TrainWheel2", "ParachuteBlock2ElectricBoogaloo", "SpringBlock" }) do FIX.SET_READ[n] = FIX.setReadUsed end

-- Compress blocks and angle locks act once (squeeze, lock). MEASURED (7629): the game marks a compress block Started when it is told to act, and
-- compress blocks and angle locks Done when they have acted. All powered ones are told together, 0.6 s after the plane has loaded, but compress
-- blocks then squeeze one after another, some 55 a second: the last of 222 was done 4 s after it had been told. So on a big plane it counts when a
-- block was told, not when it acted. The others are told when their key is pressed.
-- Lights, trails and smoke emitters are switched on together with them (7632: 0.65 s after the plane has loaded), or by their key.
FIX.SET_ACTS = { CompressionBlock = "Distance", AngleLock = "Angle" } -- (and the setting that shows only once they have acted)
FIX.SET_MARKS = { "Started", "Done" }
FIX.SET_SWITCH = { Light = "Light", HalfLight = "Light", SpotLight = "Light", WingLight = "Light", Trail = "Trail", SmokeEmitter = "ParticleEmitter" } -- (the part that goes on)
FIX.setSeen = FIX.setSeen or setmetatable({}, { __mode = "k" })
function FIX.setTold(b)
	local class = FIX.SET_SWITCH[b.Name]
	if class == "Light" then return (FIX.setLit(b)) end
	if class then
		local d = b:FindFirstChildWhichIsA(class, true)
		return d ~= nil and d.Enabled == true
	end
	for _, mark in ipairs(FIX.SET_MARKS) do
		if b:GetAttribute(mark) == true then return true end
	end
	return false
end
-- The signals that say that a block may have been told: { signal, ... }.
function FIX.setTells(b)
	local out, class = {}, FIX.SET_SWITCH[b.Name]
	local d = class and b:FindFirstChildWhichIsA(class, true)
	if d then
		out[1] = d:GetPropertyChangedSignal("Enabled")
		for _, p in ipairs(class == "Light" and { "Range", "Brightness", "Shadows" } or {}) do out[#out + 1] = d:GetPropertyChangedSignal(p) end
	end
	for _, mark in ipairs(class and {} or FIX.SET_MARKS) do out[#out + 1] = b:GetAttributeChangedSignal(mark) end
	return out
end

-- Notes when a block is told to act. `fresh`: its plane is just coming in, so it cannot have been told by a key yet, and its time counts from
-- when the plane has loaded (FIX.setLoaded).
function FIX.setNote(b, fresh)
	local seen = FIX.setSeen[b]
	if seen then return seen end
	local now, told = os.clock(), FIX.setTold(b)
	seen = { was = told and not fresh, at = told and now or nil, t0 = not fresh and now or nil }
	FIX.setSeen[b] = seen
	if not told then
		pcall(function()
			local conns = {}
			local light = FIX.SET_SWITCH[b.Name] == "Light" and b:FindFirstChildWhichIsA("Light", true)
			local function letGo()
				for i, c in pairs(conns) do conns[i] = nil c:Disconnect() end
			end
			for _, signal in ipairs(FIX.setTells(b)) do
				conns[#conns + 1] = signal:Connect(function()
					if seen.at == nil and FIX.setTold(b) then
						seen.at = os.clock()
						if light then task.delay(0.5, letGo) else letGo() end
					end
					-- (its values and whether it is on come one after the other)
					if light and light.Enabled and seen.on == nil then seen.on = os.clock() - (seen.at or 0) < 0.4 end
				end)
			end
		end)
	end
	return seen
end
function FIX.setLoaded(plane, late)
	local now = os.clock()
	for _, b in ipairs(plane:GetChildren()) do
		if FIX.SET_SWITCH[b.Name] and b:IsA("Model") then FIX.setNote(b, true) end -- (only now all its parts are there for certain)
		if b.Name == "MotorBlock" and not late then pcall(FIX.setWeldNote, b) end
		local seen = FIX.setSeen[b]
		if seen and seen.t0 == nil then seen.t0 = now end
	end
end

-- "spawn" (Powered), "key", "waiting" (not told, and the powered ones have been by now), or nil when it cannot be said: it had been told before
-- it was first seen, or the powered ones have not been told yet either. (MEASURED: a plane that went back to its plot after 1.5 s had none told.)
function FIX.setDoneHow(b)
	local seen = FIX.setNote(b)
	if seen.was then return nil end
	local told = seen.at ~= nil or FIX.setTold(b)
	local after = seen.t0 and (seen.at or os.clock()) - seen.t0 or 0
	local limit = FIX.SET_SWITCH[b.Name] and FIX.SET.SPAWN_ON or FIX.SET.SPAWN_DONE
	if told then return after <= limit and "spawn" or "key" end
	return after > limit and "waiting" or nil
end
-- { Powered } as far as it is known, and whether what it did shows by now. A compress block or an angle lock that is not Powered brings the key that sets
-- it off, the others have none (MEASURED: right in 90 of 90 looks, and from the first moment on). When it acted says it for the rest.
function FIX.setReadAct(b)
	local how, keys = FIX.setDoneHow(b), b:FindFirstChild("Events")
	local s = {}
	if keys and FIX.SET_ACTS[b.Name] and keys:FindFirstChild("Compress") then s.Powered = false
	elseif how then s.Powered = how == "spawn" end
	return s, b:GetAttribute("Done") == true
end
-- A compress block: squeezed, its part is 2.5 x (1 + Distance) tall (measured: Distance 1 -> 5, 0.5 -> 3.75).
FIX.SET_READ.CompressionBlock = function(b)
	local s, acted = FIX.setReadAct(b)
	local c = acted and FIX.setChild(b, "CompressedBlock", "BasePart")
	if c then
		local d = c.Size.Y / 2.5 - 1
		if d >= -0.55 and d <= 1.05 then s.Distance = FIX.setNum(math.clamp(d, -0.5, 1)) end
		s["Can Collide"], s.Transparent = c.CanCollide == true, (tonumber(c.Transparency) or 0) > 0.99
	end
	return s
end
-- An angle lock: locked, its Other part is turned Angle - 90 degrees from its Main part (an unused one sits at -90; measured -18.42 ->
-- -108.42).
FIX.SET_READ.AngleLock = function(b)
	local s, acted = FIX.setReadAct(b)
	local m, o = FIX.setChild(b, "Main", "BasePart"), FIX.setChild(b, "Other", "BasePart")
	if acted and m and o then
		local _, _, z = m.CFrame:ToObjectSpace(o.CFrame):ToEulerAnglesXYZ()
		local a = math.deg(z) + 90
		if a >= -90.5 and a <= 90.5 then s.Angle = FIX.setNum(math.clamp(a, -90, 90)) end
		s["Can Collide"], s.Transparent = m.CanCollide == true, (tonumber(m.Transparency) or 0) > 0.99
	end
	return s
end

-- Where every block of a plane stands (from its seat), taken the moment it comes into the game; `places` gets the blocks it does not have yet.
-- MEASURED (7630): all blocks are there within a tenth of a second, standing where they were built, but the plane says that it has loaded only 1
-- to 3 s after that, and by then a compress block that acts at spawn has moved everything behind it. (Up to 7626 it acted later than that.)
-- From the same moment on it is noted when a compress block or an angle lock is told to act.
-- `born` gets their turn as well (for the picture of the spawned build, see FIX.poseTake).
function FIX.placesOf(plane, places, born)
	local seat = plane:FindFirstChild(GAME.SEAT)
	local frame = seat and seat:IsA("Model") and seat:GetPivot()
	for _, b in ipairs(plane:GetChildren()) do
		if places[b] == nil and b:IsA("Model") then
			if FIX.SET_ACTS[b.Name] then FIX.setNote(b, true) end
			if frame then
				local at = frame:ToObjectSpace(b:GetPivot())
				places[b] = at.Position
				if born then born[b] = at end
			end
		end
	end
	return places
end

-- One block of a flying plane: { name, at (from its seat, `frame`), set, inst }, or nil when no settings of it show.
function FIX.readBlock(b, frame)
	local read = b:IsA("Model") and FIX.SET_READ[b.Name]
	if not read then return nil end
	local ok, set = pcall(read, b)
	if not (ok and type(set) == "table" and (next(set) ~= nil or FIX.setLater(b.Name))) then return nil end
	local okAt, at = pcall(function() return frame:PointToObjectSpace(b:GetPivot().Position) end)
	if not okAt then return nil end
	return { name = b.Name, at = at, set = set, inst = b }
end

-- The settings that show on a flying plane: a list of { name, at (from its seat), set, inst }, or nil when it has no seat.
-- `places` (from FIX.placesOf) says where the blocks stood at first.
function FIX.readPlane(plane, places)
	local seat = plane:FindFirstChild(GAME.SEAT)
	if not (seat and seat:IsA("Model")) then return nil end
	local frame = seat:GetPivot()
	local list = {}
	for _, b in ipairs(plane:GetChildren()) do
		local one = FIX.readBlock(b, frame)
		if one then
			one.at = places and places[b] or one.at
			list[#list + 1] = one
		end
	end
	return list
end

-- Adds a later look at the same plane to an earlier one: the same blocks (by instance, wherever they are now) get the newer values.
-- A block that was not in the first look is left out: every block is there when a plane has loaded, and by the time of a later look
-- compression and moving parts may have put it anywhere. Returns whether anything changed.
function FIX.setMerge(list, more)
	local by, changed = {}, false
	for _, e in ipairs(list) do
		if e.inst ~= nil then by[e.inst] = e end
	end
	for _, b in ipairs(more) do
		local e = b.inst ~= nil and by[b.inst]
		if e then
			for k, v in pairs(b.set) do
				if not FIX.setEqual(e.set[k], v) then e.set[k] = v changed = true end
			end
		end
	end
	return changed
end

---- how far the settings of a plane or a build are
-- The setting of a block that shows only when it is used, and what is missing until then.
FIX.SET_NEED = { MotorBlock = { "Speed", "speed" }, PistonStd = { "Distance", "piston" }, HalfPistonStd = { "Distance", "piston" }, Wheel = { "Speed", "wheel" }, TrainWheel2 = { "Speed", "wheel" },
	Conveyor = { "Speed", "belt" }, ConveyorWedge = { "Speed", "belt" }, ParachuteBlock2ElectricBoogaloo = { "Size", "chute" } }
for name, class in pairs(FIX.SET_SWITCH) do
	if class == "Light" then FIX.SET_NEED[name] = { "Brightness", "light" } end
end
FIX.SET_EXTRA = { SpringBlock = true } -- (what these show is a bonus: with nothing read they are not counted as unfinished)
for _, name in ipairs(FIX.SET_ENGINES) do FIX.SET_EXTRA[name] = true end
FIX.MISSING = { { "speed", "the speed of %d motor%s" }, { "angle", "the angle of %d servo motor%s" }, { "act", "the size of %d compress block%s or angle lock%s" },
	{ "piston", "the reach of %d piston%s" }, { "wheel", "the speed of %d wheel%s" }, { "belt", "the speed of %d conveyor%s" }, { "light", "the brightness of %d light%s" },
	{ "chute", "the size of %d parachute%s" } }

-- What a block's settings still miss that only shows later (one of FIX.MISSING), or nil when everything that can show for it has shown.
function FIX.setNeed(name, set)
	set = set or {}
	local need, shows = FIX.SET_NEED[name], FIX.SET_ACTS[name]
	if need and set[need[1]] == nil then return need[2] end
	if name == "MotorBlock2" then
		if set[".MaxAngle"] == nil then return set.Speed ~= nil and "angle" or nil end -- (read by an older version)
		return set.Servo == true and set.Speed == nil and "speed" or nil
	end
	if shows and set.Powered ~= false and set[shows] == nil then return "act" end
	return nil
end
-- Can a block of this kind show more once it is used, or a moment after it has spawned?
function FIX.setLater(name) return (FIX.SET_NEED[name] or FIX.SET_ACTS[name] or FIX.SET_USE[name] or FIX.SET_SWITCH[name]) ~= nil end
-- Is there a block in the list that can still show something? (A compress block that a key can still set off, a wheel that may yet go faster.)
function FIX.setCanAct(list)
	for _, b in ipairs(list) do
		local shows = FIX.SET_ACTS[b.name]
		local use = FIX.SET_USE[b.name] -- (what motors show in use comes along with what they lack until then: see FIX.setNeed)
		if use and use ~= "spin" and use ~= "aim" or shows and b.set[shows] == nil then return true end
	end
	return false
end
-- Counts blocks with settings by how far they are: { total (or cap), done, and one number for each of FIX.MISSING }.
function FIX.setCounter()
	local t = { total = 0, done = 0 }
	for _, m in ipairs(FIX.MISSING) do t[m[1]] = 0 end
	return t
end
function FIX.setCountIn(t, name, set)
	if FIX.SET_EXTRA[name] and next(set) == nil then return end
	local need = FIX.setNeed(name, set)
	t.total = t.total + 1
	if need then t[need] = t[need] + 1 else t.done = t.done + 1 end
end

-- How far the settings read off a player's plane are: nil when nothing was read, else { total, done, what is missing (see FIX.setCounter), ready,
-- live (their plane is up and being watched), late (read while it was already flying), at }.
function FIX.setState(owner)
	local e = owner and FIX.book[owner]
	if not e then return nil end
	local st = FIX.setCounter()
	st.at, st.late, st.live = e.at, e.late or nil, FIX.setsLive[owner] ~= nil
	for _, b in ipairs(e.list) do FIX.setCountIn(st, b.name, b.set) end
	st.complete = st.total > 0 and st.done == st.total
	st.ready = st.complete and not st.late -- (a look taken mid-flight may be off where parts had moved: never called ready)
	return st
end

-- "the speed of 3 motors, the reach of 2 pistons and the angle of 1 servo motor". `t`: as FIX.setState and FIX.setTally count them.
function FIX.setMissText(t)
	local parts = {}
	for _, m in ipairs(FIX.MISSING) do
		local n = t[m[1]] or 0
		if n > 0 then parts[#parts + 1] = m[2]:format(n, n == 1 and "" or "s", n == 1 and "" or "s") end
	end
	local last = table.remove(parts)
	return #parts > 0 and table.concat(parts, ", ") .. " and " .. last or last or ""
end

-- The Settings line of a player's build you picked.
function FIX.setStateText(owner)
	local st = FIX.setState(owner)
	if not st then
		return "Settings: not read yet. They are read when this player spawns their plane while you are here."
	end
	local text
	if st.ready then
		text = ("Settings: ready. All %d blocks with settings were read off their plane (%s)."):format(st.total, FIX.ago(st.at))
	elseif st.complete then
		text = ("Settings: %d blocks read (%s), but mid-flight: their plane was already flying when the script started, so blocks on parts that had moved may not line up with their build. When they spawn again while you are here, a full read replaces it."):format(st.total, FIX.ago(st.at))
		return text .. " Copy settings sets what lines up; another player's keys never show."
	else
		text = ("Settings: %d of %d blocks complete (%s). Still missing %s."):format(st.done, st.total, FIX.ago(st.at), FIX.setMissText(st))
		if st.done + st.act < st.total then text = text .. " That shows only while they use it." end
		text = text .. (st.live and " Their plane is up and being watched."
			or " They come in the next time this player flies and uses them while you are here.")
	end
	if st.late then
		text = text .. " (Read while their plane was already flying, so blocks on moving parts may not line up. A fresh spawn gives a full read.)"
	end
	return text .. " Copy settings sets what is there; another player's keys never show."
end

-- How many blocks of a saved build can have settings (cap), have some (with), and have all that can show (done).
-- MEASURED (7629): a text block without a text is not on the flying plane at all. So once settings were read, one that had nothing does not count.
function FIX.setTally(snap)
	local t, blank = FIX.setCounter(), 0
	t.cap, t.with = 0, 0
	for _, r in ipairs(snap and snap.records or {}) do
		if FIX.SET_READ[r.name] then
			if r.set and next(r.set) ~= nil then
				t.cap, t.with = t.cap + 1, t.with + 1
				FIX.setCountIn(t, r.name, r.set)
			elseif not FIX.SET_EXTRA[r.name] then
				t.cap = t.cap + 1
				if FIX.SET_READ[r.name] == FIX.setReadText then blank = blank + 1 end
			end
		end
	end
	if t.with > 0 then t.cap = t.cap - blank end
	return t
end

-- The Settings line of a saved build you picked (nil when it has none).
function FIX.setsSavedText(snap)
	if snap.full then
		local n = FIX.setCount(snap)
		if n == 0 then return "Settings: every block has the game's standard ones, so there is nothing to copy." end
		return ("Settings: complete. %d block%s with settings of %s own, keys included: this was saved from the builder's own plot."):format(n, n == 1 and "" or "s", n == 1 and "its" or "their")
	end
	local t = FIX.setTally(snap)
	if t.with == 0 then return nil end
	if t.done == t.cap then
		return ("Settings: ready. All %d blocks with settings have theirs; Copy settings sets them on your copy (another player's keys never show)."):format(t.cap)
			.. FIX.retypeNote(snap)
	end
	local bits = {}
	if t.done < t.with then bits[#bits + 1] = "still missing " .. FIX.setMissText(t) end
	if t.cap > t.with then bits[#bits + 1] = ("%d block%s had nothing read"):format(t.cap - t.with, t.cap - t.with == 1 and "" or "s") end
	local who = (snap.source and snap.source ~= "") and snap.source or "its owner"
	return ("Settings: %d of %d blocks complete (%s). The rest comes in when %s flies and uses them while you are here. Copy settings sets what is there (another player's keys never show)."):format(
		t.done, t.cap, table.concat(bits, "; "), who) .. FIX.retypeNote(snap)
end

-- " Their plane showed that 19 blocks which look alike in a parked build are servo motors; this copy uses those." (or "")
function FIX.retypeNote(snap)
	local n = snap and snap.retyped or 0
	if n <= 0 then return "" end
	return (" Their plane showed which type %d look-alike block%s really %s (a parked servo motor looks just like a motor); this copy uses those."):format(
		n, n == 1 and "" or "s", n == 1 and "is" or "are")
end

-- Things by the place where they are, for a quick "what is within MATCH of here" (a plane can have thousands of blocks, and comparing each with
-- each took long enough to be felt). `add(place, thing)`; `near(place, look)` calls look(thing) for all that may be close enough.
function FIX.placeIndex()
	local cells, floor, R = {}, math.floor, FIX.SET.MATCH
	local function key(x, y, z) return x * 73856093 + y * 19349663 + z * 83492791 end
	local function add(p, thing)
		local k = key(floor(p.X), floor(p.Y), floor(p.Z))
		local c = cells[k]
		if c then c[#c + 1] = thing else cells[k] = { thing } end
	end
	local function near(p, look)
		for x = floor(p.X - R), floor(p.X + R) do
			for y = floor(p.Y - R), floor(p.Y + R) do
				for z = floor(p.Z - R), floor(p.Z + R) do
					for _, thing in ipairs(cells[key(x, y, z)] or {}) do look(thing) end
				end
			end
		end
	end
	return add, near
end

-- Puts `line` in place of the Settings line of a status text, or adds it.
function FIX.setsLine(text, line)
	local i = text:find("\nSettings: ", 1, true)
	if not i then return text .. "\n" .. line end
	local j = text:find("\n", i + 1, true)
	return text:sub(1, i) .. line .. (j and text:sub(j) or "")
end

-- The player a build or plane belongs to (by its name).
function FIX.ownerOf(x)
	local name = x ~= nil and x.Name
	if type(name) ~= "string" then return nil end
	return (name:gsub(" Aircraft$", ""))
end

-- Does this player matter to you right now: their build is picked, or one of theirs is saved in your library?
function FIX.setsRelevant(owner)
	local s = selected
	if s ~= nil then
		if type(s) == "table" then
			if s.source == owner then return true end
		elseif FIX.ownerOf(s) == owner then
			return true
		end
	end
	for _, snap in pairs(FIX.lib) do
		if snap.source == owner then return true end
	end
	return false
end

-- After what is known about a player's settings changed: their card is brought up to date, and when the build you picked (or one of
-- theirs that you saved) has just become ready, a sound and a note say so.
function FIX.setsNews(owner, wasReady, newFlight)
	pcall(function() FIX.ui.setsLook(owner) end)
	pcall(function() FIX.ui.libLook() end)
	local st = FIX.setState(owner)
	if not st or not FIX.setsRelevant(owner) then return end
	if st.ready and not wasReady then
		pcall(FIX.alert, "Settings ready", ("%s's settings are complete (%d blocks). Press Copy settings to put them on your copy."):format(owner, st.total), true)
		pcall(FIX.ui.toast, ("%s's settings are ready"):format(owner))
	elseif newFlight and not st.complete then
		pcall(FIX.ui.toast, ("Reading %s's settings: %d of %d blocks complete"):format(owner, st.done, st.total))
	end
end

-- Two block types that look exactly alike (the same parts, sizes and meshes), so a parked build cannot tell them apart.
function FIX.sameShape(a, b)
	if a == b then return true end
	local ok, c = pcall(loadCatalog)
	local ra, rb = ok and c.byName[a], ok and c.byName[b]
	return ra ~= nil and rb ~= nil and ra.full == rb.full
end

-- How much two lists of blocks are alike, from 0 to 1: the blocks they have in common, counted kind by kind, out of the longer list.
-- (Kinds that look exactly alike when parked count as one.)
function FIX.likeness(a, b)
	local kinds, kindOf, have, both = {}, {}, {}, 0
	local function kind(name)
		local k = kindOf[name]
		if not k then
			for _, other in ipairs(kinds) do
				if FIX.sameShape(other, name) then k = other break end
			end
			if not k then
				k = name
				kinds[#kinds + 1] = name
			end
			kindOf[name] = k
		end
		return k
	end
	for _, x in ipairs(a) do
		local k = kind(x.name)
		have[k] = (have[k] or 0) + 1
	end
	for _, x in ipairs(b) do
		local k = kind(x.name)
		if (have[k] or 0) > 0 then
			have[k] = have[k] - 1
			both = both + 1
		end
	end
	return both / math.max(#a, #b, 1)
end

-- What was read before 4.0 has only the kinds of blocks that could be read then, so it is compared by those alone.
FIX.SET_V4 = {}
for _, n in ipairs({ "MotorBlock", "MotorBlock2", "HingeBlock", "PistonStd", "SmallPart", "SmallWedge", "SmallCylinder", "Text1x1", "Text1x2", "Text1x3", "Text2x2", "Text3x3",
	"LaserGate", "ZoneSensor", "NumberDisplay", "Light", "HalfLight", "SpotLight", "WingLight", "SuspensionBlock", "Rope", "Rope2", "Wheel", "FrictionBlock", "CompressionBlock", "AngleLock" }) do FIX.SET_V4[n] = true end
function FIX.setKnown(entry, blocks)
	if not entry.v4 then return blocks end
	local out = {}
	for _, b in ipairs(blocks) do
		if FIX.SET_V4[b.name] then out[#out + 1] = b end
	end
	return out
end

-- The flight of `owner` that was this build, or nil. One player flies many planes. MEASURED: another plane of the same player had a third of the
-- blocks in common with a saved one, 13 of them in the very same spots, and it used to write its own values into those.
function FIX.flightOf(owner, snap)
	local blocks = {}
	for _, r in ipairs(snap.records) do
		if FIX.SET_READ[r.name] then blocks[#blocks + 1] = r end
	end
	local best, score = nil, 0
	local function try(e)
		local like = e and FIX.likeness(e.list, FIX.setKnown(e, blocks)) or 0
		if like > score then best, score = e, like end -- (just as much alike: the newer one stays)
	end
	try(FIX.book[owner])
	for _, e in ipairs(FIX.shelf[owner] or {}) do try(e) end
	return score >= FIX.SET.SAME and best or nil
end

-- In a look taken mid-flight parts of the plane may have moved, and in a stack of the same blocks a moved one can sit right where another one was
-- built. So such a reading only counts where most of the blocks around it (within NEAR studs) line up with the build too.
-- `cands`: the pairs that line up. Returns the readings to leave out, as a set.
function FIX.looseOnes(list, cands)
	local NEAR = 6
	local fits, cells, loose = {}, {}, {}
	for _, c in ipairs(cands) do fits[c.b] = true end
	local function cell(p, x, y, z) return ("%d,%d,%d"):format(math.floor(p.X / NEAR) + x, math.floor(p.Y / NEAR) + y, math.floor(p.Z / NEAR) + z) end
	for _, b in ipairs(list) do
		local k = cell(b.at, 0, 0, 0)
		cells[k] = cells[k] or {}
		table.insert(cells[k], b)
	end
	for b in pairs(fits) do
		local all, good = 0, 0
		for x = -1, 1 do for y = -1, 1 do for z = -1, 1 do
			for _, o in ipairs(cells[cell(b.at, x, y, z)] or {}) do
				if o ~= b and (o.at - b.at).Magnitude <= NEAR then
					all = all + 1
					if fits[o] then good = good + 1 end
				end
			end
		end end end
		if all > 0 and good < all * 0.75 then loose[b] = true end
	end
	return loose
end

-- Gives a saved build the settings read off its owner's plane (blocks found by kind and by where they are from the seat).
-- With `fixTypes` (only when a build is saved: the type is part of its ID), a block whose type was a guess between look-alikes
-- takes the type the plane shows in that spot: a parked servo motor looks just like a motor, a flying one says what it is.
-- Returns how many blocks got settings, and how many changed type.
function FIX.bookApply(snap, owner, fixTypes)
	if snap and snap.full then return 0, 0 end -- (saved from its owner's own plot: complete, and what they flew before or after is not in it)
	owner = owner or (snap and snap.source)
	local entry = owner and snap and snap.records and FIX.flightOf(owner, snap)
	if not entry then return 0, 0 end
	local seat
	for _, r in ipairs(snap.records) do
		if r.name == GAME.SEAT then seat = r break end
	end
	if not seat then return 0, 0 end
	local byName, read = {}, {}
	for _, b in ipairs(entry.list) do read[b.name] = true end
	for _, r in ipairs(snap.records) do
		local keep = FIX.SET_READ[r.name] ~= nil
		if not keep and fixTypes and r.guess then
			for name in pairs(read) do
				if FIX.sameShape(r.name, name) then keep = true break end
			end
		end
		if keep then
			local l = byName[r.name] or {}
			byName[r.name] = l
			l[#l + 1] = r
		end
	end
	-- every pair that is close enough, the closest pairs first: a block always gets the reading taken right on it, even when another
	-- reading (of a part that had moved, say) comes earlier in the list
	local cands = {}
	local add, near = FIX.placeIndex()
	for _, list in pairs(byName) do
		for _, r in ipairs(list) do add(r.rel.Position, r) end
	end
	for i, b in ipairs(entry.list) do
		local want = seat.rel:PointToWorldSpace(b.at)
		near(want, function(r)
			local same = r.name == b.name
			if same or (fixTypes and r.guess and FIX.sameShape(r.name, b.name)) then
				local d = (r.rel.Position - want).Magnitude
				if d <= FIX.SET.MATCH then cands[#cands + 1] = { b = b, r = r, d = d, i = i, retype = not same } end
			end
		end)
	end
	table.sort(cands, function(x, y)
		if x.d ~= y.d then return x.d < y.d end
		if x.retype ~= y.retype then return not x.retype end
		return x.i < y.i
	end)
	local n, retyped, usedR, usedB = 0, 0, {}, {}
	local loose = entry.late and FIX.looseOnes(entry.list, cands) or {}
	for _, c in ipairs(cands) do
		if not usedR[c.r] and not usedB[c.b] and not loose[c.b] then
			usedR[c.r], usedB[c.b] = true, true
			if c.retype then
				c.r.name, c.r.guess = c.b.name, nil
				retyped = retyped + 1
			end
			-- (what this flight did not show, like the speed of a motor whose key was not used, stays as an earlier one showed it)
			local set = FIX.setCopy(c.b.set)
			for k, v in pairs(not c.retype and c.r.set or {}) do
				if set[k] == nil then set[k] = v end
			end
			-- (and what the parked build showed when it was saved is newer than a flight before that)
			if c.r.look and (snap.stamp or 0) >= (entry.at or 0) then
				for k, v in pairs(c.r.look) do set[k] = v end
			end
			c.r.set = next(set) ~= nil and set or nil
			if next(c.b.set) ~= nil then n = n + 1 end
		end
	end
	if retyped > 0 then snap.retyped = (snap.retyped or 0) + retyped end
	return n, retyped
end

function FIX.bookFile() return FIX.ROOT .. "/settings_book.json" end
-- What a flying plane still shows comes in many times a second. The file, and the saved builds of that player, get it together: SAVE s after the
-- first piece of news at the latest, and when the plane is gone.
FIX.bookNews = {} -- [player] = true: there is something to put away
function FIX.bookLater(owner)
	FIX.bookNews[owner] = true
	if FIX.bookTimer then return end
	FIX.bookTimer = true
	task.delay(FIX.SET.SAVE, function()
		FIX.bookTimer = nil
		if not FIX.dead then pcall(FIX.bookFlush) end
	end)
end
function FIX.bookFlush()
	if next(FIX.bookNews) == nil then return end
	local who = FIX.bookNews
	FIX.bookNews = {}
	FIX.bookSave()
	for owner in pairs(who) do FIX.bookGive(owner) end
end
function FIX.bookSave()
	if FIX.dead or not FIX.canSave() then return end
	local data = {}
	for who, e in pairs(FIX.book) do
		local rows = {}
		for _, b in ipairs(e.list) do
			rows[#rows + 1] = { n = b.name, p = { FIX.setNum(b.at.X), FIX.setNum(b.at.Y), FIX.setNum(b.at.Z) }, s = b.set }
		end
		data[who] = { at = e.at, list = rows, v = e.v4 and 4 or 5, late = e.late or nil }
	end
	pcall(function()
		FIX.ensureFolders()
		-- (another account on this computer writes here too: what it read since stays)
		local okT, there = pcall(function() return isfile(FIX.bookFile()) and readfile(FIX.bookFile()) or nil end)
		if okT and there and there ~= FIX.bookText then
			local n = 0
			for _ in pairs(data) do n = n + 1 end
			for who, e in pairs(FIX.jsonOf(there) or {}) do
				if type(e) == "table" and (e.v == 4 or e.v == 5) and (data[who] and (tonumber(e.at) or 0) > (data[who].at or 0) or data[who] == nil and n < FIX.SET.KEEP) then
					if data[who] == nil then n = n + 1 end
					data[who] = e
				end
			end
		end
		FIX.bookText = game:GetService("HttpService"):JSONEncode(data)
		writefile(FIX.bookFile(), FIX.bookText)
	end)
end
-- (Up to 3.3 a trail that was on right away was taken for Powered. It is Toggle.)
function FIX.setMendTrail(set)
	if set.Powered ~= nil and set.Toggle == nil then set.Toggle, set.Powered = set.Powered, nil end
end
-- Version 3.3 took what the game's models show for settings once 7632 was out: a light that was off, a piston's speed and force. Those are taken out again.
function FIX.setMend(name, set)
	if FIX.SET_SWITCH[name] == "Light" then
		local model = FIX.setModel(name, "Light")
		if model and set.Shadows == model.Shadows and FIX.setEqual(set.Brightness, FIX.setNum(model.Brightness)) and FIX.setEqual(set.Range, FIX.setNum(model.Range)) then
			set.Shadows, set.Brightness, set.Range, set.Angle = nil, nil, nil, nil
		end
	elseif name == "Trail" then
		FIX.setMendTrail(set)
	elseif name == "PistonStd" and set.Speed == 5 and set.MaxForce == 500 then
		set.Speed, set.MaxForce = nil, nil
	end
	return set
end
function FIX.bookLoad()
	local ok, text = pcall(readfile, FIX.bookFile())
	if not ok or type(text) ~= "string" or text == "" then return end
	local okJson, data = pcall(function() return game:GetService("HttpService"):JSONDecode(text) end)
	if not okJson or type(data) ~= "table" then return end
	-- (only lists kept by this version: 2.23 got extra copies of blocks off moving parts, and before v4 the places were taken when a plane had
	-- loaded, when compress blocks may have moved its parts already. Saved builds keep what they got.)
	for who, e in pairs(data) do
		if type(e) == "table" and type(e.list) == "table" and (e.v == 4 or e.v == 5) then
			local list = {}
			for _, row in ipairs(e.list) do
				if type(row) == "table" and type(row.n) == "string" and type(row.p) == "table" and type(row.s) == "table" then
					list[#list + 1] = { name = row.n, at = Vector3.new(tonumber(row.p[1]) or 0, tonumber(row.p[2]) or 0, tonumber(row.p[3]) or 0), set = e.v == 4 and FIX.setMend(row.n, row.s) or row.s }
				end
			end
			FIX.book[tostring(who)] = { at = tonumber(e.at) or 0, list = list, late = e.late == true or nil, v4 = e.v == 4 or nil }
		end
	end
end

-- Keeps what was read off a player's plane, and adds it to the builds of theirs in the library. A new flight (`flight`: the plane)
-- replaces what was kept (what only shows later, like a servo's angle, is carried over from the same spot); `during` adds what a later
-- look at the same flight found, to the same blocks (`inst`) wherever moving parts have taken them by then. `late`: the first look was
-- taken while the plane was already flying. Returns how many saved builds changed, or nil when nothing new was found.
function FIX.bookPut(owner, list, during, flight, late)
	local old = FIX.book[owner]
	local before = FIX.setState(owner)
	local wasReady = before ~= nil and before.ready -- (a new flight that is ready at once, like the last one, is no news)
	-- (finds a block in a list: the very same one, else the first of its kind in that place)
	local function finder(l)
		local byInst, add, near = {}, nil, nil
		for i, e in ipairs(l) do
			if e.inst ~= nil and byInst[e.inst] == nil then byInst[e.inst] = e end
		end
		return function(b)
			if b.inst ~= nil then
				if byInst[b.inst] then return byInst[b.inst] end
				if during then return nil end -- (a block of this flight that was not seen before: no place to go by)
			end
			if not add then
				add, near = FIX.placeIndex()
				for i, e in ipairs(l) do add(e.at, { e = e, i = i }) end
			end
			local best
			near(b.at, function(x)
				if x.e.name == b.name and (x.e.at - b.at).Magnitude <= FIX.SET.MATCH and (not best or x.i < best.i) then best = x end
			end)
			return best and best.e
		end
	end
	if during and not (old and (flight == nil or old.flight == flight)) then return nil end -- (a plane that has been replaced since)
	if during then
		local changed = false
		local hitIn = finder(old.list)
		for _, b in ipairs(list) do
			local hit = hitIn(b)
			if hit then
				for k, v in pairs(b.set) do
					if not FIX.setEqual(hit.set[k], v) then hit.set[k] = v changed = true end
				end
			elseif b.inst == nil then -- (a block of this flight that was not in its first look is left out, see FIX.setMerge)
				old.list[#old.list + 1] = b
				changed = true
			end
		end
		if not changed then return nil end
		old.at = os.time()
		list = old.list
	else
		if old and FIX.likeness(old.list, FIX.setKnown(old, list)) < FIX.SET.SAME then
			-- (another plane of theirs: the one before is kept for the builds you have or save of it, and this one may be back from before)
			old.flight = nil
			for _, b in ipairs(old.list) do b.inst = nil end
			local shelf = FIX.shelf[owner] or {}
			FIX.shelf[owner] = shelf
			table.insert(shelf, 1, old)
			old = nil
			for i = 2, #shelf do
				if FIX.likeness(shelf[i].list, FIX.setKnown(shelf[i], list)) >= FIX.SET.SAME then
					old = table.remove(shelf, i)
					break
				end
			end
			while #shelf > FIX.SET.SHELF do table.remove(shelf) end
		end
		if old then
			local hitIn = finder(old.list)
			for _, b in ipairs(list) do
				local hit = hitIn(b)
				for k, v in pairs(hit and hit.set or {}) do
					if b.set[k] == nil then b.set[k] = v end
				end
			end
		end
		FIX.book[owner] = { at = os.time(), list = list, flight = flight, late = late or nil }
	end
	local names = {}
	for who in pairs(FIX.book) do names[#names + 1] = who end
	if #names > FIX.SET.KEEP then
		table.sort(names, function(a, b) return (FIX.book[a].at or 0) < (FIX.book[b].at or 0) end)
		for i = 1, #names - FIX.SET.KEEP do FIX.book[names[i]] = nil end
	end
	local added = 0
	if during then
		FIX.bookLater(owner)
	else
		FIX.bookNews[owner] = nil
		FIX.bookSave()
		added = FIX.bookGive(owner)
	end
	local kinds = {}
	for _, b in ipairs(list) do kinds[b.name] = (kinds[b.name] or 0) + 1 end
	local parts = {}
	for k, v in pairs(kinds) do parts[#parts + 1] = ("%s x%d"):format(k, v) end
	table.sort(parts)
	FIX.trace(("settings %s %s's plane: %d blocks (%s)%s"):format(during and "added from" or "read off", owner, #list, table.concat(parts, ", "),
		during and "" or ("; saved builds updated: %d"):format(added)))
	pcall(FIX.setsNews, owner, wasReady, not during)
	return added
end

-- Gives the saved builds of a player what was read off their plane. Returns how many of them changed.
function FIX.bookGive(owner)
	local added = 0
	for id, snap in pairs(FIX.lib) do
		if snap.source == owner then
			pcall(FIX.libFresh, id)
			local before = {}
			for i, r in ipairs(snap.records) do before[i] = r.set end
			if FIX.bookApply(snap, owner) > 0 then
				local changed = false
				for i, r in ipairs(snap.records) do
					if not FIX.setSame(r.set, before[i]) then changed = true break end
				end
				if changed then
					added = added + 1
					FIX.libWrite(id)
				end
			end
		end
	end
	return added
end

-- The values that change when a block is used: { the class of the part that has them, the values }. Measured on other players' planes: these changes reach
-- your game as they happen.
FIX.SET_KEYS = { MotorBlock = { "HingeConstraint", "AngularVelocity", "ActuatorType" }, MotorBlock2 = { "HingeConstraint", "TargetAngle", "AngularSpeed", "UpperAngle", "LimitsEnabled" },
	PistonStd = { "WeldConstraint", "Enabled" }, HalfPistonStd = { "WeldConstraint", "Enabled" }, Conveyor = { "Beam", "TextureSpeed" }, ConveyorWedge = { "Beam", "TextureSpeed" } }
for name, class in pairs(FIX.SET_SWITCH) do
	if class == "Light" then FIX.SET_KEYS[name] = { "Light", "Range", "Brightness" } end -- (not Enabled: one that flickers changes that all the time)
end

-- Looks at a block of a flying plane again the moment one of the values its keys drive changes, or when it was seen to be used (FIX.useWatch), and adds
-- what it finds to `got`. The connections go into `conns`.
function FIX.watchKeys(plane, got, conns)
	local seat = plane:FindFirstChild(GAME.SEAT)
	if not (seat and seat:IsA("Model")) then return end
	local later = task.defer or task.spawn
	local function read(b)
		if not (b.Parent and seat.Parent) then return end
		local okF, frame = pcall(function() return seat:GetPivot() end)
		local one = okF and FIX.readBlock(b, frame)
		if one then got[#got + 1] = one end
	end
	for _, b in ipairs(plane:GetChildren()) do
		local keys = b:IsA("Model") and FIX.SET_KEYS[b.Name]
		local h = keys and b:FindFirstChildWhichIsA(keys[1], true)
		local acts = b:IsA("Model") and FIX.SET_ACTS[b.Name]
		if h or acts then
			local queued = false
			local function seen()
				if queued then return end
				queued = true
				later(function() -- (once the change has fully come in: a key changes more than one value)
					queued = false
					read(b)
				end)
			end
			if h then
				for i = 2, #keys do conns[#conns + 1] = h:GetPropertyChangedSignal(keys[i]):Connect(seen) end
			end
			for _, mark in ipairs(acts and FIX.SET_MARKS or {}) do conns[#conns + 1] = b:GetAttributeChangedSignal(mark):Connect(seen) end
		end
	end
	task.spawn(FIX.useWatch, plane, read)
end

-- Looks again at the blocks of a flight that still have something to show. Returns what it read.
function FIX.readAgain(entry, plane)
	local out = {}
	local seat = plane:FindFirstChild(GAME.SEAT)
	if not (seat and seat:IsA("Model")) then return out end
	local frame = seat:GetPivot()
	for _, e in ipairs(entry.list) do
		if e.inst and e.inst.Parent and (FIX.setNeed(e.name, e.set) or FIX.SET_SWITCH[e.name] and e.set.Powered == nil and e.set.Toggle == nil) then
			out[#out + 1] = FIX.readBlock(e.inst, frame)
		end
	end
	return out
end

-- Reads one flying plane: once it has loaded (and once more a little later), then a block again whenever a key changes it, and the
-- whole plane every EVERY s for the first WATCH s. It stops once everything that can show has shown, or when the plane is gone.
function FIX.watchPlane(plane, owner, late)
	local kept = FIX.book[owner]
	if late and kept and not kept.late then return end -- (what was read at a spawn is better than a look at a plane mid-flight)
	-- The places are taken while the plane is still coming in, the settings the moment it has finished loading (see FIX.placesOf).
	local places, born = not late and {} or nil, not late and {} or nil
	if places then pcall(FIX.placesOf, plane, places, born) end
	if not plane:GetAttribute("FinishedLoading") then
		local loaded = false
		local okC, conn = pcall(function()
			return plane:GetAttributeChangedSignal("FinishedLoading"):Connect(function() loaded = true end)
		end)
		local stop = os.clock() + FIX.SET.WAIT
		repeat
			task.wait()
			if places then pcall(FIX.placesOf, plane, places, born) end
		until loaded or FIX.dead or not plane.Parent or plane:GetAttribute("FinishedLoading") or os.clock() > stop
		if okC and conn then pcall(function() conn:Disconnect() end) end
	end
	if FIX.dead or not plane.Parent then return end
	pcall(FIX.setLoaded, plane, late)
	if born then task.spawn(FIX.poseWatch, plane, owner, born) end
	if not late then task.wait(0.12) end -- (MEASURED: the welds of locked motors come on in the moment after that)
	local ok, list = pcall(FIX.readPlane, plane, places)
	if not (ok and list and #list > 0) then return end
	local got, conns = {}, {} -- (what changes from now on, looked at the moment it does)
	pcall(FIX.watchKeys, plane, got, conns)
	local function letGo()
		for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end
	end
	task.wait(FIX.SET.AGAIN)
	if FIX.dead then letGo() return end
	if plane.Parent then -- (a second look: newer values for the same blocks; the first look's places are kept)
		local ok2, again = pcall(FIX.readPlane, plane)
		if ok2 and again then FIX.setMerge(list, again) end
	end
	FIX.setsLive[owner] = plane
	pcall(FIX.bookPut, owner, list, false, plane, late)
	-- (what comes in is put away together: a big plane changes many times a second while its compress blocks squeeze, and each time the saved
	-- builds of that player are matched and written)
	local started, last, put = os.clock(), os.clock(), 0
	local function putAway()
		local batch = {}
		for i = 1, #got do batch[i] = got[i] got[i] = nil end
		put = os.clock()
		if #batch > 0 then pcall(FIX.bookPut, owner, batch, true, plane) end
	end
	while not FIX.dead and plane.Parent do
		local e, st = FIX.book[owner], FIX.setState(owner)
		if not (e and e.flight == plane and st) then break end
		if st.complete and #got == 0 and not FIX.setCanAct(e.list) then break end
		task.wait(FIX.SET.TICK)
		if FIX.dead or not plane.Parent then break end
		local now = os.clock()
		if #got > 0 and now - put >= FIX.SET.BATCH then putAway() end
		if not st.complete and now - started < FIX.SET.WATCH and now - last >= FIX.SET.EVERY then
			last = now
			local ok3, more = pcall(FIX.readAgain, e, plane)
			if ok3 and more and #more > 0 then pcall(FIX.bookPut, owner, more, true, plane) end
		end
	end
	if not FIX.dead then
		putAway()
		if FIX.bookNews[owner] then pcall(FIX.bookFlush) end
	end
	letGo()
	if FIX.setsLive[owner] == plane then FIX.setsLive[owner] = nil end
	local e = FIX.book[owner]
	if e and e.flight == plane then -- (the plane is done with: its blocks are let go)
		e.flight = nil
		for _, b in ipairs(e.list) do b.inst = nil end
	end
	pcall(FIX.setsNews, owner, true, false)
end

-- Watches for planes being spawned (and the ones flying already when the script starts) and reads each one (FIX.watchPlane).
function FIX.watchPlanes()
	local function look(plane, late)
		if not (plane:IsA("Model") and plane.Name:match(" Aircraft$")) then return end
		local owner = plane.Name:gsub(" Aircraft$", "")
		if owner == lp.Name and not FIX.bookSelf then
			if not late then task.spawn(FIX.watchOwn, plane) end
			return
		end
		task.spawn(FIX.watchPlane, plane, owner, late)
	end
	connect(workspace.ChildAdded, function(c) look(c, nil) end)
	for _, c in ipairs(workspace:GetChildren()) do look(c, true) end
end

-- After a build has finished: Copy settings starts by itself when the switch on the Settings tab is on and settings were read for that
-- build. It waits until the build has let go of the window. Returns true when it was started.
function FIX.autoSettings(src)
	if FIX.settings.autoSets == false or type(src) ~= "table" or not src.records then return false end
	pcall(FIX.bookApply, src)
	if FIX.setCount(src) == 0 then
		if src.full then return false end -- (nothing to set: every block has the game's standard settings)
		local who = (src.source and src.source ~= "") and src.source or "its owner"
		out.Text = out.Text .. ("\nSettings: none read for this build yet, so none were copied. When %s spawns their plane while you are here, their row under Players says \"Settings ready\" once all of them have shown; then press Copy settings."):format(who)
		return false
	end
	task.spawn(function()
		local stop = os.clock() + 10
		repeat task.wait(0.2) until (not busy and not running) or os.clock() > stop
		if busy or running then return end
		FIX.on.settings(src, true)
	end)
	return true
end

---------------------------------------------------------------- settings that show only in how a block is used
-- MEASURED (7632), one account flying, the other looking on: the speeds of a plane's parts come over exactly as the pilot's own game has them (the arm of a
-- piston set to 5 moves at 5.00, a wheel set to 3 turns at 66.0 radians a second), while their places arrive a little late and unevenly. So speeds are
-- read off the parts, never worked out from how far they got.
--   Piston: how fast its arm moves against its block is its Speed, how far it is out when it rests its Distance. Something in its way makes it rest
--		earlier, so the farthest rest counts.
--   Wheel, train wheel: they turn at 22 x Speed. One that only rolls along turns slower, so the fastest speed that stands out counts.
--   Parachute: open, its canopy is 40/27 x Size wide; run out, its rope is 3 x Length long.
--   Spring: it rests at Length + 0.05, but its parts stop it at 7.5, and pulled in again it rests at 2.5: only what is between those counts.
--   Motor: with Velocity on nothing of its own shows, but its parts turn faster and faster, up to 100 radians a second.
--   Servo motor: with Servo off it follows the pilot's mouse. Its parts turn while its hinge still says 0.
--   Engine: its sound follows its power. With On/Off Only Mode it jumps from the least to the most at once, otherwise it climbs in small steps.
FIX.USE = { EVERY = 1 / 15, REST = 0.4, SAME = 8, LONG = 0.06, JUMP = 0.6 }
FIX.SET_USE = { PistonStd = "slide", HalfPistonStd = "slide", SpringBlock = "spring", Wheel = "wheel", TrainWheel2 = "wheel", MotorBlock = "spin", MotorBlock2 = "aim", ParachuteBlock2ElectricBoogaloo = "chute" }
for _, n in ipairs(FIX.SET_ENGINES) do FIX.SET_USE[n] = "engine" end

-- People type 5, 2.5 or 0.25: a measured number that is a hair away from such a one is that one. Returns it, and whether it was.
function FIX.useRound(x, near)
	for _, step in ipairs({ 0.1, 0.05 }) do
		local r = math.floor(x / step + 0.5) * step
		if math.abs(x - r) <= (near or 0.012) then return FIX.setNum(r), true end
	end
	return math.floor(x * 100 + 0.5) / 100, false
end

-- What to look at on one block, or nil. (Its parts have to be there: this is asked once the plane has loaded.)
function FIX.useSetup(b)
	local kind = b:IsA("Model") and FIX.SET_USE[b.Name]
	if not kind then return nil end
	local u = { b = b, kind = kind }
	if kind == "slide" then
		local c = FIX.setChild(b, "Prismatic", "PrismaticConstraint") or b:FindFirstChild("Prismatic2")
		u.base, u.part = FIX.setChild(b, "Block", "BasePart"), FIX.setChild(b, "Arm", "BasePart")
		u.from, u.to = c and c.Attachment0, c and c.Attachment1
		return u.base and u.part and u.from and u.to and u or nil
	elseif kind == "spring" then
		local c = FIX.setChild(b, "Spring", "SpringConstraint")
		u.from, u.to = c and c.Attachment0, c and c.Attachment1
		return u.from and u.to and u or nil
	elseif kind == "spin" or kind == "aim" then
		u.base, u.part, u.hinge = FIX.setChild(b, "Main", "BasePart"), FIX.setChild(b, "Other", "BasePart"), FIX.setChild(b, "HingeConstraint", "HingeConstraint")
		return u.base and u.part and u.hinge and u or nil
	elseif kind == "wheel" then
		u.base = b.PrimaryPart or b:FindFirstChildWhichIsA("BasePart")
		u.part = FIX.setChild(b, "Wheel", "BasePart")
		if u.base and (u.part == nil or u.part == u.base) then
			local root
			u.part, root = nil, u.base.AssemblyRootPart
			for _, d in ipairs(b:GetDescendants()) do
				if d:IsA("BasePart") and d.AssemblyRootPart ~= root then u.part = d break end
			end
		end
		return u.base and u.part and u or nil
	elseif kind == "chute" then
		local canopy = b:FindFirstChild("Parachute", true)
		u.canopy = canopy and canopy:IsA("BasePart") and canopy or nil
		u.rope = FIX.setChild(b, "MainRope", "RopeConstraint")
		return (u.canopy or u.rope) and u or nil
	end
	u.sound = b:FindFirstChild("EngineSound", true)
	return u.sound and u.sound:IsA("Sound") and u or nil
end

-- Notes a setting that was found out. Returns whether it is news. `more`: only a bigger one counts. (One that the game does not allow is none: the arm of a
-- weak piston can be pulled out farther than it is set to.)
function FIX.useFound(u, key, v, more)
	if type(v) == "number" then
		local fit = FIX.setFit(u.b.Name, key, v)
		if fit == nil or math.abs(fit - v) > 0.02 then return false end
	end
	local kept = FIX.setUsed[u.b] or {}
	FIX.setUsed[u.b] = kept
	local was = kept[key]
	if was ~= nil and (FIX.setEqual(was, v) or more and v < was) then return false end
	kept[key] = v
	return true
end

-- One look at a block; `now` is the time. Each returns whether it found something new, and whether the block moves right now (it is looked at every frame then).
FIX.useLook = {}
-- A piston is followed from one rest to the next. Where it rests comes over right (MEASURED: 48 set at random). Its speed is harder: the game sends the
-- speed of a part some ten times a second, yours keeps each one until the next is due and slides over to that. A speed that was kept for a moment is one that
-- the piston really had, but it may have been starting or stopping just then. So one counts when it was kept for most of a way, or on two of them: speeds are typed
-- in tenths, and the same one twice is no accident. (Many pistons never show theirs: locked ones jump, others move with a speed of 0. Then nothing is said.)
function FIX.useLook.slide(u, now)
	local d = (u.from.WorldPosition - u.to.WorldPosition).Magnitude
	if u.d == nil or math.abs(d - u.d) > 0.01 then u.d, u.since = d, now end
	local still = now - u.since
	if u.kept == nil then -- at rest
		if still >= 0.15 and (u.rest == nil or math.abs(d - u.rest) <= 0.06) then u.rest = d end
		if u.rest and math.abs(d - u.rest) > 0.06 then u.kept, u.far, u.v, u.last, u.gone = {}, 0, nil, d, 0 end
		if u.kept == nil then
			if not u.trips or still < FIX.USE.REST or d <= 0.12 then return false, false end
			local r, round = FIX.useRound(d)
			if not round then -- (a locked one can stop a hair too far out: a number that nobody types counts when it has rested there twice)
				if u.odd == nil or math.abs(u.odd - r) > 0.011 then u.odd, u.oddTrip = r, u.trips end
				if u.oddTrip == u.trips then return false, false end
			end
			return FIX.useFound(u, "Distance", r, true), false
		end
	end
	local v = (u.part:GetVelocityAtPosition(u.part.Position) - u.base:GetVelocityAtPosition(u.part.Position)).Magnitude
	u.gone, u.last = u.gone + math.abs(d - u.last), d
	if u.v == nil or math.abs(v - u.v) > 0.012 or still >= 0.2 then
		local k = u.v and math.floor(u.v * 10 + 0.5) or 0
		local long = u.v and now - u.vAt or 0
		if k >= 3 and long >= FIX.USE.LONG and math.abs(u.v - k / 10) <= 0.015 then
			-- (how far it really got at that speed: one can be kept while the piston has long been slower)
			local e, got = u.kept[k] or { way = 0 }, u.gone - u.vFrom
			u.kept[k] = e
			if long >= FIX.USE.LONG * 2 and got >= u.v * long * 0.6 then e.way = e.way + got end
		end
		u.v, u.vAt, u.vFrom = v, now, u.gone
	end
	u.far = math.max(u.far, math.abs(d - u.rest))
	if still < 0.2 then return false, true end
	-- it has arrived
	local net = math.abs(d - u.rest)
	local way = math.max(net, 2 * u.far - net) -- (there and back again, when it was called back on the way)
	local kept, most, best = u.kept, 0, nil
	u.kept, u.rest = nil, d
	if way < 0.25 then return false, false end
	u.trips = (u.trips or 0) + 1
	u.votes = u.votes or {}
	for k, e in pairs(kept) do u.votes[k] = (u.votes[k] or 0) + (e.way >= way * 0.4 and 2 or 1) end
	for _, n in pairs(u.votes) do most = math.max(most, n) end
	for k, n in pairs(u.votes) do -- (nothing makes a piston faster than it is set to: of those that come up often the fastest)
		if n >= 2 and n >= most * 0.3 and (best == nil or k > best) then best = k end
	end
	return best ~= nil and FIX.useFound(u, "Speed", FIX.setNum(best / 10)), false
end
function FIX.useLook.spring(u, now)
	local d = (u.from.WorldPosition - u.to.WorldPosition).Magnitude
	if not u.rest or math.abs(d - u.rest) > 0.015 then
		u.rest, u.since = d, now
	elseif now - u.since >= FIX.USE.REST * 2 and d > 2.8 and d < 7.36 then
		-- (one that pulls itself in again never rests out there)
		local a, c = FIX.useFound(u, "Length", (FIX.useRound(d - 0.05, 0.015)), true), FIX.useFound(u, "Retract Automatically", false)
		return a or c, false
	end
	return false, false
end
-- (A fast wheel bounces, and its speed with it, but it comes back to the one it is set to all the time: that one stands out from those around it. Speeds
-- are typed in tenths, near enough: anything between two of them does not count.)
function FIX.useLook.wheel(u)
	local w = (u.part.AssemblyAngularVelocity - u.base.AssemblyAngularVelocity).Magnitude * 10 / 22
	local k = math.floor(w + 0.5)
	if k < 3 or math.abs(w - k) > 0.12 then return false, false end
	u.votes = u.votes or {}
	local votes = u.votes
	votes[k] = (votes[k] or 0) + 1
	local around = (votes[k - 2] or 0) + (votes[k - 1] or 0) + (votes[k + 1] or 0) + (votes[k + 2] or 0)
	if votes[k] >= FIX.USE.SAME and votes[k] * 4 >= around * 2.5 then return FIX.useFound(u, "Speed", FIX.setNum(k / 10), true), false end
	return false, false
end
function FIX.useLook.spin(u)
	if u.done or u.hinge.AngularVelocity ~= 0 then u.done = true return false, false end
	local w = (u.part.AssemblyAngularVelocity - u.base.AssemblyAngularVelocity).Magnitude
	u.n = math.abs(w - 100) < 1.5 and (u.n or 0) + 1 or 0
	if u.n < FIX.USE.SAME then return false, false end
	u.done = true
	return FIX.useFound(u, "Velocity", true), false
end
function FIX.useLook.aim(u)
	if u.done or u.hinge.TargetAngle ~= 0 then u.done = true return false, false end
	local _, turned = u.base.CFrame:ToObjectSpace(u.part.CFrame):ToAxisAngle()
	u.n = math.abs(math.deg(turned)) > 12 and (u.n or 0) + 1 or 0
	if u.n < FIX.USE.SAME then return false, false end
	u.done = true
	return FIX.useFound(u, "Servo", false), false
end
function FIX.useLook.chute(u, now)
	local news = false
	local size, length = u.canopy and u.canopy.Size.X or 0, u.rope and u.rope.Length or 0
	if u.size0 == nil then u.size0, u.length0 = size, length end
	if size ~= u.size then u.size, u.sizeAt = size, now
	elseif size > u.size0 * 1.05 and now - u.sizeAt >= FIX.USE.REST then news = FIX.useFound(u, "Size", (FIX.useRound(size * 27 / 40)), true) end
	if length ~= u.length then u.length, u.lengthAt = length, now
	elseif length > u.length0 + 0.05 and now - u.lengthAt >= 1 then news = FIX.useFound(u, "Length", (FIX.useRound(length / 3)), true) or news end
	return news, false
end
-- (The least and the most power are 2 to 9 times apart. Climbing takes more than a second, in steps of some 0.08 s.)
function FIX.usePower(u) return tonumber(u.sound:GetAttribute("PH")) or tonumber(u.sound.PlaybackSpeed) or 0 end
function FIX.useLook.engine(u, now)
	local p = FIX.usePower(u)
	if u.power == nil then u.power, u.steps = p, 0 return false, false end
	if math.abs(p - u.power) > 0.002 then
		local jump = p > u.power * 1.9 or p < u.power / 1.9
		u.jump = jump and (u.steps == 0 or u.jump) or false
		u.power, u.steps, u.at = p, u.steps + 1, now
	end
	if u.at == nil then return false, false end
	if u.steps >= 4 and not u.jump then
		u.at, u.steps = nil, 0
		return FIX.useFound(u, "On/Off Only Mode", false), false
	elseif now - u.at >= FIX.USE.JUMP then
		local jumped = u.jump
		u.at, u.steps, u.jump = nil, 0, nil
		-- (an engine that has climbed step by step is not one, even if it stops all at once when its tank is empty)
		if jumped and (FIX.setUsed[u.b] or {})["On/Off Only Mode"] ~= false then return FIX.useFound(u, "On/Off Only Mode", true), false end
	end
	return false, false
end

-- Watches the blocks of a flying plane that show something while they are used, until it is gone. `found(b)` is called when a block showed something new.
function FIX.useWatch(plane, found)
	local all = {}
	for _, b in ipairs(plane:GetChildren()) do
		local ok, u = pcall(FIX.useSetup, b)
		if ok and u then all[#all + 1] = u end
	end
	if #all == 0 then return end
	local began, i, owed, hot = os.clock(), 0, 0, {}
	local function look(u, now)
		local ok, news, moves = pcall(FIX.useLook[u.kind], u, now)
		if ok and news then found(u.b) end
		if moves then hot[u] = now elseif hot[u] and now - hot[u] > 0.2 then hot[u] = nil end
	end
	local last = began
	while not FIX.dead and plane.Parent and os.clock() - began < FIX.SET.WATCH do
		task.wait()
		local now = os.clock()
		-- (a moving piston is looked at every frame, a fast one is there in a quarter of a second; the others take turns)
		for u in pairs(hot) do look(u, now) end
		owed = math.min(owed + #all * (now - last) / FIX.USE.EVERY, #all, 150)
		last = now
		for _ = 1, math.floor(owed) do
			i, owed = i % #all + 1, owed - 1
			if not hot[all[i]] then look(all[i], now) end
		end
	end
end

---------------------------------------------------------------- copying settings onto your blocks
-- The game's configure tool (key 3) opens a block's menu with a click, and that menu has a Copy and a Paste button. Copy takes what the block shows
-- on your screen; Paste sends all of it to the server for the block whose menu is open. So the wanted values are written onto the block on your
-- screen only, copied from there, the old ones go back, and one paste brings everything: numbers, switches, texts, fonts, circuits and keys.
-- MEASURED on 7632: 426 values of 68 kinds of blocks in 5.5 s, and after joining again the server had them all (typing 254 of them took 206 s).
-- Blocks of one kind that end up exactly alike form a group: the first is filled that way, every other one only needs the paste. What a paste leaves
-- is typed into the menu.
-- Measured in the live game:
--   * BuildGUI2.Bindables.ConfigBlockSelected fires with the block in the moment its menu opens (and again on a paste), so nothing has to
--     be waited for. A click on the block whose menu is open already fires nothing.
--   * The Copy and Paste buttons only work after a real click has opened a block. They then react to their click signal at once.
--   * A camera 3 studs, or even 1 stud, in front of a face can click it, also from inside a neighbour: the game's ray starts inside that
--     block and passes through it. That reaches blocks no camera further away can see.
--   * A number or text goes in with focus, text, enter, all in one frame. A switch reacts to the mouse going down on it.
--   * A paste overwrites everything the block has, its keys too. So blocks only share a group when all of it is the same in the end.
--   * Every key has a second one for phones (MobileKey). When the key itself is the game's standard one and that one is not, the game takes that one the
--     next time it loads the build (after joining again, from its save). So both are always written.
--   * A paste does not empty a text; that has to be typed.
--   * TEXTS: the server takes one text a minute (its text filter) and lets the others wait, the newest of each block, in the order they came. A paste
--     on a block that has a text counts even when the text stays the same. A flight in between does no harm, leaving the server does. Your own
--     screen shows a new text at once and says nothing about all this; see FIX.textSent for how the script knows.
--   * Two blocks bring something along that lies over the screen and swallows every click after it (7632): with the menu of a Logic Board comes its
--     editor, and a Camera shows a small panel first (Reselect, Config, Close). Before this was known, one of them in a build kept every block
--     after it from being set.
--   * When that editor closes it sends its own circuit off. So it is closed before anything is pasted (or it writes the old circuit over the new one),
--     and not right after it opened: closed 0.1 s after the click the plane never came up again (see FIX.configRest), after 0.6 s all was well.
--   * The circuit on a Logic Board is one line of text in its Configuration ("1|K.10.10.0.E/S.11.11.9.W.S|": the parts, then the wires).
FIX.CONFIG = {
	FROM = { 3, 7, 1, 14 }, -- studs between the camera and the face it clicks, in the order they are tried
	VIEWS = 6, -- camera spots tried on one block in one round
	OPEN = 0.45, -- seconds a click gets to open the menu
	SHOW = 0.35, -- seconds a value gets to show on the block
	REST = 0.05, -- least seconds from one block to the next (MEASURED: 23 pastes a second, 8 messages each, all reached the server)
	HOVER = { 2, 0.012 }, PRESS = { 2, 0.01 }, -- least frames and seconds the pointer rests on the block, and the button stays down
	UP = 0.15, -- most seconds to wait until the game has seen the mouse button come up again
	SWITCH = { 0.4, 0.2, 4 }, -- a switch waits at least the first after the click that opened its menu, or the second plus so many pings
	VALUE = 0.1, -- least seconds from one value typed into a menu to the next, and to the next block
	TEXT = 60.2, -- seconds from one text the server takes to the next
	BACK = 0.05, -- least seconds (and three frames) after a paste until the old text goes back on your screen
}

-- The value of one setting on a block: "Speed" in its Configuration, or a key of it, "Events/Open/Close/KeyBind" (the name of a key can have a slash).
function FIX.setVal(m, key)
	local name, field = key:match("^Events/(.+)/([^/]+)$")
	local at = m:FindFirstChild(name and "Events" or "Configuration")
	if name and at then at = at:FindFirstChild(name) end
	local val = at and at:FindFirstChild(field or key)
	return val and val:IsA("ValueBase") and val or nil
end

-- A setting the way the game takes it: a number inside the range of its slider, and whole where only whole numbers go. nil for no number at all.
FIX.SET_WHOLE = { TextSize = true, Outline = true, OutlineColor = true, Font = true, ["Display Number"] = true, Pose = true }
FIX.setRanges = {} -- [block] = { [setting] = Vector2 }
function FIX.setFit(name, key, want)
	if type(want) ~= "number" then return want end
	if want ~= want or math.abs(want) == math.huge then return nil end
	local ranges = FIX.setRanges[name]
	if not ranges then
		ranges = {}
		pcall(function()
			for _, e in pairs(FIX.configsOf(name).Sliders) do
				if typeof(e.Range) == "Vector2" then ranges[(e.Name:gsub("^%.", ""))] = e.Range end
			end
		end)
		FIX.setRanges[name] = ranges
	end
	local r = ranges[(key:gsub("^%.", ""))]
	if r then want = math.clamp(want, r.X, r.Y) end
	return FIX.SET_WHOLE[key] and math.floor(want + 0.5) or want
end

function FIX.configGui()
	local g = lp.PlayerGui:FindFirstChild("BuildGUI2")
	local root = g and g:FindFirstChild("ConfigMenu")
	local box = root and root:FindFirstChild("Container")
	local list = box and box:FindFirstChild("ConfigList")
	local nav = box and box:FindFirstChild("TopNavigation")
	if not (list and nav) then return nil end
	local signals = g:FindFirstChild("Bindables")
	return { root = root, list = list, title = nav:FindFirstChild("Title"), copy = nav:FindFirstChild("CopyButton"), paste = nav:FindFirstChild("PasteButton"),
		opened = signals and signals:FindFirstChild("ConfigBlockSelected") }
end

-- Listens to which block's menu is open: FIX.configAt is that block, FIX.configSeen counts the openings.
function FIX.configWatch(on)
	if FIX.configConn then FIX.configConn:Disconnect() end
	FIX.configConn, FIX.configAt, FIX.configSeen = nil, nil, 0
	local menu = on and FIX.configGui()
	if not (menu and menu.opened) then return false end
	FIX.configConn = menu.opened.Event:Connect(function(m)
		FIX.configAt, FIX.configSeen = m, FIX.configSeen + 1
	end)
	return true
end

-- The row (a Frame with a Title) of a setting in one section of the open menu ("Sliders", "Toggles" or "Texts"), or nil.
function FIX.configRow(menu, section, label)
	local sec = menu.list:FindFirstChild(section)
	local box = sec and sec:FindFirstChild("Container")
	for _, row in ipairs(box and box:GetChildren() or {}) do
		local t = row:IsA("Frame") and row:FindFirstChild("Title")
		if t and t:IsA("TextLabel") and (t.Text == label or t.Text:gsub("^%.", "") == label) then return row end
	end
	return nil
end

-- The text box of a text setting: its row by title, or else the section's only text box.
function FIX.configTextBox(menu, label)
	local row = FIX.configRow(menu, "Texts", label)
	local box = row and row:FindFirstChildWhichIsA("TextBox", true)
	if box then return box end
	local sec = menu.list:FindFirstChild("Texts")
	local found = {}
	for _, d in ipairs(sec and sec:GetDescendants() or {}) do
		if d:IsA("TextBox") then found[#found + 1] = d end
	end
	return #found == 1 and found[1] or nil
end

-- Lets go of a text box of the game that still has the keyboard: the hotbar keys would type into it instead of switching tools.
function FIX.configUnfocus()
	local box = UIS:GetFocusedTextBox()
	if box and not (gui and box:IsDescendantOf(gui)) then
		pcall(function() box:ReleaseFocus() end)
		FIX.typed = true
	end
end

-- Switches the configure tool on or off (off = back to the build tool). True once the toolbar shows it. A stop does not hold back the
-- way out (`leaving`), so that a click in the game afterwards cannot open anything.
function FIX.configMode(on, leaving)
	for _ = 1, 3 do
		if FIX.toolIs("Configure") == on then return true end
		if cancel and not leaving then return false end
		keepIdentity()
		FIX.configUnfocus()
		FIX.io.tap(on and Enum.KeyCode.Three or CFG.BUILD_TOOL_KEY, 0.1)
		local stop = os.clock() + 1.2
		repeat task.wait() until FIX.toolIs("Configure") == on or os.clock() > stop or (cancel and not leaving)
	end
	return FIX.toolIs("Configure") == on
end
function FIX.leaveConfig()
	FIX.configUnfocus()
	pcall(FIX.configClear)
	return FIX.configMode(false, true)
end

-- A camera spot right in front of a face of the block, and the point on it to click: (look, point, number), or nil when none is left.
-- `tried` holds the numbers of the spots that did not work.
function FIX.configView(m, params, tried)
	local parts = {}
	for _, d in ipairs(m:GetDescendants()) do
		if d:IsA("BasePart") and d.CanQuery then parts[#parts + 1] = d end
	end
	table.sort(parts, function(a, b)
		local va, vb = a.Transparency < 1, b.Transparency < 1 -- (hitboxes nobody sees are the last choice)
		if va ~= vb then return va end
		return a.Size.X * a.Size.Y * a.Size.Z > b.Size.X * b.Size.Y * b.Size.Z
	end)
	local n = 0
	for i = 1, math.min(#parts, 4) do
		local cf, size = parts[i].CFrame, parts[i].Size
		local faces = { { cf.UpVector, size.Y }, { -cf.UpVector, size.Y }, { cf.RightVector, size.X }, { -cf.RightVector, size.X }, { cf.LookVector, size.Z }, { -cf.LookVector, size.Z } }
		table.sort(faces, function(a, b) return a[1].Y > b[1].Y end) -- (from above first, from below last)
		for _, dist in ipairs(FIX.CONFIG.FROM) do
			for _, face in ipairs(faces) do
				n = n + 1
				if not tried[n] then
					local eye = cf.Position + face[1] * (face[2] / 2 + dist)
					local hit = workspace:Raycast(eye, -face[1] * (face[2] + dist), params)
					if hit and inside(hit, m) then
						return CFrame.lookAt(eye, hit.Position, math.abs(face[1].Y) > 0.9 and Vector3.zAxis or Vector3.yAxis), hit.Position, n
					end
				end
			end
		end
	end
	return nil
end

-- Waits at least `f` frames and at least `s` seconds.
function FIX.frames(f, s)
	local stop = os.clock() + s
	repeat
		task.wait()
		f = f - 1
	until f <= 0 and os.clock() >= stop
end

-- One quick click on a block with the camera put right in front of it.
FIX.io.poke = function(look, point)
	if not FIX.mayClick(0, math.huge) then return end -- (stopped, paused, or a buy window was open)
	FIX.upsellShut()
	keepIdentity()
	view = look
	RunService.RenderStepped:Wait() -- (the held camera takes `view` over in this frame, and the picture shows it in the next)
	RunService.RenderStepped:Wait()
	local p = screen(point)
	move(p.X + 2, p.Y + 2)
	move(p.X, p.Y)
	FIX.frames(FIX.CONFIG.HOVER[1], FIX.CONFIG.HOVER[2])
	if FIX.shopOpen() then return end
	VIM:SendMouseButtonEvent(p.X, p.Y, 0, true, game, 1)
	FIX.frames(FIX.CONFIG.PRESS[1], FIX.CONFIG.PRESS[2])
	VIM:SendMouseButtonEvent(p.X, p.Y, 0, false, game, 1)
	FIX.await(FIX.CONFIG.UP, function() return not UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) end)
	FIX.pokedAt = os.clock()
	keepIdentity()
end

-- The editor of a Logic Board and the panel of a Camera, when they are showing.
function FIX.configEditor()
	local g = lp.PlayerGui:FindFirstChild("BuildGUI2")
	local plate = g and g:FindFirstChild("BoardPlate")
	return plate and plate.Visible and plate or nil
end
function FIX.configPanel()
	local g = lp.PlayerGui:FindFirstChild("BuildGui")
	local panel = g and g:FindFirstChild("ConfigurationTemplate2")
	return panel and panel.Visible and panel or nil
end
-- Presses the button with that text in one of them, and waits until it has done something.
function FIX.configPress(root, text, signal, done)
	for _, d in ipairs(root:GetDescendants()) do
		if d:IsA("TextButton") and d.Text == text then
			FIX.pressGui(d, signal)
			return FIX.await(FIX.CONFIG.OPEN, done) ~= nil
		end
	end
	return false
end
-- Closes both. True when nothing is (any more) in the way of a click.
function FIX.configClear()
	local editor, panel = FIX.configEditor(), FIX.configPanel()
	if editor then
		FIX.configRest(true)
		FIX.configPress(editor, "X", "Activated", function() return not FIX.configEditor() end)
	end
	if panel then FIX.configPress(panel, "Close", nil, function() return not FIX.configPanel() end) end
	return not (FIX.configEditor() or FIX.configPanel())
end

-- Opens the menu of one of your blocks. True, or false and the reason.
function FIX.configOpen(m)
	local menu = FIX.configGui()
	if not (menu and menu.opened) then return false, "the game's configure menu is not there" end
	if not FIX.configConn then FIX.configWatch(true) end
	if FIX.configAt == m and menu.root.Visible then return true end
	local params, tried, why = FIX.io.params(), {}, "no camera spot can see that block"
	for try = 1, FIX.CONFIG.VIEWS do
		if cancel then return false, "stopped" end
		if not FIX.configClear() or try == 3 then FIX.configMode(false) end -- (whatever holds on to the tool lets go when it is put away)
		FIX.io.pause()
		local look, point, n = FIX.configView(m, params, tried)
		if not look then return false, why end
		tried[n] = true
		if not FIX.configMode(true) then return false, "the configure tool did not open" end
		local seen = FIX.configSeen
		FIX.io.poke(look, point)
		local function opened() return FIX.configSeen ~= seen end
		local got = FIX.await(FIX.CONFIG.OPEN, function() return opened() or FIX.configPanel() ~= nil end)
		local panel = not opened() and FIX.configPanel()
		if panel then got = FIX.configPress(panel, "Config", nil, opened) end
		if FIX.configAt == m then
			if FIX.configEditor() then FIX.configClear() end -- (the block stays the one that is set)
			return true
		end
		why = got and "the click went to another block" or "the menu did not open for that block"
	end
	return false, why
end

-- Presses a button of the game: by its signal, or with the mouse in an executor that has no firesignal.
function FIX.pressGui(button, signal)
	if not button then return false end
	keepIdentity()
	if type(firesignal) == "function" and pcall(firesignal, button[signal or "MouseButton1Click"]) then return true end
	local at = button.AbsolutePosition + button.AbsoluteSize / 2 + GuiService:GetGuiInset()
	FIX.io.click(at.X, at.Y)
	return true
end

-- Brings a row of the menu into view (only a real mouse click needs that).
function FIX.configReveal(menu, row)
	local list = menu.list
	local y = row.AbsolutePosition.Y - list.AbsolutePosition.Y + list.CanvasPosition.Y + row.AbsoluteSize.Y / 2 - list.AbsoluteWindowSize.Y / 2
	list.CanvasPosition = Vector2.new(0, math.clamp(y, 0, math.max(0, list.AbsoluteCanvasSize.Y - list.AbsoluteWindowSize.Y)))
	task.wait(0.2)
end

-- Waits until the next value can be set in the open menu. A value set too early still shows on the block, but its server never hears of it.
-- MEASURED (7629, ping 57 ms):
--   * A switch: pressed 0.03 s after the click that opened the menu, 12 of 12 were lost; 0.07 s: 5 of 12; 0.1 s: 2 of 12; 0.2 s: 1 of 12;
--     0.35 s: none of 100. After one that got lost the plane does not spawn any more ("Waiting for the server to respond", until you join
--     again), even when the same switch is set properly afterwards.
--   * Numbers and pastes never need that wait. But of several numbers typed in the same moment only the first and the last arrive: of three
--     sizes 4 ms apart the middle one was lost, 0.034 s apart all three were there on the plane.
function FIX.configRest(switch)
	local free = (FIX.valueAt or 0) + FIX.CONFIG.VALUE
	if switch then
		local ok, ping = pcall(function() return lp:GetNetworkPing() end)
		local wait = FIX.CONFIG.SWITCH
		ping = ok and type(ping) == "number" and math.clamp(ping, 0, 0.5) or 0.1
		free = math.max(free, (FIX.pokedAt or 0) + math.max(wait[1], wait[2] + wait[3] * ping))
	end
	local early = free - os.clock()
	if early > 0 then FIX.frames(3, early) end
end

-- Gives the block whose menu is open all of `todo` ({ key, want }) with one paste (see the top). True when the paste went out, or false and the reason;
-- whether everything shows on the block then is for the caller to look at. What the block ends up with is in the game's clipboard afterwards.
function FIX.configFill(m, todo)
	local menu = FIX.configGui()
	if not (menu and menu.copy and menu.paste) then return false, "the game's Copy and Paste buttons are not there" end
	FIX.configRest()
	if cancel then return false, "stopped" end
	local was, copied = {}, false
	pcall(function()
		for _, t in ipairs(todo) do
			local val = FIX.setVal(m, t.key)
			if val and not (t.key == "Text" and t.want == "") then -- (no paste empties a text)
				if was[val] == nil then was[val] = val.Value end
				val.Value = t.want
			end
		end
		copied = FIX.pressGui(menu.copy)
	end)
	task.wait()
	for val, x in pairs(was) do pcall(function() val.Value = x end) end
	if not copied then return false, "the game's Copy button did nothing" end
	return FIX.pressGui(menu.paste)
end

-- Sets one setting of the block whose menu is open, and checks it on the block itself. True, or false and the reason.
function FIX.configSet(m, key, want)
	local val = FIX.setVal(m, key)
	if not val then return false, ("it has no setting %s"):format(key) end
	if FIX.setEqual(val.Value, want) then return true end
	local label = key:gsub("^%.", "")
	local function taken() return FIX.setEqual(val.Value, want) end
	if key == "Board" or key:find("^Events/") then -- (the menu has no box for a circuit, and a key is pressed there, not typed)
		for try = 1, 3 do
			local sent, why = FIX.configFill(m, { { key = key, want = want } })
			if not sent then return false, why end
			if FIX.await(FIX.CONFIG.SHOW * try, taken) then return true end
		end
		return false, key == "Board" and "the circuit did not go onto the board" or ("the key %s stayed %s"):format(key:match("^Events/(.+)/"), tostring(val.Value))
	end
	for try = 1, 3 do -- (the first try goes in within one frame, the others give the game time)
		FIX.configRest(type(want) == "boolean")
		if cancel then return false, "stopped" end
		local menu = FIX.configGui() -- (fetched every time: a paste or a switch can rebuild the rows)
		if not menu then return false, "the game's configure menu is not there" end
		if type(want) == "boolean" then
			local row = FIX.configRow(menu, "Toggles", label)
			local field = row and row:FindFirstChild("Field")
			if not (field and field:IsA("GuiButton")) then return false, ("%s is not in its menu"):format(label) end
			if type(firesignal) ~= "function" then FIX.configReveal(menu, row) end
			FIX.pressGui(field, "MouseButton1Down")
		else
			local box
			if type(want) == "string" then
				box = FIX.configTextBox(menu, label)
			else
				local row = FIX.configRow(menu, "Sliders", label)
				box = row and row:FindFirstChild("Field") and row.Field:FindFirstChild("Input")
			end
			if not (box and box:IsA("TextBox")) then return false, ("%s is not in its menu"):format(label) end
			local text = type(want) == "string" and want or FIX.setText(want)
			local rest = (try - 1) * 0.06
			keepIdentity()
			if text == "" then -- (an empty text only goes in after something else was there)
				box:CaptureFocus()
				box.Text = "a"
				box:ReleaseFocus(true)
				FIX.valueAt = os.clock()
				task.wait(rest)
				FIX.configRest()
			end
			box:CaptureFocus()
			if rest > 0 then task.wait(rest) end
			box.Text = text
			if rest > 0 then task.wait(rest) end
			box:ReleaseFocus(true)
			FIX.typed = true
			FIX.configUnfocus()
		end
		FIX.valueAt = os.clock()
		if FIX.await(FIX.CONFIG.SHOW * try, taken) then return true end
	end
	return false, ("%s stayed %s"):format(label, type(val.Value) == "boolean" and (val.Value and "on" or "off") or '"' .. tostring(val.Value) .. '"')
end

-- The order settings are typed in: numbers and texts first (they need no wait, see FIX.configRest), then switches, and last what only shows
-- in the menu once a switch is on (the game marks those with a dot, as .MaxAngle, which needs Servo). By name otherwise.
function FIX.setOrder(a, b)
	local function rank(t) return t.key:sub(1, 1) == "." and 3 or type(t.want) == "boolean" and 2 or 1 end
	local ra, rb = rank(a), rank(b)
	if ra ~= rb then return ra < rb end
	return a.key < b.key
end

-- Everything a paste carries of a block as one line of text, the way it is once `todo` is done. Blocks of one kind with the same line can be copied
-- from each other.
function FIX.configText(m, todo)
	local want, lines = {}, {}
	for _, t in ipairs(todo or {}) do want[t.key] = t.want end
	local function walk(at, path)
		for _, v in ipairs(at:GetChildren()) do
			local here = path .. v.Name
			if v:IsA("ValueBase") then
				local x = v.Value
				if want[here] ~= nil then x = want[here] end
				lines[#lines + 1] = here .. "=" .. (type(x) == "number" and FIX.setText(FIX.setNum(x)) or tostring(x))
			end
			walk(v, here .. "/")
		end
	end
	local cfg, keys = m:FindFirstChild("Configuration"), m:FindFirstChild("Events")
	if not cfg then return nil end
	walk(cfg, "")
	if keys then walk(keys, "Events/") end
	table.sort(lines)
	return table.concat(lines, "\n")
end

---- texts on their way
-- FIX.texts[block] = { want, old, at, due, state = "waiting", "done" or "lost", got }: the texts that were pasted and that the server takes one by one.
-- Your own screen shows a pasted text at once, whether the server has it or not. But when the server takes it, it writes it into the block's settings
-- itself, and that arrives here like any other change. So the old text goes back into the settings on your screen (the sign itself keeps showing the
-- new one), and the moment it changes the text is really there. MEASURED: 0.2 s for the first, then 60.2 s from one to the next.
FIX.texts = setmetatable({}, { __mode = "k" })
FIX.textFree = 0 -- when the server takes the next text
function FIX.textSent(m, old, want)
	local val = FIX.setVal(m, "Text")
	if not val then return end
	local t, now = FIX.texts[m], os.clock()
	if t and t.conn then t.conn:Disconnect() end
	local due
	if t and t.state == "waiting" then -- (it takes the turn its block has already)
		due = t.due
	else
		due = math.max(now, FIX.textFree)
		FIX.textFree = due + FIX.CONFIG.TEXT
	end
	if old == want then return end -- (the same text again: it takes its minute, but nothing will change)
	t = { want = want, old = old, at = now, due = due, state = "waiting" }
	FIX.texts[m] = t
	task.spawn(function()
		FIX.frames(3, FIX.CONFIG.BACK)
		if FIX.dead or FIX.texts[m] ~= t or not val.Parent then return end
		val.Value = old
		t.conn = val.Changed:Connect(function(x)
			if t.state ~= "waiting" or x == old then return end
			t.state, t.got = "done", x -- (`got` can be another text than the wanted one: the game's filter)
			t.conn:Disconnect()
			pcall(FIX.textNews)
		end)
	end)
end

-- How many texts still wait for the server, and in how many seconds the last one is there. One that is long overdue is given up (Copy settings then
-- finds that block again).
function FIX.textWaiting()
	local n, last, now = 0, 0, os.clock()
	for m, t in pairs(FIX.texts) do
		if t.state == "waiting" then
			if not m.Parent or now > t.due + 1.5 * FIX.CONFIG.TEXT then
				t.state = "lost"
				if t.conn then t.conn:Disconnect() end
			else
				n = n + 1
				last = math.max(last, t.due - now)
			end
		end
	end
	return n, math.max(last, n > 0 and 1 or 0)
end
-- "3 texts are on their way, the last one is there in about 2 min" (nil when none is).
function FIX.textText()
	local n, sec = FIX.textWaiting()
	if n == 0 then return nil end
	local when = sec < 45 and "in a moment" or ("in about %d min"):format(math.max(1, math.floor(sec / 60 + 0.5)))
	return n == 1 and ("1 text is on its way, it is there %s"):format(when) or ("%d texts are on their way, the last one is there %s"):format(n, when)
end
-- The script is closed or loaded again: what is on its way shows as it is going to be (the server goes on with it by itself).
function FIX.textsLeave()
	for m, t in pairs(FIX.texts) do
		if t.state == "waiting" then
			if t.conn then t.conn:Disconnect() end
			t.state = "left"
			local val = FIX.setVal(m, "Text")
			if val then val.Value = t.want end
		end
	end
end
function FIX.textNews()
	local left = FIX.textWaiting()
	if left == 0 then
		FIX.textFree = math.min(FIX.textFree, os.clock() + FIX.CONFIG.TEXT)
		if not running then FIX.ui.toast("All texts are on the server") end
	end
	if not running then FIX.ui.restudy() end
end

-- The blocks on your plot whose settings differ from the saved ones: { m, name, todo = { key, want }, at }, and a count of the rest. In a save of
-- somebody's own plot (`it.full`) everything it does not name is wanted the way a fresh block has it.
function FIX.setJobs(items, mine)
	local index, used = FIX.paintIndex(mine), {}
	local jobs, tally = {}, { items = 0, right = 0, absent = 0, unknown = 0 }
	for _, it in ipairs(items) do
		local sets = it.set ~= nil and next(it.set) ~= nil
		if sets or it.full then
			local ent = FIX.paintFind(index, it, used)
			if not ent then
				if sets then tally.items, tally.absent = tally.items + 1, tally.absent + 1 end
			else
				used[ent.m] = true
				local todo, text = {}, FIX.texts[ent.m]
				local function want(k, v, named)
					local val = FIX.setVal(ent.m, k)
					v = FIX.setFit(it.name, k, v)
					if not val or v == nil then
						if named then tally.unknown = tally.unknown + 1 end
						return
					end
					if k == "Board" and v == "" then v = "1||" end -- (an empty circuit)
					if FIX.setEqual(val.Value, v) or (k == "Board" and v == "1||" and val.Value == "") then return end
					-- (a text that is on its way, or there the way the game's filter left it)
					if k == "Text" and text and text.want == v and (text.state == "waiting" or text.state == "done" and val.Value == text.got) then return end
					todo[#todo + 1] = { key = k, want = v }
				end
				local function key(k, v, named)
					want(k, v, named)
					local event = k:match("^(Events/.+/)KeyBind$")
					if event and not (sets and it.set[event .. "MobileKey"] ~= nil) then want(event .. "MobileKey", v) end
				end
				for k, v in pairs(it.set or {}) do key(k, v, true) end
				if it.full then
					for k, v in pairs(FIX.freshOf(it.name)) do
						if not (sets and it.set[k] ~= nil) then key(k, v) end
					end
				end
				if sets or #todo > 0 then tally.items = tally.items + 1 end
				if #todo > 0 then
					if text and text.state == "waiting" then -- (a paste brings the text along: the new one, not the old one that shows until it is there)
						local has = false
						for _, t in ipairs(todo) do has = has or t.key == "Text" end
						if not has then todo[#todo + 1] = { key = "Text", want = text.want } end
					end
					table.sort(todo, FIX.setOrder)
					jobs[#jobs + 1] = { m = ent.m, name = it.name, todo = todo, at = ent.m:GetPivot().Position }
				elseif sets then
					tally.right = tally.right + 1
				end
			end
		end
	end
	FIX.paintOrder(jobs)
	return jobs, tally
end

-- The jobs in groups of blocks that end up exactly alike, in the order of their first block: { list = jobs }.
function FIX.setGroups(jobs)
	local by, groups = {}, {}
	for _, j in ipairs(jobs) do
		local key = j.m.Name .. "\n" .. (FIX.configText(j.m, j.todo) or tostring(j.m))
		local g = by[key]
		if not g then
			g = { list = {} }
			by[key], groups[#groups + 1] = g, g
		end
		g.list[#g.list + 1] = j
	end
	return groups
end

-- The saved build whose settings are copied (the build that is picked, or else the build of the last run), with the settings read off its
-- owner's plane added. Returns it, or nil and a reason.
function FIX.settingsSource(given)
	local src = given or selected
	if src == nil then
		local job = FIX.pending or FIX.jobRead()
		src = job and FIX.lib[job.id]
		if not src then return nil, "Pick the build whose settings you want first." end
	end
	if typeof(src) == "Instance" then
		if not FIX.alive(src) then return nil, "That build is not in the game any more." end
		if FIX.isMine(src) then return nil, "That is your own plot. Pick the build whose settings you want to copy." end
		local read, why = FIX.capture(src)
		if not read then return nil, why end
		src = FIX.libSave(read)
		pcall(FIX.ui.refreshLibrary)
	end
	pcall(FIX.bookApply, src)
	if FIX.setCount(src) == 0 and not src.full then
		local who = (src.source and src.source ~= "") and src.source or "its owner"
		return nil, ("No settings for \"%s\" yet. They are read while %s flies this plane and you are in the same server."):format(src.name, who)
	end
	return src
end

-- Puts the settings on one block after another. `step(job, good, why, how)` is called for each: how = "pasted", "typed" or "right".
function FIX.setRun(groups, mine, step)
	local last = 0
	local function pace()
		local early = math.max(last + FIX.CONFIG.REST, (FIX.valueAt or 0) + FIX.CONFIG.VALUE) - os.clock()
		if early > 0 then task.wait(early) end
		last = os.clock()
	end
	local function shows(job) -- everything it should have shows on the block
		for _, t in ipairs(job.todo) do
			local v = FIX.setVal(job.m, t.key)
			if not (v and FIX.setEqual(v.Value, t.want)) then return false end
		end
		return true
	end
	local function typeIn(job)
		local good, why, again = true, nil, {}
		for pass = 1, 2 do -- (a box that was not in the menu may be there now that the switches are set)
			for _, t in ipairs(pass == 1 and job.todo or again) do
				local ok, w = FIX.configSet(job.m, t.key, t.want)
				if cancel then return false, w end
				if not ok and pass == 1 then
					again[#again + 1] = t
				elseif not ok then
					good, why = false, w
				end
			end
		end
		return good, why
	end
	for _, g in ipairs(groups) do
		local ready = false -- the game's clipboard has what the blocks of this group end up with
		for _, job in ipairs(g.list) do
			if cancel then return end
			FIX.io.pause()
			if not (job.m.Parent and job.m:IsDescendantOf(mine)) then
				step(job, nil, "gone")
			else
				pace()
				local good, why = FIX.configOpen(job.m)
				local how = "typed"
				if good then
					local text = FIX.setVal(job.m, "Text")
					local waits = FIX.texts[job.m]
					local before = waits and waits.state == "waiting" and waits.old or text and text.Value
					local menu = FIX.configGui()
					if ready and menu and menu.paste then good = FIX.pressGui(menu.paste) else good = FIX.configFill(job.m, job.todo) end
					if good then
						ready, how = true, "pasted"
						local empties = false
						for _, t in ipairs(job.todo) do empties = empties or t.key == "Text" and t.want == "" end
						good = not empties and FIX.await(FIX.CONFIG.SHOW, function() return shows(job) end) ~= nil
					end
					if not good and not cancel then -- (what the paste left is typed)
						FIX.valueAt = os.clock()
						good, why = typeIn(job)
						how = "typed"
					end
					if text and not cancel then FIX.textSent(job.m, before, text.Value) end
				end
				step(job, good, why, how)
			end
		end
	end
end

FIX.on.settings = guarded(function(given, auto)
	if type(given) ~= "table" or not given.records then given, auto = nil, nil end -- (a saved build, when it starts by itself after a build)
	if running then out.Text = "A build is running. Wait until it has finished, or stop it first." return end
	if not VIM or not pcall(function() VIM:SendMouseMoveEvent(0, 0, game) end) then
		out.Text = "Your executor cannot use VirtualInputManager."
		return
	end
	local snap, whySource = FIX.settingsSource(given)
	if not snap then
		out.Text = whySource
		FIX.ui.toast("No settings to copy", "warn")
		return
	end
	mineRef = myBuild()
	if not mineRef or #partsOf(mineRef) == 0 then
		out.Text = "There are no blocks on your plot yet. Build the plane first, then copy its settings."
		return
	end
	local anchor, items = FIX.io.prepare(snap, mineRef)
	if not anchor then out.Text = items return end
	local jobs, tally = FIX.setJobs(items, mineRef)
	if #jobs == 0 then
		if tally.items == 0 and snap.full then
			out.Text = ("Nothing to set: \"%s\" was saved with the game's standard settings, and the blocks on your plot have them."):format(snap.name)
		elseif tally.items == 0 then
			out.Text = ("\"%s\" has no block with settings that I could match to your plot."):format(snap.name)
		elseif tally.right == 0 then
			out.Text = ("None of the %d blocks with settings of \"%s\" are on your plot. Build it first."):format(tally.items, snap.name)
		else
			out.Text = ("Nothing to set: the %d block%s with settings on your plot already %s them.%s"):format(tally.right,
				tally.right == 1 and "" or "s", tally.right == 1 and "has" or "have",
				tally.absent > 0 and ((" %d are not on your plot yet."):format(tally.absent)) or "")
		end
		FIX.ui.toast("Nothing to set", tally.right == 0 and "warn" or nil)
		FIX.ui.restudy()
		return
	end
	local total, title = #jobs, FIX.titleIn(snap)
	local res = { typed = 0, pasted = 0, failed = 0, gone = 0, groups = 0, why = {}, failedBy = {}, rounds = 0 }
	cancel, skip = false, false
	stats = { placed = 0, scaffold = 0 }
	FIX.pauseWhat = function() return ("%d set"):format(res.typed + res.pasted) end
	FIX.showPlanOff()
	FIX.ui.mode(true)
	running, paused = true, false
	FIX.settingsRan = true
	pcall(FIX.guardStart)
	FIX.ui.pauseLook()
	skipB.Visible, stopB.Visible, pauseB.Visible = false, true, true
	FIX.ui.progress("Settings of " .. title, 0, total, nil, "blocks")
	local began = os.clock()
	local ok, err = xpcall(function()
		for i = 3, 1, -1 do
			keepIdentity()
			hud.Text = "Starting in " .. i .. ". Keep your mouse still"
			task.wait(1)
			if cancel then return end
		end
		FIX.io.hold()
		FIX.configWatch(true)
		began = os.clock()
		local list = jobs
		for round = 1, FIX.SET.SWEEPS do
			res.rounds = round
			local done, count = 0, #list
			local groups = FIX.setGroups(list)
			if round == 1 then res.groups = #groups end
			FIX.setRun(groups, mineRef, function(job, good, why, how)
				done = done + 1
				if good == nil then
					res.gone = res.gone + 1
				elseif good then
					res[how] = res[how] + 1
				else
					if why then res.why[why] = (res.why[why] or 0) + 1 end
					if round == FIX.SET.SWEEPS then
						res.failed = res.failed + 1
						res.failedBy[job.name] = (res.failedBy[job.name] or 0) + 1
					end
				end
				keepIdentity()
				hud.Text = ("Settings: %s, %s"):format(job.name, how or "not there")
				FIX.ui.progress("Settings of " .. title, done, count, nil, "blocks")
			end)
			if cancel then break end
			list = FIX.setJobs(items, mineRef)
			if #list == 0 then break end
		end
	end, function(e) return tostring(e) .. "\n" .. debug.traceback() end)
	local spent = os.clock() - began
	running, paused = false, false
	FIX.pauseWhat = nil
	FIX.io.release()
	keepIdentity()
	pcall(FIX.leaveConfig)
	pcall(FIX.configWatch, false)
	FIX.ui.mode(false)
	skipB.Visible, stopB.Visible, pauseB.Visible = false, false, false
	local okLeft, jobsLeft, tallyLeft = pcall(FIX.setJobs, items, mineRef)
	local left = okLeft and #jobsLeft or nil
	local set = res.typed + res.pasted
	local lines = { ("== settings from \"%s\": %d blocks to set in %d group%s, %d round%s, %.1f s"):format(title, #jobs, res.groups, res.groups == 1 and "" or "s",
		res.rounds, res.rounds == 1 and "" or "s", spent),
		("set %d (pasted %d, typed %d), already right %d, missed %d, blocks gone %d"):format(set, res.pasted, res.typed, tally.right, res.failed, res.gone) }
	for why, n in pairs(res.why) do lines[#lines + 1] = ("miss reason x%d: %s"):format(n, why) end
	for name, n in pairs(res.failedBy) do lines[#lines + 1] = ("missed on %s x%d"):format(name, n) end
	if okLeft then
		lines[#lines + 1] = ("at the end: %d block%s still differ%s"):format(left, left == 1 and "" or "s", left == 1 and "s" or "")
		for i, j in ipairs(jobsLeft) do
			if i > 12 then lines[#lines + 1] = ("... and %d more"):format(#jobsLeft - 12) break end
			local keys = {}
			for _, t in ipairs(j.todo) do keys[#keys + 1] = ("%s=%s"):format(t.key, tostring(t.want)) end
			lines[#lines + 1] = ("left: %s at %.0f,%.0f,%.0f: %s"):format(j.name, j.at.X, j.at.Y, j.at.Z, table.concat(keys, ", "))
		end
	end
	if not ok then lines[#lines + 1] = tostring(err) end
	lastReport = lines
	if auto and FIX.lastBuild and type(FIX.lastBuild.report) == "table" then -- (Copy report gives the build and then this)
		local both = {}
		for _, line in ipairs(FIX.lastBuild.report) do both[#both + 1] = line end
		for _, line in ipairs(lines) do both[#both + 1] = line end
		lastReport = both
	end
	local text = ("Settings: %d block%s set"):format(set, set == 1 and "" or "s")
	if res.pasted > 0 then text = text .. (" (%d pasted)"):format(res.pasted) end
	if tally.right > 0 then text = text .. (", %d already right"):format(tally.right) end
	text = text .. "."
	if (left or 0) > 0 and not cancel then text = text .. (" %d block%s still differ%s."):format(left, left == 1 and "" or "s", left == 1 and "s" or "") end
	if okLeft and (tallyLeft.absent or 0) > 0 then text = text .. (" %d block%s with settings %s not on your plot yet."):format(tallyLeft.absent, tallyLeft.absent == 1 and "" or "s", tallyLeft.absent == 1 and "is" or "are") end
	if cancel then text = text .. " Stopped by you. Copy settings carries on from here." end
	local coming, sec = FIX.textWaiting()
	if coming > 0 and sec > 45 then
		text = text .. ("\n%s: the game's server takes only one text a minute. Stay in this server until then (flying is fine)."):format(FIX.textText())
	end
	if not snap.full and not snap.made then text = text .. "\nKeys do not come along: another player's keys never show. Set them with the game's configure tool." end
	if not ok then text = text .. "\n" .. tostring(err) end
	if auto and FIX.lastBuild then -- (started by itself after a build: the build's own result stays on top)
		local first = tostring(FIX.lastBuild.text or ""):match("^[^\n]*") or ""
		text = "Build " .. first:gsub("^Finished", "finished") .. "\n" .. text
	end
	out.Text = text
	print("[skyprint] " .. text)
	if not cancel then
		local clean = ok and (left or 0) == 0
		FIX.alert(clean and "Settings copied" or "Settings copied with gaps",
			("%s: %d set, %d already right%s."):format(title, set, tally.right, (left or 0) > 0 and (", " .. left .. " still differ") or ""), clean)
	end
	FIX.ui.toast(cancel and "Stopped" or "Settings copied", cancel and "warn" or nil)
	FIX.ui.restudy()
end)

---------------------------------------------------------------- when the game stops answering
-- MEASURED (7629): when a switch got lost on its way (see FIX.configRest), the game shows "Waiting for the server to respond..." the next time Play
-- is pressed, and stays there. Only joining again ends it; the game has the build saved by itself. When that text stays, this is said.
FIX.STUCK = 12 -- seconds (a plane of 963 blocks was up after 0.8 s; from then on the text counts blocks)
function FIX.stuckNow(frame)
	local text = frame:FindFirstChild("ProgressText")
	return frame.Visible and text ~= nil and text.Text:find("Waiting for the server", 1, true) ~= nil
end
function FIX.stuckSay()
	local body = "Join the game again: it has your build saved."
	if FIX.settingsRan then body = body .. " Then press Copy settings once more, it sets only what is missing." end
	pcall(FIX.alert, "The game does not answer", body, false, nil, 20)
	pcall(FIX.ui.toast, "Your plane is stuck. " .. body, "warn")
end
function FIX.stuckLook(child)
	if child.Name ~= "LoadingBar" then return end
	task.spawn(function()
		local frame = child:WaitForChild("Frame", 30)
		if FIX.dead or not frame then return end
		connect(frame:GetPropertyChangedSignal("Visible"), function()
			if not frame.Visible then return end
			task.delay(FIX.STUCK, function()
				if not FIX.dead and FIX.stuckNow(frame) then FIX.stuckSay() end
			end)
		end)
	end)
end
function FIX.stuckWatch()
	local pg = lp:FindFirstChildOfClass("PlayerGui")
	if not pg then return end
	connect(pg.ChildAdded, FIX.stuckLook)
	for _, child in ipairs(pg:GetChildren()) do FIX.stuckLook(child) end
end

---------------------------------------------------------------- the shape a build has when it is spawned
-- A parked build is only half of the picture: its compress blocks pull it together and its angle locks turn whole parts when it is spawned.
-- MEASURED (7629): the moment a plane comes into the game every block stands where it was built, and it keeps the parts of its template that can
-- be seen, in the same order. Only a compress block that has acted shows one other part instead (CompressedBlock, 2.5 x its height x 2.5, in the
-- middle of the block), and small parts have the size from their settings.
-- So the spawned shape is kept as moves: for every part that can be seen, how it moved since the plane came in, seen from the seat. Parts that
-- moved together share one move. In a code this comes last (mark 0xA6, 1):
--   the moves (place in hundredths of a stud, turn as a quaternion in ten-thousandths), then for all parts, block after block, runs of
--   (how many parts, 0 = where it was built, 1 = not there, 2 + n = move n), then the parts that are another size (distance, size in thousandths)
FIX.POSE = { SOONEST = 1, SETTLE = 1.2, LATEST = 14, FAR = 500, FIT = 0.9, NEAR = 0.04, KEEP = 12, MOVES = 4000, LOST = 0.05 }
FIX.poses = {} -- newest first: { owner, rows, moves, gone }: the planes that were seen spawned while you were here
FIX.poseSeen = setmetatable({}, { __mode = "k" }) -- [saved build] = its spawned shape, read (or false)

-- The parts of a block type that can be seen: { { off = from the block's middle, size, name } }, in order. nil for an unknown type.
FIX.poseParts = {}
function FIX.partsOf(name)
	local have = FIX.poseParts[name]
	if have ~= nil then return have or nil end
	local t = loadCatalog().byName[name]
	local list
	if t then
		list = {}
		local pivot = t.model:GetPivot()
		for i, p in ipairs(FIX.visibleParts(t.model)) do list[i] = { off = pivot:ToObjectSpace(p.CFrame), size = p.Size, name = p.Name, main = p == t.part } end
	end
	FIX.poseParts[name] = list or false
	return list
end

-- Which assemblies hang together with the seat (over hinges, springs, ropes ...). What came off the plane is not part of its picture.
function FIX.poseJoined(plane, seat)
	local function root(x)
		local part = x and (x:IsA("BasePart") and x or x:IsA("Attachment") and x.Parent)
		return part and part:IsA("BasePart") and part.AssemblyRootPart or nil
	end
	local next_ = {}
	local function link(a, b)
		if not a or not b or a == b then return end
		next_[a], next_[b] = next_[a] or {}, next_[b] or {}
		next_[a][b], next_[b][a] = true, true
	end
	for _, d in ipairs(plane:GetDescendants()) do
		if d:IsA("Constraint") then
			link(root(d.Attachment0), root(d.Attachment1))
		elseif d:IsA("WeldConstraint") or d:IsA("JointInstance") then
			link(root(d.Part0), root(d.Part1))
		end
	end
	local first = root(seat:FindFirstChildWhichIsA("BasePart", true))
	local joined, todo = {}, { first }
	if first then joined[first] = true end
	while #todo > 0 do
		for b in pairs(next_[table.remove(todo)] or {}) do
			if not joined[b] then
				joined[b] = true
				todo[#todo + 1] = b
			end
		end
	end
	return joined
end

-- Takes the shape a plane has right now. `born`: [block] = its middle and turn from the seat when it came into the game.
-- Returns { rows = { { name, at, groups, sizes } }, moves = { CFrame }, gone (parts that are not there), n (parts) }, or nil.
function FIX.poseTake(plane, born)
	local seat = plane:FindFirstChild(GAME.SEAT)
	if not (seat and seat:IsA("Model") and born[seat]) then return nil end
	local joined = FIX.poseJoined(plane, seat)
	-- everything is read in one go (the plane moves), the sums come after
	local frame = seat:GetPivot()
	local got = {}
	for b, at in pairs(born) do
		local parts = {}
		if b.Parent == plane then
			for _, p in ipairs(FIX.visibleParts(b)) do parts[#parts + 1] = { p.Name, p.CFrame, p.Size, joined[p.AssemblyRootPart] == true } end
		end
		got[#got + 1] = { b.Name, at, parts }
	end
	local inv, floor = frame:Inverse(), math.floor
	-- what came off and lies around is left out; what only rests in or on the plane (cargo, a turret in its ring) stays
	local lo, hi = Vector3.new(math.huge, math.huge, math.huge), -Vector3.new(math.huge, math.huge, math.huge)
	for _, g in ipairs(got) do
		for _, p in ipairs(g[3]) do
			p[2] = inv * p[2]
			if p[4] then lo, hi = lo:Min(p[2].Position), hi:Max(p[2].Position) end
		end
	end
	for _, g in ipairs(got) do
		for i = #g[3], 1, -1 do
			local p, slack = g[3][i][2].Position, 3
			if not g[3][i][4] and (p.X < lo.X - slack or p.Y < lo.Y - slack or p.Z < lo.Z - slack or p.X > hi.X + slack or p.Y > hi.Y + slack or p.Z > hi.Z + slack) then
				table.remove(g[3], i)
			end
		end
	end
	local pose = { rows = {}, moves = {}, gone = 0, n = 0 }
	local buckets = {}
	-- the number of a move; parts of one rigid piece get the same one
	local function group(move, at)
		local p, r, u = move.Position, move.RightVector, move.UpVector
		if (move * at - at).Magnitude < FIX.POSE.NEAR and r.X > 0.99999 and u.Y > 0.99999 then return 0 end
		local key = ("%d,%d,%d,%d,%d,%d,%d,%d"):format(floor(p.X + 0.5), floor(p.Y + 0.5), floor(p.Z + 0.5), floor(r.X * 8 + 0.5), floor(r.Y * 8 + 0.5), floor(r.Z * 8 + 0.5),
			floor(u.X * 8 + 0.5), floor(u.Y * 8 + 0.5))
		local list = buckets[key]
		if not list then
			list = {}
			buckets[key] = list
		end
		for _, g in ipairs(list) do
			local m = pose.moves[g]
			if (m * at - move * at).Magnitude < FIX.POSE.NEAR and m.RightVector:Dot(r) > 0.99999 and m.UpVector:Dot(u) > 0.99999 then return g + 1 end
		end
		if #pose.moves >= FIX.POSE.MOVES then return 1 end
		pose.moves[#pose.moves + 1] = move
		list[#list + 1] = #pose.moves
		return #pose.moves + 1
	end
	for i, g in ipairs(got) do
		local name, at, parts = g[1], g[2], g[3]
		local want = FIX.partsOf(name)
		if want then
			local row = { name = name, at = at, groups = {}, sizes = nil }
			local squeezed = #parts == 1 and parts[1][1] == "CompressedBlock"
			local k = 0
			for j, w in ipairs(want) do
				local p
				if squeezed then -- (its one part takes the place of the last one of the template, the shell)
					p = j == #want and parts[1] or nil
				elseif #parts == #want and parts[j][1] == w.name then
					p = parts[j]
				else -- (parts came or went: the next one with this name)
					for q = k + 1, #parts do
						if parts[q][1] == w.name then p, k = parts[q], q break end
					end
				end
				local num = 1
				if p then
					local now, was = p[2], at * (squeezed and CFrame.new() or w.off)
					if now.Position.Magnitude <= FIX.POSE.FAR then
						num = group(now * was:Inverse(), was.Position)
						if (p[3] - w.size).Magnitude > 0.02 then
							row.sizes = row.sizes or {}
							row.sizes[j] = p[3]
						end
					end
				end
				if num == 1 then pose.gone = pose.gone + 1 end
				row.groups[j] = num
				pose.n = pose.n + 1
			end
			pose.rows[#pose.rows + 1] = row
		end
		if i % 400 == 0 then task.wait() end
	end
	return pose
end

-- Writes a spawned shape the way it is kept in a code. groups: a number for every part, sizes: { { number of the part, Vector3 } } in order.
function FIX.poseWrite(moves, groups, sizes)
	local w = FIX.writer()
	w.byte(0xA6)
	w.byte(1)
	w.varint(#moves)
	for _, m in ipairs(moves) do
		local p, axis, angle = m.Position, m:ToAxisAngle()
		local s = math.sin(angle / 2)
		w.zig(math.floor(p.X * 100 + 0.5))
		w.zig(math.floor(p.Y * 100 + 0.5))
		w.zig(math.floor(p.Z * 100 + 0.5))
		w.zig(math.floor(axis.X * s * 10000 + 0.5))
		w.zig(math.floor(axis.Y * s * 10000 + 0.5))
		w.zig(math.floor(axis.Z * s * 10000 + 0.5))
		w.zig(math.floor(math.cos(angle / 2) * 10000 + 0.5))
	end
	w.varint(#groups)
	local i = 1
	while i <= #groups do
		local j = i
		while j < #groups and groups[j + 1] == groups[i] do j = j + 1 end
		w.varint(j - i + 1)
		w.varint(groups[i])
		i = j + 1
	end
	w.varint(#sizes)
	local last = 0
	for _, e in ipairs(sizes) do
		w.varint(e[1] - last)
		last = e[1]
		w.varint(math.floor(e[2].X * 1000 + 0.5))
		w.varint(math.floor(e[2].Y * 1000 + 0.5))
		w.varint(math.floor(e[2].Z * 1000 + 0.5))
	end
	return w.bytes()
end

-- Blocks that hung on the build on the plot and lie about on their own in its spawned shape: a few plain blocks that came off while it was driven (the links
-- of a tank's tracks do that). They are left out of the picture: their parts get the group 1, "not there". Wheels, engines, pistons and the like stay, for
-- those can hang on something that is not to be seen. (The website has the same rule: cameOff in web/lib/assemble.ts.) Returns how many blocks that were.
function FIX.poseFallen(snap, pose)
	local records = snap.records
	local n = #records
	if n > 2500 then return 0 end -- (it would take too long)
	local moves, back = {}, pose.seat:Inverse()
	for i, m in ipairs(pose.moves) do moves[i] = pose.seat * m * back end
	local GAP, CELL = 0.5, 6
	-- Which blocks hang together (their boxes are less than GAP apart): the lump of each block, as the number of one of its blocks, and the blocks that are to be seen.
	local function lumps(flown)
		local to, cells, seen = {}, {}, {}
		for i = 1, n do to[i] = i end
		local function root(i)
			while to[i] ~= i do
				to[i] = to[to[i]]
				i = to[i]
			end
			return i
		end
		for i, r in ipairs(records) do
			for k, q in ipairs(FIX.partsOf(r.name) or {}) do
				local at = pose.first[i] + k
				local g = flown and pose.group[at] or 0
				if g ~= 1 then
					seen[i] = true
					local cf = r.rel * q.off
					if g > 1 then cf = moves[g - 1] * cf end
					local h, c = halfExtent(cf, flown and pose.size[at] or q.size), cf.Position
					local x0, y0, z0, x1, y1, z1 = c.X - h.X, c.Y - h.Y, c.Z - h.Z, c.X + h.X + GAP, c.Y + h.Y + GAP, c.Z + h.Z + GAP
					local b = { i, x0, y0, z0, x1, y1, z1 }
					for x = math.floor(x0 / CELL), math.floor(x1 / CELL) do
						for y = math.floor(y0 / CELL), math.floor(y1 / CELL) do
							for z = math.floor(z0 / CELL), math.floor(z1 / CELL) do
								local key = ((x + 1024) * 2048 + y + 1024) * 2048 + z + 1024
								local here = cells[key]
								if not here then
									cells[key] = { b }
								else
									for _, o in ipairs(here) do
										if x0 <= o[5] and o[2] <= x1 and y0 <= o[6] and o[3] <= y1 and z0 <= o[7] and o[4] <= z1 then
											local u, v = root(i), root(o[1])
											if u ~= v then to[math.max(u, v)] = math.min(u, v) end
										end
									end
									here[#here + 1] = b
								end
							end
						end
					end
				end
			end
		end
		for i = 1, n do to[i] = root(i) end
		return to, seen
	end
	local was = lumps(false)
	local is, seen = lumps(true)
	local many, main, most = {}, nil, 0
	for i = 1, n do
		many[was[i]] = (many[was[i]] or 0) + 1
		if many[was[i]] > most then main, most = was[i], many[was[i]] end
	end
	local now, all = {}, 0
	for i = 1, n do
		if seen[i] then
			all = all + 1
			now[is[i]] = now[is[i]] or {}
			table.insert(now[is[i]], i)
		end
	end
	local fallen = 0
	for _, list in pairs(now) do
		local plain = #list <= 8 and #list < all / 10
		for _, i in ipairs(plain and list or {}) do
			local def = FIX.def(records[i].name)
			if was[i] ~= main or not (def and def.category == "Chassis") then plain = false break end
		end
		for _, i in ipairs(plain and list or {}) do
			fallen = fallen + 1
			for k = 1, #(FIX.partsOf(records[i].name) or {}) do pose.group[pose.first[i] + k] = 1 end
		end
	end
	return fallen
end

-- The spawned shape of a saved build: { moves = { CFrame }, group = { number for every part }, size = { [part] = Vector3 }, first = { [block] =
-- its first part - 1 }, seat = CFrame, missing = parts that were not there when it was seen }, or nil when it has none (or one that does not fit the
-- game's blocks any more).
function FIX.poseRead(snap)
	if not (snap and snap.pose) then return nil end
	local seen = FIX.poseSeen[snap]
	if seen and seen.from == snap.pose then return seen.pose end
	local ok, pose = pcall(function()
		local r = FIX.reader(snap.pose)
		if r.byte() ~= 0xA6 or r.byte() ~= 1 then error("another kind", 0) end
		local out = { moves = {}, group = {}, size = {}, first = {} }
		local n = r.varint()
		if n > FIX.POSE.MOVES then error("too many", 0) end
		for i = 1, n do
			local x, y, z = r.zig() / 100, r.zig() / 100, r.zig() / 100
			out.moves[i] = CFrame.new(x, y, z, r.zig() / 10000, r.zig() / 10000, r.zig() / 10000, r.zig() / 10000)
		end
		local count = r.varint()
		if count > 400000 then error("too many", 0) end
		while #out.group < count do
			local run_, g = r.varint(), r.varint()
			if run_ < 1 or #out.group + run_ > count or g > n + 1 then error("damaged", 0) end
			for _ = 1, run_ do out.group[#out.group + 1] = g end
		end
		local at = 0
		for _ = 1, r.varint() do
			at = at + r.varint()
			out.size[at] = Vector3.new(r.varint() / 1000, r.varint() / 1000, r.varint() / 1000)
		end
		local total = 0
		for i, rec in ipairs(snap.records) do
			out.first[i] = total
			total = total + #(FIX.partsOf(rec.name) or { true })
			if rec.name == GAME.SEAT and not out.seat then out.seat = rec.rel end
		end
		if total ~= count or not out.seat then error("does not fit", 0) end
		out.missing = 0
		for _, g in ipairs(out.group) do if g == 1 then out.missing = out.missing + 1 end end
		pcall(FIX.poseFallen, snap, out)
		return out
	end)
	pose = ok and pose or nil
	FIX.poseSeen[snap] = { from = snap.pose, pose = pose }
	return pose
end

-- Gives a saved build the spawned shape that was seen of it (blocks are found by kind and by where they were built). `poses`: which ones to
-- try, else all. The plane of its owner counts, and your own copy of it when next to nothing (LOST) is missing: a copy without all the settings
-- falls apart. A shape it already has is only replaced by one with fewer missing parts. True when it got one.
function FIX.poseApply(snap, poses)
	if not (snap and snap.records) then return false end
	local seat
	for _, r in ipairs(snap.records) do
		if r.name == GAME.SEAT then seat = r.rel break end
	end
	if not seat then return false end
	local floor = math.floor
	local function key(p) return ("%d,%d,%d"):format(floor(p.X * 4 + 0.5), floor(p.Y * 4 + 0.5), floor(p.Z * 4 + 0.5)) end
	local mine, back = {}, seat:Inverse()
	for i, r in ipairs(snap.records) do
		local k = key((back * r.rel).Position)
		mine[k] = mine[k] or {}
		table.insert(mine[k], i)
	end
	-- (true: taken over; a plane that broke apart has nothing to show)
	local function try(pose)
		local copy = pose.owner ~= snap.source
		if copy and pose.owner ~= lp.Name then return false end
		if math.abs(#pose.rows - #snap.records) > (1 - FIX.POSE.FIT) * math.max(#pose.rows, #snap.records) then return false end
		local rowOf, fits = {}, 0
		for _, row in ipairs(pose.rows) do
			for _, i in ipairs(mine[key(row.at.Position)] or {}) do
				local name = snap.records[i].name
				if not rowOf[i] and (name == row.name or FIX.sameShape(name, row.name)) then
					rowOf[i] = row
					fits = fits + 1
					break
				end
			end
		end
		if fits < FIX.POSE.FIT * math.max(#snap.records, #pose.rows) then return false end
		local groups, sizes, used, moves, gone, lost = {}, {}, {}, {}, 0, 0
		for i, r in ipairs(snap.records) do
			local row, left = rowOf[i], false
			for j in ipairs(FIX.partsOf(r.name) or { true }) do
				local g = row and row.groups[j] or 1
				if g > 1 then
					if not used[g] then
						moves[#moves + 1] = pose.moves[g - 1]
						used[g] = #moves + 1
					end
					g = used[g]
				elseif g == 1 then
					gone = gone + 1
				end
				groups[#groups + 1] = g
				left = left or g ~= 1
				if g ~= 1 and row and row.sizes and row.sizes[j] then sizes[#sizes + 1] = { #groups, row.sizes[j] } end
			end
			if not left then lost = lost + 1 end
		end
		if gone > #groups * 0.5 or copy and lost > FIX.POSE.LOST * #snap.records then return false end
		if snap.pose then
			local old = FIX.poseRead(snap)
			if old and gone >= old.missing * 0.9 - 1 then return false end
		end
		snap.pose = FIX.poseWrite(moves, groups, sizes)
		return true
	end
	for _, pose in ipairs(poses or FIX.poses) do
		if try(pose) then return true end
	end
	return false
end

-- Keeps a shape that was seen, and gives it to the saved builds of that player that it belongs to. Returns how many got it.
function FIX.posePut(owner, pose)
	pose.owner = owner
	for i = #FIX.poses, 1, -1 do -- (the same plane again: only the new one stays)
		local o = FIX.poses[i]
		if o.owner == owner and #o.rows == #pose.rows then table.remove(FIX.poses, i) end
	end
	table.insert(FIX.poses, 1, pose)
	while #FIX.poses > FIX.POSE.KEEP do table.remove(FIX.poses) end
	local n = 0
	for id, snap in pairs(FIX.lib) do
		if snap.source == owner or owner == lp.Name then
			pcall(FIX.libFresh, id)
			local ok, got = pcall(FIX.poseApply, FIX.lib[id], { pose })
			if ok and got then
				n = n + 1
				FIX.libWrite(id)
			end
		end
	end
	if n > 0 then
		pcall(FIX.ui.poseLook)
		pcall(FIX.ui.toast, owner == lp.Name and "Got a picture of your spawned build" or ("Got a picture of %s's build spawned"):format(owner))
	end
	return n
end

-- Waits until everything that acts when a plane is spawned has acted (or LATEST s are over), then takes its shape.
function FIX.poseWatch(plane, owner, born)
	local loaded = os.clock()
	local acts = {}
	for b in pairs(born) do
		if FIX.SET_ACTS[b.Name] then acts[#acts + 1] = b end
	end
	local last, since = -1, loaded
	while true do
		task.wait(0.2)
		if FIX.dead or not plane.Parent then return end
		local done = 0
		for _, b in ipairs(acts) do
			if b:GetAttribute("Done") == true then done = done + 1 end
		end
		local now = os.clock()
		if done ~= last then last, since = done, now end
		if now - loaded >= FIX.POSE.LATEST or (now - loaded >= FIX.POSE.SOONEST and now - since >= FIX.POSE.SETTLE) then break end
	end
	local ok, pose = pcall(FIX.poseTake, plane, born)
	if ok and pose and #pose.rows > 0 and not FIX.dead then
		FIX.trace(("spawned shape of %s: %d blocks, %d moves, %d of %d parts not there, %.1f s after it was loaded"):format(owner, #pose.rows, #pose.moves, pose.gone, pose.n,
			os.clock() - loaded))
		FIX.posePut(owner, pose)
	elseif not ok then
		FIX.trace("spawned shape: " .. tostring(pose))
	end
end

-- Your own plane: its settings are your own, so only its shape is taken.
function FIX.watchOwn(plane)
	local places, born, stop = {}, {}, os.clock() + FIX.SET.WAIT
	repeat
		pcall(FIX.placesOf, plane, places, born)
		task.wait()
	until FIX.dead or not plane.Parent or plane:GetAttribute("FinishedLoading") or os.clock() > stop
	if FIX.dead or not plane.Parent then return end
	FIX.poseWatch(plane, lp.Name, born)
end

---------------------------------------------------------------- two accounts on one computer
-- They share the folder PlaneCrazyCloner, so before a saved build is changed its file is read again, and builds that the other one saved or
-- deleted show up here too.
-- Takes over what changed in the file of a saved build since it was read here. True when something did.
function FIX.libFresh(id)
	if not FIX.canSave() then return false end
	local path = FIX.ROOT .. "/library/" .. id .. ".pcb"
	if not isfile(path) then return false end
	local text = readfile(path)
	if text == FIX.libCode[id] then return false end
	local snap = FIX.decode(text)
	if not snap or snap.id ~= id then return false end
	local have = FIX.lib[id]
	if have then
		for k in pairs(have) do have[k] = nil end -- (the same table: it may be the build that is picked)
		for k, v in pairs(snap) do have[k] = v end
	else
		FIX.lib[id] = snap
	end
	FIX.libCode[id] = text
	return true
end

-- Builds that came into the folder or left it. Returns how many.
function FIX.libSync()
	if not FIX.canSave() then return 0 end
	local ok, files = pcall(listfiles, FIX.ROOT .. "/library")
	if not ok or type(files) ~= "table" then return 0 end
	local here, n = {}, 0
	for _, path in ipairs(files) do
		local id = tostring(path):match("(%x%x%x%x%x%x%x%x)%.[pP][cC][bB]$")
		if id then
			here[id] = true
			if not FIX.lib[id] and select(2, pcall(FIX.libFresh, id)) == true then n = n + 1 end
		end
	end
	for id in pairs(FIX.lib) do
		if not here[id] and not FIX.libOnlyHere[id] and FIX.lib[id] ~= selected then
			FIX.lib[id], FIX.libCode[id] = nil, nil
			n = n + 1
		end
	end
	return n
end

---------------------------------------------------------------- the website
-- The builds on the website can be looked at in 3D there. In the window they are on the third tab: pick one and build it, no code to copy.
-- The website belongs to the one who set it up: their file website.json has its key, and then every build in their library goes there by itself
-- (and leaves it when it is deleted). Everybody else is asked: a tick next to Save sends that build in. It is looked at first, in the Discord of the
-- website's owner, and is on the website when they allow it. Without that tick nothing is ever sent. "Send to website" does it with a build that is not
-- in the library, and leaves the library as it is. The website's file store is free only up to 2,000 writes a month and one build costs two, so a build
-- of the owner that changed goes again AGAIN seconds after the last time at the earliest. (Its settings can change with every flight of its owner.)
FIX.SITE = "https://skyprint-builds.vercel.app"
FIX.WEB = { IDLE = 12, SOON = 1.5, RETRY = 90, BUSY = 25, LIST = 60, LEAST = 10, AGAIN = 7200, NEWS = 90 }
-- wish: asked to go (without a key); look: sent, and somebody has to look at it first (its version there); force: put on although it had been taken off;
-- direct: sent without the library, by its name there (it stays on the website whatever becomes of your library)
FIX.web = { sent = {}, at = {}, off = {}, titles = {}, gone = {}, no = {}, wish = {}, look = {}, force = {}, direct = {} }
FIX.EDITED = "website edit" -- the source of a build whose keys, settings or blocks were changed on the website: yours alone, it does not go back there by itself
FIX.webCodes = {} -- [id] = { code, title, sum }: so that an unchanged build is not counted again

-- Sends a request. Returns the status (0 when there was no answer) and the text of the answer.
function FIX.http(o)
	local send = env.request or env.http_request or (type(env.syn) == "table" and env.syn.request) or (type(env.http) == "table" and env.http.request)
	if type(send) == "function" then
		local ok, r = pcall(send, { Url = o.url, Method = o.method or "GET", Headers = o.headers, Body = o.body })
		if ok and type(r) == "table" then return tonumber(r.StatusCode) or 0, tostring(r.Body or "") end
		return 0, tostring(r)
	end
	if (o.method or "GET") ~= "GET" then return 0, "this executor cannot send web requests" end
	local ok, body = pcall(function() return game:HttpGet(o.url) end)
	if ok then return 200, tostring(body) end
	return tonumber(tostring(body):match("HTTP (%d%d%d)")) or 0, tostring(body)
end
function FIX.jsonOf(text)
	local ok, data = pcall(function() return game:GetService("HttpService"):JSONDecode(text) end)
	return ok and type(data) == "table" and data or nil
end
function FIX.webUrl(path) return (FIX.web.url or FIX.SITE) .. path end

---- the builds on it
-- The list (newest first), asked for again after LIST s: { { id, title, type, blocks, colored, settings, spawned, rev } }, or nil and the reason.
function FIX.webList(again)
	local w = FIX.web
	if w.list and not again and os.clock() - (w.listAt or 0) < FIX.WEB.LIST then return w.list end
	local status, body = FIX.http({ url = FIX.webUrl("/api/builds") })
	local data = status == 200 and FIX.jsonOf(body)
	if not (data and type(data.builds) == "table") then
		return nil, status == 0 and "The website did not answer." or (status == 404 or status == 401 or status == 200) and "The website is not online right now." or ("The website said %d."):format(status)
	end
	local list, known = {}, {}
	for _, b in ipairs(data.builds) do
		if type(b) == "table" and type(b.id) == "string" and b.id:match("^%x%x%x%x%x%x%x%x$") and type(b.title) == "string" and tonumber(b.blocks) then
			known[b.id] = b
			if type(b.newer) ~= "string" then list[#list + 1] = b end -- (of a build that was saved again and again only the newest is shown)
		end
	end
	w.list, w.listAt, w.known = list, os.clock(), known
	return list
end

-- Does the website take builds from others (w.open), which ones got a no lately, and does its staff want to know who starts the script (w.log)? Says
-- what became of the ones you sent.
function FIX.webNews()
	local w = FIX.web
	w.newsAt = os.clock()
	local status, body = FIX.http({ url = FIX.webUrl("/api/send") })
	local data = status == 200 and FIX.jsonOf(body)
	if not data then return end
	w.open, w.log, w.nos = data.open == true, data.log == true, {}
	for _, k in ipairs(type(data.declined) == "table" and data.declined or {}) do w.nos[tostring(k)] = true end
	if not next(w.look) or not FIX.webList(true) then return end
	local changed
	for id, rev in pairs(table.clone(w.look)) do
		local snap = FIX.lib[id]
		local name = snap and FIX.buildTitle(snap) or w.direct[id]
		if w.known[id] then
			w.look[id], changed = nil, true
			if name then FIX.ui.toast(("%s is on the website now"):format(name)) end
		elseif FIX.webNo(id, rev) then
			w.look[id], changed = nil, true
			w.no[id] = { sum = snap and FIX.webSum(id, snap) or "", why = "It was looked at and not taken." }
			w.direct[id] = nil
			if name then FIX.ui.toast(("%s was not taken"):format(name), "warn") end
		end
	end
	if changed then FIX.webSave() end
	return changed
end
function FIX.webNo(id, rev)
	local nos = FIX.web.nos
	return nos ~= nil and (nos[id .. ":*"] or nos[id .. ":" .. tostring(rev)]) == true
end

-- A build from the website as a saved build that is not in the library yet, or nil and the reason.
function FIX.webGet(id, rev)
	local status, body = FIX.http({ url = FIX.webUrl("/api/builds/" .. id .. "/code" .. (rev and "?rev=" .. rev or "")) })
	if status == 404 then return nil, "That build is not on the website (any more)." end
	if status ~= 200 then return nil, status == 0 and "The website did not answer. Try again in a moment." or ("The website said %d. Try again in a moment."):format(status) end
	local snap, why = FIX.decode(body)
	if snap then snap.online = true end
	return snap, why
end

-- The short code of a build on the website: its link "https://.../b/1A2B3C4D", or the eight characters on their own, with "#" or "SKY-" in front if someone
-- typed it that way. nil for anything else (then it is a full code). Anchored, so a full build code is never taken for a short one. Kept in step with
-- shortId in the website (lib/shortcode.ts).
function FIX.webId(text)
	text = tostring(text or "")
	if #text > 300 then return nil end
	local id = text:match("/b/(%x%x%x%x%x%x%x%x)")
	if not id then
		local t = text:gsub("^%s+", ""):gsub("%s+$", "")
		id = t:match("^#?(%x%x%x%x%x%x%x%x)$") or t:match("^[Ss][Kk][Yy][%-_ ]?(%x%x%x%x%x%x%x%x)$")
	end
	return id and id:upper() or nil
end

-- The picture of a build on the website as something an ImageLabel can show, or nil. `big`: for the gallery. It is kept in the folder, so it is loaded once.
function FIX.webPicture(b, big)
	if type(env.getcustomasset) ~= "function" or not FIX.canSave() then return nil end
	local folder = FIX.ROOT .. "/pictures"
	local path = ("%s/%s-%s%s.png"):format(folder, b.id, (tostring(b.rev):gsub("[^%w]", "")), big and "-big" or "")
	if not isfile(path) then
		local status, body = FIX.http({ url = FIX.webUrl(("/pic/%s-%s-%s%s.png"):format(b.id, b.rev, b.spawned and "s" or "a", big and "-big" or "")) })
		if big and (status ~= 200 or body:sub(2, 4) ~= "PNG") then return FIX.webPicture(b) end
		if status ~= 200 or body:sub(2, 4) ~= "PNG" then return nil end
		FIX.ensureFolders()
		if not isfolder(folder) then makefolder(folder) end
		writefile(path, body)
	end
	local ok, asset = pcall(env.getcustomasset, path)
	return ok and asset or nil
end

---- your library on it
function FIX.webFile() return FIX.ROOT .. "/website.json" end
function FIX.webLoad()
	if not FIX.canSave() then return end
	local ok, text = pcall(function() return isfile(FIX.webFile()) and readfile(FIX.webFile()) or nil end)
	local d = ok and text and FIX.jsonOf(text)
	if not d then return end
	local w = FIX.web
	if type(d.url) == "string" and d.url:match("^https://[%w%.%-]+$") then w.url = d.url end
	w.key = type(d.key) == "string" and #d.key >= 32 and d.key or nil
	w.on = d.on ~= false
	w.busy = type(d.busy) == "table" and d.busy or nil
	for _, k in ipairs({ "sent", "at", "off", "titles", "gone", "no", "wish", "look", "force", "direct" }) do w[k] = type(d[k]) == "table" and d[k] or {} end
end
function FIX.webSave()
	local w = FIX.web
	if not FIX.canSave() or not (w.key or w.asked or next(w.wish) or next(w.look) or next(w.no)) then return end
	w.asked = true
	pcall(function()
		FIX.ensureFolders()
		writefile(FIX.webFile(), game:GetService("HttpService"):JSONEncode({ url = w.url, key = w.key, on = w.on ~= false, sent = w.sent, at = w.at, off = w.off, titles = w.titles,
			gone = w.gone, no = w.no, wish = w.wish, look = w.look, force = w.force, direct = w.direct, busy = w.busy }))
	end)
end
-- Makes a key for a website of your own. It stays in website.json; the website only knows its fingerprint (sha256, in its setting SKYPRINT_OWNER).
function FIX.webOwn(url)
	FIX.webLoad()
	local w = FIX.web
	if url then w.url = url end
	if not w.key then
		local http, key = game:GetService("HttpService"), ""
		for _ = 1, 3 do key = key .. http:GenerateGUID(false):gsub("%-", ""):lower() end
		w.key = key
	end
	w.on = true
	FIX.webSave()
	return true
end

-- Does this build belong on the website? Everything in the library does, but not your own plot, not very small ones and not what you changed for yourself
-- on the website, unless you say so.
function FIX.webWants(snap)
	local off = FIX.web.off[snap.id]
	if off ~= nil then return off == false end
	if FIX.settings.webSave == false and FIX.web.sent[snap.id] == nil then return false end -- (the tick next to Save is off)
	return snap.count >= FIX.WEB.LEAST and not tostring(snap.name):match("^My plot") and snap.source ~= "old script" and snap.source ~= FIX.EDITED
end
-- The name it gets there: the one you gave it, never the name of the player it was copied from. nil: the website makes one from what it is.
function FIX.webTitle(snap)
	local t = FIX.web.titles[snap.id]
	if type(t) == "string" and t ~= "" then return t end
	local name, who = tostring(snap.name), tostring(snap.source or "")
	if name:match("'s build$") or name:match("^My plot") or name:match("^Rescued build") or name:match("^Imported build") or (#who > 2 and name:lower():find(who:lower(), 1, true)) then return nil end
	return name
end
-- What is sent of a build, as a check number: it goes again when this changes.
function FIX.webSum(id, snap)
	local code, title = FIX.libCode[id], FIX.webTitle(snap)
	local c = FIX.webCodes[id]
	if not (c and c.code == code and c.title == title) then
		c = { code = code, title = title, sum = FIX.hash(code .. "|" .. (title or "")) }
		FIX.webCodes[id] = c
	end
	return c.sum
end
-- "on", "off", "waiting" (still to be sent), "look" (sent, somebody has to look at it), "refused", or nil (nothing can be sent)
function FIX.webState(id)
	local w, snap = FIX.web, FIX.lib[id]
	if not snap then return nil end
	local there = w.known ~= nil and w.known[id] ~= nil
	if not w.key then
		if w.wish[id] then return "waiting" end
		if there then return "on" end
		if w.look[id] then return "look" end
		if w.no[id] and w.no[id].sum == FIX.webSum(id, snap) then return "refused" end
		return w.open and snap.count >= FIX.WEB.LEAST and "off" or nil
	end
	if not FIX.webWants(snap) then return "off" end
	local sum = FIX.webSum(id, snap)
	if w.no[id] and w.no[id].sum == sum then return "refused" end
	if w.look[id] and not there then return "look" end
	return (w.sent[id] == sum or FIX.webLater(id)) and "on" or "waiting"
end
-- It is on the website, and changed too soon after it was sent: it goes again later. (A new name goes at once.)
function FIX.webLater(id)
	local w = FIX.web
	return w.sent[id] ~= nil and not (w.now and w.now[id]) and os.time() - (tonumber(w.at[id]) or 0) < FIX.WEB.AGAIN
end

-- Puts one build on the website, or takes one off. Returns true when it did something, and nil plus "stop" when the website turned the key down.
function FIX.webStep()
	FIX.webLoad() -- (another account on this computer may have sent some already)
	local w = FIX.web
	if not w.key then return FIX.webSendIn() end
	if w.on == false then return false end
	if w.busy and w.busy.who ~= lp.Name and os.time() - (tonumber(w.busy.at) or 0) < FIX.WEB.BUSY then return false end
	local head = { ["x-skyprint-key"] = w.key, ["Content-Type"] = "text/plain" }
	local function begin()
		w.busy = { who = lp.Name, at = os.time() }
		FIX.webSave()
	end
	local function finish(status, body)
		w.busy = nil
		local d = FIX.jsonOf(body)
		w.say = status == 200 and "" or d and d.error or (status == 0 and "The website did not answer." or ("The website said %d."):format(status))
		FIX.webSave()
		if status == 401 or status == 403 then return nil, "stop" end
		return status == 200 or (status >= 400 and status < 500 and status ~= 408 and status ~= 429)
	end
	-- the ones that have to go
	local gone = {}
	for _, id in ipairs(w.gone) do gone[id] = true end
	for id in pairs(w.sent) do
		if FIX.lib[id] and not FIX.webWants(FIX.lib[id]) then gone[id] = true end
	end
	for id in pairs(gone) do
		if w.sent[id] then
			begin()
			local status, body = FIX.http({ url = FIX.webUrl("/api/builds/" .. id), method = "DELETE", headers = head })
			if status == 200 then w.sent[id], w.at[id] = nil, nil end
			if status ~= 200 then return finish(status, body) end
		end
		for i = #w.gone, 1, -1 do if w.gone[i] == id then table.remove(w.gone, i) end end
		return finish(200, "")
	end
	-- the oldest one that is new or has changed
	local list = FIX.libList()
	for i = #list, 1, -1 do
		local snap = list[i]
		if FIX.webState(snap.id) == "waiting" then
			local id = snap.id
			local sum, title = FIX.webSum(id, snap), FIX.webTitle(snap)
			begin()
			if title then head["x-skyprint-title"] = game:GetService("HttpService"):UrlEncode(title) end
			if w.now and w.now[id] then head["x-skyprint-renamed"] = "1" end
			if w.force[id] then head["x-skyprint-on"] = "1" end
			local status, body = FIX.http({ url = FIX.webUrl("/api/builds"), method = "POST", headers = head, body = FIX.libCode[id] })
			if status == 200 then
				local d = FIX.jsonOf(body)
				w.sent[id], w.at[id], w.no[id], w.force[id] = sum, os.time(), nil, nil
				w.look[id] = d and d.waiting and "*" or nil
				if w.now then w.now[id] = nil end
			elseif status == 400 or status == 413 or status == 422 then -- (it will not take this one: not tried again until it changes)
				local d = FIX.jsonOf(body)
				w.no[id] = { sum = sum, why = d and d.error or tostring(status) }
			end
			return finish(status, body)
		end
	end
	return false
end

-- Without a key: the builds you ticked go to be looked at. The same answers as webStep.
function FIX.webSendIn()
	local w = FIX.web
	local id = next(w.wish)
	if not id then return false end
	local snap = FIX.lib[id]
	if not snap then
		w.wish[id] = nil
		return true
	end
	local head, title = { ["Content-Type"] = "text/plain" }, FIX.webTitle(snap)
	if title then head["x-skyprint-title"] = game:GetService("HttpService"):UrlEncode(title) end
	local status, body = FIX.http({ url = FIX.webUrl("/api/send"), method = "POST", headers = head, body = FIX.libCode[id] or FIX.encode(snap) })
	local d = FIX.jsonOf(body)
	w.say = status == 200 and "" or d and d.error or (status == 0 and "The website did not answer." or ("The website said %d."):format(status))
	if status == 200 and d then
		w.wish[id], w.no[id] = nil, nil
		if d.state == "on" then
			w.known = w.known or {}
			w.known[id] = w.known[id] or { id = id, title = d.title, rev = d.rev, blocks = snap.count }
		else
			w.look[id] = tostring(d.rev or "*")
		end
	elseif status >= 400 and status < 500 and status ~= 408 and status ~= 429 then
		w.wish[id] = nil
		w.no[id] = { sum = FIX.webSum(id, snap), why = w.say }
		if status == 403 then w.open = false end
	end
	FIX.webSave()
	return w.wish[id] == nil
end
-- Straight to the website with a build that is not in the library (FIX.capture). With the website's key it is on it at once, without one somebody looks
-- at it first. `title`: "" lets the website make one. Returns "on" or "look" and the name it has there, or nil and the reason.
function FIX.webSend(snap, title)
	FIX.webLoad()
	local w = FIX.web
	if snap.count < FIX.WEB.LEAST then return nil, ("The website takes builds from %d blocks on."):format(FIX.WEB.LEAST) end
	if not (w.key or w.open) then return nil, "The website does not take builds right now." end
	pcall(FIX.bookApply, snap, nil, true) -- (what its owner's flight showed goes with it, as with a saved one)
	pcall(FIX.poseApply, snap)
	local bare = {}
	for k, v in pairs(snap) do bare[k] = v end
	title = (tostring(title or ""):gsub("%s+", " "):match("^ ?(.-) ?$"))
	bare.name, bare.source = title ~= "" and title or "Unnamed build", "" -- (the name of the player it is from stays here)
	local code, id = FIX.encode(bare)
	if FIX.lib[id] and FIX.libCode[id] then -- (in the library anyway: what that copy knows more goes along)
		FIX.libSave(snap)
		code = FIX.libCode[id]
	end
	local head = { ["Content-Type"] = "text/plain" }
	if title ~= "" then head["x-skyprint-title"] = game:GetService("HttpService"):UrlEncode(title) end
	if w.key then
		head["x-skyprint-key"], head["x-skyprint-on"] = w.key, "1"
		if title ~= "" then head["x-skyprint-renamed"] = "1" end
	end
	local status, body = FIX.http({ url = FIX.webUrl(w.key and "/api/builds" or "/api/send"), method = "POST", headers = head, body = code })
	local d = FIX.jsonOf(body)
	if status ~= 200 or not d then
		if status == 403 and not w.key then w.open = false end
		return nil, d and d.error or (status == 0 and "The website did not answer. Try again in a moment." or ("The website said %d. Try again in a moment."):format(status))
	end
	local name = type(d.title) == "string" and d.title or title
	local state = (d.waiting or d.state == "waiting") and "look" or "on"
	w.direct[id], w.no[id] = name, nil
	w.look[id] = state == "look" and tostring(d.rev or "*") or nil
	if state == "on" then
		w.known = w.known or {}
		w.known[id] = w.known[id] or { id = id, title = name, rev = d.rev, blocks = snap.count }
		w.listAt = nil -- (the list is asked for again)
	end
	FIX.webSave()
	return state, name, id
end
-- Is the tick next to Save on? For the website's owner it is, until they take it out; for everybody else only when they set it.
function FIX.webTick()
	if FIX.settings.webSave ~= nil then return FIX.settings.webSave end
	return FIX.web.key ~= nil
end
-- A build was saved with the button: it goes to the website when the tick is on. Gives a sentence for the message line, or "".
function FIX.webSaved(snap)
	local w = FIX.web
	if snap.count < FIX.WEB.LEAST then return "" end
	local state = FIX.webState(snap.id)
	if not FIX.webTick() then
		if w.key and state ~= "on" and w.off[snap.id] == nil then FIX.webSet(snap.id, false) end
		return ""
	end
	if w.key then
		if state == "off" then FIX.webSet(snap.id, true) end
		return state == "refused" and "" or " It goes on the website too."
	end
	if state ~= "off" then return state == "look" and " The website has it already, it is waiting to be looked at." or "" end
	FIX.webSet(snap.id, true)
	return " It goes to the website too. Somebody looks at it first."
end

function FIX.webRun()
	FIX.webLoad()
	task.spawn(function()
		while not FIX.dead do
			local ok, did, stop = nil, false, nil
			if not running and (FIX.web.key or next(FIX.web.wish)) then
				ok, did, stop = pcall(FIX.webStep)
				if ok and did then pcall(FIX.ui.webLook) end
			end
			if not running and next(FIX.web.look) and os.clock() - (FIX.web.newsAt or -1e9) > FIX.WEB.NEWS then
				local okN, news = pcall(FIX.webNews)
				if okN and news then pcall(FIX.ui.webLook) end
			end
			if ok and stop == "stop" then
				pcall(FIX.ui.webLook)
				return
			end
			local wait_ = (ok and did) and FIX.WEB.SOON or (FIX.web.say or "") ~= "" and FIX.WEB.RETRY or FIX.WEB.IDLE
			FIX.webNow = false
			local stopAt = os.clock() + wait_
			repeat task.wait(0.5) until FIX.dead or FIX.webNow or os.clock() > stopAt
		end
	end)
end

-- A build left the library: it leaves the website too, but not when it was sent there on its own.
function FIX.webDrop(id)
	FIX.webLoad()
	local w = FIX.web
	w.wish[id] = nil
	if w.direct[id] then return FIX.webSave() end
	w.look[id] = nil
	if w.key and w.sent[id] then
		table.insert(w.gone, id)
		FIX.webNow = true
	end
	FIX.webSave()
end
-- Puts a saved build on the website or takes it off (the link under its picture, and the tick next to Save).
function FIX.webSet(id, on)
	FIX.webLoad()
	FIX.web.no[id] = nil
	if not FIX.web.key then
		FIX.web.wish[id] = on or nil
	else
		FIX.web.off[id] = not on
		FIX.web.force[id] = on or nil
	end
	FIX.webSave()
	FIX.webNow = true
end
-- A new name in the library is its new name on the website.
function FIX.webRename(id, name)
	if not FIX.web.key then return end
	FIX.webLoad()
	FIX.web.titles[id] = name
	FIX.web.now = FIX.web.now or {}
	FIX.web.now[id] = true
	FIX.webSave()
	FIX.webNow = true
end
-- For the website's owner: a link to the page where the Discord bot is set up. It works for a quarter of an hour. nil and the reason when there is none.
function FIX.webOwnerLink()
	if not FIX.web.key then return nil, "This is not your website." end
	local status, body = FIX.http({ url = FIX.webUrl("/api/owner"), method = "POST", headers = { ["x-skyprint-key"] = FIX.web.key, ["Content-Type"] = "application/json" }, body = '{"do":"link"}' })
	local d = FIX.jsonOf(body)
	if status == 200 and d and type(d.link) == "string" then return d.link end
	return nil, d and d.error or (status == 0 and "The website did not answer." or ("The website said %d."):format(status))
end

---- who starts the script
-- The website's owner can have a list of who starts the script, in a channel that only the staff of their Discord sees: for helping, and to come along.
-- The owner turns it on or off on their /owner page (w.log). When it is on, every start of the script is sent, once. What is sent is the player's own
-- Roblox name, picture, ID and account age (all public on Roblox), their executor, and the server they are in, so the staff can join them.
-- (A script can't see whether a server is private: Roblox only tells the server itself.) The window's first screen says so in one line: see ui.keysLook.
function FIX.runInfo()
	local Players = game:GetService("Players")
	local info = { v = 1, id = lp.UserId, name = lp.Name, display = lp.DisplayName, age = lp.AccountAge, skyprint = FIX.VERSION, game = game.PlaceVersion, place = game.PlaceId,
		job = game.JobId, players = #Players:GetPlayers(), max = Players.MaxPlayers, starts = FIX.settings.starts, device = "PC" }
	pcall(function()
		local ask = env.identifyexecutor or env.getexecutorname
		local name, version = ask()
		info.executor = (tostring(name or "") .. " " .. tostring(version or "")):match("^%s*(.-)%s*$")
	end)
	pcall(function()
		local input = game:GetService("UserInputService")
		if game:GetService("GuiService"):IsTenFootInterface() == true then info.device = "Console" elseif input.TouchEnabled == true and not input.KeyboardEnabled then info.device = "Phone or tablet" end
	end)
	return info
end
-- A message the website's owner set for everyone running the script (a PSA): shown once, as plain text. It is never run as code, only shown.
function FIX.showPsa(d)
	local psa = type(d) == "table" and d.psa
	if type(psa) ~= "table" or type(psa.text) ~= "string" or psa.text:gsub("%s", "") == "" then return end
	local id = tostring(psa.id or psa.text)
	if FIX.psaSeen == id then return end
	FIX.psaSeen = id
	pcall(FIX.ui.toast, "Skyprint: " .. psa.text:sub(1, 300), nil, 14)
end

-- A message the owner aimed at this one person (from a log entry or /owner): shown once as plain text, never run as code.
function FIX.showTell(d)
	local t = type(d) == "table" and d.tell
	if type(t) ~= "table" or type(t.text) ~= "string" or t.text:gsub("%s", "") == "" then return end
	local id = tostring(t.id or t.text)
	if FIX.tellSeen == id then return end
	FIX.tellSeen = id
	pcall(FIX.ui.toast, "Staff: " .. t.text:sub(1, 300), nil, 16)
end

-- A small standalone notice (its own ScreenGui, so it stays after the window is gone). Shows the owner's reason; never runs it.
function FIX.blockMessage(reason)
	local host = (gethui and gethui()) or game:GetService("CoreGui")
	local gui = Instance.new("ScreenGui")
	gui.Name, gui.ResetOnSpawn, gui.IgnoreGuiInset, gui.DisplayOrder = "SkyprintNotice", false, true, 2000
	local card = Instance.new("Frame", gui)
	card.AnchorPoint, card.Position, card.Size = Vector2.new(0.5, 0.5), UDim2.new(0.5, 0, 0.5, 0), UDim2.new(0, 360, 0, 190)
	card.BackgroundColor3, card.BorderSizePixel = Color3.fromRGB(24, 20, 44), 0
	Instance.new("UICorner", card).CornerRadius = UDim.new(0, 10)
	local stroke = Instance.new("UIStroke", card) stroke.Color, stroke.Thickness = Color3.fromRGB(80, 70, 160), 1
	local title = Instance.new("TextLabel", card)
	title.BackgroundTransparency, title.Position, title.Size = 1, UDim2.new(0, 18, 0, 16), UDim2.new(1, -36, 0, 24)
	title.Font, title.TextSize, title.TextXAlignment = Enum.Font.GothamBold, 18, Enum.TextXAlignment.Left
	title.TextColor3, title.Text = Color3.fromRGB(255, 255, 255), "Skyprint is off for you"
	local body = Instance.new("TextLabel", card)
	body.BackgroundTransparency, body.Position, body.Size = 1, UDim2.new(0, 18, 0, 48), UDim2.new(1, -36, 1, -108)
	body.Font, body.TextSize, body.TextWrapped = Enum.Font.Gotham, 14, true
	body.TextXAlignment, body.TextYAlignment = Enum.TextXAlignment.Left, Enum.TextYAlignment.Top
	body.TextColor3 = Color3.fromRGB(210, 205, 230)
	body.Text = (reason and reason ~= "") and reason or "The owner has turned Skyprint off for your account."
	local ok = Instance.new("TextButton", card)
	ok.AnchorPoint, ok.Position, ok.Size = Vector2.new(1, 1), UDim2.new(1, -18, 1, -16), UDim2.new(0, 96, 0, 32)
	ok.BackgroundColor3, ok.BorderSizePixel = Color3.fromRGB(70, 60, 140), 0
	ok.Font, ok.TextSize, ok.TextColor3, ok.Text = Enum.Font.GothamSemibold, 14, Color3.fromRGB(255, 255, 255), "OK"
	Instance.new("UICorner", ok).CornerRadius = UDim.new(0, 8)
	ok.MouseButton1Click:Connect(function() pcall(function() gui:Destroy() end) end)
	gui.Parent = host
	task.delay(30, function() if gui and gui.Parent then pcall(function() gui:Destroy() end) end end)
end

-- The owner has banned this account from the tool: show the reason and close Skyprint. True when it did.
function FIX.blockedOut(d)
	if type(d) ~= "table" or not d.blocked or FIX.blockedDone then return false end
	FIX.blockedDone = true
	local reason = type(d.reason) == "string" and d.reason:gsub("%s", " "):sub(1, 300) or ""
	pcall(FIX.blockMessage, reason)
	task.delay(0.2, function() pcall(function() if FIX.on and FIX.on.close then FIX.on.close() end end) end)
	return true
end

-- Tells the website, once each time the script starts, while the owner's log is on. Returns true when it did. Then it keeps a light ping going.
function FIX.runTell()
	if not FIX.web.log or FIX.runTold then return false end
	FIX.runTold = true
	local ok, body = pcall(function() return game:GetService("HttpService"):JSONEncode(FIX.runInfo()) end)
	if not ok then return false end
	for i = 1, 2 do
		local status, resp = FIX.http({ url = FIX.webUrl("/api/run"), method = "POST", headers = { ["Content-Type"] = "application/json" }, body = body })
		if status == 200 then
			local d = FIX.jsonOf(resp)
			if FIX.blockedOut(d) then return true end
			FIX.showPsa(d)
			FIX.showTell(d)
			FIX.runLoop()
			return true
		end
		if i == 2 or (status >= 400 and status < 500) then return false end
		task.wait(20)
		if FIX.dead then return false end
	end
	return false
end

-- A light ping while the script runs: it keeps the owner's "who is on it now" list right, and carries any PSA. Much smaller than the first message.
function FIX.runPing()
	if not FIX.web.log or FIX.dead then return end
	local ok, body = pcall(function() return game:GetService("HttpService"):JSONEncode({ ping = true, id = lp.UserId, name = lp.Name, place = game.PlaceId, job = game.JobId }) end)
	if not ok then return end
	local status, resp = FIX.http({ url = FIX.webUrl("/api/run"), method = "POST", headers = { ["Content-Type"] = "application/json" }, body = body })
	if status == 200 then local d = FIX.jsonOf(resp) if not FIX.blockedOut(d) then FIX.showPsa(d) FIX.showTell(d) end end
end

function FIX.runLoop()
	if FIX.runLooping then return end
	FIX.runLooping = true
	task.spawn(function()
		while not FIX.dead do
			for _ = 1, 80 do
				task.wait(1)
				if FIX.dead then return end
			end
			if FIX.web.log then pcall(FIX.runPing) end
		end
	end)
end

---------------------------------------------------------------- the intro
-- A short film when the script opens, cut to the song and played live in the game: builds out of your own library take off, drive and put themselves
-- together in real places of the map. Other builds, other places and other light every time. Only you see it: every block of it is a copy that
-- exists on your screen alone, and everything it touches (camera, light, the game's own screens) is put back the way it was.
-- What is on the screen follows only from how far the song is (FIX.introAt). A click ends it, and it plays once each time you join.
FIX.INTRO = {
	FROM = "https://raw.githubusercontent.com/dagimthepro/Plane/main/web/public/intro/live/", -- where the script itself comes from; the website has them too
	-- the files, and how big they are at least (one that broke off is loaded again)
	FILES = { ["song.ogg"] = 197118, ["word1.png"] = 25481, ["word2.png"] = 15665 },
	BUILDS = { ["jet.txt"] = 3669, ["car.txt"] = 2965, ["truck.txt"] = 5997, ["cargo.txt"] = 10329, ["heli.txt"] = 5701 }, -- (only for a library that has too few builds)
	BEGIN = { ogg = "OggS", png = "\137PNG", txt = "PCB1" }, -- what a whole file starts with
	WAIT = 9, -- s the files may take the first time; after that the window opens without it (and it plays the next time)
	HIT = { 0.5, 1.38, 2.13, 3.1, 3.95, 4.83, 5.69, 6.55 }, -- where the voice lands in the song, in seconds
	END = 6.55, -- the window opens on this one, and the song goes on: in full until 7 s, then softer and softer (that is in the file)
	SONG = 10.1,
	LEAVE = 0.5, -- s in which the last picture becomes the window
	VOLUME = 0.6,
	LEAST = 90, MOST = 1150, ALL = 4600, -- blocks: of a build that may be in it, and of all of them together
	LONG = 128, -- studs: longer than a plot is something that was saved in pieces
}

function FIX.introSetup() -- (a function of its own: one function may only have so many names)
	local I = FIX.INTRO
	local H1, H2, H3, H4, H5, H6, H7, H8 = table.unpack(I.HIT)
	local INK, TRACE, PAPER, LINE = 0x0C092C, 0xFFD54A, 0xF6F3FF, 0xC0B8F2
	local V3, CF, rad = Vector3.new, CFrame.new, math.rad
	local AWAY = CF(0, 30000, 0)
	local function rgb(n) return Color3.fromRGB(math.floor(n / 65536), math.floor(n / 256) % 256, n % 256) end
	local function between(t, a, b) return math.clamp((t - a) / (b - a), 0, 1) end
	local function out3(v) return 1 - (1 - v) ^ 3 end
	local function both(v) return v < 0.5 and 4 * v ^ 3 or 1 - (2 - 2 * v) ^ 3 / 2 end
	local function mix(a, b, k) return a + (b - a) * k end
	-- (only what changed is written)
	local function put(o, key, value)
		if o[key] ~= value then o[key] = value end
	end

	---- the files
	function FIX.introPath(name) return FIX.ROOT .. "/intro/" .. name end
	function FIX.introFile(name)
		local path = FIX.introPath(name)
		local ok, text = pcall(function() return isfile(path) and readfile(path) or nil end)
		if not (ok and text) then return nil end
		local first = I.BEGIN[name:match("%w+$")]
		return #text >= (I.FILES[name] or I.BUILDS[name] or 1) and text:sub(1, #first) == first and path or nil
	end
	-- Loads the ones in `list` that are not there yet, all at once. `tell(share)` hears how much is there. Returns true when everything is.
	function FIX.introFiles(tell, list)
		list = list or I.FILES
		local total, have, left = 0, 0, 0
		for name in pairs(list) do
			total = total + 1
			if FIX.introFile(name) then have = have + 1 end
		end
		if tell then tell(have / math.max(1, total)) end
		if have == total then return true end
		FIX.ensureFolders()
		if not isfolder(FIX.ROOT .. "/intro") then makefolder(FIX.ROOT .. "/intro") end
		for name, size in pairs(list) do
			if not FIX.introFile(name) then
				left = left + 1
				task.spawn(function()
					for _, from in ipairs({ I.FROM, FIX.webUrl("/intro/live/") }) do
						local status, body = FIX.http({ url = from .. name })
						if status == 200 and #body >= size then pcall(writefile, FIX.introPath(name), body) end
						if FIX.introFile(name) then break end
					end
					if FIX.introFile(name) then
						have = have + 1
						if tell then tell(have / total) end
					end
					left = left - 1
				end)
			end
		end
		local t0 = os.clock()
		while left > 0 and os.clock() - t0 < I.WAIT and not FIX.dead do task.wait() end
		return have == total
	end

	---- who plays in it
	-- What a build is, as far as the film has to know: "plane" (flat, with many wings and something that pushes), "car" (it has wheels or springs) or "other";
	-- how long it is, and how high for its length.
	function FIX.filmKind(snap)
		local wheels, springs, wings, push = 0, 0, 0, 0
		local lo, hi = {}, {}
		for _, r in ipairs(snap.records) do
			local n, p = r.name, r.rel.Position
			for i, v in ipairs({ p.X, p.Y, p.Z }) do lo[i], hi[i] = math.min(lo[i] or v, v), math.max(hi[i] or v, v) end
			if n:find("Wheel") and not n:find("Water") then wheels = wheels + 1
			elseif n == "SuspensionBlock" then springs = springs + 1
			elseif n:find("^ControlSurface") or n:find("^DeltaControl") or n:find("^DeltaWing") or n:find("^Wing") then wings = wings + 1
			elseif n:find("Jet$") or n:find("RocketEngine$") or n:find("^Prop") or n:find("Prop$") or n:find("Propeller$") then push = push + 1 end
		end
		if #snap.records == 0 then return "other", 0, 0 end
		local long = math.max(1, hi[1] - lo[1], hi[3] - lo[3])
		local tall = (hi[2] - lo[2]) / long
		local kind = tall < 0.6 and push >= 1 and wings >= math.max(6, 0.1 * #snap.records) and "plane"
		return kind or (tall < 0.75 and (wheels >= 4 or springs >= 3) and "car" or "other"), long, tall
	end
	-- How much of it is painted, 0..1: something that is only black, white or grey counts half.
	function FIX.filmColored(snap)
		local n = 0
		for _, r in ipairs(snap.records) do
			local c = r.cols and r.cols[1]
			if type(c) == "number" and c >= 0 then
				local x, y, z = FIX.colRGB(c)
				n = n + (math.max(x, y, z) - math.min(x, y, z) > 30 and 1 or 0.5)
			end
		end
		return n / math.max(1, #snap.records)
	end
	-- Hands out the parts: { plane, car, rise (puts itself together), burst, paint, more = { ... } } from `list` (builds), or nil when they are too few.
	-- Painted ones first, chance decides between equals, and nobody plays two parts.
	function FIX.filmCast(list, rnd)
		local all = {}
		for _, s in ipairs(list) do
			local n = #s.records
			if n >= I.LEAST and n <= I.MOST then
				local kind, long, tall = FIX.filmKind(s)
				if long <= I.LONG and tall < 2 then all[#all + 1] = { s = s, n = n, kind = kind, long = long, tall = tall, paint = FIX.filmColored(s), luck = rnd:NextNumber() } end
			end
		end
		local cast, taken, sum = { more = {} }, {}, 0
		local function take(part, fits, worth)
			local best, bv
			for _, a in ipairs(all) do
				if not taken[a.s.name] and fits(a) and sum + a.n <= I.ALL then
					local v = worth(a) + a.luck
					if not bv or v > bv then best, bv = a, v end
				end
			end
			if not best then return false end
			taken[best.s.name], sum = true, sum + best.n
			if part then cast[part] = best.s else cast.more[#cast.more + 1] = best.s end
			return true
		end
		local function any() return 0 end -- (true enough for both: it may play, and chance decides)
		local ok = take("plane", function(a) return a.kind == "plane" and a.n <= 900 end, function(a) return a.paint * 0.6 end)
			and take("car", function(a) return a.kind == "car" end, function(a) return a.paint * 0.6 + (a.long <= 80 and 0.6 or 0) end)
			and (take("paint", function(a) return a.paint >= 0.65 end, any) or take("paint", function(a) return a.paint >= 0.4 end, function(a) return a.paint end))
			and take("rise", any, function(a) return math.min(a.n, 700) / 700 end)
			and take("burst", any, function(a) return a.paint * 0.4 + (a.long <= 80 and a.tall < 1.1 and 0.8 or 0) end)
		if not ok then return nil end
		for _ = 1, 2 do take(nil, function(a) return a.n <= 700 end, function(a) return a.paint * 0.6 end) end
		return cast
	end

	---- the builds in the film
	local function new(class, props, parent)
		local o = Instance.new(class)
		for k, v in pairs(props) do o[k] = v end
		o.Parent = parent
		return o
	end
	local function box(parent, color, props)
		local o = new("Frame", { BorderSizePixel = 0, BackgroundColor3 = color or Color3.new(), BackgroundTransparency = color and 0 or 1 }, nil)
		for k, v in pairs(props or {}) do o[k] = v end
		o.Parent = parent
		return o
	end
	local MIDDLE = Vector2.new(0.5, 0.5)

	-- A build as loose parts, a few at a time so that nothing stutters; the way it looks spawned when that is known. Its own directions: its pilot looks
	-- to -z, y is up, and 0,0,0 is the middle of its underside. P: the parts, H: where each belongs, O: its turn in line, R: a chance number, C: its color,
	-- S: its state.
	function FIX.filmSet(f, snap)
		local cat = loadCatalog()
		local s = { P = {}, H = {}, O = {}, R = {}, C = {}, S = {}, to = {}, wheels = {}, props = {}, flames = {}, name = snap.name, count = #snap.records, model = Instance.new("Model") }
		s.model.Name = "SkyprintFilm"
		local ahead = V3(0, 0, -1)
		for _, r in ipairs(snap.records) do
			if r.name == GAME.SEAT then
				local l = r.rel.LookVector
				ahead = math.abs(l.X) > math.abs(l.Z) and V3(math.sign(l.X), 0, 0) or V3(0, 0, l.Z > 0 and 1 or -1)
				break
			end
		end
		local home = CFrame.lookAt(Vector3.zero, ahead):Inverse()
		local lo, hi = V3(1e9, 1e9, 1e9), V3(-1e9, -1e9, -1e9)
		local engines, clock = {}, os.clock()
		local pose, moves = FIX.poseRead(snap), {}
		for i, m in ipairs(pose and pose.moves or {}) do moves[i] = pose.seat * m * pose.seat:Inverse() end
		for i, r in ipairs(snap.records) do
			local t = cat.byName[r.name]
			local shape = t and FIX.partsOf(r.name)
			if shape then
				local own = FIX.visibleParts(t.model)
				-- (the colors of a build are kept for all parts of a block, for the ones that can be seen, or for all but the hitboxes)
				local colorOf = {}
				if r.cols then
					for _, l in ipairs({ FIX.partsList(t.model), own, FIX.withoutBoxes(t.model) }) do
						if #l == #r.cols then
							for k, p in ipairs(l) do colorOf[p] = r.cols[k] end
							break
						end
					end
				end
				local pivot, chance, first = home * r.rel, (i * 7919 % 101) / 101, #s.P + 1
				for k, w in ipairs(shape) do
					local src = own[k]
					local g = pose and pose.group[pose.first[i] + k] or 0 -- (0: where it was, 1: gone, more: moved)
					if g > 1 then pivot = home * moves[g - 1] * r.rel end
					if src and g ~= 1 then
						local p = src:Clone()
						if pose and pose.size[pose.first[i] + k] then p.Size = pose.size[pose.first[i] + k] end
						for _, ch in ipairs(p:GetChildren()) do
							if not (ch:IsA("DataModelMesh") or ch:IsA("Decal") or ch:IsA("SurfaceAppearance")) then ch:Destroy() end
						end
						p.Anchored, p.CanCollide, p.CanQuery, p.CanTouch = true, false, false, false
						local c, n = colorOf[src], #s.P + 1
						local at = pivot * w.off
						local a, b, d = at.XVector * p.Size.X, at.YVector * p.Size.Y, at.ZVector * p.Size.Z
						local half = V3(math.abs(a.X) + math.abs(b.X) + math.abs(d.X), math.abs(a.Y) + math.abs(b.Y) + math.abs(d.Y), math.abs(a.Z) + math.abs(b.Z) + math.abs(d.Z)) / 2
						lo, hi = lo:Min(at.Position - half), hi:Max(at.Position + half)
						if c then p.Color = Color3.fromRGB(FIX.colRGB(c)) end
						p.CFrame, p.Parent = AWAY, s.model
						s.P[n], s.H[n], s.R[n], s.C[n], s.S[n] = p, at, chance, p.Color, 0
					end
				end
				-- what turns, and what burns
				local spins = r.name:find("Wheel") and not r.name:find("Water") and s.wheels or (r.name == "Propeller" or r.name == "SmallProp" or r.name == "GiantPropeller") and s.props or nil
				if spins and #s.P >= first then
					local e = t.model:GetExtentsSize()
					local thin = (e.X <= e.Y and e.X <= e.Z) and V3(1, 0, 0) or (e.Y <= e.Z) and V3(0, 1, 0) or V3(0, 0, 1)
					spins[#spins + 1] = { a = first, b = #s.P, at = pivot.Position, axis = pivot:VectorToWorldSpace(thin), r = math.max(e.X, e.Y, e.Z) / 2 }
				elseif r.name:find("Jet$") or r.name:find("RocketEngine$") then
					engines[#engines + 1] = { at = pivot.Position, r = math.min(t.model:GetExtentsSize().X, t.model:GetExtentsSize().Y) / 2 }
				end
			end
			if os.clock() - clock > 0.012 then
				task.wait()
				if f and f.over then s.model:Destroy() return nil end
				clock = os.clock()
			end
		end
		if #s.P == 0 then return nil end
		local mid = V3((lo.X + hi.X) / 2, lo.Y, (lo.Z + hi.Z) / 2)
		s.half, s.high = (hi - lo) / 2, hi.Y - lo.Y
		s.reach = math.sqrt(s.half.X ^ 2 + s.half.Z ^ 2) -- (how far it goes out when it turns)
		local order = {}
		for i, h in ipairs(s.H) do s.H[i], order[i] = h - mid, i end
		for _, l in ipairs({ s.wheels, s.props, engines }) do for _, w in ipairs(l) do w.at = w.at - mid end end
		table.sort(order, function(a, b)
			local p, q = s.H[a].Position, s.H[b].Position
			local x, y = math.floor(p.Y / 2) * 1e4 + p.Z + s.R[a] * 9, math.floor(q.Y / 2) * 1e4 + q.Z + s.R[b] * 9
			if x ~= y then return x < y end
			return a < b
		end)
		for n, i in ipairs(order) do s.O[i] = (n - 1) / #order end
		-- fire behind the engines, eight at most: the ones furthest back
		table.sort(engines, function(a, b) return a.at.Z > b.at.Z end)
		for i = 1, math.min(8, #engines) do
			local e, r = engines[i], math.clamp(engines[i].r, 0.5, 2.2)
			for k = 1, 2 do
				local p = new("Part", { Anchored = true, CanCollide = false, CanQuery = false, CanTouch = false, CastShadow = false, Material = Enum.Material.Neon, Shape = Enum.PartType.Ball,
					Color = k == 1 and Color3.fromRGB(120, 205, 255) or Color3.fromRGB(255, 255, 255), Transparency = k == 1 and 0.35 or 0, Size = V3(1, 1, 1), CFrame = AWAY }, s.model)
				new("SpecialMesh", { MeshType = Enum.MeshType.Sphere, Scale = V3(r * (k == 1 and 1.5 or 0.8), r * (k == 1 and 1.5 or 0.8), 6) }, p)
				s.flames[#s.flames + 1] = { p = p, at = e.at, r = r, k = k, long = k == 1 and 7 or 3.4 }
			end
		end
		s.model.Parent = f and f.world or workspace
		return s
	end

	-- Puts a build where it is at this moment. `cf`: the middle of its underside, looking the way it goes. `o`:
	-- grow = how much of it has come together (0..1), from = where the blocks come from (a function of the part's number and what is left of its way),
	-- burst = how far it is blown up, roll = studs its wheels have rolled, spin = how far its propellers have turned, fire = how hard its engines burn.
	function FIX.filmPut(s, cf, o)
		o = o or {}
		local P, H, to, n = s.P, s.H, s.to, #s.P
		local grow, burst = o.grow or 1, o.burst or 0
		if grow < 1 then
			local tail = o.tail or 0.22
			for i = 1, n do
				local k = math.clamp((grow * (1 + tail) - s.O[i]) / tail, 0, 1)
				to[i] = k >= 1 and cf * H[i] or k <= 0 and AWAY or o.from(i, 1 - k, cf * H[i])
			end
		elseif burst > 0 then
			local core = V3(0, s.high * 0.42, 0)
			for i = 1, n do
				local h, r = H[i], s.R[i]
				local way = h.Position - core
				local far = burst * (0.55 + 0.9 * r)
				to[i] = cf * CF(core + way * (1 + far * 1.2) + way.Unit * far * 9 + V3(0, far * 34 * (r * 5 % 1), 0)) * h.Rotation * CFrame.Angles(far * (r - 0.5) * 3.4, far * (r * 7 % 1 - 0.5) * 3.4, far * (r * 3 % 1 - 0.5) * 2)
			end
		else
			for i = 1, n do to[i] = cf * H[i] end
			for _, l in ipairs({ s.wheels, s.props }) do
				for _, w in ipairs(l) do
					local a = l == s.props and (o.spin or 0) or -(w.axis.X >= 0 and 1 or -1) * (o.roll or 0) / math.max(0.4, w.r)
					if a ~= 0 then
						local c = cf * CF(w.at) * CFrame.fromAxisAngle(w.axis, a % (2 * math.pi)) * CF(-w.at)
						for i = w.a, w.b do to[i] = c * H[i] end
					end
				end
			end
		end
		workspace:BulkMoveTo(P, to, Enum.BulkMoveMode.FireCFrameChanged)
		local fire = burst == 0 and grow >= 1 and o.fire or 0
		for i, e in ipairs(s.flames) do
			if fire > 0 then
				local long = e.long * fire * (0.8 + 0.35 * math.noise((o.spin or 0) * 1.7 + i * 3.1, i))
				local m = e.p:FindFirstChildOfClass("SpecialMesh")
				m.Scale = V3(m.Scale.X, m.Scale.Y, long)
				e.p.CFrame = cf * CF(e.at + V3(0, 0, e.r + long * 0.42))
			elseif e.p.CFrame.Y < 20000 then
				e.p.CFrame = AWAY
			end
		end
		s.out = false
	end
	function FIX.filmHide(s)
		if s.out then return end
		s.out = true
		local to = s.to
		for i = 1, #s.P do to[i] = AWAY end
		workspace:BulkMoveTo(s.P, to, Enum.BulkMoveMode.FireCFrameChanged)
		for _, e in ipairs(s.flames) do e.p.CFrame = AWAY end
	end
	-- Paint: `at` (0..1) of it, from the nose to the tail, has its colors; the rest is white like a fresh block. What the brush touches glows for a moment.
	function FIX.filmPaint(s, at)
		local z0, z1 = -s.half.Z - 2, s.half.Z + 2
		local edge = mix(z0, z1, at)
		for i, p in ipairs(s.P) do
			local z = s.H[i].Position.Z
			local want = at >= 1 and 1 or z > edge and 0 or z > edge - 3.5 and 2 or 1
			if s.S[i] ~= want then
				s.S[i] = want
				p.Color = want == 1 and s.C[i] or want == 2 and rgb(TRACE) or Color3.fromRGB(242, 243, 243)
				if want == 2 then
					s.mat = s.mat or {}
					s.mat[i] = s.mat[i] or p.Material
					p.Material = Enum.Material.Neon
				elseif s.mat and s.mat[i] then
					p.Material = s.mat[i]
				end
			end
		end
		return edge
	end

	---- the places (measured on 7632; the ground is looked up again when it plays)
	local PLACE = {
		runway = V3(-2398, 26, -1083), -- the middle of it; it goes along z, 1440 long and 82 wide
		snow = V3(-3400, -2, 1000), -- a flat field, 280 wide and 900 long
		canyon = V3(80, 101, -920),
		ice = V3(740, -43.6, 1180), -- the frozen shore; the sea begins to the east of it
		sea = V3(1700, -44, 700),
		flats = V3(1040, -40, -1160),
	}
	local function ground(f, x, z, y)
		local h = workspace:Raycast(V3(x, 300, z), V3(0, -700, 0), f.rays)
		return h and h.Position.Y or y
	end

	---- the light
	local LOOK = {
		gold = { ClockTime = 17.5, amb = 0x706268, air = { 0.34, 0.15, 1.9, 0.5, 0xFFD0A8, 0xE28054 }, grade = { 0.02, 0.16, 0.05, 0xFFF2E4 }, bloom = { 0.75, 40, 1.7 } },
		dawn = { ClockTime = 6.55, amb = 0x6A6680, air = { 0.36, 0.2, 2.2, 0.35, 0xFFC4C8, 0x8F7FD0 }, grade = { 0.02, 0.16, 0.08, 0xFFF0F6 }, bloom = { 0.75, 40, 1.7 } },
		noon = { ClockTime = 14.6, amb = 0x7E8794, air = { 0.27, 0.1, 0.8, 0.1, 0xC6DDF2, 0x9DB9D6 }, grade = { 0.0, 0.15, 0.1, 0xFFFFFF }, bloom = { 0.45, 32, 2.1 } },
		dusk = { ClockTime = 18.12, amb = 0x54486E, air = { 0.38, 0.1, 2.4, 0.4, 0xC08CC0, 0xFF7A4E }, grade = { 0.03, 0.2, 0.1, 0xF4E6FF }, bloom = { 0.9, 42, 1.75 } },
		night = { ClockTime = 0.4, amb = 0x2C3A5C, air = { 0.3, 0.1, 1.2, 0, 0x5C7AB4, 0x1A2A50 }, grade = { 0.05, 0.2, 0.1, 0xE6EEFF }, bloom = { 1.2, 46, 1.0 } },
	}
	local function set(f, o, key, value)
		if not o then return end
		local t = f.undo[o]
		if not t then
			t = {}
			f.undo[o] = t
		end
		if t[key] == nil then t[key] = { o[key] } end
		if o[key] ~= value then o[key] = value end
	end
	local Lighting = game:GetService("Lighting")
	local function light(f, name)
		-- (the game sets its own time now and then: that one is given back later)
		if f.clock and math.abs(Lighting.ClockTime - f.clock) > 0.02 then
			f.undo[Lighting].ClockTime[1] = Lighting.ClockTime
			Lighting.ClockTime = f.clock
		end
		if f.lit == name then return end
		f.lit = name
		local l, L = LOOK[name], Lighting
		local air, grade, bloom = L:FindFirstChildOfClass("Atmosphere"), L:FindFirstChildOfClass("ColorCorrectionEffect"), L:FindFirstChildOfClass("BloomEffect")
		set(f, L, "ClockTime", l.ClockTime)
		f.clock = L.ClockTime
		set(f, L, "OutdoorAmbient", rgb(l.amb))
		if air then
			for i, k in ipairs({ "Density", "Offset", "Haze", "Glare" }) do set(f, air, k, l.air[i]) end
			set(f, air, "Color", rgb(l.air[5]))
			set(f, air, "Decay", rgb(l.air[6]))
		end
		if grade then
			for i, k in ipairs({ "Brightness", "Contrast", "Saturation" }) do set(f, grade, k, l.grade[i]) end
			set(f, grade, "TintColor", rgb(l.grade[4]))
		end
		if bloom then for i, k in ipairs({ "Intensity", "Size", "Threshold" }) do set(f, bloom, k, l.bloom[i]) end end
		set(f, L:FindFirstChildOfClass("DepthOfFieldEffect"), "Enabled", false)
	end

	---- the screen
	local function text(parent, str, weight, color, props)
		local o = new("TextLabel", { BackgroundTransparency = 1, Text = str, TextColor3 = rgb(color), TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Center }, nil)
		pcall(function() o.FontFace = Font.new("rbxasset://fonts/families/TitilliumWeb.json", Enum.FontWeight[weight]) end)
		for k, v in pairs(props or {}) do o[k] = v end
		o.Parent = parent
		return o
	end
	function FIX.introMake()
		local f = { share = 0, state = "load", at = 0, undo = {}, off = {}, sets = {} }
		f.gui = new("ScreenGui", { Name = "SkyprintIntro", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 1001, ZIndexBehavior = Enum.ZIndexBehavior.Sibling }, nil)
		-- (a button, so that a click goes here and not into the game)
		f.root = new("TextButton", { Text = "", AutoButtonColor = false, Modal = true, BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.fromScale(1, 1), ClipsDescendants = true }, f.gui)
		-- two dark halves with a yellow line between them: they open on the first word
		f.up = box(f.root, rgb(INK), { Size = UDim2.new(1, 0, 0.5, 1), ZIndex = 10 })
		f.down = box(f.root, rgb(INK), { Size = UDim2.new(1, 0, 0.5, 1), Position = UDim2.fromScale(0, 0.5), ZIndex = 10 })
		f.ruler = box(f.root, rgb(TRACE), { AnchorPoint = MIDDLE, Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(0, 3), ZIndex = 20 })
		f.flash = box(f.root, rgb(0xFFFFFF), { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 8 })
		-- the lettering, bottom left: one big line, and a small one between two measuring lines
		f.words = box(f.root, nil, { Size = UDim2.fromScale(1, 1), ZIndex = 9, Visible = false })
		f.clip = box(f.words, nil, { ClipsDescendants = true })
		f.big = text(f.clip, "", "Heavy", PAPER, { TextYAlignment = Enum.TextYAlignment.Bottom })
		f.small = text(f.words, "", "SemiBold", PAPER, { TextXAlignment = Enum.TextXAlignment.Center })
		f.rules = {}
		for i = 1, 4 do f.rules[i] = box(f.words, rgb(LINE)) end
		-- the word
		f.last = box(f.root, rgb(TRACE), { Size = UDim2.fromScale(1, 1), Visible = false, ZIndex = 15, ClipsDescendants = true })
		f.hint = text(f.root, "Click to skip", "SemiBold", 0xDCD6FA, { TextTransparency = 0.25, TextSize = 20, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -22, 0, 16),
			Size = UDim2.fromOffset(160, 26), TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 30 })
		f.gui.Parent = gui.Parent
		return f
	end
	local function picture(parent, name, props)
		local o = new("ImageLabel", { BackgroundTransparency = 1, BorderSizePixel = 0, Image = env.getcustomasset(FIX.introPath(name)), ScaleType = Enum.ScaleType.Stretch }, nil)
		for k, v in pairs(props or {}) do o[k] = v end
		o.Parent = parent
		return o
	end
	-- The big line `str` and the small one under it, `k` seconds after they came.
	local function say(f, W, H, str, small, k)
		put(f.words, "Visible", str ~= nil)
		if not str then return end
		local s = math.min(H, W * 0.62)
		local size, x, y = math.min(100, math.floor(s * 0.115)), math.floor(W * 0.042), math.floor(H * (small and 0.875 or 0.93))
		put(f.big, "TextSize", size)
		put(f.big, "Text", str)
		f.clip.Position, f.clip.Size = UDim2.fromOffset(x, y - math.floor(size * 1.15)), UDim2.fromOffset(W - x, math.floor(size * 1.15))
		f.big.Size = UDim2.fromScale(1, 1)
		f.big.Position = UDim2.fromScale(0, 1 - out3(math.min(1, k / 0.16)))
		put(f.small, "Visible", small ~= nil)
		for _, r in ipairs(f.rules) do put(r, "Visible", small ~= nil) end
		if small then
			local e, high, wide = out3(between(k, 0.05, 0.3)), math.max(13, math.floor(s * 0.026)), f.big.TextBounds.X
			put(f.small, "TextSize", high)
			put(f.small, "Text", small)
			local line = y + math.floor(s * 0.035)
			local gap = f.small.TextBounds.X / 2 + high * 0.7
			f.small.Position, f.small.Size = UDim2.fromOffset(x, line - high), UDim2.fromOffset(wide, high * 2)
			f.small.TextTransparency = 1 - e
			local arm = math.max(6, wide / 2 - gap) * e
			for i = 1, 2 do
				local left = i == 1
				f.rules[i].Size, f.rules[i].Position = UDim2.fromOffset(arm, 2), UDim2.fromOffset(left and x + wide / 2 - gap - arm or x + wide / 2 + gap, line)
				f.rules[i + 2].Size, f.rules[i + 2].Position = UDim2.fromOffset(2, high), UDim2.fromOffset(left and x + wide / 2 - gap - arm or x + wide / 2 + gap + arm, line - high / 2)
			end
		end
	end

	---- the shots
	local function eye(f, cf, fov)
		if f.ahead then return end
		local cam = workspace.CurrentCamera
		cam.CameraType = Enum.CameraType.Scriptable
		cam.CFrame, cam.Focus = cf, cf * CF(0, 0, -20)
		cam.FieldOfView = fov
	end
	local function shaken(cf, t, much)
		if much <= 0 then return cf end
		local function n(s) return math.noise(t * 11, s, 0.5) * 2 end
		return cf * CFrame.Angles(rad(n(1.3) * much), rad(n(7.7) * much), rad(n(3.1) * much * 0.6))
	end
	-- a camera `far` away at `side` and `height` degrees around `mid`
	local function around(mid, side, height, far, roll)
		local y, p = rad(side), rad(height)
		local from = mid + V3(math.cos(p) * math.sin(y), math.sin(p), math.cos(p) * math.cos(y)) * far
		return CFrame.lookAt(from, mid) * CFrame.Angles(0, 0, rad(roll or 0))
	end
	-- how far away the camera has to be for all of `s`, with a view of `fov` degrees upwards on a screen this wide
	local function fit(f, s, fov, room)
		local tan, r, h = math.tan(rad(fov / 2)), s.reach, s.high / 2
		return math.max((h + r * 0.28) / tan, r / (tan * math.min(f.aspect, 2.1))) * room + r * 0.55
	end
	-- on the ground at x, z, looking `yaw` degrees (0 = -z), the way the ground goes
	local function drive(f, s, x, z, yaw)
		local d = CFrame.Angles(0, rad(yaw), 0).LookVector
		local a, b = ground(f, x + d.X * s.half.Z * 0.6, z + d.Z * s.half.Z * 0.6), ground(f, x - d.X * s.half.Z * 0.6, z - d.Z * s.half.Z * 0.6)
		if not (a and b) then return CF(x, f.floor or 0, z) * CFrame.Angles(0, rad(yaw), 0) end
		return CF(x, (a + b) / 2, z) * CFrame.Angles(0, rad(yaw), 0) * CFrame.Angles(math.atan2(a - b, s.half.Z * 1.2), 0, 0)
	end

	-- Every shot: { from, to, sets = { the builds in it }, look, fn(t from its start, share of it) }. Which side, which place and which light is chance.
	function FIX.filmShots(f)
		local c, rnd, shots = f.cast, f.rnd, {}
		local function add(from, to, s, look, fn) shots[#shots + 1] = { n = #shots + 1, from = from, to = to, s = s, look = look, fn = fn } end
		local function one(...) local l = { ... } return l[rnd:NextInteger(1, #l)] end
		local side = one(-1, 1)

		-- 1: it takes off, right over the camera
		do
			local s, p, sd = c.plane, PLACE.runway, side
			local z0 = p.Z + one(-120, 60, 240)
			local y = ground(f, p.X, z0, p.Y)
			local cam = V3(p.X + sd * (s.half.X * 0.25 + 3), y + 1.7, z0 + 190)
			add(H1, H2, s, one("gold", "dawn"), function(t, k)
				local e = k ^ 1.25
				local pos = V3(p.X, y + 1 + (s.high * 0.5 + 34) * between(k, 0.12, 1) ^ 1.9, z0 - 210 + (440 + s.half.Z) * e)
				local cf = CF(pos) * CFrame.Angles(0, math.pi, 0) * CFrame.Angles(rad(15 * between(k, 0.1, 0.55)), 0, rad(sd * 9 * between(k, 0.35, 1)))
				FIX.filmPut(s, cf, { spin = t * 40, roll = e * 300, fire = 1.3 })
				local see = cf * V3(0, s.high * 0.4, 0)
				local near = 1 - math.min(1, (see - cam).Magnitude / 130)
				eye(f, shaken(CFrame.lookAt(cam, see) * CFrame.Angles(0, 0, rad(-sd * 5)), t, 0.25 + 3.2 * near), mix(44, 78, between(k, 0.35, 0.9)))
			end)
		end

		-- 2: it slides through the snow
		do
			local s, sd = c.car, -side
			local p = one(PLACE.snow, PLACE.ice)
			local x, z = p.X, p.Z + one(-60, 0, 80)
			local function path(t)
				local k = t / (H3 - H2)
				return drive(f, s, x + sd * 26 * (1 - k) ^ 2, z - 70 + 165 * t, 180 + sd * mix(40, 16, k)) * CFrame.Angles(0, 0, rad(sd * 3.5 * (1 - k)))
			end
			add(H2, H3, s, one("noon", "gold", "dawn"), function(t, k)
				local cf = path(t)
				FIX.filmPut(s, cf, { roll = 165 * t, spin = t * 30 })
				local mid = cf.Position + V3(0, s.high * 0.42, 0)
				local c_ = around(mid, -sd * mix(12, 104, both(between(k, -0.25, 1.1))), 4, fit(f, s, 62, 0.6) * mix(1.05, 0.9, k), 0)
				local from = V3(c_.X, math.max(ground(f, c_.X, c_.Z, p.Y) + 1.5, mid.Y - s.high * 0.2), c_.Z)
				eye(f, shaken(CFrame.lookAt(from, mid) * CFrame.Angles(0, 0, rad(sd * mix(10, -4, k))), t, 0.55), 62)
				-- the snow it throws up, from where its wheels were a moment ago
				local P, to = f.snow.P, f.snow.to
				local big = math.clamp(s.half.Z / 9, 0.8, 1.7)
				for i = 1, #P do
					local born = (i - 1) / #P * (H3 - H2 + 0.5) - 0.5
					local age, r1, r2, r3 = t - born, (i * 7919 % 101) / 101, (i * 104729 % 97) / 97, (i * 1299709 % 89) / 89
					if age <= 0 or age > 0.75 then
						to[i] = AWAY
					else
						-- (off the side it slides to, most of it at the back)
						local at = path(born) * V3((r1 < 0.8 and -sd or sd) * 0.8 * s.half.X, 0.4, mix(-0.75, 0.95, math.sqrt(r2)) * s.half.Z)
						local fly = V3(-sd * mix(6, 44, r3), mix(12, 46, r1), mix(60, 130, r3)) * big
						to[i] = CF(at + fly * age + V3(0, -62 * age * age, 0)) * CFrame.Angles(r1 * 6 + age * 5, r2 * 6, r3 * 6)
					end
				end
				workspace:BulkMoveTo(P, to, Enum.BulkMoveMode.FireCFrameChanged)
				f.dust.part.CFrame = cf * CF(0, 0.5, s.half.Z * 0.55)
				for i, e in ipairs(f.dust) do
					e.Parent.Position = V3((i == 1 and -0.8 or 0.8) * s.half.X, 0, 0)
					if not e.Enabled then
						e.Size = NumberSequence.new(1.2 * big, 9 * big)
						e.Enabled = true
						e:Emit(16)
					end
				end
			end)
		end

		-- 3: it puts itself together
		do
			local s, sd = c.rise, side
			local p = one(PLACE.canyon, PLACE.flats, PLACE.snow)
			local y = ground(f, p.X, p.Z, p.Y)
			local cf = CF(p.X, y, p.Z) * CFrame.Angles(0, rad(one(0, 90, 180, 270)), 0)
			local far = fit(f, s, 46, 1.0)
			local spin = sd * 1.9
			add(H3, H4, s, one("gold", "dusk"), function(t, k)
				local g = out3(between(k, 0, 0.93)) * 0.35 + between(k, 0, 0.93) * 0.65
				FIX.filmPut(s, cf, { grow = g, tail = 0.26, from = function(i, left, home)
					local a, h = left * spin * (1 + s.R[i]), home.Position - cf.Position
					local wide = 1 + left * left * (1.1 + s.R[i])
					local x_, z_ = (h.X * math.cos(a) - h.Z * math.sin(a)) * wide, (h.X * math.sin(a) + h.Z * math.cos(a)) * wide
					return CF(cf.X + x_, home.Y + left ^ 1.6 * (40 + 46 * s.R[i]), cf.Z + z_) * home.Rotation * CFrame.Angles(left * 3 * s.R[i], left * 4, left * 2)
				end })
				local mid = V3(p.X, y + s.high * 0.46, p.Z)
				local c_ = around(mid, mix(sd * 118, sd * 62, out3(k)), mix(5, 13, k), far * mix(1.12, 0.9, k), sd * mix(-7, 0, k))
				if c_.Position.Y < y + 1.4 then c_ = CFrame.lookAt(V3(c_.X, y + 1.4, c_.Z), mid) end
				eye(f, shaken(c_, t, 0.3), 46)
			end)
		end

		-- 4: the bass blows one up; it hangs in the air and falls back into place
		do
			local s, sd = c.burst, -side
			local p = PLACE.sea
			local cf = CF(p.X, p.Y + 26, p.Z) * CFrame.Angles(0, rad(one(20, 130, 250)), 0)
			local far = fit(f, s, 52, 0.86)
			add(H4, H5, s, "dusk", function(t, k)
				local a, b = out3(between(t, 0, 0.22)), between(t, H5 - H4 - 0.3, H5 - H4 - 0.02)
				local much = (0.62 * a + 0.16 * between(t, 0.22, H5 - H4 - 0.3)) * (1 - b ^ 2.2)
				FIX.filmPut(s, cf, { burst = math.max(1e-4, much) })
				local core = cf * V3(0, s.high * 0.42, 0)
				local size = s.reach * 0.7 * a * (1 - between(t, 0.06, 0.34))
				f.core.Size = V3(1, 1, 1) * math.max(0.05, size)
				f.core.CFrame, f.core.Transparency = CF(core), 0.15 + 0.85 * between(t, 0.03, 0.3)
				f.glow.Color, f.glow.Brightness = Color3.fromRGB(255, 170, 90), 0.9 * (1 - between(t, 0, 0.45)) ^ 2 + 0.25
				eye(f, shaken(around(core, sd * mix(40, 118, k), mix(-2, 10, k), far * mix(0.82, 1.16, a) * mix(1, 0.94, k), sd * 6), t, 4.5 * (1 - between(t, 0, 0.35)) + 0.2), mix(74, 52, a))
			end)
		end

		-- 5: the brush goes over it
		do
			local s, sd = c.paint, side
			local p = one(PLACE.flats, PLACE.snow, PLACE.canyon)
			local z = p.Z + (p == PLACE.snow and 210 or 0)
			local y = ground(f, p.X, z, p.Y)
			local cf = CF(p.X, y, z) * CFrame.Angles(0, rad(one(0, 180)), 0)
			local far = fit(f, s, 40, 0.95)
			add(H5, H6, s, one("noon", "noon", "dawn"), function(t, k)
				FIX.filmPut(s, cf, {})
				local edge = FIX.filmPaint(s, both(between(k, 0.04, 0.86)))
				local on = k > 0.03 and k < 0.88
				f.brush.Size = V3(s.half.X * 2 + 6, s.high + 5, 0.16)
				f.brush.CFrame = on and cf * CF(0, s.high / 2, edge) or AWAY
				local mid = cf * V3(0, s.high * 0.44, 0)
				local c_ = around(mid, sd * mix(38, 74, k) + (cf.LookVector.Z > 0 and 0 or 180), mix(17, 11, k), far * mix(1.04, 0.92, k), sd * mix(4, -2, k))
				eye(f, shaken(c_, t, 0.25), 40)
			end)
		end

		-- 6: four more, one after the other
		do
			local step = (H7 - H6) / 4
			local who = { c.more[1] or c.rise, c.more[2] or c.car, c.burst, c.plane }
			local where = { { PLACE.ice, "dawn" }, { PLACE.canyon, "noon" }, { PLACE.runway, "night" }, { PLACE.sea, "gold" } }
			for i = 1, 4 do
				local s, p, sd = who[i], where[i][1], i % 2 == 0 and side or -side
				local air = p == PLACE.sea
				local y = air and p.Y + 30 or ground(f, p.X, p.Z, p.Y)
				local cf = CF(p.X, y, p.Z) * CFrame.Angles(air and rad(8) or 0, rad(one(-30, 25, 150, 205)), air and rad(sd * 14) or 0)
				local far = fit(f, s, 44, 0.86)
				add(H6 + (i - 1) * step, H6 + i * step, s, where[i][2], function(t, k)
					FIX.filmPut(s, cf, { spin = t * 40, fire = air and 1.2 or p == PLACE.runway and 1 or 0 })
					if where[i][2] == "night" then
						f.core.Transparency, f.core.CFrame = 1, cf * CF(-sd * s.half.X * 0.5, s.high + 9, -s.half.Z - 8)
						f.glow.Color, f.glow.Brightness = Color3.fromRGB(205, 224, 255), 0.4
					end
					local mid = cf * V3(0, s.high * 0.44, 0)
					local c_ = around(mid, sd * (52 + 16 * out3(k)) + select(2, cf:ToOrientation()) * 57.3 + 180, air and -9 or 8, far * mix(1.16, 0.96, out3(k)), sd * mix(9, 4, k))
					if not air and c_.Position.Y < y + 1.3 then c_ = CFrame.lookAt(V3(c_.X, y + 1.3, c_.Z), mid) end
					eye(f, shaken(c_, t, 0.6 * (1 - k)), 44)
				end)
				shots[#shots].name = s.name
				shots[#shots].count = s.count
			end
		end

		-- 7: the name, in blocks as big as houses, and the plane comes through it
		do
			local s, p, L = c.plane, PLACE.snow, f.letters
			local y = ground(f, p.X, p.Z - 120, p.Y)
			local tan = math.tan(rad(50 / 2))
			-- (they stand on a circle around the camera, so that every one of them looks at it)
			local far = math.max(L.wide / 2 / (math.atan(tan * f.aspect) * 0.88), L.high * 1.5 / tan)
			local cam = V3(p.X, y + 5.5, p.Z - 120 + far)
			local through, over = 0.6, 0.79 -- s after the hit: when it is at the letters, and when it is over the camera
			add(H7, H8, L, one("gold", "dawn"), function(t, k)
				L.put(cam - V3(0, 5.5, 0), far, t, t - through)
				local e = between(t, 0, over) / (through / over)
				local z = e < 1 and mix(-330, 0, e ^ 1.15) or mix(0, far + 6, (e - 1) / (over / through - 1))
				local pos = V3(p.X, y + mix(30, 8, between(e, 0.2, 1.1)), p.Z - 120 + z)
				FIX.filmPut(s, CF(pos) * CFrame.Angles(0, math.pi, 0) * CFrame.Angles(rad(-3), 0, rad(side * mix(50, 0, both(between(e, 0, 1.05))))), { spin = t * 40, fire = 1.5 })
				eye(f, shaken(CFrame.lookAt(cam, V3(p.X, y + L.high * 0.5, p.Z - 120)), t, 0.6 * (1 - between(t, 0, 0.3)) + 3.4 * between(t, through - 0.05, over)), 50 + 9 * between(t, through, over))
			end)
		end
		return shots
	end

	-- SKYPRINT out of yellow blocks, each letter five wide and seven high.
	local FONT = { S = "01111100001000001110000010000111110", K = "10001100101010011000101001001010001", Y = "10001100010101000100001000010000100", P = "11110100011000111110100001000010000",
		R = "11110100011000111110101001001010001", I = "11111001000010000100001000010011111", N = "10001110011110110111100111000110001", T = "11111001000010000100001000010000100" }
	function FIX.filmLetters(f, word)
		local L, cell = { P = {}, X = {}, Y = {}, N = {}, to = {} }, 4
		L.model = new("Model", { Name = "SkyprintFilm" }, nil)
		L.wide, L.high = (#word * 6 - 1) * cell, 7 * cell
		for n = 1, #word do
			for i = 0, 34 do
				if FONT[word:sub(n, n)]:sub(i + 1, i + 1) == "1" then
					L.P[#L.P + 1] = new("Part", { Anchored = true, CanCollide = false, CanQuery = false, CanTouch = false, Material = Enum.Material.SmoothPlastic, Color = rgb(0xFFC93C), TopSurface = Enum.SurfaceType.Smooth,
						BottomSurface = Enum.SurfaceType.Smooth, Size = V3(cell, cell, cell * 1.4), CFrame = AWAY }, L.model)
					L.X[#L.P], L.Y[#L.P], L.N[#L.P] = ((n - 1) * 6 + i % 5 + 0.5) * cell - L.wide / 2, (6.5 - math.floor(i / 5)) * cell, n
				end
			end
		end
		-- They stand `far` around `mid`. t: s since the first one came down (one after the other, with a bounce); hit: s since the plane went through.
		function L.put(mid, far, t, hit)
			for i = 1, #L.P do
				local x, y, a = L.X[i], L.Y[i], L.X[i] / far
				local k = between(t, (L.N[i] - 1) * 0.022, (L.N[i] - 1) * 0.022 + 0.2)
				local up = k < 0.55 and 60 * (1 - (k / 0.55) ^ 2) or 3 * math.sin((k - 0.55) / 0.45 * math.pi)
				local at = CF(mid) * CFrame.Angles(0, -a, 0) * CF(0, y + up, -far)
				local d = math.sqrt(x * x + (y - 14) ^ 2)
				local late = hit - d / 420
				if late > 0 then
					local r1, r2 = (i * 7919 % 101) / 101, (i * 104729 % 97) / 97
					at = at * CF(x / (d + 4) * 95 * late, ((y - 14) / (d + 4) * 70 + 40 * r1) * late - 60 * late * late, mix(60, 210, r2) * late) * CFrame.Angles(late * 9 * r1, late * 8 * (r2 - 0.5), late * 6 * (r1 - 0.5))
				end
				L.to[i] = at
			end
			workspace:BulkMoveTo(L.P, L.to, Enum.BulkMoveMode.FireCFrameChanged)
			L.out = false
		end
		function L.hide()
			if L.out then return end
			L.out = true
			for i = 1, #L.P do L.to[i] = AWAY end
			workspace:BulkMoveTo(L.P, L.to, Enum.BulkMoveMode.FireCFrameChanged)
		end
		L.model.Parent = f.world
		return L
	end

	-- Everything that is in the film. Returns false when there are not enough builds for it.
	function FIX.introLoad(f)
		f.world = new("Folder", { Name = "SkyprintFilm" }, workspace)
		f.rays = RaycastParams.new()
		f.rays.FilterType = Enum.RaycastFilterType.Exclude
		local skip_ = { f.world, workspace.CurrentCamera }
		for _, o in ipairs(workspace:GetChildren()) do
			if o.Name:match(GAME.BUILDS) or o.Name:match(" Aircraft$") or Players:FindFirstChild(o.Name) then skip_[#skip_ + 1] = o end
		end
		f.rays.FilterDescendantsInstances = skip_
		f.word1 = picture(f.last, "word1.png", { ImageColor3 = rgb(INK), AnchorPoint = Vector2.new(1, 0.5) })
		f.word2 = picture(f.last, "word2.png", { ImageColor3 = rgb(INK), AnchorPoint = Vector2.new(0, 0.5) })
		f.sound = new("Sound", { Name = "SkyprintSong", SoundId = env.getcustomasset(FIX.introPath("song.ogg")), Volume = I.VOLUME, Looped = false }, gui)
		-- who plays
		f.rnd = Random.new(f.seed or os.time())
		local list = {}
		for _, s in ipairs(f.only or FIX.libList()) do
			if not tostring(s.name):match("^My plot") and s.source ~= "old script" then list[#list + 1] = s end
		end
		local cast = FIX.filmCast(list, f.rnd)
		if not cast then
			if not FIX.introFiles(nil, I.BUILDS) then return false end
			for name in pairs(I.BUILDS) do
				local s = FIX.decode(readfile(FIX.introPath(name)))
				if s then list[#list + 1] = s end
			end
			cast = FIX.filmCast(list, f.rnd)
			if not cast then return false end
		end
		f.cast = { more = {} }
		for _, part in ipairs({ "plane", "car", "rise", "burst", "paint" }) do
			f.cast[part] = FIX.filmSet(f, cast[part])
			if not f.cast[part] then return false end
			f.sets[#f.sets + 1] = f.cast[part]
			f.share = f.share + 0.09
		end
		for i, s in ipairs(cast.more) do
			f.cast.more[i] = FIX.filmSet(f, s)
			f.sets[#f.sets + 1] = f.cast.more[i]
		end
		f.letters = FIX.filmLetters(f, "SKYPRINT")
		local neon = { Anchored = true, CanCollide = false, CanQuery = false, CanTouch = false, CastShadow = false, Material = Enum.Material.Neon, CFrame = AWAY }
		f.core = new("Part", neon, nil)
		f.core.Shape, f.core.Color, f.core.Parent = Enum.PartType.Ball, Color3.fromRGB(255, 196, 120), f.world
		f.glow = new("PointLight", { Color = Color3.fromRGB(255, 170, 90), Brightness = 0, Range = 60, Shadows = false }, f.core)
		f.brush = new("Part", neon, nil)
		f.brush.Color, f.brush.Transparency, f.brush.Parent = rgb(TRACE), 0.62, f.world
		f.snow = { P = {}, to = {} }
		for i = 1, 240 do
			local size = 0.12 + ((i * 7919 % 101) / 101) ^ 3 * 0.9
			f.snow.P[i] = new("Part", { Anchored = true, CanCollide = false, CanQuery = false, CanTouch = false, CastShadow = false, Material = Enum.Material.SmoothPlastic, Color = Color3.fromRGB(246, 250, 255),
				Transparency = 0.1, Shape = Enum.PartType.Ball, Size = V3(size, size, size), CFrame = AWAY }, f.world)
			f.snow.to[i] = AWAY
		end
		f.dust = { part = new("Part", { Anchored = true, CanCollide = false, CanQuery = false, CanTouch = false, Transparency = 1, Size = V3(1, 1, 1), CFrame = AWAY }, f.world) }
		for i = 1, 2 do
			f.dust[i] = new("ParticleEmitter", { Texture = "rbxasset://textures/particles/smoke_main.dds", Color = ColorSequence.new(Color3.fromRGB(232, 240, 250)), LightEmission = 0,
				LightInfluence = 1, Transparency = NumberSequence.new(0.55, 1), Lifetime = NumberRange.new(0.35, 0.8), Rate = 110, Speed = NumberRange.new(14, 34), SpreadAngle = Vector2.new(38, 38),
				Acceleration = V3(0, -22, 0), Drag = 1.5, Rotation = NumberRange.new(0, 360), RotSpeed = NumberRange.new(-90, 90), Enabled = false }, new("Attachment", {}, f.dust.part))
		end
		for _, s in ipairs(f.sets) do s.out = true end
		local size = f.root.AbsoluteSize
		f.aspect = math.max(1, size.X) / math.max(1, size.Y)
		f.shots = FIX.filmShots(f)
		return true
	end

	-- Takes away what belongs to a single shot.
	function FIX.filmClear(f)
		f.core.CFrame, f.brush.CFrame, f.glow.Brightness = AWAY, AWAY, 0
		for i = 1, #f.snow.P do f.snow.to[i] = AWAY end
		workspace:BulkMoveTo(f.snow.P, f.snow.to, Enum.BulkMoveMode.FireCFrameChanged)
		for _, e in ipairs(f.dust) do
			e.Enabled = false
			e:Clear()
		end
	end

	-- The game's own screens go away for the film.
	function FIX.introScreens(f)
		for _, root in ipairs({ lp:FindFirstChildOfClass("PlayerGui"), game:GetService("CoreGui"), type(gethui) == "function" and gethui() or nil }) do
			for _, g in ipairs(root:GetDescendants()) do
				if g:IsA("LayerCollector") and not g:IsA("SurfaceGui") and not g:IsA("BillboardGui") and g ~= f.gui and g ~= gui and g.Enabled then
					if pcall(function() g.Enabled = false end) then f.off[#f.off + 1] = g end
				end
			end
		end
	end
	-- Puts everything back: the camera, the light, the screens; and takes the copies out.
	function FIX.introBack(f)
		if f.backed then return end
		f.backed = true
		local cam = workspace.CurrentCamera
		for _, g in ipairs(f.off) do pcall(function() g.Enabled = true end) end
		for o, t in pairs(f.undo) do
			for k, v in pairs(t) do pcall(function() o[k] = v[1] end) end
		end
		if f.camera then
			pcall(function()
				cam.CFrame = f.camera.cf -- (the game's camera goes on from where it looks)
				cam.CameraType, cam.CameraSubject, cam.FieldOfView = f.camera.type, f.camera.subject, f.camera.fov
			end)
		end
		if f.world then pcall(function() f.world:Destroy() end) end
	end

	-- The moment `t` of the film.
	function FIX.introAt(f, t)
		local size = f.root.AbsoluteSize
		local W, H = math.max(1, size.X), math.max(1, size.Y)
		-- the yellow line, and the two halves it opens
		local wide = t < H1 and math.max(f.share0 or 0, out3(between(t, 0.04, 0.42))) or 0
		put(f.ruler, "Visible", wide > 0)
		if wide > 0 then f.ruler.Size = UDim2.new(wide, 0, 0, 3) end
		local open = both(between(t, H1 - 0.02, H1 + 0.2))
		put(f.up, "Visible", open < 1)
		put(f.down, "Visible", open < 1)
		if open < 1 then
			f.up.Position = UDim2.fromScale(0, -0.5 * open)
			f.down.Position = UDim2.fromScale(0, 0.5 + 0.5 * open)
		end
		put(f.hint, "Visible", t < H7)
		-- the shot
		local now
		for _, s in ipairs(f.shots) do
			if t >= s.from and t < s.to then now = s end
		end
		if t >= H8 then now = f.shots[#f.shots] elseif not now then now = f.shots[1] end
		if now ~= f.now then
			f.now = now
			for _, s in ipairs(f.sets) do if s ~= now.s and not (now.s == f.letters and s == f.cast.plane) then FIX.filmHide(s) end end
			if now.s ~= f.letters then f.letters.hide() end
			if now.s ~= f.cast.car then FIX.filmClear(f) end -- (the snow is flying already)
		end
		light(f, now.look)
		local at = math.clamp(t, now.from, now.to)
		now.fn(at - now.from, between(at, now.from, now.to))
		-- (the game needs a moment to show what comes from far away, so the next build is put in its place just before the cut)
		local nxt = f.shots[now.n + 1]
		if nxt and t > now.to - 0.09 and nxt.s ~= now.s and nxt.s ~= f.letters then
			f.ahead = true
			nxt.fn(0, 0)
			f.ahead = nil
		end
		-- the words
		if t >= H3 and t < H4 then
			say(f, W, H, "Every block.", ("%s of %s"):format(FIX.commas(math.floor(now.s.count * between(t, H3, H4 - 0.07) ^ 0.8 + 0.5)), FIX.commas(now.s.count)), t - H3)
		elseif t >= H5 and t < H6 then
			say(f, W, H, "Every color.", "painted for you", t - H5)
		elseif t >= H6 and t < H7 then
			say(f, W, H, "Any build.", ("%s blocks"):format(FIX.commas(now.count or 0)), t - H6)
		else
			say(f, W, H, nil)
		end
		-- a flash on the hits
		local white = 0
		for i, h in ipairs(I.HIT) do
			if i > 1 and i < 8 and t >= h and t < h + 0.16 then white = (i == 4 and 0.85 or 0.4) * (1 - (t - h) / 0.16) ^ 1.6 end
		end
		put(f.flash, "BackgroundTransparency", 1 - white)
		-- the plane fills the screen, and the screen is the yellow sheet with the word on it
		local cover = both(between(t, H8 - 0.13, H8 - 0.02))
		put(f.last, "Visible", cover > 0)
		if cover > 0 then
			f.last.Position, f.last.Size = UDim2.fromScale(0, 0.5 - cover / 2), UDim2.fromScale(1, cover)
			local wide2 = math.min(0.79 * W, 1.9 * H) * (1 + 0.1 * (1 - out3(between(t, H8 - 0.12, H8 + 0.05))))
			f.wordWide = wide2
			for _, o in ipairs({ f.word1, f.word2 }) do
				o.Position, o.Size = UDim2.new(0.5, 0, 0.5, H * 0.02), UDim2.fromOffset(wide2 / 2, wide2 * 503 / 2048)
			end
		end
	end

	-- The last picture shrinks into the window: the yellow sheet becomes the window, the word its name in the corner. k = 0..1.
	function FIX.introLeave(f, k)
		local win, name = FIX.ui.win, FIX.ui.nameTag
		local size, zero = f.root.AbsoluteSize, f.root.AbsolutePosition
		local W, H, e = size.X, size.Y, both(math.min(1, k))
		if not (win and name and win.Visible) then -- (no window to become)
			f.last.BackgroundTransparency, f.word1.ImageTransparency, f.word2.ImageTransparency = k, k, k
			return
		end
		local to, wide = win.AbsolutePosition - zero, win.AbsoluteSize
		local x, y, w, h = mix(0, to.X, e), mix(0, to.Y, e), mix(W, wide.X, e), mix(H, wide.Y, e)
		f.last.Position, f.last.Size = UDim2.fromOffset(x, y), UDim2.fromOffset(w, h)
		-- (it stays yellow until the end: halfway the two colours only make mud)
		local turn = between(k, 0.8, 1)
		f.last.BackgroundColor3 = rgb(TRACE):Lerp(rgb(INK), turn)
		local color = rgb(INK):Lerp(rgb(PAPER), turn)
		-- (the letters of the name in the window: where they start and how wide they are)
		local tag, letters = name.AbsolutePosition - zero, name.TextBounds.X
		local now = mix(f.wordWide or 0.79 * W, letters, e)
		local cx, cy = mix(W / 2, tag.X + letters / 2, e) - x, mix(H * 0.52, tag.Y + name.AbsoluteSize.Y * 0.57, e) - y
		for _, o in ipairs({ f.word1, f.word2 }) do
			o.ImageColor3, o.Position, o.Size = color, UDim2.fromOffset(cx, cy), UDim2.fromOffset(now / 2, now * 503 / 2048)
		end
	end

	---- playing it
	function FIX.introCan() return type(env.getcustomasset) == "function" and FIX.canSave() end
	-- The song goes on behind the window until it has faded out; after a skip it is gone in a moment.
	function FIX.introSong(f, quick)
		local s = f.sound
		if not s then return end
		task.spawn(function()
			local t0, v = os.clock(), s.Volume
			while s.Parent and not FIX.dead and (quick and os.clock() - t0 < 0.5 or not quick and s.IsPlaying and os.clock() - t0 < I.SONG) do
				if quick then s.Volume = v * math.max(0, 1 - (os.clock() - t0) / 0.45) end
				task.wait()
			end
			pcall(function() s:Destroy() end)
		end)
	end
	function FIX.introStop(f)
		f = f or FIX.introNow
		if not f or f.over then return end
		f.over = true
		pcall(function() RunService:UnbindFromRenderStep("SkyprintFilm") end)
		if f.click then f.click:Disconnect() end
		pcall(FIX.introBack, f)
		pcall(function() if gui then gui.Enabled = true end end)
		pcall(FIX.introSong, f, f.skip or f.err or f.state ~= "leave")
		pcall(function() f.gui:Destroy() end)
		if FIX.introNow == f then FIX.introNow = nil end
	end

	-- Plays it, once each time you join (`again`: right now, whatever the switch says). Returns false when it does not play.
	function FIX.intro(again)
		if FIX.introNow or not FIX.introCan() then return false end
		if not again and (FIX.settings.intro == false or env.__PC_INTRO_SEEN) then return false end
		-- (in a plane or in the middle of a run your screen is left alone)
		local hum = lp.Character and lp.Character:FindFirstChildOfClass("Humanoid")
		if running or (hum and hum.SeatPart) then return false end
		env.__PC_INTRO_SEEN = true
		local f = FIX.introMake()
		FIX.introNow = f
		gui.Enabled = false
		local function guard(fn) -- (whatever goes wrong, the window opens)
			return function(...)
				if f.over then return end
				keepIdentity()
				local ok, err = pcall(fn, ...)
				if not ok then
					warn("[skyprint] intro: " .. tostring(err))
					f.err = tostring(err)
					FIX.introStop(f)
				end
			end
		end
		f.click = f.root.MouseButton1Down:Connect(function() f.skip = true end)
		local shown = 0
		RunService:BindToRenderStep("SkyprintFilm", Enum.RenderPriority.Last.Value + 10, guard(function()
			local now = os.clock()
			if FIX.dead then return FIX.introStop(f) end
			if f.state == "load" then
				-- the yellow line grows with what has come
				shown = shown + (math.min(1, f.share) * 0.42 - shown) * 0.2
				f.ruler.Size = UDim2.new(shown, 0, 0, 3)
				f.share0 = shown
				if f.skip then FIX.introStop(f) end
			elseif f.state == "warm" then
				-- every place once, behind the dark halves: so the game has it ready when the film gets there
				local s = f.shots[math.floor(f.warm / 3) + 1]
				if s then
					if f.warm % 3 == 0 then light(f, s.look) end
					s.fn((s.to - s.from) * 0.5, 0.5)
					f.warm = f.warm + 1
				else
					for _, b in ipairs(f.sets) do FIX.filmHide(b) end
					f.letters.hide()
					FIX.filmPaint(f.cast.paint, 0)
					FIX.filmClear(f)
					f.now = nil
					f.asked, f.state = now, "play"
					f.sound:Play()
				end
				if f.skip then FIX.introStop(f) end
			elseif f.state == "play" then
				local heard = f.sound.TimePosition
				if not f.from then
					if heard <= 0 and now - f.asked < 0.7 then return end -- (the sound is on its way)
					f.from = now - heard
				elseif heard > 0 and f.sound.IsPlaying then
					local off = heard - (now - f.from)
					f.from = f.from - (math.abs(off) > 0.09 and off or off * 0.08) -- (the picture follows the sound, without jumping)
				end
				f.at = now - f.from
				f.frames, f.worst = (f.frames or 0) + 1, math.max(f.worst or 0, f.last_ and now - f.last_ or 0)
				f.last_ = now
				if f.skip then return FIX.introStop(f) end
				if f.at >= I.END then
					FIX.introAt(f, I.END)
					f.state, f.left = "leave", now
					FIX.introBack(f) -- (the yellow sheet covers everything: the game comes back behind it)
					return
				end
				FIX.introAt(f, math.max(0, f.at))
			elseif f.state == "leave" then
				local k = (now - f.left) / I.LEAVE
				FIX.introLeave(f, math.min(k, 1))
				if k >= 1 then
					-- the window is under it now: it fades away over it
					gui.Enabled = true
					local fade = math.min(1, (k - 1) * I.LEAVE / 0.18)
					f.last.BackgroundTransparency, f.word1.ImageTransparency, f.word2.ImageTransparency = fade, fade, fade
					if fade >= 1 then FIX.introStop(f) end
				end
			end
		end))
		task.spawn(guard(function()
			if not FIX.introFiles(function(share) f.share = share * 0.5 end) then return FIX.introStop(f) end
			if f.over then return end
			if not FIX.introLoad(f) then return FIX.introStop(f) end
			if f.over then return end
			local list, done = { f.sound, f.word1, f.word2 }, false
			task.spawn(function()
				pcall(function() game:GetService("ContentProvider"):PreloadAsync(list) end)
				done = true
			end)
			local t0 = os.clock()
			while not done and os.clock() - t0 < 2 do task.wait() end
			if f.over then return end
			local cam = workspace.CurrentCamera
			f.camera = { type = cam.CameraType, subject = cam.CameraSubject, fov = cam.FieldOfView, cf = cam.CFrame }
			FIX.introScreens(f)
			f.share, f.warm, f.state = 1, 0, "warm"
		end))
		task.delay(I.WAIT + 16, function() FIX.introStop(f) end) -- (nothing may keep the window away)
		return true
	end
end
FIX.introSetup()

FIX.on.dismiss = function()
	local job = FIX.pending
	if job then
		job.status = "dismissed"
		FIX.jobWrite(job)
	end
	FIX.pending = nil
	FIX.ui.banner(nil)
end

function FIX.onKey(input, processed)
	local box = UIS:GetFocusedTextBox()
	if box and gui and box:IsDescendantOf(gui) then return end -- typing in the import box
	if not processed and (input.KeyCode == Enum.KeyCode.Insert or input.KeyCode == Enum.KeyCode.RightControl) then
		FIX.ui.toggle()
	end
	if input.KeyCode == Enum.KeyCode.End then cancel = true end
	if input.KeyCode == Enum.KeyCode.PageDown and not paused then skip = true end
	if input.KeyCode == Enum.KeyCode.Home then togglePause() end
end
connect(UIS.InputBegan, FIX.onKey)

-- Roblox disconnects a player after 20 minutes without input, and a long build can take longer than that. When the game
-- reports that you are idle, it is answered the way the usual anti-idle scripts do.
pcall(function()
	local virtualUser = game:GetService("VirtualUser")
	connect(lp.Idled, function()
		pcall(function()
			virtualUser:CaptureController()
			virtualUser:ClickButton2(Vector2.new())
		end)
	end)
end)

---------------------------------------------------------------- builds the script lays out by itself
-- Builds that come from nobody's plot and from no library. They are made up as a saved build (see FIX.restore) and go through the same run, paint
-- and settings as any other:
--   "fill"    a small part that faces up in every cell of the plot, and a block on each of them (for the Microbots, see 82_troll.lua)
--   "dragon"  what the dragon script (Drake All-in-One) has to find on the plot before it can start
--   "letters" the pieces that the words behind you are made of: small parts in four lengths (see 83_letters.lua)
-- Facing up is a small part turned over: it sits at the top of its cell, and the side it holds on with is against the block over it. MEASURED in a picture
-- of a plot filled that way by hand: 2.29 studs over the plot, and 2.28 by the game's block table.
-- PARTS, BONES: small parts and bones of the dragon (its script takes 4,346 small parts, its list says 5,000). ASK: seconds a question stays open.
FIX.make = { PARTS = 5000, BONES = 52, ASK = 15 }
do
	local M, G = FIX.make, CFG.GRID
	local UP = CFrame.new() -- the way the game's models stand
	local OVER = CFrame.fromMatrix(Vector3.zero, Vector3.xAxis, -Vector3.yAxis) -- upside down
	local STAND = CFrame.fromMatrix(Vector3.zero, Vector3.xAxis, -Vector3.zAxis) -- its own back side up, its own top to the front

	-- How the dragon's blocks are set. The rope, the cylinders and the anchored block as in the video of the base. The engine only goes on and off, and on
	-- with 5: the dragon script calls it by that key, and on the game's standard W the flame would come with every step the dragon takes.
	M.ROPE = { Thickness = 0.1, Speed = 80, Restitution = 0, Transparent = true, ["Events/Decrease Length/KeyBind"] = "B", ["Events/Increase Length/KeyBind"] = "N" }
	M.BONE = { ["Size X"] = 0.04, ["Size Y"] = 0.04, ["Size Z"] = 0.04 }
	M.ENGINE = { ["On/Off Only Mode"] = true, ["Events/Increase Power/KeyBind"] = "Five" }
	M.ANCHOR = { Powered = true, Physics = false, ["Strong Physics"] = false, ["Fix Roblox Crash Temp"] = false, ["Bring Connected"] = false,
		["Events/Anchor/KeyBind"] = "Six" }

	-- One plate of every rope hangs in the dragon's body: it gets the color most of its bones have (white plates stick out of the wings).
	M.DARK = { 0x262431, 0x262431 }
	-- What the dragon script can make its fire with. The base has the huge one: in the game's menu that is the Rocket Engine in its third size.
	M.FIRE = { HugeRocketEngine = true, LargeRocketEngine = true, OPRocketEngine = true, RocketEngine = true }

	-- Both layouts are lists of { name, i, j, k = the cell it hangs on (0, 0, 0 = on the ground in the middle), turn, stage, set, cols }. `reach` is the
	-- number of cells from the middle of the plot to its edge.
	function M.fill(reach, n)
		local list, a = {}, -math.floor(math.min(n, 2 * reach + 1) / 2)
		local z = a + math.min(n, 2 * reach + 1) - 1
		for i = a, z do
			for k = a, z do
				list[#list + 1] = { name = "SmallPart", i = i, j = 0, k = k, turn = OVER, stage = 1 }
				list[#list + 1] = { name = "BlockStd", i = i, j = 1, k = k, turn = UP, stage = 2 }
			end
		end
		list[#list + 1] = { name = GAME.SEAT, i = 0, j = 2, k = 0, turn = UP, stage = 3 } -- (a plane needs one to come out)
		return list
	end

	-- The dragon script takes the ropes and the cylinders as they stand and welds them somewhere else, without letting go of what they are attached to. So on
	-- a strip along one side each of them stands on the ground with nothing beside it (the way the base in the video has it). The engine stays where it is,
	-- only its flame goes; it stands on the ground with its nozzle up, so when it burns it pushes down and not away. (It is 3 x 3 cells wide and hangs on the
	-- middle one of the second layer: in 4.9 it was wanted a layer deeper, where no block can go.)
	-- The rest of the plot is for the small parts: facing up on the ground, a floor of blocks on them, and small parts on the floor. That is not enough, so
	-- the farthest cells get a second floor the same way. Four pillars make it one piece with the first (or it would drop onto it when the plane comes out).
	-- The seat, the anchored block and the motor hang in the air over the strip, one behind the other; the motor holds the anchored block with its plate.
	function M.dragon(reach)
		local list, a = {}, -reach
		local function put(name, i, j, k, turn, stage, set, cols)
			list[#list + 1] = { name = name, i = i, j = j, k = k, turn = turn, stage = stage, set = set, cols = cols }
		end
		for b = 1, M.BONES do -- (bone b is the cylinder with the color 0, 0, b)
			local column, row = 2 * math.floor((b - 1) / 13), 2 * ((b - 1) % 13)
			put("Rope", a + column, 0, a + row, OVER, 1, M.ROPE, M.DARK)
			put("SmallCylinder", a + 1 + column, 0, a + 1 + row, UP, 1, M.BONE, { b })
		end
		local x = a + 3
		put("Cylinder", x, 0, a + 29, UP, 1)
		put("HugeRocketEngine", x, 1, a + 34, STAND, 1, M.ENGINE)
		put(GAME.SEAT, x, 3, a + 40, UP, 1)
		put("AnchoredBlockStd", x, 3, a + 41, UP, 1, M.ANCHOR)
		put("MotorBlock", x, 3, a + 42, STAND, 1)
		list.tower = { x, a + 40 } -- (the scaffold under the seat)
		list.strip = a + 8
		local cells = {}
		for i = reach, list.strip + 1, -1 do
			for k = a, reach do cells[#cells + 1] = { i, k } end
		end
		local high = M.PARTS - 2 * #cells
		high = high > 0 and math.min(high + 4, #cells) or 0 -- (a pillar takes the place of one small part)
		for n, c in ipairs(cells) do
			local i, k = c[1], c[2]
			put("SmallPart", i, 0, k, OVER, 1)
			put("BlockStd", i, 1, k, UP, 2)
			if n > high then
				put("SmallPart", i, 2, k, UP, 3)
			else
				if (i == reach or i == reach - 12) and math.abs(k) == reach then
					put("BlockStd", i, 2, k, UP, 3)
				else
					put("SmallPart", i, 2, k, OVER, 3)
				end
				put("BlockStd", i, 3, k, UP, 4)
				put("SmallPart", i, 4, k, UP, 5)
			end
		end
		return list
	end

	-- The lengths of n letter pieces, one after the other, so that any number of them from the front has the right mix. `have` = pieces of each that are there already.
	function M.lengths(n, have)
		local L, got, list, sum = FIX.letters, table.clone(have or { 0, 0, 0, 0 }), {}, 0
		for _, c in ipairs(got) do sum = sum + c end
		for i = 1, n do
			local best, most = 1, -math.huge
			for k, share in ipairs(L.SHARE) do
				local lack = share * (sum + i) - got[k]
				if lack > most + 1e-9 then best, most = k, lack end
			end
			got[best] = got[best] + 1
			list[i] = best
		end
		return list
	end
	-- The pieces for the letters: small parts on the ground with nothing beside them, so that they are loose the moment your plane comes out. They begin in the four corners
	-- of the plot: its middle and the ways out of it stay free the longest. MEASURED: the game welds two long ones together when their ends touch, and a long one to a block
	-- it touches. So every other column stays empty, and so does the ground next to your own blocks. `taken(i, j, k)` = the name of the block in a cell.
	function M.letters(reach, n, taken)
		local list, cells = {}, {}
		local function free(i, k)
			local on = taken(i, 0, k)
			if on then return on == "SmallPart" end -- (a piece from an earlier time)
			if taken(i, 1, k) then return false end
			for _, d in ipairs({ { 1, 0 }, { -1, 0 }, { 0, 1 }, { 0, -1 } }) do
				local by = taken(i + d[1], 0, k + d[2])
				if by and by ~= "SmallPart" then return false end
			end
			return true
		end
		for a = reach, 0, -2 do
			for _, i in ipairs(a > 0 and { a, -a } or { 0 }) do
				for k = -reach, reach do
					if free(i, k) then cells[#cells + 1] = { i, k, math.min(a, math.abs(k)), a + math.abs(k) } end
				end
			end
		end
		table.sort(cells, function(p, q)
			if p[3] ~= q[3] then return p[3] > q[3] end
			if p[4] ~= q[4] then return p[4] > q[4] end
			if p[1] ~= q[1] then return p[1] < q[1] end
			return p[2] < q[2]
		end)
		for c, k in ipairs(M.lengths(math.min(n, #cells))) do
			list[c] = { name = "SmallPart", i = cells[c][1], j = 0, k = cells[c][2], turn = UP, stage = 1, set = FIX.letters.setOf(k) }
		end
		local pieces = #list
		for i = 0, reach do -- (a plane needs a seat to come out; the one you have will do)
			if free(i, 0) and not taken(i, 0, 0) then
				list[#list + 1] = { name = GAME.SEAT, i = i, j = 0, k = 0, turn = UP, stage = 2 }
				break
			end
		end
		return list, pieces
	end
	-- Small parts of yours that could be letter pieces: those without a size (the ones on top first), and those that have the size of one already.
	function M.spare(S)
		local L, plain, have, ready = FIX.letters, {}, {}, {}
		for k = 1, #L.LONG do have[k] = 0 end
		for _, e in ipairs(S and S.entries or {}) do
			if e.name == "SmallPart" then
				local v = {}
				for _, side in ipairs({ "X", "Y", "Z" }) do
					local val = FIX.setVal(e.m, "Size " .. side)
					v[#v + 1] = val and val.Value or 0
				end
				local k = L.kindOf(Vector3.new(v[1], v[2], v[3]) * 2.5)
				if k then
					have[k] = have[k] + 1
					ready[#ready + 1] = { e, k }
				elseif FIX.setEqual(v[1], 0.1) and FIX.setEqual(v[2], 0.1) and FIX.setEqual(v[3], 0.1) then
					plain[#plain + 1] = e
				end
			end
		end
		table.sort(plain, function(a, b)
			local p, q = a.cf.Position, b.cf.Position
			if math.abs(p.Y - q.Y) > 0.5 then return p.Y > q.Y end
			if math.abs(p.X - q.X) > 0.5 then return p.X < q.X end
			return p.Z < q.Z
		end)
		return plain, ready, have
	end
	-- The pieces as a saved build. On a plot that is full, `reuse`: small parts that stand there without a size become the pieces.
	function M.lettersSnap(zone, n, mine, reuse)
		activeZone = zone
		local S = mine and FIX.cellMap(mine) or nil
		local reach = math.floor((math.min(zone.Size.X, zone.Size.Z) / 2 - G / 2) / G + 0.001)
		local records, pieces, color = {}, 0, { FIX.letters.options().color }
		if reuse then
			local plain, ready, have = M.spare(S)
			for _, r in ipairs(ready) do
				if pieces < n then
					pieces = pieces + 1
					records[pieces] = { name = "SmallPart", rel = zone.CFrame:ToObjectSpace(r[1].cf), stage = 1, set = FIX.letters.setOf(r[2]), cols = color }
				end
			end
			for i, k in ipairs(M.lengths(math.max(0, math.min(n - pieces, #plain)), have)) do
				pieces = pieces + 1
				records[pieces] = { name = "SmallPart", rel = zone.CFrame:ToObjectSpace(plain[i].cf), stage = 1, set = FIX.letters.setOf(k), cols = color }
			end
		else
			local list
			list, pieces = M.letters(reach, n, function(i, j, k)
				local e = S and S.cells[FIX.cellKey(i, j, k)]
				return e and e.name or nil
			end)
			for _, p in ipairs(list) do p.cols = p.name == "SmallPart" and color or nil end
			local why
			records, why = M.records(list, zone)
			if not records then return nil, why end
		end
		return { saved = true, made = "letters", name = "Letter pieces", source = "", mode = 0, stamp = os.time(), version = game.PlaceVersion, unknown = 0,
			records = records, count = #records, pieces = pieces, reuse = reuse }
	end

	-- A list of { name, i, j, k, turn, ... } as the blocks of a saved build, or nil and why not.
	function M.records(list, zone)
		local o, records, types = FIX.cellMiddle(zone), {}, FIX.blockTypes()
		for i, p in ipairs(list) do
			local def = types[p.name] and FIX.def(p.name)
			if not def then return nil, ("The game has no block called %s any more, so this cannot be built."):format(p.name) end
			records[i] = { name = p.name, rel = CFrame.new(o + Vector3.new(p.i, p.j, p.k) * G) * p.turn * CFrame.new(def.offset), stage = p.stage, set = p.set,
				cols = p.cols }
		end
		return records
	end

	-- One of them as a saved build for this plot, or nil and why not.
	function M.snap(kind, zone, n)
		local reach = math.floor((math.min(zone.Size.X, zone.Size.Z) / 2 - G / 2) / G + 0.001)
		local list = kind == "dragon" and M.dragon(reach) or M.fill(reach, n or 2 * reach + 1)
		local records, why = M.records(list, zone)
		if not records then return nil, why end
		return { saved = true, made = kind, name = kind == "dragon" and "Dragon base" or "Plot fill", source = "", mode = 0,
			stamp = os.time(), version = game.PlaceVersion, unknown = 0, records = records, count = #records, tower = list.tower,
			strip = list.strip }
	end

	-- Is this cube the scaffold that an earlier run of it left (in the column under the seat)?
	function M.scaffold(snap, m, zone)
		if not snap.tower then return false end
		local p = zone.CFrame:PointToObjectSpace(m:GetPivot().Position)
		return math.floor(p.X / G + 0.5) == snap.tower[1] and math.floor(p.Z / G + 0.5) == snap.tower[2]
	end

	-- Compares it with what stands on your plot (`mine`, nil for an empty one). What has another block of yours in its cell is left out of the build.
	-- Returns { there = how many of its blocks stand, out = how many were left out, others = how many blocks stand that are not part of it, way = how many of
	-- those are in the dragon's way: they touch a rope or a cylinder, or take the place of a block on its strip }.
	function M.fit(snap, zone, mine)
		activeZone = zone -- (the map of the cells is made for it)
		local S = mine and FIX.cellMap(mine) or nil
		local seat = mine and mine:FindFirstChild(GAME.SEAT)
		local r, keep, used, way = { there = 0, out = 0, others = 0, way = 0 }, {}, {}, {}
		for _, rec in ipairs(snap.records) do
			local def, at = FIX.def(rec.name), zone.CFrame * rec.rel
			local cell = at.Position - at:VectorToWorldSpace(def.offset)
			local same, other, fire
			local strip = snap.strip and rec.rel.Position.X / G < snap.strip + 0.5
			local alone = strip and (rec.name == "Rope" or rec.name:find("Cylinder$") ~= nil)
			for _, v in ipairs(S and def.voxels or {}) do
				local spot = cell + at:VectorToWorldSpace(v * G)
				local i, j, k = FIX.cellAt(zone, spot)
				local e = S.cells[FIX.cellKey(i, j, k)]
				if e and e.name == rec.name and (e.cf.Position - at.Position).Magnitude < CFG.POS_TOL then same = e elseif e then other = e end
				fire = fire or e and M.FIRE[rec.name] and M.FIRE[e.name]
				for _, d in ipairs(alone and DIRS or {}) do
					local e2 = S.cells[FIX.cellKey(FIX.cellAt(zone, spot + d * G))]
					if e2 then way[e2] = true end
				end
			end
			if same then
				r.there, used[same] = r.there + 1, true
				keep[#keep + 1] = rec
			elseif rec.name == GAME.SEAT and seat or fire then
				-- (the seat you have will do, and so will the engines that stand where this one goes)
			elseif other then
				r.out = r.out + 1
				if strip then way[other] = true end
			else
				keep[#keep + 1] = rec
			end
		end
		for _, e in ipairs(S and S.entries or {}) do
			if not used[e] and not M.scaffold(snap, e.m, zone) and not (snap.made == "letters" and e.name == GAME.SEAT) then
				r.others = r.others + 1
				if way[e] then r.way = r.way + 1 end
			end
		end
		snap.records, snap.count = keep, #keep
		return r
	end

	-- "about 25 min" for one of them. (`n`: cells along one side of the fill, or how many letter pieces)
	function M.time(kind, n)
		if kind == "letters" then -- (MEASURED: 16 pieces a second get their size)
			local sec = FIX.estimate(n, 8) + n / 16 + 6 + (FIX.letters.options().color ~= FIX.letters.COLORS[1] and n / 20 + 5 or 0)
			return FIX.rangeText(sec, sec)
		end
		local count = kind == "dragon" and M.PARTS * 1.6 or 2 * n * n
		return FIX.rangeText(FIX.estimate(count, 8), FIX.estimate(count, 8))
	end

	-- What is going on, for the panel (and a note in the window). What is about the letters shows next to them.
	function M.say(text, kind, what)
		keepIdentity()
		local where = what == "letters" and FIX.letters or M
		where.status = { text = text, kind = kind }
		if M.look then pcall(M.look) end
		print("[skyprint] " .. text)
		return kind == nil
	end

	-- The dragon script looks through the game's Remotes for something called paintRemote and takes what it lies in for the paint message. So the message
	-- that fast painting found (FIX.paintLearn) gets an empty folder of that name, on this computer only. False when no message is known yet.
	function M.mark()
		local r = FIX.paintRemoteNow()
		if not r then return false end
		for _, d in ipairs(ReplicatedStorage.Remotes:GetDescendants()) do
			if d.Name == "paintRemote" and d.Parent ~= r and d:GetAttribute("Skyprint") then d:Destroy() end -- (it was another one before)
		end
		if not r:FindFirstChild("paintRemote") then
			local mark = Instance.new("Folder")
			mark.Name = "paintRemote"
			mark:SetAttribute("Skyprint", true)
			mark.Parent = r
		end
		return true
	end

	-- Finds the paint message with one click of the game's own brush, on one of the dragon's cylinders. When all of them have their colors, nothing would be
	-- sent, so they are painted once more.
	function M.findPaint(snap)
		FIX.on.paint("fast", false, snap)
		if not cancel and not FIX.paintRemoteNow() then FIX.on.paint("fast", true, snap) end
		return M.mark()
	end

	-- What comes after the dragon's blocks: colors, paint message, settings. Returns what is still missing (a list of texts, empty when all is well), or nil
	-- when it was stopped.
	function M.finish(snap)
		local gaps = {}
		local marked = M.findPaint(snap)
		if cancel then return nil end
		if not marked then gaps[#gaps + 1] = "paint message not found" end
		FIX.on.settings(snap)
		if cancel then return nil end
		local mine = myBuild()
		local anchor, items = FIX.io.prepare(snap, mine)
		if anchor and mine then
			local cylinders, blocks = {}, {}
			for _, j in ipairs((FIX.paintJobs(items, mine))) do cylinders[j.m] = true end
			for _, j in ipairs((FIX.setJobs(items, mine))) do blocks[j.m] = true end
			local function count(t) local n = 0 for _ in pairs(t) do n = n + 1 end return n end
			if next(cylinders) then gaps[#gaps + 1] = plural(count(cylinders), "color") .. " missing" end
			if next(blocks) then gaps[#gaps + 1] = "settings missing on " .. plural(count(blocks), "block") end
		end
		return gaps
	end

	-- Gives the letter pieces their color and their sizes, and says how it went.
	function M.sizes(snap)
		cancel = false -- (from a run that was stopped earlier)
		FIX.on.paint("fast", false, snap)
		if not cancel then FIX.on.settings(snap) end
		if cancel then return M.say("Stopped. Press again to go on, what is done stays.", "warn", "letters") end
		local mine = myBuild()
		local anchor, items = FIX.io.prepare(snap, mine)
		local left = snap.pieces
		if anchor and mine then
			local jobs, tally = FIX.setJobs(items, mine)
			left = #jobs + tally.absent
		end
		if left > 0 then return M.say(("%s of %s have no size yet. Press again to try that once more."):format(plural(left, "piece"), FIX.commas(snap.pieces)), "warn", "letters") end
		return M.say(("%s letter pieces are ready, enough for about %d letters. Spawn your plane and type."):format(FIX.commas(snap.pieces), math.floor(snap.pieces / 6.2)), nil,
			"letters")
	end
	-- The letter pieces for this plot: on free ground, or (after asking) out of the small parts that stand there. nil when it cannot begin yet.
	function M.lettersReady(zone, n)
		local mine = myBuild()
		local snap, why = M.lettersSnap(zone, n, mine)
		if not snap then M.say(why, "bad", "letters") return nil end
		if snap.pieces >= math.min(n, 120) then return snap end
		local plain, ready = M.spare(mine and FIX.cellMap(mine))
		local can = math.min(n, #plain + #ready)
		if can <= snap.pieces then
			if snap.pieces >= 40 then return snap end
			M.say("There is no room for the letter pieces. They need free ground on your plot with nothing next to it.", "warn", "letters")
			return nil
		end
		local asked = M.asked
		M.asked = nil
		if #plain > 0 and #ready < n and not (asked and asked.key == "reuse" .. n and os.clock() - asked.at < M.ASK) then
			M.asked = { key = "reuse" .. n, at = os.clock() }
			M.say(("Your plot is full. Press again, and %s of your %s small parts without a size get one and become letter pieces."):format(FIX.commas(math.min(n - #ready, #plain)),
				FIX.commas(#plain)), "warn", "letters")
			return nil
		end
		return M.lettersSnap(zone, n, mine, true)
	end

	-- Builds one of them. What stands already counts, so another press goes on where the last one stopped. Returns false when it does not start.
	function M.start(kind, n)
		local function say(text, how) return M.say(text, how, kind) end
		if busy or running then return say("Something is still running. Wait until it is done, or stop it with End.", "warn") end
		local zone = findZone(lp.Name)
		if not zone then return say("You have no building plot yet. Claim one first.", "warn") end
		if workspace:FindFirstChild(lp.Name .. " Aircraft") then return say("Your plane is out. Go back to building first.", "warn") end
		local snap, why
		if kind == "letters" then
			snap = M.lettersReady(zone, n)
			if not snap then return false end
		else
			snap, why = M.snap(kind, zone, n)
			if not snap then return say(why, "bad") end
		end
		local fit = M.fit(snap, zone, myBuild())
		if fit.way > 0 then
			return say(("The dragon's ropes, cylinders and engine need space of their own, and in it: %s of yours. Delete that (or clear the plot) and press again."):format(
				plural(fit.way, "block")), "warn")
		end
		local key, asked = kind .. tostring(n), M.asked
		M.asked = nil
		if fit.others > 0 and not snap.reuse and not (asked and asked.key == key and os.clock() - asked.at < M.ASK) then
			M.asked = { key = key, at = os.clock() }
			return say(("Your plot has %s. What is there stays, and this is built around it. Press again to go ahead."):format(plural(fit.others, "other block")), "warn")
		end
		say(fit.there > 0 and ("%s of %s blocks are there already, going on."):format(FIX.commas(fit.there), FIX.commas(snap.count))
			or ("Placing %s blocks."):format(FIX.commas(snap.count)))
		task.spawn(function()
			keepIdentity()
			if kind == "letters" and fit.there == snap.count then return M.sizes(snap) end -- (all of them stand)
			guarded(run)(snap)
			local b = FIX.lastBuild
			if not (b and b.of == snap) then return say(out.Text, "bad") end -- (it did not get as far as the first block)
			local placed = ("%s of %s blocks are placed"):format(FIX.commas(b.built), FIX.commas(b.total))
			if b.reason ~= "Finished" then return say(b.reason .. ". " .. placed .. ". Press again to go on.", "warn") end
			if kind == "letters" then return M.sizes(snap) end
			if kind == "fill" then
				return say((b.built == b.total and "The plot is filled" or placed) .. ". Spawn your plane, switch the microbots on and pick a shape.")
			end
			local gaps = M.finish(snap)
			if not gaps then return say("Stopped. " .. placed .. ". Press again: only colors and settings that are missing are done.", "warn") end
			if b.built < b.total then table.insert(gaps, 1, plural(b.total - b.built, "block") .. " missing") end
			if #gaps > 0 then return say("Not all of the dragon base is there: " .. table.concat(gaps, ", ") .. ". Press again to try that once more.", "warn") end
			say("The dragon base is ready. Start the dragon script, press its 1 and wait until it says Done. Then spawn your plane and press 2 to 5.")
		end)
		return true
	end

	-- Your own dragon script, from the executor's workspace folder.
	M.FILES = { FIX.ROOT .. "/dragon.lua", FIX.ROOT .. "/dragon.txt", "dragon.lua", "dragon.txt" }
	function M.dragonScript()
		if not FIX.canSave() then return nil end
		for _, path in ipairs(M.FILES) do
			local ok, text = pcall(function() return isfile(path) and readfile(path) or nil end)
			if ok and text then return text end
		end
	end
	function M.dragonGo()
		if busy or running then return M.say("Something is still running. Wait until it is done, or stop it with End.", "warn") end
		local text = M.dragonScript()
		if not text then
			return M.say(("Put the dragon script into the folder %s of your executor's workspace, under the name dragon.lua."):format(FIX.ROOT), "warn")
		end
		local go, why = loadstring(text, "=dragon")
		if not go then return M.say("The dragon script does not load: " .. tostring(why), "bad") end
		task.spawn(function()
			keepIdentity()
			if not M.mark() and not workspace:FindFirstChild(lp.Name .. " Aircraft") then -- (the base stands since an earlier visit: the message is looked for again)
				local zone = findZone(lp.Name)
				local snap = zone and M.snap("dragon", zone)
				if snap and myBuild() then
					M.say("Finding the paint message first.")
					M.findPaint(snap)
				end
			end
			local marked = M.mark()
			M.say(marked and "The dragon script is on. Press its 1 and wait until it says Done (about a minute). Then spawn your plane and press 2 to 5." or
				"The dragon script is on, but its button 1 will not work: the paint message is not known. Build the base first.", not marked and "warn" or nil)
			go()
		end)
		return true
	end
end

---------------------------------------------------------------- Microbots
-- The small parts of your spawned plane, let loose and flown in shapes around you. (The first version used Seats.)
-- A part is let go with the message the game's own parachute uses (Remotes.UnanchorWelds, part, "Break"). From then on it is a piece of its own that your
-- game moves, so where it is put here is where everybody sees it. Only parts that nothing holds any more are moved.
-- All plates are click-through and walk-through for you. What you can stand on (Platform, Bridge) is an invisible floor of your own game under the plates:
-- a plate itself would be pushed away by your feet. (In 4.8 there was no floor at all, so you fell through both.)
-- MOST: how many fly (nil = all). TILE: studs from plate to plate in a floor (a small part is 1.5 wide). BATCH: let go in one frame. AGAIN, LATEST: seconds after
-- which a part that is still held is asked for once more, and given up. REACH: most studs a plate flies in a second. LAND: seconds they get to lie down.
FIX.bots = { shape = "swarm", most = 800, TILE = 1.55, BATCH = 60, AGAIN = 3, LATEST = 9, REACH = 700, LAND = 1.3, KINDS = { SmallPart = true, SmallCylinder = true, SmallWedge = true } }
do
	local B = FIX.bots
	local V, GOLD, UP, SOUTH = Vector3.new, 2.399963229728653, Vector3.new(0, 1, 0), Vector3.new(0, 0, 1)
	local cos, sin, sqrt, floor, exp, pi = math.cos, math.sin, math.sqrt, math.floor, math.exp, math.pi

	-- An even spread of n directions over a ball.
	local function ball(n)
		local dirs = {}
		for i = 1, n do
			local y = n > 1 and 1 - (i - 1) / (n - 1) * 2 or 1
			local r, a = sqrt(math.max(0, 1 - y * y)), GOLD * i
			dirs[i] = V(cos(a) * r, y, sin(a) * r)
		end
		return dirs
	end
	local function turned(v, a) -- around the upright axis
		local c, s = cos(a), sin(a)
		return V(v.X * c - v.Z * s, v.Y, v.X * s + v.Z * c)
	end
	-- 0..1, always the same for the same i and k
	local function luck(i, k) return (sin(i * 12.9898 + k * 78.233) * 43758.5453) % 1 end
	-- The radius of a ball that n plates cover.
	function B.shell(n) return math.max(6, sqrt(n * 2.7 / (4 * pi))) end

	-- The shapes. Each is made once for n plates and `c`, what is around you when it begins: { at = your middle, feet, ahead, right (level, one stud long), climb = how
	-- far you look up (0..0.6), ground }. It gives back a function (i, t, c) -> where plate i has to be, which way its flat side faces and (optional) which way its
	-- edge runs, and for some shapes the floor to stand on: a function (c) -> CFrame, size. c is kept up to date, with target = the nearest player and
	-- targets = all of them. The shape is made again when plates come or go; what has to stay where it is then (height, bridge) is kept in c until the next pick.
	B.SHAPES = {
		{ id = "swarm", name = "Swarm", note = "A loose cloud around you.", make = function(n)
			local R, a, w, q, h = 6 + 2 * n ^ (1 / 3), {}, {}, {}, {}
			for i = 1, n do a[i], w[i], q[i], h[i] = luck(i, 1) * 2 * pi, 0.35 + luck(i, 2) * 0.8, 0.45 + 0.55 * sqrt(luck(i, 3)), luck(i, 4) * 2 - 1 end
			return function(i, t, c)
				local at = a[i] + t * w[i]
				local r = R * q[i]
				return c.at + V(cos(at) * r, 5 + R * 0.5 * h[i] + sin(t * 1.7 + a[i] * 3) * 1.5, sin(at) * r), V(cos(at * 2), 0.7, sin(at * 3))
			end
		end },
		{ id = "shield", name = "Shield", note = "A ball of plates with you in the middle.", make = function(n)
			local R, dirs = B.shell(n), ball(n)
			return function(i, t, c)
				local d = turned(dirs[i], t * 0.7)
				return c.at + d * R, d
			end
		end },
		{ id = "tornado", name = "Tornado", note = "A funnel that spins around you.", make = function(n)
			local H = 14 + 1.1 * sqrt(n)
			return function(i, t, c)
				local f = n > 1 and (i - 1) / (n - 1) or 0
				local a, r = i * GOLD + t * (5 - 3 * f), 3 + 0.35 * H * f ^ 1.5
				local out = V(cos(a), 0, sin(a))
				return c.feet + out * r + V(sin(t + f * 4) * f * 3, f * H + 0.3, cos(t * 0.9 + f * 4) * f * 3), out + V(0, -0.5, 0)
			end
		end },
		{ id = "wave", name = "Wave", note = "A wave that rolls ahead of you.", make = function(n)
			local wide = math.ceil(sqrt(n * 2))
			local T = B.TILE * 1.15
			return function(i, t, c)
				local col, row = (i - 1) % wide, floor((i - 1) / wide)
				local s = row * T
				local p = s * 0.26 - t * 3
				local slope = 4 * 0.26 * cos(p)
				return c.feet + c.ahead * (5 + s) + c.right * ((col - (wide - 1) / 2) * T) + V(0, 4.5 + 4 * sin(p), 0), UP - c.ahead * slope, c.right
			end
		end },
		-- Every plate has its place in a square of `side` x `side` and stays where it lies until you have walked too far: then it goes over to the front.
		{ id = "platform", name = "Platform", note = "A floor that goes with you. E up, Q down.", make = function(n, c)
			local side = math.max(1, floor(sqrt(n)))
			local T = B.TILE
			c.height = c.height or c.feet.Y
			return function(i, _, now)
				local k = i - 1
				local a, b, under = k % side, floor(k / side) % side, k >= side * side
				local x, z = now.at.X / T, now.at.Z / T
				return V((a + side * floor((x - a) / side + 0.5)) * T, now.height - (under and 0.5 or 0.13), (b + side * floor((z - b) / side + 0.5)) * T), UP
			end, function(now)
				return CFrame.new(floor(now.at.X / T + 0.5) * T, now.height - 0.5, floor(now.at.Z / T + 0.5) * T), V(side * T, 1, side * T)
			end
		end },
		{ id = "bridge", name = "Bridge", note = "A path from your feet to where you look (look up and it climbs). Pick it again for a new one.", make = function(n, c)
			local wide = math.max(4, math.ceil(n / 140))
			local T, rows = B.TILE, math.ceil(n / wide)
			c.bridge = c.bridge or { dir = (c.ahead + V(0, c.climb, 0)).Unit, right = c.right, from = c.feet - c.ahead * 2 }
			local b = c.bridge
			local dir, right, from = b.dir, b.right, b.from
			local face = right:Cross(dir).Unit
			local long = rows * T
			return function(i, t)
				b.began = b.began or t
				local row, col = floor((i - 1) / wide), (i - 1) % wide
				local s = math.min(row, (t - b.began) * 90) * T -- (it grows ahead: 90 rows a second)
				return from + dir * (s + T / 2) + right * ((col - (wide - 1) / 2) * T) - face * 0.13, face, right
			end, function()
				return CFrame.fromMatrix(from + dir * (long / 2) - face * 0.5, right, face), V(wide * T, 1, long)
			end
		end },
		{ id = "hunt", name = "Hunt", note = "A ball that closes in on the nearest player.", others = true, make = function(n)
			local R, dirs = math.max(4.5, B.shell(n) * 0.55), ball(n)
			return function(i, t, c)
				local d = turned(dirs[i], t * 2.2)
				return c.target.Position + d * (R * (1 + 0.25 * sin(t * 3))), d
			end
		end },
		{ id = "chaos", name = "Chaos", note = "They fly around all other players at once.", others = true, make = function(n)
			local dirs = ball(n)
			return function(i, t, c)
				local who = c.targets[i % #c.targets + 1]
				local d = turned(dirs[i], t * 6 + i)
				return who.Position + who.AssemblyLinearVelocity * 0.15 + d * (4 + 2 * sin(t * 5 + i)), d
			end
		end },
	}
	-- (not on a button: they lie down on the ground around you when they are switched off)
	B.REST = { id = "rest", make = function(n, c)
		local side, T, o = math.ceil(sqrt(n)), B.TILE * 1.1, c.at
		return function(i, _, now)
			local a, b = (i - 1) % side, floor((i - 1) / side)
			return V(o.X + (a - (side - 1) / 2) * T, now.ground + 0.15, o.Z + (b - (side - 1) / 2) * T), UP
		end
	end }
	function B.shapeNamed(id)
		for _, s in ipairs(B.SHAPES) do if s.id == id then return s end end
	end

	-- One step of the flight. `S` = { n, pos, face, cf, lag } (one entry per plate); `at` is the function of the shape. Fills S.cf (where every plate goes)
	-- and S.go (how fast). Every plate follows at its own speed, so that they stream from one shape into the next instead of jumping.
	function B.step(S, at, c, t, dt)
		local pos, face, cf, go, lag = S.pos, S.face, S.cf, S.go, S.lag
		local most, share = B.REACH * dt, {}
		for k = 1, 8 do share[k] = 1 - exp(-(4 + k) * dt) end
		for i = 1, S.n do
			local goal, side, edge = at(i, t, c)
			local d = goal - pos[i]
			local s = share[lag[i]]
			local long = d.Magnitude * s
			d = d * (long > most and s * most / long or s)
			local p = pos[i] + d
			side = side.Unit
			if side:Dot(face[i]) < 0 then side = -side end -- (a plate has two sides that look the same: it turns the short way)
			local u = (face[i] + (side - face[i]) * s).Unit
			-- (without an edge of its own it lies along the axes of the map)
			local x = edge and edge - u * edge:Dot(u) or SOUTH:Cross(u)
			if x.Magnitude < 0.2 then x = UP:Cross(u) end
			pos[i], face[i], go[i] = p, u, d / dt
			cf[i] = CFrame.fromMatrix(p, x.Unit, u)
		end
	end

	-- Nothing holds this part any more. (A joint that is switched off holds nothing, and a NoCollisionConstraint never does.)
	function B.free(part)
		for _, j in ipairs(part:GetJoints()) do
			if not j:IsA("NoCollisionConstraint") and j.Enabled ~= false then return false end
		end
		return true
	end

	function B.plane() return workspace:FindFirstChild(lp.Name .. " Aircraft") end
	-- The small parts of the plane, at most `most` of them. The pieces for the letters come last, and the ones that are up as letters stay there.
	function B.find(plane, most)
		local L = FIX.letters
		local list, pieces, up = {}, {}, L.run and L.run.used or {}
		for _, d in ipairs(plane:GetDescendants()) do
			if d.Name == "SPart" and d:IsA("BasePart") and d.Parent and B.KINDS[d.Parent.Name] and not up[d] then
				if d.Parent.Name == "SmallPart" and L.kindOf(d.Size) then pieces[#pieces + 1] = d else list[#list + 1] = d end
				if most and #list >= most then return list end
			end
		end
		for _, d in ipairs(pieces) do
			if most and #list >= most then break end
			list[#list + 1] = d
		end
		return list
	end

	-- What is around you right now, written into `c`. False while you have no body.
	function B.around(c)
		local char = lp.Character
		local root, hum = char and char:FindFirstChild("HumanoidRootPart"), char and char:FindFirstChildOfClass("Humanoid")
		if not root then return false end
		local look = workspace.CurrentCamera.CFrame.LookVector
		local flat = V(look.X, 0, look.Z)
		c.at, c.seated = root.Position, hum ~= nil and hum.SeatPart ~= nil
		local legs = hum and hum.HipHeight + (hum.RigType == Enum.HumanoidRigType.R6 and 2 or 0) or 2 -- (the old bodies have their legs on top of that)
		c.feet = c.at - V(0, legs + root.Size.Y / 2, 0)
		c.ahead = flat.Magnitude > 0.01 and flat.Unit or c.ahead or V(0, 0, -1)
		c.right = c.ahead:Cross(UP)
		c.climb = math.clamp(look.Y / math.max(flat.Magnitude, 0.01), 0, 0.6)
		c.targets, c.target = {}, nil
		local best = math.huge
		for _, p in ipairs(Players:GetPlayers()) do
			local r = p ~= lp and p.Character and p.Character:FindFirstChild("HumanoidRootPart")
			if r then
				c.targets[#c.targets + 1] = r
				local d = (r.Position - c.at).Magnitude
				if d < best then best, c.target = d, r end
			end
		end
		return true
	end
	function B.groundUnder(c, plane)
		local ray = RaycastParams.new()
		ray.FilterType = Enum.RaycastFilterType.Exclude
		ray.FilterDescendantsInstances = { lp.Character, plane, B.board }
		local hit = workspace:Raycast(c.at, V(0, -2000, 0), ray)
		return hit and hit.Position.Y or c.feet.Y
	end

	-- Starts a shape (`s` = one of B.SHAPES, or B.REST). Shapes that need another player are the swarm while there is none.
	local function begin(R, s)
		if s.others and not R.c.target then s = B.shapeNamed("swarm") end
		R.now, R.n = s, R.S.n
		R.at, R.floor = s.make(math.max(R.S.n, 1), R.c)
	end

	-- The invisible floor for the shapes that have one.
	local function board(R)
		local cf, size
		if R.floor and not R.c.seated then cf, size = R.floor(R.c) end -- (in your plane it would push the plane around)
		if not cf then
			if B.board then B.board.CanCollide = false end
			return
		end
		if not (B.board and B.board.Parent) then
			local p = Instance.new("Part")
			p.Name, p.Anchored, p.Transparency, p.CastShadow, p.CanTouch = "SkyprintFloor", true, 1, false, false
			p.Parent = workspace
			B.board = p
		end
		B.board.Size, B.board.CFrame, B.board.CanCollide = size, cf, true
	end

	local function handBack(R, part)
		local was = R.was[part]
		R.was[part] = nil
		if not (was and part.Parent) then return end
		pcall(function()
			part.AssemblyLinearVelocity = Vector3.zero
			part.CanCollide, part.CanTouch, part.CanQuery = was[1], was[2], was[3]
		end)
	end
	-- A part that has come off joins the flight.
	local function join(R, part)
		local S = R.S
		S.n = S.n + 1
		local i = S.n
		R.was[part] = { part.CanCollide, part.CanTouch, part.CanQuery }
		part.CanCollide, part.CanTouch, part.CanQuery = false, false, false
		S.part[i], S.pos[i], S.face[i], S.lag[i] = part, part.Position, part.CFrame.UpVector, i % 8 + 1
		S.cf[i], S.go[i] = part.CFrame, Vector3.zero
	end
	-- Plates that are gone leave it. So do those that something holds again (a plane that was still being put together when they were let go): moving
	-- one of them would move the whole plane.
	local function sweep(R)
		local S, k = R.S, 0
		for i = 1, S.n do
			local part = S.part[i]
			if part.Parent and B.free(part) then
				k = k + 1
				if k ~= i then S.part[k], S.pos[k], S.face[k], S.lag[k], S.cf[k], S.go[k] = part, S.pos[i], S.face[i], S.lag[i], S.cf[i], S.go[i] end
			else
				handBack(R, part)
				if part.Parent then R.held[#R.held + 1], R.ask[#R.ask + 1], R.askedAt = part, part, nil end
			end
		end
		for i = k + 1, S.n do S.part[i], S.pos[i], S.face[i], S.lag[i], S.cf[i], S.go[i] = nil, nil, nil, nil, nil, nil end
		S.n = k
	end

	-- Asks for the parts that are still held, a few in every frame, and takes over the ones that came off.
	local function letGo(R, now)
		local remotes = ReplicatedStorage:FindFirstChild("Remotes")
		local remote = remotes and remotes:FindFirstChild("UnanchorWelds")
		for _ = 1, B.BATCH do
			local part = R.ask[R.asked + 1]
			if not part then break end
			R.asked = R.asked + 1
			if remote and part.Parent then remote:FireServer(part, "Break") end
			if R.asked == #R.ask then R.askedAt = now end
		end
		if now < R.look then return end
		R.look = now + 0.1
		local held = {}
		for _, part in ipairs(R.held) do
			if part.Parent then
				if B.free(part) then join(R, part) else held[#held + 1] = part end
			end
		end
		R.held = held
		if #held > 0 and R.askedAt then
			if not R.again and now - R.askedAt > B.AGAIN then
				R.again, R.ask, R.asked, R.askedAt = true, held, 0, nil
			elseif R.again and now - R.askedAt > B.LATEST - B.AGAIN then
				R.stuck, R.held = #held, {}
			end
		end
	end

	local function frame(R, dt)
		dt = math.clamp(dt, 1 / 240, 0.1)
		local now = os.clock()
		local S, c = R.S, R.c
		if not R.plane.Parent then return B.off("Your plane is gone, and the microbots with it.", true) end
		if not B.around(c) then return end
		if #R.held > 0 or R.asked < #R.ask then letGo(R, now) end
		if now > R.swept + 0.5 then
			R.swept = now
			sweep(R)
			B.tell()
		end
		if S.n == 0 then
			if #R.held > 0 or R.asked < #R.ask then return end
			return B.off((R.stuck or 0) > 0 and "The game did not let the small parts go. Spawn your plane again and try once more." or "The microbots are gone.", true)
		end
		if R.n ~= S.n or (R.want ~= R.now and not (R.want.others and not c.target)) or (R.now.others and not c.target) then begin(R, R.want) end
		if R.now.id == "platform" then
			-- (up and down with the keys; in your plane it stays under you, and when you fall past it, it catches you)
			local typing = UIS:GetFocusedTextBox() ~= nil
			local move = (not typing and UIS:IsKeyDown(Enum.KeyCode.E) and 1 or 0) - (not typing and UIS:IsKeyDown(Enum.KeyCode.Q) and 1 or 0)
			c.height = c.height + move * 18 * dt
			if c.seated then c.height = c.feet.Y - 2 elseif move == 0 and c.feet.Y < c.height - 6 then c.height = c.feet.Y - 1 end
		end
		B.step(S, R.at, c, now, dt)
		for i = 1, S.n do
			local part = S.part[i]
			part.CFrame = S.cf[i]
			part.AssemblyLinearVelocity = S.go[i] -- (as fast as it really goes: gravity does not add up, and the others see it glide)
		end
		board(R)
		if R.want == B.REST and now > R.restAt then B.off(nil, true) end
	end

	-- How it stands, for the panel.
	function B.tell()
		local R = B.run
		local text
		if not R then
			text = nil
		elseif R.want == B.REST then
			text = "They are landing."
		elseif #R.held > 0 then
			text = ("%s of %s small parts are loose."):format(FIX.commas(R.S.n), FIX.commas(R.S.n + #R.held))
		else
			text = ("%s microbots."):format(FIX.commas(R.S.n)) .. ((R.stuck or 0) > 0 and (" %d small parts would not come off."):format(R.stuck) or "")
		end
		if text then FIX.make.status = { text = text } end
		if FIX.make.look then pcall(FIX.make.look) end
	end

	-- Your game looks after loose parts only near you. This makes it "near" for as long as somebody (`who`: "bots" or "letters") flies some (the dragon script does the same).
	local far = {}
	function B.near(who, on)
		far[who] = on or nil
		pcall(function()
			if not sethiddenproperty then return end
			if on then
				B.reachWas = B.reachWas or (gethiddenproperty and gethiddenproperty(lp, "SimulationRadius")) or nil
				sethiddenproperty(lp, "SimulationRadius", 1e9)
			elseif B.reachWas and not next(far) then
				sethiddenproperty(lp, "SimulationRadius", B.reachWas)
				B.reachWas = nil
			end
		end)
	end

	-- Switches them on. False (and the reason on the panel) when there is nothing to fly.
	function B.on()
		if B.run then
			B.run.want = B.shapeNamed(B.shape) -- (they were just landing)
			B.tell()
			return true
		end
		local plane = B.plane()
		if not plane then return FIX.make.say("Spawn your plane first, the microbots are the small parts on it.", "warn") end
		local parts = B.find(plane, B.most)
		if #parts == 0 then return FIX.make.say("There are no small parts on your plane. Step 1 puts them on your plot.", "warn") end
		local R = { plane = plane, held = {}, ask = {}, asked = 0, look = 0, swept = 0, was = {}, c = {}, n = -1, want = B.shapeNamed(B.shape),
			S = { n = 0, part = {}, pos = {}, face = {}, cf = {}, go = {}, lag = {} } }
		for i, part in ipairs(parts) do
			R.held[i] = part
			if not B.free(part) then R.ask[#R.ask + 1] = part end
		end
		B.run = R
		B.near("bots", true)
		R.conn = RunService.Heartbeat:Connect(function(dt)
			local ok, err = pcall(frame, R, dt)
			if not ok then
				warn("[skyprint] microbots: " .. tostring(err))
				B.off("The microbots stopped: " .. tostring(err), true)
			end
		end)
		conns[#conns + 1] = R.conn
		B.tell()
		return true
	end

	-- Switches them off: they lie down first, then the game has them back. With `now` at once.
	function B.off(why, now)
		local R = B.run
		if not R then return end
		if not now and R.S.n > 0 and R.want ~= B.REST then
			if B.around(R.c) then
				R.c.ground = B.groundUnder(R.c, R.plane)
				R.want, R.restAt = B.REST, os.clock() + B.LAND
				B.tell()
				return
			end
		end
		B.run = nil
		R.conn:Disconnect()
		B.near("bots", false)
		for i = 1, R.S.n do handBack(R, R.S.part[i]) end
		if B.board then B.board:Destroy() end
		B.board = nil
		FIX.make.say(why or "The microbots are off.", why and "warn" or nil)
	end

	function B.pick(id)
		B.shape = id
		local R = B.run
		if R and R.want ~= B.REST then
			R.want, R.n, R.c.height, R.c.bridge = B.shapeNamed(id), -1, nil, nil -- (also the one that is on: a new bridge)
		end
		if FIX.make.look then pcall(FIX.make.look) end
	end
end

---------------------------------------------------------------- the panel
-- A small window of its own: fill the plot, let the small parts fly, pick a shape, the dragon base, and words behind you. It is out of the way while the script builds (the
-- script clicks in the game with your mouse, and must not click in here).
function FIX.trollOff()
	if FIX.trollGui then pcall(function() FIX.trollGui:Destroy() end) end
	FIX.trollGui, FIX.make.look = nil, nil
end

function FIX.trollPanel()
	keepIdentity()
	do -- (the panel of 4.8, from an older load of the script)
		local old = env.AeroTroll
		if type(old) == "table" then
			for _, c in ipairs(old.conns or {}) do pcall(function() c:Disconnect() end) end
			pcall(function() old.gui:Destroy() end)
			env.AeroTroll = nil
		end
	end
	if FIX.trollGui then FIX.trollOff() return false end -- (the button in Options opens and closes it)
	local B, M, K = FIX.bots, FIX.make, FIX.ui.kit
	local C, box, label, button, press, style = K.C, K.box, K.label, K.button, K.press, K.style
	local W, H, X, IN = 324, 828, 18, 288
	local sg = K.new("ScreenGui", { Name = "SkyprintTrolling", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 1001, ZIndexBehavior = Enum.ZIndexBehavior.Sibling }, nil)
	sg.Parent = gethui and gethui() or game:GetService("CoreGui")
	FIX.trollGui = sg
	local win = box(sg, 18, 64, W, H, C.sheet, { Name = "Panel", Active = true })
	K.corner(win, 8)
	K.stroke(win, C.faint, 1)
	local scale = K.new("UIScale", { Name = "Scale", Scale = 1 }, win)
	pcall(function() scale.Scale = FIX.fitScale(FIX.settings.scale, sg.AbsoluteSize.Y, H) end)

	-- head: drag it here, close it there
	local head = box(win, 0, 0, W, 40, nil, { Name = "Head", Active = true })
	label(head, "Trolling panel", X, 10, 200, 17, "heavy")
	press(button(head, "Close", W - 70, 8, 56, 25, 13, "quiet"), function() FIX.trollOff() end)
	local from, origin
	head.InputBegan:Connect(function(io)
		if io.UserInputType == Enum.UserInputType.MouseButton1 or io.UserInputType == Enum.UserInputType.Touch then from, origin = io.Position, win.Position end
	end)
	head.InputEnded:Connect(function(io)
		if io.UserInputType == Enum.UserInputType.MouseButton1 or io.UserInputType == Enum.UserInputType.Touch then from = nil end
	end)
	local drag = UIS.InputChanged:Connect(function(io)
		if from and (io.UserInputType == Enum.UserInputType.MouseMovement or io.UserInputType == Enum.UserInputType.Touch) then
			local d = io.Position - from
			win.Position = UDim2.fromOffset(origin.X.Offset + d.X, origin.Y.Offset + d.Y)
		end
	end)
	sg.Destroying:Connect(function() drag:Disconnect() end)

	local function rule(y) box(win, X, y, IN, 1, C.faint) end
	-- a row of choices; `mark(value)` shows which one is on
	local function row(y, wide, gap, x, list, fn)
		local all = {}
		for i, e in ipairs(list) do
			local b = button(win, e[1], x + (i - 1) * (wide + gap), y, wide, 26, 13, "line")
			all[i] = { b, e[2] }
			press(b, function() fn(e[2]) end)
		end
		return function(value) for _, e in ipairs(all) do style(e[1], e[2] == value and "pick" or "line") end end
	end

	-- 1: the plot
	label(win, "1  Fill your plot", X, 46, IN, 14.5, "semi")
	label(win, "Small parts facing up, with a block on each.", X, 66, IN, 12.5, "regular", C.haze)
	local size = 51
	local time
	local sizeMark
	local function sizeTo(n)
		size = n
		sizeMark(n)
		time.Text = M.time("fill", n)
	end
	sizeMark = row(90, 69, 4, X, { { "10 x 10", 10 }, { "20 x 20", 20 }, { "30 x 30", 30 }, { "All of it", 51 } }, sizeTo)
	press(button(win, "Fill the plot", X, 122, 160, 32, 14.5, "next"), function() M.start("fill", size) end)
	time = label(win, "", X + 172, 128, IN - 172, 13, "regular", C.haze)
	sizeTo(size)
	rule(166)

	-- 2: on and off
	label(win, "2  Spawn your plane, then let them fly", X, 175, IN, 14.5, "semi")
	local power = button(win, "Switch on", X, 199, 112, 32, 14.5, "line")
	press(power, function() if B.run and B.run.want ~= B.REST then B.off() else B.on() end end)
	local mostMark = row(202, 52, 4, X + 124, { { "300", 300 }, { "800", 800 }, { "All", 0 } }, function(n)
		B.most = n > 0 and n or nil
		if M.look then M.look() end
		if B.run then M.say("That counts from the next time you switch them on.") end
	end)
	rule(243)

	-- 3: the shape
	label(win, "3  Pick a shape", X, 252, IN, 14.5, "semi")
	local marks = {}
	for half = 0, 1 do
		local list = {}
		for i = 1, 4 do
			local s = B.SHAPES[half * 4 + i]
			list[i] = { s.name, s.id }
		end
		marks[half + 1] = row(276 + half * 30, 69, 4, X, list, B.pick)
	end
	local note = label(win, "", X, 336, IN, 12.5, "regular", C.haze, { TextWrapped = true, TextTruncate = Enum.TextTruncate.None, TextYAlignment = Enum.TextYAlignment.Top,
		Size = UDim2.fromOffset(IN, 34) })
	rule(376)

	-- the dragon
	label(win, "Dragon base", X, 385, IN, 14.5, "semi")
	label(win, ("What the dragon script needs: %s small parts, %d ropes, %d cylinders in their colors, the huge rocket engine and the rest. Takes %s."):format(
		FIX.commas(M.PARTS), M.BONES, M.BONES, M.time("dragon")), X, 405, IN, 12.5, "regular", C.haze, { TextWrapped = true, TextTruncate = Enum.TextTruncate.None,
		TextYAlignment = Enum.TextYAlignment.Top, Size = UDim2.fromOffset(IN, 50) })
	press(button(win, "Build the base", X, 460, 138, 30, 13.5, "line"), function() M.start("dragon") end)
	press(button(win, "Start dragon script", X + 146, 460, 142, 30, 13.5, "line"), function() M.dragonGo() end)

	-- what is going on
	local say = label(win, "", X, 498, IN, 12.5, "semi", C.haze, { TextWrapped = true, TextTruncate = Enum.TextTruncate.None, TextYAlignment = Enum.TextYAlignment.Top,
		Size = UDim2.fromOffset(IN, 34) })

	-- words behind you (see 83_letters.lua)
	local L = FIX.letters
	rule(542)
	label(win, "Talk with small parts", X, 551, IN, 14.5, "semi")
	local field = box(win, X, 575, 216, 32, C.plum, { Name = "SayField" })
	K.corner(field, 6)
	K.stroke(field, C.faint, 1)
	local tb = K.new("TextBox", { Name = "Words", Text = L.words, PlaceholderText = "Type your words", PlaceholderColor3 = C.line, ClearTextOnFocus = false,
		TextColor3 = C.paper, TextSize = 14, Font = Enum.Font.Gotham, TextXAlignment = Enum.TextXAlignment.Left, BackgroundTransparency = 1, BorderSizePixel = 0,
		ClipsDescendants = true, TextWrapped = false, Position = UDim2.fromOffset(10, 0), Size = UDim2.fromOffset(196, 32) }, field)
	local typed = 0
	tb:GetPropertyChangedSignal("Text"):Connect(function() -- (by itself, a moment after the last key)
		typed = typed + 1
		local now = typed
		task.delay(0.35, function()
			if now ~= typed or FIX.trollGui ~= sg or tb.Text == L.words and L.want then return end
			keepIdentity()
			L.say(tb.Text)
		end)
	end)
	tb.FocusLost:Connect(function(enter)
		if not enter then return end
		typed = typed + 1
		keepIdentity()
		L.say(tb.Text)
	end)
	press(button(win, "Clear", X + 224, 575, 64, 32, 13.5, "line"), function()
		tb.Text = ""
		typed = typed + 1
		L.say("")
	end)
	local talk = label(win, "", X, 612, IN, 12.5, "semi", C.haze, { TextWrapped = true, TextTruncate = Enum.TextTruncate.None, TextYAlignment = Enum.TextYAlignment.Top,
		Size = UDim2.fromOffset(IN, 50) })
	local pieces, piecesTo = 400, nil
	label(win, "Size", X, 672, 84, 13, "regular", C.haze)
	local sizeOf = row(666, 64, 4, X + 88, { { "Small", 0.5 }, { "Normal", 1 }, { "Big", 2 } }, function(v) L.set("size", v) end)
	label(win, "Read it from", X, 702, 84, 13, "regular", C.haze)
	local sideOf = row(696, 98, 4, X + 88, { { "Behind me", false }, { "In front", true } }, function(v) L.set("front", v) end)
	label(win, "Color", X, 732, 84, 13, "regular", C.haze)
	local swatches = {}
	for i, c in ipairs(L.COLORS) do
		local b = K.new("TextButton", { Name = "Color" .. i, Text = "", AutoButtonColor = false, BorderSizePixel = 0, BackgroundColor3 = Color3.fromRGB(FIX.colRGB(c)),
			Position = UDim2.fromOffset(X + 88 + (i - 1) * 25.4, 729), Size = UDim2.fromOffset(22, 22) }, win)
		K.corner(b, 4)
		swatches[i] = { c, K.stroke(b, C.faint, 1) }
		press(b, function()
			L.set("color", c)
			piecesTo(pieces)
		end)
	end
	local enough, piecesOf
	function piecesTo(n)
		pieces = n
		piecesOf(n)
		enough.Text = ("For about %d letters in this color, %s to build."):format(math.floor(n / 62) * 10, M.time("letters", n))
	end
	piecesOf = row(764, 46, 4, X, { { "200", 200 }, { "400", 400 }, { "800", 800 } }, piecesTo)
	press(button(win, "Build letter pieces", X + 154, 762, 134, 30, 13.5, "line"), function() M.start("letters", pieces) end)
	enough = label(win, "", X, 798, IN, 12.5, "regular", C.haze)
	piecesTo(pieces)
	function M.look()
		keepIdentity()
		local on = B.run ~= nil and B.run.want ~= B.REST
		power.Text = on and "Switch off" or "Switch on"
		style(power, on and "pick" or "line")
		mostMark(B.most or 0)
		for _, mark in ipairs(marks) do mark(B.shape) end
		note.Text = B.shapeNamed(B.shape).note
		local o = L.options()
		sizeOf(o.size)
		sideOf(o.front)
		for _, s in ipairs(swatches) do s[2].Color, s[2].Thickness = s[1] == o.color and C.trace or C.faint, s[1] == o.color and 2.5 or 1 end
		local s = M.status
		say.Text = s and s.text or ""
		say.TextColor3 = s and (s.kind == "bad" and C.red or s.kind == "warn" and C.trace) or C.haze
		local t = L.status
		talk.Text = t and t.text or "Type, and it stands behind you for everyone to see."
		talk.TextColor3 = t and (t.kind == "bad" and C.red or t.kind == "warn" and C.trace) or C.haze
	end
	M.look()
	if running then sg.Enabled = false end
	return true
end

do
	local mode = FIX.ui.mode
	FIX.ui.mode = function(on)
		mode(on)
		if FIX.trollGui then FIX.trollGui.Enabled = not on end
	end
end

---------------------------------------------------------------- Letters
-- What you type, written in the air behind you with loose small parts. Everybody sees it, because the parts really are there.
-- Every key has a set of strokes of its own (FONT), and one or two long pieces fill a stroke: a letter takes about six of them, where 4.13 needed a hundred dots.
-- MEASURED on 7632: 800 loose parts cost your game 4 ms of every picture, near you or far away, small or big. Only how many there are counts.
-- The sign hangs on your body and not on your camera: behind your back, over your head, and it turns when you turn.
-- The pieces are small parts in four lengths, FIX.make builds them ("letters"). With none of them on the plane the strokes are dotted with the small parts there are.
-- TALL, THICK, DEEP: studs of a letter of size 1, of a stroke, and of a piece from front to back. LONG: the lengths of the pieces, SHARE: how many there are of each
-- (by how often normal messages need them). GAP, SPACE, LINE, WIDE: studs between two letters, for a space, from line to line, and of the longest line (at size 1).
-- SHORT, EXTRA: how many studs a single piece may be too short or too long for its stroke. BACK, UP: studs behind you and over your middle, SEAT: how much more of
-- both while you sit in your plane. TURN: how quickly it turns with you. CHARS: most characters. DOTS: most small parts when there are no pieces, FEW: with
-- less than that of one size they are left alone (they are part of what you built). COLORS: what the pieces
-- can be painted with when they are built (the first one is how the game makes them).
FIX.letters = { words = "", want = false, TALL = 5, THICK = 0.75, DEEP = 0.375, LONG = { 2.5, 1.75, 1.25, 0.75 }, SHARE = { 0.42, 0.28, 0.23, 0.07 }, GAP = 0.8, SPACE = 2,
	LINE = 7, WIDE = 56, SHORT = 0.17, EXTRA = 0.22, BACK = 4.5, UP = 3.4, SEAT = 6, TURN = 12, CHARS = 120, DOTS = 800, FEW = 60,
	COLORS = { 0xF8F8F8, 0x111111, 0xE8362E, 0xFF8A1F, 0xFFD21E, 0x2FD463, 0x2F7BFF, 0xFF5AC0 } }
do
	local L, B = FIX.letters, FIX.bots
	local V, UP, pi = Vector3.new, Vector3.new(0, 1, 0), math.pi

	-- One line for each key: how wide it is, then its strokes as "from x y to x y" (studs, 0 0 is its lower left corner). A stroke is a bar THICK wide around that line.
	L.FONT = {
		A = "3.8, .45 .1 1.9 4.89, 3.35 .1 1.9 4.89, 1.02 1.45 2.77 1.45",
		B = "3.2, .38 0 .38 5, .6 4.62 2.36 4.62, 2.09 4.73 2.93 3.89, 2.83 4.16 2.83 2.97, 2.93 3.23 2.09 2.39, 2.36 2.5 .6 2.5, 1.93 2.77 2.93 1.77, 2.83 2.03 2.83 .84, 2.93 1.11 2.09 .27, 2.36 .38 .6 .38",
		C = "3.4, 3.29 3.48 2.04 4.73, 2.31 4.62 1.22 4.62, 1.48 4.73 .27 3.52, .38 3.78 .38 1.22, .27 1.48 1.48 .27, 1.22 .38 2.31 .38, 2.04 .27 3.29 1.52",
		D = "3.5, .38 0 .38 5, .6 4.62 2.28 4.62, 2.02 4.73 3.23 3.52, 3.12 3.78 3.12 1.22, 3.23 1.48 2.02 .27, 2.28 .38 .6 .38",
		E = "3.25, .38 0 .38 5, .75 4.62 3.25 4.62, .7 2.5 2.45 2.5, .75 .38 3.25 .38",
		F = "3.25, .38 0 .38 5, .75 4.62 3.25 4.62, .7 2.4 2.45 2.4",
		G = "3.5, 3.39 3.48 2.14 4.73, 2.41 4.62 1.22 4.62, 1.48 4.73 .27 3.52, .38 3.78 .38 1.22, .27 1.48 1.48 .27, 1.22 .38 2.28 .38, 2.02 .27 3.23 1.48, 3.12 1.22 3.12 2.6, 1.9 2.23 3.5 2.23",
		H = "3.5, .38 0 .38 5, 3.12 0 3.12 5, .5 2.5 3 2.5",
		I = ".75, .38 0 .38 5",
		J = "3.1, 2.73 5 2.73 1.22, 2.83 1.48 1.62 .27, 1.88 .38 .79 .38, 1.06 .27 .17 1.15",
		K = "3.5, .38 0 .38 5, .6 1.75 3.1 4.85, 1.35 2.65 3.15 .1",
		L = "3.2, .38 0 .38 5, .7 .38 3.2 .38",
		M = "4.5, .38 0 .38 5, 4.12 0 4.12 5, .4 4.55 2.25 2, 4.1 4.55 2.25 2",
		N = "3.75, .38 0 .38 5, 3.38 0 3.38 5, .5 4.7 3.25 .3",
		O = "3.5, 1.48 4.73 .27 3.52, .38 3.78 .38 1.22, .27 1.48 1.48 .27, 1.22 .38 2.28 .38, 2.02 .27 3.23 1.48, 3.12 1.22 3.12 3.78, 3.23 3.52 2.02 4.73, 2.28 4.62 1.22 4.62",
		P = "3.3, .38 0 .38 5, .6 4.62 2.46 4.62, 2.19 4.73 3.03 3.89, 2.92 4.16 2.92 2.87, 3.03 3.13 2.19 2.29, 2.46 2.4 .6 2.4",
		Q = "3.5, 1.48 4.73 .27 3.52, .38 3.78 .38 1.22, .27 1.48 1.48 .27, 1.22 .38 2.28 .38, 2.02 .27 3.23 1.48, 3.12 1.22 3.12 3.78, 3.23 3.52 2.02 4.73, 2.28 4.62 1.22 4.62, 1.9 1.6 3.45 -.1",
		R = "3.4, .38 0 .38 5, .6 4.62 2.46 4.62, 2.19 4.73 3.03 3.89, 2.92 4.16 2.92 2.87, 3.03 3.13 2.19 2.29, 2.46 2.4 .6 2.4, 1.8 2.35 3.05 .18",
		S = "3.4, 3.18 3.85 2.29 4.73, 2.56 4.62 .84 4.62, 1.11 4.73 .27 3.89, .38 4.16 .38 2.97, .27 3.23 1.11 2.39, .84 2.5 2.56 2.5, 2.29 2.61 3.13 1.77, 3.02 2.03 3.02 .84, 3.13 1.11 2.29 .27, 2.56 .38 .84 .38, 1.11 .27 .22 1.15",
		T = "3.75, 0 4.62 3.75 4.62, 1.88 0 1.88 4.25",
		U = "3.5, .38 5 .38 1.22, .27 1.48 1.48 .27, 1.22 .38 2.28 .38, 2.02 .27 3.23 1.48, 3.12 1.22 3.12 5",
		V = "3.8, .45 4.9 1.9 .11, 3.35 4.9 1.9 .11",
		W = "5.4, .4 4.93 1.6 .07, 5 4.93 3.8 .07, 1.6 .15 2.7 4.25, 3.8 .15 2.7 4.25",
		X = "3.6, .5 .25 3.1 4.75, 3.1 .25 .5 4.75",
		Y = "3.7, .45 4.9 1.85 2.35, 3.25 4.9 1.85 2.35, 1.85 0 1.85 2.5",
		Z = "3.5, 0 4.62 3.5 4.62, 0 .38 3.5 .38, .5 .35 3 4.65",
		["0"] = "3, 1.48 4.73 .27 3.52, .38 3.78 .38 1.22, .27 1.48 1.48 .27, 1.22 .38 1.78 .38, 1.52 .27 2.73 1.48, 2.62 1.22 2.62 3.78, 2.73 3.52 1.52 4.73, 1.78 4.62 1.22 4.62",
		["1"] = "2.5, 1.3 .75 1.3 5, 0 .38 2.5 .38, .25 3.85 1.13 4.73",
		["2"] = "3.35, .11 3.36 1.48 4.73, 1.22 4.62 2.13 4.62, 1.87 4.73 3.08 3.52, 2.98 3.78 2.98 3.05, 3.08 3.31 .5 .55, 0 .38 3.25 .38",
		["3"] = "3.3, .22 3.85 1.11 4.73, .84 4.62 2.46 4.62, 2.19 4.73 3.03 3.89, 2.92 4.16 2.92 2.97, 3.03 3.23 2.19 2.39, 2.46 2.5 1.1 2.5, 2.03 2.77 3.03 1.77, 2.92 2.03 2.92 .84, 3.03 1.11 2.19 .27, 2.46 .38 .84 .38, 1.11 .27 .22 1.15",
		["4"] = "3.5, 2.6 0 2.6 5, 2.6 4.8 .45 1.45, 0 1.35 3.5 1.35",
		["5"] = "3.4, .6 4.62 3.1 4.62, .38 5 .38 2.5, .2 2.88 2.18 2.88, 1.92 2.98 3.13 1.77, 3.02 2.03 3.02 1.22, 3.13 1.48 1.92 .27, 2.18 .38 .84 .38, 1.11 .27 .22 1.15",
		["6"] = "3.5, 3.03 3.85 2.14 4.73, 2.41 4.62 1.22 4.62, 1.48 4.73 .27 3.52, .38 3.78 .38 1.22, .27 1.48 1.48 .27, 1.22 .38 2.28 .38, 2.02 .27 3.23 1.48, 3.12 1.22 3.12 2.03, 3.23 1.77 2.02 2.98, 2.28 2.88 .6 2.88",
		["7"] = "3.4, 0 4.62 3.4 4.62, 3 4.4 1.2 .05",
		["8"] = "3.4, 1.11 4.73 .27 3.89, .38 4.16 .38 2.97, .27 3.23 1.27 2.23, 1.27 2.77 .27 1.77, .38 2.03 .38 .84, .27 1.11 1.11 .27, .84 .38 2.56 .38, 2.29 .27 3.13 1.11, 3.02 .84 3.02 2.03, 3.13 1.77 2.13 2.77, 2.13 2.23 3.13 3.23, 3.02 2.97 3.02 4.16, 3.13 3.89 2.29 4.73, 2.56 4.62 .84 4.62, .9 2.5 2.5 2.5",
		["9"] = "3.5, .47 1.15 1.36 .27, 1.09 .38 2.28 .38, 2.02 .27 3.23 1.48, 3.12 1.22 3.12 3.78, 3.23 3.52 2.02 4.73, 2.28 4.62 1.22 4.62, 1.48 4.73 .27 3.52, .38 3.78 .38 2.97, .27 3.23 1.48 2.02, 1.22 2.12 2.9 2.12",
		["!"] = ".75, .38 1.5 .38 5, .38 0 .38 .75",
		['"'] = "2, .38 3.75 .38 5, 1.62 3.75 1.62 5",
		["#"] = "3.9, 1.2 .1 1.45 4.9, 2.45 .1 2.7 4.9, 0 1.65 3.75 1.65, .15 3.35 3.9 3.35",
		["$"] = "3.25, 3.18 3.85 2.29 4.73, 2.56 4.62 .84 4.62, 1.11 4.73 .27 3.89, .38 4.16 .38 2.97, .27 3.23 1.11 2.39, .84 2.5 2.56 2.5, 2.29 2.61 3.13 1.77, 3.02 2.03 3.02 .84, 3.13 1.11 2.29 .27, 2.56 .38 .84 .38, 1.11 .27 .22 1.15, 1.62 4.85 1.62 5.85, 1.62 .15 1.62 -.85",
		["%"] = "4, 1.15 .14 2.85 4.84, .45 3.6 .45 4.85, 3.55 .15 3.55 1.4",
		["&"] = "4, 3.7 .1 .95 3.4, .95 2.88 .95 4.15, .85 3.89 1.66 4.74, 1.39 4.62 2.21 4.62, 1.94 4.74 2.75 3.89, 2.65 4.15 2.65 3.42, 2.79 3.71 .24 1.64, .38 1.93 .38 .84, .27 1.11 1.11 .27, .84 .38 2.07 .38, 1.79 .25 3.65 2.3",
		["'"] = ".75, .38 3.75 .38 5",
		["("] = "1.6, 1.4 5.1 .3 3.65, .38 3.88 .38 1.12, .3 1.35 1.4 -.1",
		[")"] = "1.6, .2 5.1 1.3 3.65, 1.23 3.88 1.23 1.12, 1.3 1.35 .2 -.1",
		["*"] = "2.6, 1.3 2.5 1.3 5, .22 3.12 2.38 4.38, 2.38 3.12 .22 4.38",
		["+"] = "2.5, 0 2.25 2.5 2.25, 1.25 1 1.25 3.5",
		[","] = "1, .7 .75 .4 -.46",
		["-"] = "2.5, 0 2.35 2.5 2.35",
		["."] = ".75, .38 0 .38 .75",
		["/"] = "2.5, .4 .14 2.1 4.84",
		[":"] = ".75, .38 .4 .38 1.15, .38 2.65 .38 3.4",
		[";"] = "1, .7 2.65 .7 3.4, .75 1.15 .45 -.06",
		["<"] = "2.6, 2.35 3.85 .35 2.35, 2.35 .85 .35 2.35",
		["="] = "2.5, 0 3.2 2.5 3.2, 0 1.5 2.5 1.5",
		[">"] = "2.6, .25 3.85 2.25 2.35, .25 .85 2.25 2.35",
		["?"] = "3.1, .11 3.53 1.31 4.73, 1.04 4.62 2.06 4.62, 1.79 4.73 2.83 3.69, 2.73 3.96 2.73 3.03, 2.86 3.31 1.47 2.14, 1.6 2.42 1.6 1.5, 1.6 0 1.6 .75",
		["@"] = "5, 4.28 .38 1.22 .38, 1.48 .27 .27 1.48, .38 1.22 .38 3.78, .27 3.52 1.48 4.73, 1.22 4.62 3.78 4.62, 3.52 4.73 4.73 3.52, 4.62 3.78 4.62 1.12, 5 1.5 3.4 1.5, 2.11 3.41 1.64 2.94, 1.75 3.21 1.75 1.59, 1.64 1.86 2.11 1.39, 1.84 1.5 3.67 1.5, 3.3 1.12 3.3 3.67, 3.67 3.3 1.84 3.3",
		["["] = "1.85, .38 0 .38 5, .6 4.62 1.85 4.62, .6 .38 1.85 .38",
		["\\"] = "2.5, 2.1 .14 .4 4.84",
		["]"] = "1.85, 1.48 0 1.48 5, 1.25 4.62 0 4.62, 1.25 .38 0 .38",
		["^"] = "2.8, .35 3.4 1.4 4.8, 2.45 3.4 1.4 4.8",
		["_"] = "3.5, 0 -.12 3.5 -.12",
		["`"] = "1.5, .3 4.85 1.13 3.92",
		["{"] = "2.1, 2.1 4.62 1.57 4.62, 1.83 4.73 .99 3.89, 1.1 4.16 1.1 2.92, 1.24 3.21 .35 2.5, .35 2.5 1.24 1.79, 1.1 2.08 1.1 .84, .99 1.11 1.83 .27, 1.57 .38 2.1 .38",
		["|"] = ".75, .38 -.6 .38 5.65",
		["}"] = "2.1, 0 4.62 .53 4.62, .27 4.73 1.11 3.89, 1 4.16 1 2.92, .86 3.21 1.75 2.5, 1.75 2.5 .86 1.79, 1 2.08 1 .84, 1.11 1.11 .27 .27, .53 .38 0 .38",
		["~"] = "3.4, .3 1.9 1.38 2.98, .89 2.94 2.51 1.76, 2.02 1.72 3.1 2.8",
	}
	-- Characters that are drawn like others (small letters are drawn as capitals).
	L.LIKE = { ["\t"] = " " }
	for to, from in pairs({ A = "ÀÁÂÃÄÅàáâãäå", C = "Çç", E = "ÈÉÊËèéêë", I = "ÌÍÎÏìíîï", N = "Ññ", O = "ÒÓÔÕÖØòóôõöø", U = "ÙÚÛÜùúûü", Y = "Ýýÿ", SS = "ß", ["'"] = "‘’´", ['"'] = "“”„",
		["-"] = "–—", ["..."] = "…" }) do
		for ch in from:gmatch("[\194-\244][\128-\191]*") do L.LIKE[ch] = to end
	end

	local shapes = {} -- [character] = { wide = studs, { x1, y1, x2, y2 }, ... }
	function L.shape(ch)
		local s = shapes[ch]
		if not s then
			s = {}
			for stroke in L.FONT[ch]:gmatch("[^,]+") do
				local at = {}
				for n in stroke:gmatch("%S+") do at[#at + 1] = tonumber(n) end
				if s.wide then s[#s + 1] = at else s.wide = at[1] end
			end
			shapes[ch] = s
		end
		return s
	end

	-- The characters of a text as the ones they are drawn with (" " and "\n" stay), and a list of those that nothing can be drawn for.
	function L.read(words)
		local list, odd = {}, {}
		for ch in tostring(words):gmatch("[\1-\127\194-\244][\128-\191]*") do
			local to = L.LIKE[ch] or ch:upper()
			if L.FONT[to] or to == " " or to == "\n" then
				list[#list + 1] = to
			elseif L.LIKE[ch] then
				for one in to:gmatch(".") do list[#list + 1] = one end
			elseif not table.find(odd, ch) then
				odd[#odd + 1] = ch
			end
		end
		return list, odd
	end

	-- Puts them in lines, each in the middle. Returns the strokes { letter = the how manieth, x, y = the middle, dx, dy = the direction, long }, with 0, 0 in the middle
	-- of the lowest line's foot, how wide and how tall it all is, and how many letters it has.
	function L.layout(list, size)
		local lines, line, word, gap = {}, nil, { wide = 0 }, 0
		local function close()
			lines[#lines + 1] = line or { wide = 0 }
			line = nil
		end
		local function flush() -- the word goes onto this line, or begins the next one
			if #word == 0 then return end
			if line and line.wide + gap + word.wide > L.WIDE then close() end
			local x = line and line.wide + gap or 0
			line = line or { wide = 0 }
			for _, ch in ipairs(word) do
				local wide = L.shape(ch).wide
				if x > 0 and x + wide > L.WIDE then -- (a word that is longer than a line)
					close()
					line, x = { wide = 0 }, 0
				end
				line[#line + 1] = { ch, x }
				line.wide = x + wide
				x = line.wide + L.GAP
			end
			word, gap = { wide = 0 }, L.GAP
		end
		for _, ch in ipairs(list) do
			if ch == " " then
				flush()
				gap = gap + L.SPACE
			elseif ch == "\n" then
				flush()
				close()
				gap = 0
			else
				word.wide = word.wide + (#word > 0 and L.GAP or 0) + L.shape(ch).wide
				word[#word + 1] = ch
			end
		end
		flush()
		if line then close() end
		local strokes, wide, letters = {}, 0, 0
		for i, ln in ipairs(lines) do
			wide = math.max(wide, ln.wide)
			local left, foot = -ln.wide / 2, (#lines - i) * L.LINE
			for _, e in ipairs(ln) do
				letters = letters + 1
				for _, s in ipairs(L.shape(e[1])) do
					local dx, dy = s[3] - s[1], s[4] - s[2]
					local long = math.sqrt(dx * dx + dy * dy)
					strokes[#strokes + 1] = { letter = letters, x = (left + e[2] + (s[1] + s[3]) / 2) * size, y = (foot + (s[2] + s[4]) / 2) * size, dx = dx / long,
						dy = dy / long, long = long * size }
				end
			end
		end
		return strokes, wide * size, (math.max(#lines - 1, 0) * L.LINE + L.TALL) * size, letters
	end

	-- Which pieces fill a stroke that long: numbers of L.LONG, as few as can be, and of those the ones that fit best. `have` = how many there are of each; what is used
	-- is taken off. nil when the pieces that are left cannot do it.
	function L.cover(long, have)
		local best, score
		local function try(from, more, sum, set)
			if more == 0 then
				local waste = sum - long
				if waste < -L.SHORT or #set == 1 and waste > L.EXTRA then return end
				waste = waste < 0 and -2 * waste or waste
				if not score or waste < score - 1e-6 then best, score = table.clone(set), waste end
				return
			end
			for k = from, #L.LONG do
				if have[k] > 0 and L.LONG[k] <= long + L.EXTRA then
					have[k] = have[k] - 1
					set[#set + 1] = k
					try(k, more - 1, sum + L.LONG[k], set)
					set[#set] = nil
					have[k] = have[k] + 1
				end
			end
		end
		for n = 1, 8 do
			if not best then try(1, n, 0, {}) end
		end
		if not best then -- (only longer ones are left: the shortest of them, it sticks out a little)
			for k = 1, #L.LONG do
				if have[k] > 0 and L.LONG[k] > long then best = { k } end
			end
		end
		for _, k in ipairs(best or {}) do have[k] = have[k] - 1 end
		return best
	end

	-- Where every piece belongs: { spots = { { k = its length, letter, x, y, dx, dy } ... }, letters, out = letters at the end that there are no pieces for, odd, wide, tall }.
	function L.plan(words, size, have, only)
		local list, odd = L.read(words)
		if only then -- (just so many letters from the front)
			local n, i = 0, 0
			while n < only do
				i = i + 1
				if list[i] ~= " " and list[i] ~= "\n" then n = n + 1 end
			end
			list = table.move(list, 1, i, 1, {})
		end
		local strokes, wide, tall, letters = L.layout(list, size)
		local spots, left, i, out = {}, table.clone(have), 1, 0
		local function fill(s, set, side) -- side by side along the stroke; what is too much overlaps
			local sum = 0
			for _, k in ipairs(set) do sum = sum + L.LONG[k] end
			local lap = #set > 1 and math.max(0, (sum - s.long) / (#set - 1)) or 0
			local at = (lap > 0 and -s.long or -sum) / 2
			for _, k in ipairs(set) do
				local o = at + L.LONG[k] / 2
				at = at + L.LONG[k] - lap
				spots[#spots + 1] = { k = k, letter = s.letter, x = s.x + s.dx * o - s.dy * side, y = s.y + s.dy * o + s.dx * side, dx = s.dx, dy = s.dy }
			end
		end
		local sides = size > 1 and { -L.THICK / 2, L.THICK / 2 } or { 0 } -- (big letters: two next to each other)
		while strokes[i] and out == 0 do
			local letter, first, before, ok = strokes[i].letter, #spots, table.clone(left), true
			while strokes[i] and strokes[i].letter == letter do
				for _, side in ipairs(sides) do
					local set = ok and L.cover(strokes[i].long, left)
					if set then fill(strokes[i], set, side) else ok = false end
				end
				i = i + 1
			end
			if not ok then -- (half a letter is no letter)
				for n = #spots, first + 1, -1 do spots[n] = nil end
				left, out = before, letters - letter + 1
			end
		end
		if out > 0 and out < letters then -- (what fits stands in the middle again)
			local short = L.plan(words, size, have, letters - out)
			short.letters, short.out = letters, out
			return short
		end
		return { spots = spots, letters = letters, out = out, odd = odd, wide = wide, tall = tall }
	end

	-- The same with plain small parts of one size (`part` = that size): the strokes are filled with rows of them, as close together as `most` parts allow.
	function L.dots(words, size, part, most)
		local list, odd = L.read(words)
		local strokes, wide, tall, letters = L.layout(list, size)
		local s = { part.X, part.Y, part.Z }
		table.sort(s, function(a, b) return a > b end)
		local thick, pitch, spots = L.THICK * size, 0.2, {}
		local function rows(stroke)
			return math.max(1, math.floor(stroke.long / math.max(pitch, s[1]) + 0.5)), math.max(1, math.floor(thick / math.max(pitch, s[2]) + 0.5))
		end
		local n
		repeat
			n, pitch = 0, pitch * 1.1
			for _, stroke in ipairs(strokes) do
				local a, b = rows(stroke)
				n = n + a * b
			end
		until n <= most or pitch > 3
		for _, t in ipairs(strokes) do
			local a, b = rows(t)
			for i = 1, a do
				for j = 1, b do
					local o, side = ((i - 0.5) / a - 0.5) * t.long, ((j - 0.5) / b - 0.5) * thick
					if #spots < most then
						spots[#spots + 1] = { k = 0, letter = t.letter, x = t.x + t.dx * o - t.dy * side, y = t.y + t.dy * o + t.dx * side, dx = t.dx, dy = t.dy }
					end
				end
			end
		end
		return { spots = spots, letters = letters, out = 0, odd = odd, wide = wide, tall = tall, dotted = true }
	end

	-- The number of the length a small part of that size has, nil when it is no letter piece.
	function L.kindOf(size)
		local s = { size.X, size.Y, size.Z }
		table.sort(s, function(a, b) return a > b end)
		if math.abs(s[2] - L.THICK) > 0.06 or math.abs(s[3] - L.DEEP) > 0.06 then return nil end
		for k, long in ipairs(L.LONG) do
			if math.abs(s[1] - long) < 0.06 then return k end
		end
		return nil
	end
	-- What the game's configure menu has to say for a piece of that length (it goes in steps of 2.5 studs).
	function L.setOf(k) return { ["Size X"] = L.LONG[k] / 2.5, ["Size Y"] = L.DEEP / 2.5, ["Size Z"] = L.THICK / 2.5 } end

	-- The place of a part on the sign (x to the right, y up, z to the reader): its longest side along the stroke, the next one across it. `thin`: the thinnest one across it
	-- (for small letters). `layer` keeps the fronts of pieces that overlap a hair apart, or they flicker.
	function L.place(s, size, thin, layer)
		local by = { { size.X, 1 }, { size.Y, 2 }, { size.Z, 3 } }
		table.sort(by, function(a, b)
			if a[1] ~= b[1] then return a[1] > b[1] end
			return a[2] < b[2]
		end)
		local across, front = by[thin and 3 or 2][2], by[thin and 2 or 3][2]
		local axis = {}
		axis[by[1][2]], axis[across], axis[front] = V(s.dx, s.dy, 0), V(-s.dy, s.dx, 0), V(0, 0, 1)
		if axis[1]:Cross(axis[2]):Dot(axis[3]) < 0 then axis[front] = V(0, 0, -1) end
		return CFrame.fromMatrix(V(s.x, s.y, (layer % 5) * 0.012), axis[1], axis[2], axis[3])
	end

	---- flying them
	-- L.run = { plane, list = the pieces that are up, idle = { [k] = parts that wait (0: small parts that are no letter pieces) }, dot = the size of those, used = { [part] = piece },
	-- base = where the sign is, yaw, turned (0 = the back of the sign is to the front of you, pi = the other way round), sit }. A piece = { part, k, rel = its place on the sign
	-- (nil: on its way home), n, home = where it lay, held = something still holds it, from, at, takes = the flight it is on, last = where it was, was = how it collided }.
	local function options()
		local o = FIX.settings.letters
		if type(o) ~= "table" then
			o = {}
			FIX.settings.letters = o
		end
		o.size = (o.size == 0.5 or o.size == 2) and o.size or 1
		o.front = o.front == true
		o.color = table.find(L.COLORS, o.color) and o.color or L.COLORS[1]
		return o
	end
	L.options = options

	-- The small parts of the plane that nobody uses yet, by their length. Of those that are no letter pieces only the biggest lot of one size counts.
	local function gather(R)
		local lots, most = {}, nil
		R.looked = os.clock()
		R.idle = { [0] = {} }
		for k = 1, #L.LONG do R.idle[k] = {} end
		for _, d in ipairs(R.plane:GetDescendants()) do
			if d.Name == "SPart" and d:IsA("BasePart") and d.Parent and d.Parent.Name == "SmallPart" and not R.used[d] and not (B.run and B.run.was[d]) then
				local s = d.Size
				local k = L.kindOf(s)
				if k then
					table.insert(R.idle[k], d)
				else
					local key = ("%.2f %.2f %.2f"):format(s.X, s.Y, s.Z)
					local lot = lots[key] or { size = s }
					lots[key] = lot
					lot[#lot + 1] = d
					if not most or #lot > #most then most = lot end
				end
			end
		end
		if most and #most >= L.FEW then R.idle[0], R.dot = most, most.size end
	end
	local function count(R) -- how many pieces of each length there are, up or not
		local have = {}
		for k = 0, #L.LONG do have[k] = #R.idle[k] end
		for _, p in ipairs(R.list) do have[p.k] = have[p.k] + 1 end
		return have
	end

	local function grab(p)
		local part = p.part
		p.was = { part.CanCollide, part.CanTouch, part.CanQuery }
		part.CanCollide, part.CanTouch, part.CanQuery = false, false, false
	end
	local function letGo(R, p) -- the game has it back
		R.used[p.part] = nil
		if not p.part.Parent then return end
		pcall(function()
			p.part.AssemblyLinearVelocity, p.part.AssemblyAngularVelocity = Vector3.zero, Vector3.zero
			if p.was then p.part.CanCollide, p.part.CanTouch, p.part.CanQuery = p.was[1], p.was[2], p.was[3] end
		end)
	end
	local function fly(p, now, wait, to) -- (across the whole map in less than a second, and in a bow, over the heads of the others)
		p.from, p.at = p.part.CFrame, now + wait
		local far = (p.from.Position - to).Magnitude
		p.takes, p.bow = 0.25 + math.min(0.65, far / 900), far > 25 and math.min(40, far * 0.2) or 0
	end

	-- A piece of that length for the sign: one that is on its way home (`back`), or one that waits.
	local function take(R, k, back)
		if back[k] and #back[k] > 0 then return table.remove(back[k]) end
		local idle = R.idle[k]
		while #idle > 0 do
			local part = table.remove(idle)
			if part.Parent and not (B.run and B.run.was[part]) then
				local p = { part = part, k = k }
				if B.free(part) then
					p.home = part.CFrame
					grab(p)
				else
					p.held = true
				end
				R.used[part] = p
				R.list[#R.list + 1] = p
				return p
			end
		end
		return nil
	end

	-- Sends a piece away: to where it lay, or (one that came off your plane) down to the ground behind you.
	local function sendHome(R, p, now)
		p.rel, p.n = nil, nil
		if p.held then return end -- (it never came off: `frame` leaves it where it is)
		if not p.home then
			R.heap = (R.heap or 0) + 1
			local a = R.heap - 1
			p.home = CFrame.new(R.base.Position.X + (a % 20 - 9.5) * 1.6, R.ground + 0.3 + math.floor(a / 400) * 0.5, R.base.Position.Z + (math.floor(a / 20) % 20 - 9.5) * 2.8) *
				CFrame.Angles(0, pi / 2, 0)
		end
		fly(p, now, 0, p.home.Position)
	end

	-- Gives every piece its place. The ones that are up keep the letters they are in as far as those are still there; what is too much goes home.
	local function deal(R)
		R.again = false
		local o, have, now = options(), count(R), os.clock()
		local plan = L.plan(L.words, o.size, have)
		if plan.out > 0 and now > R.looked + 2 then
			gather(R)
			have = count(R)
			plan = L.plan(L.words, o.size, have)
		end
		local real = 0
		for k = 1, #L.LONG do real = real + have[k] end
		if have[0] > 0 and plan.letters > 0 and (#plan.spots == 0 or plan.out > plan.letters / 2 and have[0] > 200 and real < 40) then
			plan = L.dots(L.words, o.size, R.dot, math.min(have[0], L.DOTS))
		end
		local up, at, back = {}, {}, {}
		for _, p in ipairs(R.list) do
			local where = p.rel and up or back
			where[p.k] = where[p.k] or {}
			table.insert(where[p.k], p)
		end
		for k, q in pairs(up) do
			at[k] = 0
			table.sort(q, function(a, b) return a.n < b.n end)
		end
		for n, s in ipairs(plan.spots) do
			local p, new = nil, false
			if up[s.k] and up[s.k][at[s.k] + 1] then
				at[s.k] = at[s.k] + 1
				p = up[s.k][at[s.k]]
			else
				p, new = take(R, s.k, back), true
			end
			if p then
				local rel = L.place(s, p.part.Size, o.size < 1, n)
				if new or (rel.Position - p.rel.Position).Magnitude > 0.02 or rel.RightVector:Dot(p.rel.RightVector) < 0.999 or rel.UpVector:Dot(p.rel.UpVector) < 0.999 then
					if not p.held then fly(p, now, new and math.min(s.letter * 0.02, 0.6) or 0, (R.base * rel).Position) end
				end
				p.rel, p.n = rel, n
			else
				R.again = true -- (a part went away in this moment: once more with what is there)
			end
		end
		for k, q in pairs(up) do
			for i = at[k] + 1, #q do sendHome(R, q[i], now) end
		end
		R.plan = plan
		L.tell()
	end

	-- Where the sign is right now: R.base, looking out of its front, 0 0 0 at the foot of the lowest line. It goes by your body: the way your chest looks, without
	-- the tilt, so in a plane it stays upright.
	function L.stand(R, dt)
		local char = lp.Character
		local root, hum = char and char:FindFirstChild("HumanoidRootPart"), char and char:FindFirstChildOfClass("Humanoid")
		local before = R.yaw
		if root then
			local look = root.CFrame.LookVector
			if look.X * look.X + look.Z * look.Z > 0.05 then
				local want = math.atan2(-look.X, -look.Z)
				R.yaw = R.yaw or want
				R.yaw = R.yaw + ((want - R.yaw + pi) % (2 * pi) - pi) * (1 - math.exp(-L.TURN * dt))
			end
			local sit = hum and hum.SeatPart and 1 or 0
			R.sit = R.sit and R.sit + (sit - R.sit) * (1 - math.exp(-4 * dt)) or sit
			R.at = root.Position
		end
		if not (R.at and R.yaw) then return false end
		local want, was = options().front and 0 or pi, R.turned
		R.turned = R.turned and R.turned + (want - R.turned) * (1 - math.exp(-8 * dt)) or want
		local ahead = V(-math.sin(R.yaw), 0, -math.cos(R.yaw))
		local size = options().size
		local back, up = L.BACK + R.sit * L.SEAT, L.UP + R.sit * L.SEAT
		-- (its front looks where you look, or, turned by pi, the other way: CFrame.Angles(0, yaw + pi, 0) has its z axis there)
		R.base = CFrame.new(R.at - ahead * back + UP * (up + (size > 1 and 1 or 0))) * CFrame.Angles(0, R.yaw + pi + R.turned, 0)
		R.spin = ((R.yaw - (before or R.yaw)) + (R.turned - (was or R.turned))) / dt
		return true
	end

	local function frame(R, dt)
		dt = math.clamp(dt, 1 / 240, 0.1)
		local now = os.clock()
		if not R.plane.Parent then return L.over() end
		if not L.stand(R, dt) then return end
		if now > R.swept + 0.25 then
			R.swept = now
			for i = #R.list, 1, -1 do -- (something holds it again: moving it would move the whole plane)
				local p = R.list[i]
				if not p.held and p.part.Parent and not B.free(p.part) then
					letGo(R, p)
					table.remove(R.list, i)
					R.again = L.want
				end
			end
		end
		if (B.run ~= nil) ~= R.bots then -- (the microbots give their parts back)
			R.bots = B.run ~= nil
			if R.plan and R.plan.out > 0 and not R.bots then R.again, R.looked = L.want, 0 end
		end
		if R.again then deal(R) end
		-- the parts that something still holds: asked for (the message the game's own parachute uses), a few in every picture
		local remotes, asks = nil, 0
		local list, base, keep = R.list, R.base, 0
		local parts, cfs = R.parts, R.cfs
		local look = now > R.look
		if look then R.look = now + 0.1 end
		for i = 1, #list do
			local p = list[i]
			local part, stay = p.part, true
			if not part.Parent then
				stay, R.again = false, L.want
				R.used[part] = nil
			elseif p.held then
				if not p.rel then -- (not wanted any more, and still where it belongs)
					stay = false
					R.used[part] = nil
					table.insert(R.idle[p.k], part)
				elseif look and B.free(part) then
					p.held = nil
					grab(p)
					fly(p, now, math.min(R.plan.spots[p.n].letter * 0.02, 0.6), (base * p.rel).Position)
				elseif (not p.asked or now - p.asked > B.AGAIN) and asks < B.BATCH then
					if (p.tries or 0) >= 3 then
						stay, R.again, R.stuck = false, true, (R.stuck or 0) + 1
						R.used[part] = nil
					else
						remotes = remotes or ReplicatedStorage:FindFirstChild("Remotes")
						local remote = remotes and remotes:FindFirstChild("UnanchorWelds")
						if remote then remote:FireServer(part, "Break") end
						asks, p.asked, p.tries = asks + 1, now, (p.tries or 0) + 1
					end
				end
			end
			if stay then
				keep = keep + 1
				list[keep] = p
			end
		end
		for i = #list, keep + 1, -1 do list[i] = nil end
		-- the others: on the sign, or on their way
		local n, landed = 0, nil
		local fast = dt > 0 and 1 / dt or 60
		for i = 1, #list do
			local p = list[i]
			if not p.held then
				local goal = p.rel and base * p.rel or p.home
				if p.from then
					local s = (now - p.at) / p.takes
					if s >= 1 then
						p.from = nil
						if not p.rel then
							landed = landed or {}
							landed[#landed + 1] = p
						end
					elseif s > 0 then
						goal = p.from:Lerp(goal, s * s * (3 - 2 * s)) + UP * (p.bow * 4 * s * (1 - s))
					else
						goal = p.from
					end
				end
				n = n + 1
				parts[n], cfs[n] = p.part, goal
				local at = goal.Position
				p.go = p.last and (at - p.last) * fast or Vector3.zero -- (as fast as it really goes: gravity does not add up, and the others see it glide)
				p.last = at
			end
		end
		for i = #parts, n + 1, -1 do parts[i], cfs[i] = nil, nil end
		if n > 0 then workspace:BulkMoveTo(parts, cfs, Enum.BulkMoveMode.FireCFrameChanged) end
		local spin = math.abs(R.spin) > 0.02 and V(0, R.spin, 0) or nil
		for i = 1, #list do
			local p = list[i]
			if not p.held then
				p.part.AssemblyLinearVelocity = p.go
				if spin or p.spins then
					p.part.AssemblyAngularVelocity = spin or Vector3.zero
					p.spins = spin ~= nil
				end
			end
		end
		if landed then
			for _, p in ipairs(landed) do
				letGo(R, p)
				table.remove(list, table.find(list, p))
				if p.part.Parent then table.insert(R.idle[p.k], p.part) end
			end
		end
		if not L.want and #list == 0 then L.finish() end
	end

	-- Takes the small parts of this plane.
	function L.begin(plane)
		local R = { plane = plane, list = {}, used = {}, parts = {}, cfs = {}, look = 0, swept = 0, again = true, spin = 0 }
		L.run = R
		local c = {}
		R.ground = B.around(c) and B.groundUnder(c, plane) or 0
		gather(R)
		local n = 0
		for k = 0, #L.LONG do n = n + #R.idle[k] end
		if n == 0 then
			L.run = nil
			L.none = plane
			return FIX.make.say(B.run and "The microbots have all the small parts. Switch them off first." or
				"There are no letter pieces on your plane. Go back to building and press \"Build letter pieces\".", "warn", "letters")
		end
		B.near("letters", true)
		return true
	end
	-- Ends it: every part goes back to the game at once.
	function L.finish()
		local R = L.run
		L.run = nil
		B.near("letters", false)
		for _, p in ipairs(R and R.list or {}) do
			if not p.held then letGo(R, p) end
		end
		L.tell()
	end
	-- The plane went away, and the letters with it. What you typed comes back with the next one.
	function L.over()
		L.finish()
		FIX.make.say("Your plane is gone, and the letters with it. They come back with the next one.", nil, "letters")
	end

	-- Runs as long as there is something to show: it waits for a plane, and flies the pieces while there is one.
	local function tick(dt)
		if L.run then return frame(L.run, dt) end
		if not L.want then
			L.conn:Disconnect()
			L.conn = nil
			return
		end
		local now = os.clock()
		if now < (L.next or 0) then return end
		L.next = now + 0.5
		local plane = B.plane()
		if plane ~= L.seen then L.seen, L.parts, L.none = plane, -1, nil end
		if not plane or plane == L.none then return end
		local n = #plane:GetDescendants()
		if n > 0 and n == L.parts then L.begin(plane) else L.parts = n end -- (all of it has arrived when the number stays the same)
	end

	-- Shows these words behind you, from now on.
	function L.say(words)
		words = tostring(words or "")
		if #words > L.CHARS then
			words = words:sub(1, L.CHARS):gsub("[\194-\244][\128-\191]*$", "") -- (not half a character)
		end
		L.words = words
		if not words:find("%S") then return L.hush() end
		L.want, L.none = true, nil
		if L.run then
			L.run.again = true
		elseif not B.plane() then
			FIX.make.say("Spawn your plane, then the letters come by themselves. They are made of its small parts.", "warn", "letters")
		end
		if not L.conn then
			L.next, L.seen = 0, nil
			L.conn = RunService.Heartbeat:Connect(function(dt)
				local ok, err = pcall(tick, dt)
				if not ok then
					warn("[skyprint] letters: " .. tostring(err))
					L.want = false
					if L.run then L.finish() end
					FIX.make.say("The letters stopped: " .. tostring(err), "bad", "letters")
				end
			end)
			conns[#conns + 1] = L.conn
		end
		return true
	end
	-- Takes them down: the pieces go back to where they lay.
	function L.hush()
		L.want = false
		local R = L.run
		if R then
			local now = os.clock()
			R.again = false
			for _, p in ipairs(R.list) do
				if p.rel then sendHome(R, p, now) end
			end
		end
		L.tell()
	end
	-- At once, when the script is closed.
	function L.close()
		L.want = false
		if L.run then L.finish() end
		if L.conn then L.conn:Disconnect() end
		L.conn = nil
	end
	-- Another size (0.5, 1 or 2), the other side to read it from, or another color for the pieces that are built next.
	function L.set(key, value)
		options()[key] = value
		FIX.settingsSave()
		if L.run then L.run.again = L.want end
		L.tell()
	end

	-- How it stands, for the panel (L.status = { text, kind }).
	function L.tell()
		local R = L.run
		local plan = R and R.plan
		local text, kind
		if not L.want then
			text = "The letters are down."
		elseif plan then
			local n = #plan.spots
			if plan.letters == 0 then
				text, kind = "Nothing to draw.", "warn"
			elseif plan.dotted then
				text = ("Dotted with %s of your small parts. With letter pieces it is solid and needs far fewer."):format(FIX.commas(n))
			elseif plan.out > 0 then
				text, kind = ("There are pieces for %d of %d letters. Build more letter pieces for the rest."):format(plan.letters - plan.out, plan.letters), "warn"
			else
				text = ("%s behind you, made of %s. People %s can read it."):format(plural(plan.letters, "letter"), plural(n, "piece"),
					options().front and "in front of you" or "behind you")
			end
			if #plan.odd > 0 then text, kind = text .. " Not drawn: " .. table.concat(plan.odd, " "), "warn" end
			if (R.stuck or 0) > 0 then text = text .. (" %d would not come off."):format(R.stuck) end
		end
		if text then L.status = { text = text, kind = kind } end
		if FIX.make.look then pcall(FIX.make.look) end
	end
end

---------------------------------------------------------------- the game's pop-up window
-- The game shows a window in the middle of the screen, over everything (the "Autumn Event" notice, a ScreenGui called UpdateMessage in
-- PlayerGui), and it can come back in the middle of a build. It is closed the moment it shows, by pressing its own Close button (the
-- game's own code then removes it); when that does nothing, the window is taken out. CFG.CLOSE_POPUPS = false switches this off.
FIX.POPUPS = { UpdateMessage = true } -- the names of the ScreenGuis (in PlayerGui) whose window is closed
FIX.popupsClosed = 0

-- Closes one window (its Frame). It waits a moment first: the window's own script is still setting itself up the instant it shows.
-- Returns true when it closed it.
function FIX.popupShut(frame)
	local handled = FIX.popupHandled
	if not handled or handled[frame] or not frame.Parent then return false end
	handled[frame] = true
	task.wait(0.25)
	if not FIX.popupAlive or not frame.Parent then return false end
	local btn = frame:FindFirstChild("TextButton")
	if btn and getconnections then
		local okC, list = pcall(getconnections, btn.MouseButton1Click)
		if okC and type(list) == "table" then
			for _, c in ipairs(list) do pcall(function() c:Fire() end) end
		end
		task.wait(0.3)
	end
	if frame.Parent then pcall(function() frame:Destroy() end) end
	FIX.popupsClosed = FIX.popupsClosed + 1
	FIX.trace("  closed the game's pop-up window")
	return true
end

-- One ScreenGui of FIX.POPUPS: its window is closed as soon as it is shown (it starts hidden, and its own script shows it a moment later).
function FIX.popupWatch(sg)
	task.spawn(function()
		local frame = sg:FindFirstChildWhichIsA("Frame") or sg:WaitForChild(sg.Name, 10)
		if not (FIX.popupAlive and frame) then return end
		FIX.popupConns[#FIX.popupConns + 1] = frame:GetPropertyChangedSignal("Visible"):Connect(function()
			if frame.Visible then FIX.popupShut(frame) end
		end)
		if frame.Visible then FIX.popupShut(frame) end
	end)
end

function FIX.popupLook(child)
	pcall(function()
		if child:IsA("ScreenGui") and FIX.POPUPS[child.Name] then FIX.popupWatch(child) end
	end)
end

function FIX.popupStop()
	FIX.popupAlive = false
	for _, c in ipairs(FIX.popupConns or {}) do pcall(function() c:Disconnect() end) end
	FIX.popupConns = {}
	if env.__PC_POPUP_CLOSER and env.__PC_POPUP_CLOSER.stop == FIX.popupStop then env.__PC_POPUP_CLOSER = nil end
end

-- The game's offers (FIX.OFFERS) are closed the moment they show during a run (see FIX.upsellShut; a click asks for them again right before it goes out).
function FIX.upsellWatch(pg)
	for where, names in pairs(FIX.OFFERS) do
		task.spawn(function()
			local screen = pg:WaitForChild(where, 60)
			for _, name in ipairs(names) do
				local frame = screen and FIX.popupAlive and screen:WaitForChild(name, 10)
				if frame and FIX.popupAlive then
					FIX.popupConns[#FIX.popupConns + 1] = frame:GetPropertyChangedSignal("Visible"):Connect(function()
						if frame.Visible and running then task.delay(0.35, FIX.upsellShut) end
					end)
				end
			end
		end)
	end
end

-- Starts watching, and closes a window that is showing right now. An older watcher (the stand-alone PC_ClosePopup.lua, or an older
-- load of this script) is stopped first, so that only one is at work. Returns true when it is watching.
function FIX.popupGuard()
	if not CFG.CLOSE_POPUPS then return false end
	if env.__PC_POPUP_CLOSER then pcall(env.__PC_POPUP_CLOSER.stop) end
	FIX.popupStop()
	local okG, pg = pcall(function() return lp:FindFirstChildOfClass("PlayerGui") end)
	if not (okG and pg) then return false end
	FIX.popupAlive, FIX.popupConns, FIX.popupHandled = true, {}, setmetatable({}, { __mode = "k" })
	for _, child in ipairs(pg:GetChildren()) do FIX.popupLook(child) end
	FIX.popupConns[#FIX.popupConns + 1] = pg.ChildAdded:Connect(FIX.popupLook) -- (a fresh one comes with every respawn)
	pcall(FIX.upsellWatch, pg)
	env.__PC_POPUP_CLOSER = { stop = FIX.popupStop, closed = function() return FIX.popupsClosed end }
	return true
end

local function destroy()
	cancel = true
	pcall(FIX.bookFlush)
	pcall(FIX.textsLeave)
	FIX.dead = true -- (the plane watchers stop, and the settings file is no longer written)
	pcall(FIX.introStop)
	pcall(FIX.bots.off, nil, true)
	pcall(FIX.letters.close)
	pcall(FIX.trollOff)
	pcall(FIX.showBlockers)
	pcall(FIX.showGhosts)
	pcall(FIX.showPlanOff)
	pcall(FIX.configWatch, false)
	pcall(function() RunService:UnbindFromRenderStep(BIND) end)
	for _, c in ipairs(conns) do c:Disconnect() end
	pcall(FIX.popupStop)
	mark(nil)
	gui:Destroy()
end
env.__PC_AUTO_DESTROY = destroy
FIX.on.close = destroy

-- The same things the window's buttons do, for other scripts and for tests.
env.__PC_AUTO_API = {
	select = function(name)
		local b = FIX.buildNamed(name)
		if b then selected = b.model return true end
		return false
	end,
	run = function() task.spawn(guarded(run)) end,
	stop = function() cancel = true end,
	-- test helpers: copy only a window of the selected build (see FIX.only), and list a build's blocks as read here
	only = function(spec) FIX.only = spec end,
	-- settings read off planes: the list per player; bookSelf(true) also reads your own plane (for tests)
	book = function() return FIX.book end,
	bookSelf = function(on) FIX.bookSelf = on and true or nil end,
	-- how far a player's settings are (FIX.setState), and the switch that starts Copy settings after a build (nil: just say it)
	setState = function(owner) return FIX.setState(owner) end,
	autoSets = function(on)
		if on ~= nil then
			FIX.settings.autoSets = on and true or false
			FIX.settingsSave()
			pcall(FIX.ui.autoSetsLook)
		end
		return FIX.settings.autoSets ~= false
	end,
	copySettings = function() task.spawn(FIX.on.settings) end,
	-- test helper: takes blocks of your build out with the game's own Delete tool, one click each, the way the scaffold is taken
	-- out. (Removing blocks in any other way leaves the game believing their spots are still taken until you rejoin, and it then
	-- refuses new blocks there: found live.) `pick` (optional) chooses the blocks. Nothing is done while a build runs.
	-- Returns how many went, how many were tried, and the reason the last one would not come out.
	eraseMine = function(pick)
		if running then return 0, 0, "a build is running" end
		local mine = current()
		if not mine then return 0, 0, "no plot" end
		local list = {}
		for _, m in ipairs(mine:GetChildren()) do
			if m:IsA("Model") and (not pick or pick(m)) then list[#list + 1] = m end
		end
		if #list == 0 then return 0, 0, nil end
		FIX.eraseBroken, FIX.eraseFails = nil, 0
		cancel, skip, running, paused = false, false, true, false
		local pace = FIX.pace
		FIX.pace = FIX.PACES[4]
		local gone, why = 0, nil
		local ok, err = pcall(function()
			holdCamera()
			-- the highest first, so no block is aimed at through one that is about to go
			table.sort(list, function(a, b) return a:GetPivot().Position.Y > b:GetPivot().Position.Y end)
			for _, m in ipairs(list) do
				if cancel or FIX.eraseBroken then break end
				if m.Parent then
					local done, e = FIX.erase(m, true)
					if done then gone = gone + 1 else why = e end
				end
			end
		end)
		running, paused, FIX.pace = false, false, pace
		releaseCamera()
		pcall(FIX.leaveDelete)
		keepIdentity()
		return gone, #list, ok and why or tostring(err)
	end,
	report = function() return lastReport end,
	-- speed: "auto" or a number from 1 (slowest) to 7 (fastest); the old words come out as numbers ("careful" is 2, "fast" is 5).
	-- Anything else changes nothing. (Nothing = just say how it is set)
	speed = function(mode)
		if mode ~= nil then FIX.setSpeed(mode) end
		local S = FIX.speed
		local fixedNumber = type(S.mode) == "number"
		return { mode = S.mode, level = fixedNumber and S.mode or S.level, cap = fixedNumber and S.mode or S.cap,
			pace = (fixedNumber and FIX.NUMBERED[S.mode] or FIX.pace).name, fixed = stats.fixed }
	end,
	-- the build height limit, in studs over your plot; nil goes back to what the game says
	heightLimit = function(...)
		if select("#", ...) > 0 then -- (called with no argument it only reports the limit)
			local studs = ...
			if studs == nil or type(studs) == "number" then
				FIX.settings.heightLimit = studs
				FIX.settingsSave()
			end
		end
		local zone = zoneOf(lp.Name)
		local cap = FIX.heightCap(zone)
		return cap and { over = cap.over, y = cap.y, why = cap.why } or nil
	end,
	trace = function() return env.__PC_AUTO_TRACE end,
	status = function()
		return { running = running, placed = stats.placed, scaffold = stats.scaffold, hud = hud.Text, result = out.Text }
	end,
	-- saved builds (tests)
	save = function(name)
		local list = builds()
		if name == "@me" and myBuild() then list = { { name = "@me", model = myBuild() } } end
		for _, b in ipairs(list) do
			if b.name == name or b.player == name then
				local snap, why = FIX.capture(b.model)
				if not snap then return { err = why } end
				local entry, isNew, err = FIX.libSave(snap)
				FIX.ui.refreshLibrary()
				return { id = entry.id, count = entry.count, new = isNew, err = err }
			end
		end
		return { err = "no such build" }
	end,
	library = function()
		local list = {}
		for _, s in ipairs(FIX.libList()) do
			list[#list + 1] = { id = s.id, name = s.name, count = s.count, source = s.source, stamp = s.stamp, mode = s.mode }
		end
		return list
	end,
	pickSaved = function(id)
		local s = FIX.lib[id]
		if s then FIX.pick(s) end
		return s ~= nil
	end,
	removeSaved = function(id) FIX.libRemove(id) FIX.ui.refreshLibrary() FIX.checkJob() end,
	intro = function() return FIX.intro(true) end, -- (plays it right now)
	job = function() return FIX.jobRead() end,
	checkJob = function() FIX.checkJob() end,
	ui = FIX.ui,
	fix = FIX, -- (so tests can call FIX.encode / FIX.decode / FIX.libSave directly)
	-- a saved build as it would be placed on your plot right now (targets in world space), without building anything
	prep = function(id)
		local s = FIX.lib[id]
		if not s then return nil end
		local anchor, items, unknown, floors, note = prepare(s, myBuild())
		if not anchor then return { err = items } end
		local list = {}
		for i, it in ipairs(items) do
			if i <= 400 then
				local p = it.target.Position
				list[#list + 1] = { name = it.name, x = p.X, y = p.Y, z = p.Z, level = it.level, floor = it.floor, loose = it.loose and true or false }
			end
		end
		return { n = #items, unknown = #unknown, floors = floors, note = note, alt = anchor.alt ~= nil, items = list }
	end,
}

FIX.libLoad()
pcall(FIX.bookLoad)
FIX.ui.refresh()
FIX.checkJob()
pcall(FIX.watchPlanes)
pcall(FIX.popupGuard)
pcall(FIX.stuckWatch)
pcall(FIX.webRun)
pcall(function()
	FIX.settings.starts = (FIX.settings.starts or 0) + 1
	FIX.settingsSave()
end)
pcall(FIX.intro)
-- (the website knows good names for saved builds: they show in the library. And it says whether it takes builds from others.)
task.delay(2, function()
	if FIX.dead then return end
	pcall(FIX.webNews)
	if next(FIX.lib) then pcall(FIX.webList) end
	keepIdentity()
	pcall(FIX.ui.webLook)
	pcall(FIX.runTell)
end)
if not FIX.canSave() then
	out.Text = out.Text .. "\nYour executor cannot save files, so builds are only kept until you leave. Use Copy code to keep one."
end
