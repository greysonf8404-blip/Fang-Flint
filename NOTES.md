# Fang & Flint - project notes

Original dino/prehistoric tribe collector-battler for Roblox. Summon units at shrines, equip a team,
auto-battle waves in zones, earn Flint (cash), upgrade, rebirth, save. Nothing is copied from any other game.

## Layout
- `src/Config.lua`   units, rarities, shrines, zones, upgrades, quests, rebirth/codex maths (shared, ReplicatedStorage)
- `src/Server.lua`   game logic, DataStore saving, leaderboards, simulation (ServerScriptService)
- `src/World.lua`    builds the camp + arenas + lighting (child of Server script)
- `src/Models.lua`   procedural unit/enemy models (child of Server script)
- `src/Client.lua`   all UI, zone moods, damage numbers (StarterPlayerScripts)
- `build.py`         bundles src/ into `dist/FangFlintInstaller.lua` (plugin) and `dist/install_command.lua`
  (env `FF_SRC` / `FF_DIST` override the folders, used for throwaway test builds)

## Features done
Shrines (4), 24 units / 6 rarities, 8 zones with boss every 5th wave, upgrades, daily reward + daily quests,
fusing (3 same -> next tier), auto-swap on summon, rebirths, Tribe Codex (C), global leaderboard (L) + camp board,
per-zone lighting moods and particles, Tribe Goals (12 one-time milestones, progress derived from the profile, `goalsClaimed` saved; top-centre tracker shows the next one, click or O opens the list). Offline earnings (2% of zone reward/sec x cash mult, 5min min, 2h cap, paid on join from saved `lastSeen`). Guide beam + 'Go here' arrow (client, points new players at Ember Shrine then the Fernwood gate), UI auto-scales on small viewports (`baseScale`), one-time welcome card (`introSeen` saved). Summon reveal effects (shine sweep + pulsing border Rare+, sparkle burst Legendary+, colour flash Primal), locked zones tease foes/reward/Flint still needed. 'Summon again' button on the reveal, shrine buttons grey out when unaffordable, shrine odds mark undiscovered units with *. Keys: T Tribe, G Shrines, U Upgrades, Z Zones, Q Quests, C Codex, L Ranks, O Goals.

## Camp look (World.lua)
Prehistoric plateau inspired by bold, saturated 'chunky' Roblox lobbies: tiled courtyard + tribal road, tall banded walls with a checker
frieze, START landing pad with light beam, totems, bone skull gate, volcano, floating islands, sauropod statues, waterfall lagoon, string lights.
`World.Build()` also fills Terrain around the camp (only inside its own strip, carves out under the camp) and deletes the template's
Baseplate/SpawnLocation if present. Reinstalling rebuilds the map. In Studio edit mode, set `workspace.CurrentCamera` in the command bar to inspect it.

## Installing into Studio (the plugin does not hot-reload)
1. `python3 build.py`, then `cp dist/FangFlintInstaller.lua ~/Documents/Roblox/Plugins/`
2. `cd dist && python3 -m http.server 34871 --bind 127.0.0.1`
3. In Studio's command bar run:
   `local H=game:GetService('HttpService') local was=H.HttpEnabled H.HttpEnabled=true local ok,src=pcall(function() return H:GetAsync('http://127.0.0.1:34871/install_command.lua?'..os.time()) end) H.HttpEnabled=was if ok then local f,e=loadstring(src) if f then f() else warn('compile',e) end else warn('fetch',src) end`
   It prints "[Fang & Flint] Installed!". Then stop the server. File > Save to Roblox.
- The place is the published experience "Fang & Flint" (private). Saving needs "Enable Studio Access to API Services".

## Testing safely
Playtests in Studio use the REAL save and leaderboard of the signed-in user. For risky or rich-cash tests build a
throwaway copy with `FF_SRC`/`FF_DIST` where `Config.StartingCash` is huge and `store = nil` in Server.lua, install that,
test, then ALWAYS reinstall the real build and Save to Roblox (a saved test build has saving turned off).
Do not click claim/spend buttons on the real save just to look around.
Studio's command bar runs on the client during a playtest; server actions go through
`ReplicatedStorage.FangFlint.Remotes.Request:InvokeServer(action, ...)` (0.12s throttle between calls).

Test tip: the server throttles Request calls to one per 0.12s, so `task.wait(0.4)` between remote calls in command-bar tests.

## Ideas not built yet
Trading, pet/unit evolution, boosts, sound effects, mobile layout check (goal tracker/window untested on phones), quest variety.

## GUI icons (Client.lua)
- No image assets: `drawIcon(parent, kind, size)` and `drawUnit(parent, cfg, size)` build icons/portraits from shaded Frames. Menu tiles, stat rows, Tribe unit cards and Goals rows use them.
- Goals rows show icon, progress bar and claim button; `stat` is sent from the server in `goalView`.
- Plan: replace with Blender-rendered PNGs (uploaded to Roblox) in the polish stage.

## Gates and arenas (themed)
- `zoneGate(gate, base, zone, scale)` in World.lua builds every zone portal (stone pillars, glowing bands, per-zone crest via `gateCrest`, ForceField veil). The same function is reused as the return arch inside each arena.
- Each arena has a raised glowing stage, trimmed walls, and per-zone dressing (`edgeSpot()` keeps the middle clear): Fern trees/mushrooms/bushes, Ash cacti/dunes/bone arches, Tar pools/snags, Frost ice/snowmen, Magma lava/spikes, Crystal clusters, Peaks bone pillars + giant skull, Heart sinews + pulsing heart.
- Shrines: themed centrepieces per id; the `Crystal` part (sign adornee, guide-arrow target) must stay in each `<id>Shrine` model.

## Enemies
- `buildBeast` now uses ball/cylinder parts (smooth). `Models.Enemy` adds extras by name keyword (boar/mammoth tusks, crawler/beetle/lurker shell, hound/horror flames, wolf ears, geode/prism gems, raptor/colossus/wraith/eater ribs, brute/colossus/eater/mammoth shoulders); bosses get a gold crown, red spikes and a red light. Extra parts must not use animated names (Leg, Tail1/2, Neck, Head, Jaw, Eye*, Horn*, Wing*).
- Arena scenery (`edgeSpot`) stays outside the enemy spawn box (|x|>54 or |z|>58) and clear of the entry (z < -half+26 and |x| < 30).
- Testing recipe for waves: throwaway build with `dmg = 0` on zone lines so the tribe survives; client-side command bar: `game.ReplicatedStorage.FangFlint.Remotes.Request:InvokeServer("Travel","Magma")`. Static enemy previews: require `ServerScriptService.FangFlintServer.Models` in edit mode, spawn into a temp folder, then DESTROY it before saving.

## Combat spacing
- Enemies no longer stack on the player: each gets an angle `ang` at spawn and walks to its own slot on a ring (radius 0.9 * reach) around the player, attacking from there.
- Boss-wave testing: throwaway build with `Config.BossEvery = 1` and zeroed zone `dmg`; summon Primal x3 repeatedly + `EquipBest` for a team that can actually damage the boss.

## Rollers (lever machines)
- Each shrine is a "roller" with a physical lever (pull via prompt on the knob; the Lever model tweens its arm). Ember is owned from the start; saves with prior summons keep Fossil.
- `profile.rollers` (saved). `Actions.BuyRoller`: Fossil costs `buyCost` Flint (3000); Sky (R$249) and Primal (R$499) are Robux-only via `MarketplaceService:PromptProductPurchase`.
- **Robux setup needed:** create 2 Developer Products in Creator Hub and paste their ids into `Config.RollerProducts` (Sky, Primal). While an id is 0, Studio grants the roller as a test unlock and live servers say "Coming soon!". Receipt handling is in `ProcessReceipt` (grants + saves).
- Luck = the existing Fortune upgrade ("Lucky Charm", +10%/level, boosts Rare and above); one level applies to every roller. Button is on each roller card.
- HUD Team row has a "+ cost" button that buys the Slots upgrade (team size).
- Not yet verified in play: pulling the lever with the prompt (lever animation), a real Robux purchase.

## Blender model kit (in progress)
- Blender 5.3.1 installed via Homebrew. `blender/gen_kit.py` generates one bevelled chunky mesh per rig part (BeastBody/Head/Jaw/Neck/Tail1/Tail2/Leg/Spike/Wing, TribeTorso/Head/Hair/Arm/Leg/Wrap/Tip) -> `blender/kit/*.fbx`, plus `blender/preview.png`. Run: `/Applications/Blender.app/Contents/MacOS/Blender --background --python blender/gen_kit.py -- <outdir>`.
- Each mesh fills a unit box; the game stretches a MeshPart to the old block part's Size, so they are drop-in replacements for the Part of the same name (rig/animation stays name-driven).
- **Wired in.** The 16 meshes were uploaded in one go (`blender/kit/FFKit.fbx` via File > Import, one import gives one MeshPart per part) and their ids are in `Config.Meshes`. `Models.LoadMeshes()` (called at the top of Server.lua) loads each with `AssetService:CreateMeshPartAsync` into templates; `mesh(key, ...)` in Models.lua clones one, sets Size/CFrame/Color, and falls back to the old block Part if a mesh fails to load. Re-upload recipe: edit gen_kit.py, run Blender, File > Import the FFKit.fbx (file picker is single-select), read the new MeshIds off the imported model, paste into Config.Meshes, delete the imported `FFKit` model before saving.
- Still blocks: BeastWing is uploaded but not used (a mirrored left wing mesh is needed, so wings are still slabs); the head mesh includes small horns on every dino; all dinos share one body shape and all tribesmen one body, recoloured. Next: per-species silhouettes, neon accents baked in, enemy-specific parts.
- Style decision from the reference recordings: the reference game is chunky/blocky Roblox-style units with neon accents, auras, rarity name tags above units and silhouetted "???" chase units on roller pedestals showing "1 in N" odds. Smooth organic meshes were tried first and clashed with that, so the kit is bevelled toy-brick style.
- Ideas from the reference not built yet: roller pedestals showing the chase unit silhouette with "1 in N" odds + power + price, Auto Roll toggle, free roll, auras/trails cosmetics, Battle Pass / limited-time event shop buttons, rarity-coloured name tags over units, jackpot roll.

## Unique species (second mesh upload)
- `blender/gen_species.py` (run like gen_kit.py) builds 27 more meshes: per-archetype Body/Head/Tail2/Leg for Rex (raptor), Horn (ceratopsian), Armor (ankylosaur/shelled), Fly (glider + wing), Titan (heavy primal), plus tribe gear (Cape, Headdress, Hood, Drum, Orb, Axe, TuskHelm). Exports `blender/kit/FFSpecies.fbx`; previews `blender/species_beasts.png`, `species_tribe.png`. Ids are in `Config.Meshes`.
- `Models.lua`: `UNIT_SPECIES` (dino id -> archetype), `enemySpecies(name)` (keyword match), `LEG_SIZE`, `TRIBE_GEAR` (tribe id -> gear). `buildBeast` picks `<Species>Body/Head/Tail2/Leg` with a fallback to the shared Beast mesh. Flyers use the FlyWing mesh (left one rotated 180 degrees to mirror). Armor enemies skip the old Shell overlay.
- Fixed: flyer eyes ignored the 4-stud lift and floated under the body.
- Re-upload recipe is the same as the first kit: File > Import (single-select panel, needs brief full-screen control), read MeshParts' MeshId, POST to a local receiver, destroy the imported model before saving.
- Known gaps: FlyWing looks thin/stick-like from the front; tribesmen are still skin + cloth recolours with gear; boss extras not re-checked on the new bodies; no fights watched with the new species; phone sizes untested.

## Roller odds, Auto Roll, name tags, boss polish
- Rollers window: each rarity row also shows "1 in N" (when < 50%). Owned rollers have an Auto button next to Luck: repeats Roll x1 every 1.4s while the roller is owned and Flint covers it; stops itself when you can't afford it. Client-only (`Client.lua`, near the Luck button).
- `Models.Unit` adds a `Tag` BillboardGui (unit name in its rarity colour, 112x22, MaxDistance 55). Identical units standing together overlap tags a bit.
- Boss extras shrunk: ring 4.6 studs @ 0.6 transparency, dimmer light, smaller horns/crown (crown is SmoothPlastic, not Neon, to stop bloom smear). Horns now sit on the head.
- Flyers: thicker, steeper wings (3.4x0.7x2.2, 22 degrees).
- Verified on a throwaway build: boss wave in Magma with the new bodies fought (damage numbers, no Output errors). Not verified: animations up close, boss attack visuals, phones.
- Studio quirk: the command bar/Output lag behind when an install is running; wait for "Installed!" before the next command, and use `find(x, 1, true)` (plain) when checking script Source.

## World prop kit (Blender) - uploaded and live
- `blender/gen_world.py` builds 15 faceted low-poly props: WTreeTrunk, WLeaves, WRock1/2/3, WMushStem, WMushCap, WCactus, WCrystals, WIce, WTorchPole, WTorchBowl, WTotemSeg, WBoneArch, WPillar. Output: `blender/kit/FFWorld.fbx`; previews `blender/world_preview.png`, `world_preview2.png`.
- `World.lua`: `loadMeshes()` (keys matching `^W%u` in `Config.Meshes`) + `wmesh(parent, key, name, size, cf, color, material)`. tree/rocks/torch/totem/mushroom/cactus/crystals/spike/boneArch/gate pillars/shrine pillars use the mesh when its template exists, else the old blocks. So nothing changes in game until the ids are added to `Config.Meshes`.
- DONE (ids in `Config.Meshes`, saved). Remaining: volcano, floating islands, sauropod statues, skull gate, lobby walls still block-built; sizes in wmesh calls tuned only by eye in edit view. (old TODO: import FFWorld.fbx in Studio (File > Import, needs the picker), read each MeshPart's MeshId (POST to a local receiver as before), add the W* ids to `Config.Meshes`, reinstall, preview the camp and arenas, tune sizes (sizes in the wmesh calls are first guesses), then save.

## Free Roll
`Config.FreeRollCooldown = 300`, `profile.freeAt`, `Actions.FreeRoll` (free Ember roll), HUD menu tile 'Free Roll' (shows FREE! or m:ss). Unit name tag height staggered by `(seed % 3) * 1.1`.

## Landmark kit (Blender) - live
- `blender/gen_landmarks.py` -> `blender/kit/FFLandmarks.fbx`: WSauro (statue, ~51x131x175), WSkull (22x18x17), WVolcano (375x192x373), WIslandTop, WIslandRock. Modelled at real stud size; BBOX lines printed at export give the Size/centre used in `World.lua` wmesh calls. Ids in `Config.Meshes`.
- GOTCHA: FBX import mirrors Z, so direction-sensitive meshes (skull face, statue head) are rotated 180 deg about Y in Lua with the centre z negated. x-symmetric meshes only.
- Volcano: lava streams are Lua beams placed outside the slab rocks (r 58 -> 198, dia 7); crater/smoke/lava glow still Lua. Islands keep Lua palm, waterfall and crystal tip. Old block versions remain as fallbacks when a mesh id is missing.
- Unchecked: direction of the species/tribe meshes (head/snout/tail) was only seen side-on at a distance; if a head looks backwards, apply the same 180 deg fix in Models.mesh().

## Gate + wall kit (Blender) - live
- `blender/gen_gates.py` -> `blender/kit/FFGates.fbx`: 8 zone crests (WCrestLeaf/Sun/Tar/Frost/Flame/Gem/Bones/Heart), WMerlon, WPennant, WTower. Ids in `Config.Meshes`.
- `World.lua`: `CRESTS` table (mesh, size, colour, material, transparency) used by `gateCrest` (old block crests are the fallback); `buildWalls` uses WMerlon + WPennant; `cornerTowers(lobby)` adds 4 round corner towers with a gold orb at (+-129, +-129). Crest sizes were set by eye.
- Still block-built: wall bands/checker strips, lobby ground tiles, distant hills (terrain), road/medallion discs.

## Model facing check (done)
- Dino + tribesman meshes face the right way (checked side-on and front-on; heads/snouts/tails correct). Only single-piece landmarks (skull, statues) needed the 180 deg fix. Sauropod statues now face the camp (west one yaw -90, east one yaw 90).

## USER CHECKLIST (asked mid-session, do AFTER the current Blender/model work)
1. Per-soldier stat display shown to players when picking/summoning: damage, health, plus other metrics (attack speed, range, rarity, tier, ability) - Tribe window cards + roll reveal.
2. Unlock index / collection (extend the Codex): which soldiers are unlocked vs locked, counts, rarity filters.
3. Lever roll animation: slot-machine style cycling through many different soldiers, slowing, landing on the rolled soldier, with its rarity shown on top as "1 of N" (N from the roller odds). Applies to every roller lever (Ember/Fossil/Sky/Primal) and Auto Roll should skip or fast-forward it.

## Shrine centrepiece kit (blender/gen_shrines.py -> FFShrines.fbx)
- WShrineBrazier (Ember), WShrineRibs (Fossil), WShrineSpire (Sky), WShrineSpikes (Primal) replace the code-built centrepieces in World.lua (block fallbacks kept if a mesh is missing). Sizes: 6.8x3x6.8, 7.4x5.6x7.4, 10.4x8.2x10.4, 9.6x6.6x9.6. Seen in edit view for Ember + Primal only; Fossil/Sky not closely checked.

## Stats panels, Codex index, lever roll reel (done)
- `Config.UnitStats / UnitHealth / UnitOdds`. Health is REAL: each equipped unit adds `floor((10 + power*0.6) * TierMult)` to max HP (`maxHp(st)` in Server.lua; refreshed in rebuildTeam). Test: 3x Reed Spearman -> 136 HP (100 base + 3x12).
- Client helpers after `rarityOf`: `statList`, `oddsText`, `fillDetail` (portrait + rarity + "Ember 1 in 29" + 5 stat chips). Used by the Tribe window (hover/click a card), Codex (hover/click a cell) and the reveal cards.
- Codex: All / Tribe / Dino / Missing filters, per-kind discovered counts, bottom detail strip, undiscovered shown as silhouettes.
- Reveal (`showSummon`): each card runs a slot-machine reel through the shrine's pool (13 + 3*(i-1) flips, slowing), lands on the real result, then shows "1 of N" on top (N = 1/chance with current luck) and the stats. Auto Roll (`autoRolling`) and Fuse skip the reel.
- TopBar (Home/Battle) is ZIndex 0 so open windows draw over it.

## Wording pass (popular-game labels) - done
Player-facing words now match what top Roblox simulators/gacha games use. Internal ids/keys are unchanged (windows still named Tribe/Shrines/Zones/Codex; actions Summon/Release/Fuse).
- Menu: Units, Roll, Upgrades, Worlds, Quests, Index, Ranks, Free Roll. Top bar: Lobby / Battle. Buttons: Sell Commons, Merge x3, Equip Best, Roll Again, Auto Roll, Teleport, Back to Lobby.
- Shrines are "Rollers" (Ember/Fossil/Sky-Bone/Primal Roller). Upgrades: Damage, Team Slots, Flint Boost, Luck, Health. Merge tiers: Golden / Rainbow / Mythic (was Mutated/Ancient/Mythic). Quests: Monster Hunter, Wave Clearer, Roll Master, Boss Slayer (Client QICON is keyed by quest NAME - update both together).
- Red dots on Units (stronger unit in storage / empty slot), Roll (can afford a roll), Upgrades (can afford one), Quests (claimable).
- Testing tip: in a playtest, the lever can be pulled from the client command bar: `prompt:InputHoldBegin(); task.wait(prompt.HoldDuration+0.15); prompt:InputHoldEnd()` on `FangFlintMap.Camp.EmberShrine.Lever.Knob`'s ProximityPrompt (teleport the character next to it first). Background key presses (app_key "e") do NOT reach the game.

## Tooltips + phone pass
- Menu tiles show a tooltip on hover (TOOLTIPS table in Client.lua, 3s). Verified with a REAL mouse move only: background app_click/scroll never trigger MouseEnter, so use full-screen control + mouse_move to test hover. The tooltip can overlap an open window; acceptable for now.
- Badge dots now pulse (UIScale tween).
- baseScale also respects width (`min(h/720, w*0.95/940)`, floor 0.4) so portrait phones shrink the UI to fit. NOT tested on a real phone/portrait viewport.
- ATTACK "or click / F" hint hidden on touch devices. Small stat text raised to 12-15px. Quest rows show only the description (names were pushing text under the Done button).

## Phone test results
- Simulated in a playtest: move the FangFlintUI children into a clipped Frame of phone size and set the `TestViewport` Vector2 attribute on FangFlintUI (Client.lua `viewport()` reads it). 844x390 landscape: every window fits. 320x560 portrait: HUD/menu/Units/Upgrades fit; Rollers fits only at ~0.3 scale (unreadably small), so the installer now sets StarterGui.ScreenOrientation = LandscapeSensor (phones play landscape).
- Fixes: toast holder scales; window scale now fits both width and height (min 0.2); on narrow screens windows centre fully; buttons can only hold ONE UIScale, so screen scaling of buttons goes through the `BaseScale` attribute + `setBaseScale()` (the goal tracker and ATTACK button were previously not scaling at all).
- Careful when testing: an open window covers the menu tiles, so a second tile click lands on a unit card (that toggled equip once; undone).

## Rendered 2D icons (reference: ScreenRecording 22-33-16)
- blender/gen_icons.py renders 12 glossy, black-outlined, transparent-background PNGs (blender/icons/ff_*.png). Uploaded via Studio's Import Queue (folder button -> pick files with a rubber-band drag; shift/cmd-click does not multi-select in the macOS picker) -> Start Import. Asset ids read from create.roblox.com/dashboard/creations/development-items?activeTab=Image (the list loads partially; reload to see the rest). ff_power (lightning bolt) is rendered but its id was not captured yet.
- Config.Icons (ids) + Config.IconFor (drawn-icon kind -> rendered image). drawIcon() uses the image when present, else the old drawn shapes.
- Menu tiles: art pops over the tile top; labels have a heavy dark outline. Rollers have a "???" teaser sign with "1 in N" (rarest unit) above each pedestal.
- Install timing: the command-bar install finishes in ~1s; do not sleep 85s. Wait ~5s and screenshot.
- Reference ideas still not built: right-side HUD (Rewards w/ red dot, Battle Pass + Claim, timed 2X Flint boost, Jackpot Roll, Invite), currency rows with big icons, Auto Roll price sign at the lever, silhouette models on pedestals.

## Right-side HUD
- Top right: Invite a Friend (SocialService prompt), Rewards (gift icon; red dot when the daily reward is ready; opens Quests), a 2X FLINT timer chip (only while a boost runs) and a Goals tile (next goal + progress; turns orange with a Claim! pill and red dot when a goal is ready; opens Goals). The old centre-top goal tracker is hidden (logic kept; it feeds the tile via updateRight).
- Boost: claiming the daily reward also grants Config.DailyBoostSecs (30 min) of Config.BoostMult (2x) Flint from kills. Stored as profile.boostUntil (unix seconds); sent to the client in data + a "Boost" event.
- Not verified: the boost timer chip and the Claim! state (nothing ready on the real save and I did not claim the daily), Invite prompt, phone sizes.

## Lever + pedestals
- Each roller has a dark mystery silhouette of its rarest unit floating above the crystal (built at runtime in Server.lua from Models.Unit, tinted black; stripped of tags/lights), with a "???" + "1 in N" sign above it. The lever knob is a big red ball with a "Pull to Roll!" sign (cost + a hint that Auto Roll is in the Roll menu).
- Silhouettes only exist while playing (they need the loaded meshes), so edit view shows nothing there.
- Not done: no separate Auto Roll price sign/pedestal in the world; silhouette does not bob/spin; silhouette ignores the Robux-locked state.

## Currency rows
- Flint / Power / Team moved from the top-left panel to bottom-left rows (like the reference): a dark pill with a big rendered icon popping out of its left edge and a big outlined number (Team keeps its "+ cost" slot button). The menu column is now anchored to the top-left (below the Roblox top bar) so the two never share space on normal screens.
- Not verified at realistic sizes: the Studio game view is only ~350px tall, where the menu (392px at scale 1) and the rows overlap. On a 720p+ screen they should not; phones (~390px tall landscape) rely on the 0.54 scale and are untested. ff_power (lightning bolt) is still the drawn fallback because its asset id is not captured.

## Lever board + lever animation
- Next to each lever: a wooden "UPGRADES" board (part attribute UpgradeBoard). Client.lua puts a SurfaceGui on it (player PlayerGui, Adornee = board) with LUCK (Fortune) and ARMY SIZE (Slots) rows: level, effect and a green "+ cost" button (grey when unaffordable / MAX). Buttons call the normal Upgrade request, so server rules apply.
- Lever pull (Server.lua prompt handler): pull down 0.32s, hold, then elastic spring-back 0.7s. Tested on a throwaway build by sampling the knob height (it swings down and overshoots back to rest).
- Testing gotcha: the lever prompt only fires within MaxActivationDistance = 12 studs of the HumanoidRootPart; teleport to kn.Position + Vector3.new(0,-5,1) (about 5 studs) before InputHoldBegin().

## Battle Pass
- XP: kill +1, boss kill +10, cleared wave +5 (Config.PassXp). 12 tiers, tier t needs 30+15(t-1) XP (Config.PassTierXp). Saved: passXp, passPremium, passFree / passPrem (tables keyed by STRING tier, a sparse int-keyed table can't be saved in a DataStore).
- Free track: Flint (zone kill reward x (4+2t)), +10 min 2X Flint on tiers 4/8/12, units Flint Hunter (t6) and Ochre Seer (t12). Premium: Flint x (10+5t), +20 min 2X on 3/6/9/12, units Skyfin Glider (t3), Tusk Warden (t6), Cragtail Brute (t9), Emberhorn Rex (t12). All in Config.PassReward / Config.PassUnits.
- Premium is a Robux developer product: set Config.PassProduct (id) and Config.PassPrice. Until then Studio unlocks it for free and live servers say "Coming soon!". Receipts are handled in ProcessReceipt.
- UI: Battle Pass tile (right HUD under Goals; orange + Claim! badge when something is claimable) and a horizontally scrolling Pass window (FREE row + PREMIUM row per tier). Server actions: ClaimPass(tier, track), BuyPass.
- Tested on a throwaway build seeded at 900 XP (tier 9): free claim, premium unlock, premium + free unit claims, "tier not reached" and "already claimed" rejections. Not tested: real Robux purchase, XP gain from real fights, phone layout.

## Small-screen HUD fix
- The left menu used to be re-anchored to the middle of the screen (`hud.Position = 0.5` in the HUD scaling block), which put it on top of the currency rows. It now sits at (14, 58) under the Roblox top bar.
- UPDATE: the 4x2 strip on short screens was removed (it barged into the middle of the screen). The menu is always the vertical 2-column stack; on short screens only its scale shrinks: scale = min(baseScale, (viewportH - 64 - currencyRowsH - 10) / 392), clamped 0.4-1.
- Checked in Studio's ~350px-tall game view and with the TestViewport attribute at 844x390. 720p and taller was checked by arithmetic only (my Studio window is too short to show it, and simulating 1280x720 in a 350px window overflows by design).

## Lever (Blender) + board
- Lever is a Blender kit (blender/gen_lever.py -> FFLever.fbx, ids WLvStem/WLvGrip/WLvCap/WLvHousing in Config.Meshes): hinge bracket, rod with collars, a HORIZONTAL ridged cylinder grip with gold end caps. World.lua falls back to the old cylinder + ball if the meshes fail to load. Mesh path pivot offset is CFrame.new(0, 2.8, 0) (stored in the Offset attribute; the server animation just reads attributes).
- The upgrade board draws on both faces and a watchdog in Client.lua rebuilds it if its gui disappears. The board is a CLIENT SurfaceGui, so it only shows while playing; in Studio's edit view it looks blank by design.
- TESTING GOTCHA: the lever prompt has HoldDuration 0.25. In the command bar use prompt:InputHoldBegin(), task.wait(0.5), prompt:InputHoldEnd(); a shorter hold never fires Triggered (this once looked like "the lever does not animate"). Verified: grip Y swings 8.4 -> 9.5 -> 6.3 -> 8.4 on a pull.

## Playtest-notes pass (Dec 17)
- Lever reel can no longer be dismissed mid-roll (`revealBusy`); Roll Again is locked too.
- Gamepasses (Studio unlocks free; set ids in Config for real Robux): `Config.InstantProduct` (skip reel, R$199 button on the reveal card), `Config.AutoProduct` (Auto Roll window with SELL/KEEP chips for Common/Uncommon/Rare; start/stop; server auto-sells only non-equipped units of chosen rarities while `st.autoOn`). Profile fields `instantRoll`, `autoRoll`, `autoSell`.
- Speed upgrade (`Config.Upgrades` id Speed, max 12, +1.5 walk speed each; base 16). Applied on spawn and on upgrade.
- Worlds window shows `Config.ZoneRecPower(zone)` (= zone.hp * 0.8) vs your army power. Army Power row already shows total power.
- Right HUD tiles hide while any window is open (fixes Rewards-over-Goals overlap). Signposts now read "» TEXT »". Menu icons re-centred.
- Spawn brightness spike: cause not found. Mitigated by shrinking the volcano light (120 range -> 60) and raising Bloom threshold 1.6 -> 2.0. Tell me if it still happens and roughly where you stand.
- Remote rate limit is 0.12s per player: when testing from the command bar, wait 0.3s between InvokeServer calls or they return "Slow down!".
- NOT done yet: hallway of connected arenas with gates between stages (replaces portals/islands), per-enemy Flint by stage with bigger enemy types (replaces waves).

## Hallway (replaces island portals)
- Stages are chained along +Z: `Config.StageFirstZ`=330, `StagePitch`=240 (170 arena + 70 rest area), `ZoneCenterZ(i)`, `ZoneIndexAtZ(z)`, `GateOpen(bestWave, unlocked, i)`. Side walls run the whole way; a rest area with a gate (`GateBarrier`, attrs StageIndex/StageName/NextName/NextPower) sits 120 studs past each stage's centre.
- Gate opens for good when you clear a stage once (first wave clear sets bestWave>=1 and unlocked[next]=true). Client makes the barrier non-solid + updates the GATE sign; the server also pushes you back if you somehow get past a shut gate. Worlds window now teleports only to stages whose gate is open; Flint unlock costs are gone (`Actions.Unlock` is unused).
- Walking into a stage starts its fight (`enterStage`); leaving the hallway ends it. Waves are now "rounds": gentler growth (`WaveHpGrowth` 1.06, reward 1.05), 6-10 foes + one big "Great ..." brute per round (6x HP, 1.8x dmg, 6x Flint), boss every 5th round. Flint is paid per kill (reward scales by stage).
- BUG FIXED (was live since the Battle Pass build): `addPassXp` was defined below `waveCleared`, so every wave clear threw "attempt to call a nil value" and the wave never advanced. Now forward-declared.
- Lobby -> stage 1 is still the Battle portal / Worlds window (teleport); the lobby is not physically connected to the hallway.

## Lobby connected to the hallway
- Lobby +Z wall now has a 36-wide doorway (wall split into two pieces in `buildWalls`) under a "BATTLE HALLWAY" lintel. `buildEntrance` builds a 40-wide walkway (checkered path, side walls, torches, floor arrows) from z=134 to the stage-1 end wall, which has a 40-wide opening. Walking it from the lobby lands you in Fernwood and starts the fight (`enterStage`).
- Lobby clutter cut: only the first portal remains, relabelled QUICK TELEPORT; the other 7 world portals are gone (Worlds menu teleports to opened gates). Signpost + floor arrows now point at the doorway. Trees are kept clear of the doorway.
- Testing gotcha: Humanoid:MoveTo times out after 8s, so re-issue it each second when walking a long way from the command bar.

## Robux products (created in Creator Hub, universe 10788969553)
Developer products (Managed Pricing OFF so prices stay fixed): Instant Roll R$199 = 3747382012, Auto Roll R$399 = 3747382235, Battle Pass Premium R$399 = 3747382333, Sky Roller R$249 = 3747382419, Primal Roller R$499 = 3747382518. Ids are in `Config.lua` (RollerProducts, PassProduct, InstantProduct, AutoProduct); if you change a price in the Hub, update `*Price` in Config so the button text matches.
With ids set, Studio no longer free-unlocks these; the buy buttons prompt a real purchase (a test prompt in Studio). ProcessReceipt grants each; Tested end to end on a throwaway build with Studio test purchases (no charge): Instant Roll (R$199 shows 180 with Roblox Plus) and Sky Roller each opened the Buy prompt, completed, and ProcessReceipt granted them (a second buy replied "already own"). Auto Roll, Premium Pass and Primal Roller use the same receipt path but were not clicked through.

## Later-stage check
Looked at all 8 stages from edit mode (Fern grass, Ash desert, Tar swamp, Frost snow, Ember cliffs, Crystal purple, Cloud/moon, Candy pink): each has its own palette, props and sky, gates/rest areas are visible between them. A throwaway playtest confirmed the gate guard: teleporting past Fernwood's closed gate bounced the player back to z=442 and held there. Stages are fairly sparse (a big flat disc + ring of props) - a candidate for a detail pass. Walking by hand through gates 2-8 was not tested.

## Stage detail pass
Every stage now gets (in `buildArena`, the "detail layer" block): five braziers per side wall plus hanging banners in the stage's accent colour, 16 ground patches, 40 pebbles, and a landmark in the far-left corner (off-centre so the path stays clear): Fern giant tree with glowing fruit, Ash sandstone arch with a sun, Tar rib-bone arches over a glowing tar pool, Frost glacier spires, Magma lava vent, Crystal giant crystal clusters. Peaks keeps its giant skull and Heart its beating heart. Checked from edit-mode cameras only (Fern..Crystal); Peaks/Heart not re-viewed, and the Magma vent reads as a dark spike with yellow prongs - tweak if it looks off up close.

## Fight play-test (throwaway build: gates forced open, enemy HP x0.03, dmg x0.3)
- Travelled through all 8 stages; every stage logged a WAVESTART (Fern, Ash, Tar, Frost, Magma, Crystal, Peaks, Heart). Enemies, Great brutes and the HP bars all show.
- Ash: threw spears from ATTACK and cleared wave 1 -> WAVECLEAR, "gate to Tarpit Mire is open", wave 2 started.
- A 1-unit team was knocked out in Frost, Magma and Crystal and got sent to the lobby. That is the intended "team knocked out" path, but it also means
  a `Travel` call made while the character is respawning returns `{ ok = false }` with no msg (getRoot is nil). Harmless, but a player spamming the Worlds menu right after a wipe sees nothing happen.
- NOT tested: balance with real HP, a full clear of stages 3-8, boss rounds (every 5th wave), the lobby tint after a knockout.

## Smaller HUD + early-roll guarantees (research-backed, see caveats)
- HUD: left menu tiles scale x0.78 (was 1.0), right-hand Goals/Pass tiles x0.82, the stage banner is a 300x46 translucent pill (name + "Wave N | X foes left", Best dropped), the big centre banner is 360x54 and up top, and shows for 1.1s instead of 1.6s.
- Rolls: #3 is Uncommon or better, #8 is Rare or better, and a pity rule forces Rare+ after 29 straight rolls below Rare (`p.pity`, saved in the profile). In-game currency only, nothing is tied to Robux.
- Verified on a fresh throwaway profile: rolls 3 and 8 were Unc and Epi. NOT verified: the 30-roll pity trigger (a natural Rare always showed up first).
- Research (web search, this session): evidence is thin. Roblox's own docs say get new players to the fun within ~5 minutes and name core loop, first-time experience and performance as the D1 levers. A 2024 study of 21 teens found NO significant effect of hue/saturation on emotion. Pity-system claims come from commentary, not controlled studies. We did not find numeric Roblox D1/D7 benchmarks (they are in the Creator Dashboard analytics for this game once it has players).

## Smooth-model pass (third mesh upload, this replaces the "toy-brick" look)
- `gen_kit.py`: `box()` now applies a deep soft bevel (`ROUND = 0.42`); the beast and tribe parts (body, neck, head, leg, torso, head, hair, arm, leg) are rebuilt from ellipsoids with 24x14 spheres (half the polygons of the first try so many units stay cheap). `gen_species.py`: every plain 3-argument `box()` became `ell()` (64 of them); thin slabs (wing panels, frill) stay boxes.
- Re-uploaded `blender/kit2/FFKit.fbx` and `FFSpecies.fbx` through File > Import (picker, brief full-screen control), read all 43 MeshIds off the imported models, patched them into `Config.Meshes` by name (BeastSpike's id did not change), deleted the imported models. Old `blender/kit/` files are the previous upload and are kept for reference.
- This reverses the earlier "smooth organic clashed with the blocky reference" decision, because the user's latest feedback was that the game still looks blocky and unpolished.
- Seen: the four equipped tribesmen in the lobby on the real save (round heads, rounded limbs). NOT yet seen: dinos and enemies in a fight, flyers, boss extras, framerate with many units, phone sizes.

### Dino close-up check (after the smooth-model upload)
- Viewed 7 dino units (Nibble..Emberhorn) in a row and close-ups of Snapjaw/Thornback on the real build, edit mode only (no fight, so the real save was untouched).
- Good: bodies, legs, feet and necks read as smooth vinyl toys.
- Still blocky / off: **BeastTail1 is a rounded brick** (long slab then a ball for tail2), **BeastJaw is a flat slab** hanging under the head, spikes are flat-colour pyramids, Rex head looks small next to the body. Fix = in `blender/gen_kit.py` turn `tail1` (line ~157) and `jaw` into ellipsoids/tapered cones, then re-run the import steps above. Not done yet.

### Tail/jaw/spike fix (fourth mesh upload, FFKit only)
- `gen_kit.py`: `tail1`, `tail2`, `jaw` (+ new chin) now ellipsoids; spikes get a rounded base and 16 sides. FFSpecies was unchanged. Re-imported `blender/kit2/FFKit.fbx`, patched the 16 kit ids into `Config.Meshes`, deleted the import.
- Viewed Nibble/Mudwaddle/Snapjaw/Thornback/Cragtail/Emberhorn in edit mode: tails round, jaws smooth. Rex head still smallish; flyers, titans, bosses and a real fight not re-viewed.

### Flyers/bosses view, welcome card, brightness mitigation
- Viewed Skyfin, Rimeback Titan, Stormcrest Drake, Magmaback Colossus and enemies (Tar Hound, Great Tar Crawler, two bosses) on the new meshes in edit mode: all read cleanly.
- Welcome card shrunk 460x330 -> 420x262 (scale x0.9, tighter rows). Not seen in-game (real save has already seen the intro).
- **Brightness spike (UNCONFIRMED mitigation, not a verified fix):** could not reproduce it. Likely causes were Atmosphere Glare 0.35 + SunRays facing a low sun and high bloom in Magma/Crystal/Heart (0.5-0.59). Now Glare 0.1, SunRays 0, bloom capped at 0.38. If it still happens, note where the player stood and which zone.
- Difficulty: real save (166 power) vs Config.ZoneRecPower: Fern 14, Ash 128, Tar 1200. Not play-tested with the real team, so left alone.

### Stage art pass 2 (ground-level/top-down review)
- Reviewed Fern (ground), Magma (ground + top-down), Heart (top-down). Fern and Heart already read well.
- Magma: floor was a plain dark disc. Added 16 glowing lava cracks (4 segments each, neon, non-colliding), 10 floating embers, and the combat-stage rim now glows per stage (`RIM` table in `buildArena`: Magma orange, Heart pink, Tar green, Crystal purple, Ash amber; others keep the pale lerp).
- Not re-viewed after the rim change: Ash, Tar, Crystal rings. Frost/Peaks/Fern unchanged.
- Top-down review of Tar, Crystal, Ash after the ring change: all cohesive. Tar ring toned to (80,180,70), Ash to (240,140,60) because the first values read lemon/lime. Frost and Peaks still not re-viewed.

## Feedback pass: one roller, lever lock, tutorial, lobby cleanup
- ONE roller (`Config.Shrines` = merged pool of every unit; Luck upgrade improves odds). Second roller (`Config.SecondRollerCost` 3000 Flint, profile flag `rollerTwo`) sits beside it; one lever pull then rolls 2 units (both go to the army; no pick-one UI yet).
- Server `st.rollLock` blocks a second pull while the reel plays (0.35 s if Instant Roll/Auto).
- Removed lobby signposts, floor arrows, Christmas light strings, 8 neon landing crystals; landing glow/beam no longer Neon; flowers 200->50; fireflies cut.
- Hallway: `Config.StageFirstZ` 330 -> 236 (doorway almost straight into stage 1).
- Quick-teleport pad moved to the east edge (100,0,58) as "WORLD TRAVEL"; its prompt opens the Worlds window.
- Tutorial: 3 steps with Next and Skip. Alert badges 12 px with a 1.12x pulse.
- Lag: CanTouch/CanQuery off on decorative parts, CastShadow off on small/neon parts and unit/enemy parts.
- Bloom lowered (0.15 intensity, 2.4 threshold) for the spawn-ring flare; unconfirmed.
- NOT done: pick-one-of-two UI, locking the World Travel pad until world 1 is cleared, rolling a Robux roller path (removed), true sculpted Blender models.

## Rolling redesign: free lever, soldiers on pedestals, buy what you like
- Lever (`Actions.Roll`) is FREE: rolls one soldier per owned roller (2nd roller = 3,000 Flint) into `st.offers` (session only, not saved). Client shows each offer as a billboard card above its pedestal (portrait, name, rarity, "1 of N", 3 stats, Buy button). Pulling again replaces the offers.
- `Actions.BuyOffer(slot)` charges `Config.OfferPrice` (Common 25, Uncommon 100, Rare 400, Epic 2000, Legendary 12000, Primal 80000) and adds the soldier. `Actions.Summon` now only serves the free roll. Roll lock `st.rollLock` applies.
- Auto Roll (gamepass) now rolls, then buys every offer whose rarity isn't marked SKIP (chips in the Auto Roll window).
- Cards are 2D billboards (client has no access to the server 3D models); a true standing 3D soldier would need Models moved to ReplicatedStorage.
- Untested: Auto Roll loop, a 2-pedestal view with both cards on screen, the Roll window labels.
