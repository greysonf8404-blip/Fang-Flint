local SOURCES = {}
SOURCES.Config = [=[
-- Fang & Flint : shared configuration (ReplicatedStorage.FangFlint.Config)
local Config = {}

Config.GameName = "Fang & Flint"
Config.CurrencyName = "Flint"
Config.StartingCash = 150
Config.BaseSlots = 3

Config.Rarities = {
	Common    = { order = 1, color = Color3.fromRGB(176, 164, 140), sell = 5 },
	Uncommon  = { order = 2, color = Color3.fromRGB(118, 196, 92),  sell = 20 },
	Rare      = { order = 3, color = Color3.fromRGB(78, 156, 232),  sell = 80 },
	Epic      = { order = 4, color = Color3.fromRGB(176, 96, 226),  sell = 400 },
	Legendary = { order = 5, color = Color3.fromRGB(250, 176, 46),  sell = 2500 },
	Primal    = { order = 6, color = Color3.fromRGB(236, 64, 52),   sell = 15000 },
}

-- kind: "Tribe" (tribesman) or "Dino"
-- power: damage per attack; rate: attacks per second; range in studs
Config.Units = {
	-- Tribesmen
	Pebbler   = { name = "Pebble Tosser",   kind = "Tribe", rarity = "Common",    power = 3,   rate = 1.2, range = 40, color = Color3.fromRGB(150, 110, 70),  accent = Color3.fromRGB(200, 190, 170), scale = 1.0 },
	Reedspear = { name = "Reed Spearman",   kind = "Tribe", rarity = "Common",    power = 4,   rate = 1.0, range = 40, color = Color3.fromRGB(120, 140, 70),  accent = Color3.fromRGB(230, 220, 160), scale = 1.0 },
	Flinthunt = { name = "Flint Hunter",    kind = "Tribe", rarity = "Uncommon",  power = 9,   rate = 1.0, range = 44, color = Color3.fromRGB(110, 80, 60),   accent = Color3.fromRGB(80, 80, 90),    scale = 1.05 },
	Drummer   = { name = "Hide Drummer",    kind = "Tribe", rarity = "Uncommon",  power = 7,   rate = 1.5, range = 40, color = Color3.fromRGB(170, 90, 50),   accent = Color3.fromRGB(240, 220, 190), scale = 1.05 },
	Ochre     = { name = "Ochre Seer",      kind = "Tribe", rarity = "Rare",      power = 20,  rate = 1.0, range = 50, color = Color3.fromRGB(190, 100, 40),  accent = Color3.fromRGB(255, 210, 90),  scale = 1.1 },
	Tusk      = { name = "Tusk Warden",     kind = "Tribe", rarity = "Epic",      power = 44,  rate = 1.0, range = 46, color = Color3.fromRGB(90, 70, 55),    accent = Color3.fromRGB(245, 240, 225), scale = 1.25 },
	Sunchief  = { name = "Sun Chieftain",   kind = "Tribe", rarity = "Legendary", power = 105, rate = 1.1, range = 55, color = Color3.fromRGB(200, 140, 40),  accent = Color3.fromRGB(255, 90, 40),   scale = 1.4 },

	-- Dinos
	Nibble    = { name = "Nibbleback",      kind = "Dino",  rarity = "Common",    power = 5,   rate = 1.0, range = 38, color = Color3.fromRGB(130, 170, 90),  accent = Color3.fromRGB(230, 210, 120), scale = 0.8 },
	Mudwaddle = { name = "Mudwaddler",      kind = "Dino",  rarity = "Common",    power = 6,   rate = 0.9, range = 38, color = Color3.fromRGB(120, 95, 70),   accent = Color3.fromRGB(170, 150, 110), scale = 0.9 },
	Snapjaw   = { name = "Snapjaw",         kind = "Dino",  rarity = "Uncommon",  power = 13,  rate = 1.1, range = 40, color = Color3.fromRGB(60, 130, 120),  accent = Color3.fromRGB(240, 200, 80),  scale = 1.0 },
	Thornback = { name = "Thornback",       kind = "Dino",  rarity = "Rare",      power = 28,  rate = 0.9, range = 42, color = Color3.fromRGB(100, 120, 60),  accent = Color3.fromRGB(200, 80, 50),   scale = 1.25 },
	Skyfin    = { name = "Skyfin Glider",   kind = "Dino",  rarity = "Rare",      power = 31,  rate = 1.0, range = 52, color = Color3.fromRGB(90, 140, 200),  accent = Color3.fromRGB(240, 240, 255), scale = 1.1, flies = true },
	Cragtail  = { name = "Cragtail Brute",  kind = "Dino",  rarity = "Epic",      power = 64,  rate = 0.8, range = 42, color = Color3.fromRGB(110, 105, 100), accent = Color3.fromRGB(230, 120, 40),  scale = 1.55 },
	Emberhorn = { name = "Emberhorn Rex",   kind = "Dino",  rarity = "Legendary", power = 150, rate = 0.9, range = 48, color = Color3.fromRGB(150, 40, 30),   accent = Color3.fromRGB(255, 150, 30),  scale = 1.9 },
	Glacier   = { name = "Rimeback Titan",  kind = "Dino",  rarity = "Primal",    power = 340, rate = 0.8, range = 50, color = Color3.fromRGB(170, 215, 240), accent = Color3.fromRGB(80, 150, 230),  scale = 2.3 },
	Stormcrest= { name = "Stormcrest Drake",kind = "Dino",  rarity = "Primal",    power = 420, rate = 1.0, range = 60, color = Color3.fromRGB(60, 50, 110),   accent = Color3.fromRGB(120, 230, 255), scale = 2.0, flies = true },

	-- Season 2 additions
	Scout       = { name = "Skyspear Scout",   kind = "Tribe", rarity = "Rare",      power = 24,  rate = 1.2, range = 56, color = Color3.fromRGB(90, 130, 110),  accent = Color3.fromRGB(240, 240, 200), scale = 1.05 },
	Huntress    = { name = "Moonlit Huntress", kind = "Tribe", rarity = "Epic",      power = 58,  rate = 1.3, range = 58, color = Color3.fromRGB(70, 70, 110),   accent = Color3.fromRGB(190, 200, 255), scale = 1.2 },
	Stormcaller = { name = "Stormcaller",      kind = "Tribe", rarity = "Legendary", power = 140, rate = 1.2, range = 60, color = Color3.fromRGB(50, 60, 100),   accent = Color3.fromRGB(120, 230, 255), scale = 1.45 },
	Elder       = { name = "Elder of Embers",  kind = "Tribe", rarity = "Primal",    power = 380, rate = 1.1, range = 62, color = Color3.fromRGB(140, 40, 30),   accent = Color3.fromRGB(255, 180, 60),  scale = 1.7 },
	Venomfang   = { name = "Venomfang",        kind = "Dino",  rarity = "Rare",      power = 30,  rate = 1.2, range = 40, color = Color3.fromRGB(110, 60, 150),  accent = Color3.fromRGB(170, 240, 90),  scale = 1.0 },
	Crystalback = { name = "Crystalback",      kind = "Dino",  rarity = "Epic",      power = 78,  rate = 0.9, range = 44, color = Color3.fromRGB(120, 90, 190),  accent = Color3.fromRGB(200, 170, 255), scale = 1.6 },
	Bonewing    = { name = "Bonewing Pterror", kind = "Dino",  rarity = "Legendary", power = 160, rate = 1.0, range = 58, color = Color3.fromRGB(225, 215, 190), accent = Color3.fromRGB(200, 70, 60),   scale = 1.6, flies = true },
	Colossus    = { name = "Magmaback Colossus", kind = "Dino", rarity = "Primal",   power = 470, rate = 0.8, range = 52, color = Color3.fromRGB(90, 30, 25),    accent = Color3.fromRGB(255, 120, 40),  scale = 2.6 },
}

-- Shrines: where you summon. weights are relative.
-- Uploaded Blender meshes (blender/gen_kit.py, one unit-box mesh per rig part). Models.lua stretches each to the
-- old block part's Size. If an id fails to load the old block part is used instead.
-- Blender-rendered 2D icons (uploaded Images; see blender/gen_icons.py). drawIcon() falls back to drawn shapes without an id.
Config.Icons = {
	units = 74867559381259, roll = 113515046212056, upgrades = 138223435317180, worlds = 82575251533902,
	quests = 77097376862250, index = 119899643281679, ranks = 88571943398031, free = 99811564676369,
	flint = 114034751847358, shop = 122851439756861,
}
-- which drawn-icon kind uses which rendered image
Config.IconFor = {
	tribe = "units", shrine = "roll", upgrade = "upgrades", map = "worlds", quest = "quests", book = "index",
	trophy = "ranks", gift = "free", flint = "flint", shop = "shop",
}

Config.Meshes = {
	WLvCap = "rbxassetid://85876154169841", WLvGrip = "rbxassetid://70386494689321", WLvHousing = "rbxassetid://113326300611422", WLvStem = "rbxassetid://93781369345613",
	BeastBody = "rbxassetid://117597373695107", BeastHead = "rbxassetid://112167162871156",
	BeastJaw = "rbxassetid://109771596198046", BeastLeg = "rbxassetid://136079154833881",
	BeastNeck = "rbxassetid://119648940394234", BeastSpike = "rbxassetid://88294670111161",
	BeastTail1 = "rbxassetid://88038495513675", BeastTail2 = "rbxassetid://91784238505721",
	BeastWing = "rbxassetid://122660869541418", TribeArm = "rbxassetid://102570488694839",
	TribeHair = "rbxassetid://98924086339102", TribeHead = "rbxassetid://121203881475817",
	TribeLeg = "rbxassetid://123323127461189", TribeTip = "rbxassetid://78352272702357",
	TribeTorso = "rbxassetid://75827077030465", TribeWrap = "rbxassetid://101875603037528",
	-- shrine centrepieces (blender/gen_shrines.py)
	WShrineBrazier = "rbxassetid://135654456406904", WShrineRibs = "rbxassetid://104229328179155", WShrineSpikes = "rbxassetid://92888107887558", WShrineSpire = "rbxassetid://128984830438529",
	-- gate crests + wall pieces (blender/gen_gates.py)
	WCrestBones = "rbxassetid://109959578170113", WCrestFlame = "rbxassetid://92332259953119", WCrestFrost = "rbxassetid://120369657706924", WCrestGem = "rbxassetid://102371405577474", WCrestHeart = "rbxassetid://112809688759469", WCrestLeaf = "rbxassetid://86801838789391", WCrestSun = "rbxassetid://90074060691073", WCrestTar = "rbxassetid://97191829217693", WMerlon = "rbxassetid://131545636304826", WPennant = "rbxassetid://122978538713849", WTower = "rbxassetid://134639863060091",
	-- landmarks (blender/gen_landmarks.py)
	WIslandRock = "rbxassetid://140426822180246", WIslandTop = "rbxassetid://71448094904656", WSauro = "rbxassetid://133345181969577", WSkull = "rbxassetid://94077189957772", WVolcano = "rbxassetid://117864233362489",
	-- world props (blender/gen_world.py)
	WBoneArch = "rbxassetid://110760818174005", WCactus = "rbxassetid://100576878552505", WCrystals = "rbxassetid://111832946975923", WIce = "rbxassetid://138278694391806", WLeaves = "rbxassetid://130381447678202", WMushCap = "rbxassetid://125087143422953", WMushStem = "rbxassetid://124810797465958", WPillar = "rbxassetid://102876725992026", WRock1 = "rbxassetid://102374293814623", WRock2 = "rbxassetid://78261745935004", WRock3 = "rbxassetid://123777452910921", WTorchBowl = "rbxassetid://105506103530320", WTorchPole = "rbxassetid://72105074362033", WTotemSeg = "rbxassetid://112074827771415", WTreeTrunk = "rbxassetid://70473639086261",
	-- species + gear (blender/gen_species.py)
	ArmorBody = "rbxassetid://127172428047865", ArmorHead = "rbxassetid://114931265407262", ArmorLeg = "rbxassetid://99899956345384", ArmorTail2 = "rbxassetid://73255395668587",
	FlyBody = "rbxassetid://80024471043874", FlyHead = "rbxassetid://108845028394949", FlyTail2 = "rbxassetid://135329122956536", FlyWing = "rbxassetid://75362885195079",
	HornBody = "rbxassetid://118283260089647", HornHead = "rbxassetid://95634428905411", HornLeg = "rbxassetid://125588706076720", HornTail2 = "rbxassetid://112470760718789",
	RexBody = "rbxassetid://132717544356138", RexHead = "rbxassetid://98114477652844", RexLeg = "rbxassetid://117361488286375", RexTail2 = "rbxassetid://78305459732905",
	TitanBody = "rbxassetid://96418489889099", TitanHead = "rbxassetid://92124384332049", TitanLeg = "rbxassetid://114124117501206", TitanTail2 = "rbxassetid://134684763995933",
	TribeAxe = "rbxassetid://93898641108244", TribeCape = "rbxassetid://70937834880685", TribeDrum = "rbxassetid://136567010728893", TribeHeaddress = "rbxassetid://134228995726655",
	TribeHood = "rbxassetid://86780992255978", TribeOrb = "rbxassetid://100914771377507", TribeTuskHelm = "rbxassetid://113902346479272",
}

-- Developer Product ids for the Robux-only rollers. Create two Developer Products in the Creator Hub
-- (Monetization > Developer Products), then paste their ids here. 0 = not set up yet.
Config.RollerProducts = { Sky = 3747382419, Primal = 3747382518 }

local OLD_SHRINES = {
	{
		id = "Ember", name = "Ember Roller", subtitle = "Tribesmen", cost = 60, owned = true,
		color = Color3.fromRGB(240, 120, 50),
		pool = {
			{ "Pebbler", 40 }, { "Reedspear", 34 }, { "Flinthunt", 12 }, { "Drummer", 9 },
			{ "Scout", 3 }, { "Ochre", 3.6 }, { "Tusk", 1.2 }, { "Sunchief", 0.2 },
		},
	},
	{
		id = "Fossil", name = "Fossil Roller", subtitle = "Dinos", cost = 350, buyCost = 3000,
		color = Color3.fromRGB(120, 200, 110),
		pool = {
			{ "Nibble", 38 }, { "Mudwaddle", 32 }, { "Snapjaw", 18 }, { "Thornback", 6.5 },
			{ "Venomfang", 5 }, { "Skyfin", 4 }, { "Cragtail", 1.3 }, { "Emberhorn", 0.2 },
		},
	},
	{
		id = "Sky", name = "Sky-Bone Roller", subtitle = "Legendary units", cost = 6000, robux = 249,
		color = Color3.fromRGB(120, 200, 255),
		pool = {
			{ "Ochre", 30 }, { "Thornback", 26 }, { "Skyfin", 22 }, { "Tusk", 10 }, { "Cragtail", 8 },
			{ "Scout", 14 }, { "Venomfang", 14 }, { "Huntress", 6 }, { "Crystalback", 4 },
			{ "Sunchief", 2 }, { "Emberhorn", 1.6 }, { "Stormcaller", 1.4 }, { "Bonewing", 1.1 },
			{ "Glacier", 0.25 }, { "Stormcrest", 0.15 },
		},
	},
	{
		id = "Primal", name = "Primal Roller", subtitle = "Rarest units", cost = 250000, robux = 499,
		color = Color3.fromRGB(236, 64, 52),
		pool = {
			{ "Tusk", 22 }, { "Cragtail", 20 }, { "Huntress", 14 }, { "Crystalback", 12 },
			{ "Sunchief", 8 }, { "Emberhorn", 7 }, { "Stormcaller", 6 }, { "Bonewing", 5 },
			{ "Glacier", 2.5 }, { "Stormcrest", 1.5 }, { "Elder", 1.0 }, { "Colossus", 0.8 },
		},
	},
}
-- ONE roller for everything: all the old pools merged, so every unit can drop and Luck improves the odds.
-- A second roller (bought with Flint) sits next to it and rolls at the same time on the same lever.
do
	local weights = {}
	for _, sh in ipairs(OLD_SHRINES) do
		for _, e in ipairs(sh.pool) do weights[e[1]] = (weights[e[1]] or 0) + e[2] end
	end
	local pool = {}
	for id, w in pairs(weights) do table.insert(pool, { id, w }) end
	table.sort(pool, function(a, b) if a[2] ~= b[2] then return a[2] > b[2] end return a[1] < b[1] end)
	Config.Shrines = {
		{ id = "Ember", name = "Soldier Roller", subtitle = "Pull the lever", cost = 100, owned = true, color = Color3.fromRGB(255, 170, 60), pool = pool },
	}
end
Config.SecondRollerCost = 3000
-- what a rolled soldier costs to buy: better soldiers cost a lot more
local OFFER_PRICE = { Common = 25, Uncommon = 100, Rare = 400, Epic = 2000, Legendary = 12000, Primal = 80000 }
function Config.OfferPrice(unitId)
	return OFFER_PRICE[Config.Units[unitId].rarity] or 25
end

-- Zones: battle arenas. hp/dmg/reward are wave-1 values.
Config.Zones = {
	{ id = "Fern",   name = "Fernwood Hollow",  unlock = 0,        hp = 18,     dmg = 2,    reward = 6,      ground = Color3.fromRGB(96, 150, 70),  rock = Color3.fromRGB(110, 100, 85),  enemies = { "Bristle Boar", "Tar Crawler" },     enemyColor = Color3.fromRGB(120, 80, 50) },
	{ id = "Ash",    name = "Ashen Badlands",   unlock = 2500,     hp = 160,    dmg = 6,    reward = 45,     ground = Color3.fromRGB(170, 130, 90), rock = Color3.fromRGB(130, 90, 60),   enemies = { "Dust Stalker", "Sandhide Brute" }, enemyColor = Color3.fromRGB(190, 150, 100) },
	{ id = "Tar",    name = "Tarpit Mire",      unlock = 40000,    hp = 1500,   dmg = 15,   reward = 380,    ground = Color3.fromRGB(60, 70, 55),   rock = Color3.fromRGB(35, 35, 40),    enemies = { "Bog Lurker", "Pitch Beetle" },    enemyColor = Color3.fromRGB(40, 45, 50) },
	{ id = "Frost",  name = "Frostfang Ridge",  unlock = 600000,   hp = 14000,  dmg = 40,   reward = 3200,   ground = Color3.fromRGB(225, 235, 245),rock = Color3.fromRGB(150, 175, 200), enemies = { "Rime Wolf", "Shag Mammoth" },     enemyColor = Color3.fromRGB(200, 220, 235) },
	{ id = "Magma",  name = "Cinder Caldera",   unlock = 9000000,  hp = 130000, dmg = 110,  reward = 28000,  ground = Color3.fromRGB(70, 45, 40),   rock = Color3.fromRGB(200, 70, 30),   enemies = { "Lava Hound", "Obsidian Horror" }, enemyColor = Color3.fromRGB(230, 90, 30) },
	{ id = "Crystal", name = "Crystal Hollow",  unlock = 150000000,   hp = 1200000,   dmg = 220,  reward = 240000,   ground = Color3.fromRGB(150, 118, 200), rock = Color3.fromRGB(90, 60, 150),   enemies = { "Geode Crawler", "Prism Stalker" }, enemyColor = Color3.fromRGB(170, 120, 230) },
	{ id = "Peaks",   name = "Skybone Peaks",   unlock = 2500000000,  hp = 11000000,  dmg = 400,  reward = 2100000,  ground = Color3.fromRGB(232, 222, 196), rock = Color3.fromRGB(200, 185, 150), enemies = { "Bone Raptor", "Skull Colossus" },  enemyColor = Color3.fromRGB(230, 220, 190) },
	{ id = "Heart",   name = "Primal Heart",    unlock = 40000000000, hp = 100000000, dmg = 700,  reward = 18000000, ground = Color3.fromRGB(128, 42, 66),    rock = Color3.fromRGB(160, 40, 70),   enemies = { "Heart Wraith", "World Eater" },    enemyColor = Color3.fromRGB(200, 50, 90) },
}
-- recommended army power for a zone (what you want before you push its waves)
function Config.ZoneRecPower(zone)
	return math.max(15, math.floor(zone.hp * 0.8 + 0.5))
end
Config.ZoneSpacing = 400 -- (old island layout, unused)
-- HALLWAY layout: the stages are chained along +Z; between two stages is a 70-stud rest area with a gate
Config.StageFirstZ = 236   -- centre of stage 1 (the lobby doorway opens almost straight into it)
Config.StagePitch = 240    -- distance between stage centres (170 arena + 70 rest area)
Config.StageSize = 170     -- arena is 170 x 170
Config.GateOffset = 120    -- the gate sits this far past a stage's centre
function Config.ZoneCenterZ(index) return Config.StageFirstZ + (index - 1) * Config.StagePitch end
-- which stage a Z coordinate belongs to (nil = not in the hallway). The boundary is the gate itself.
function Config.ZoneIndexAtZ(z)
	if z < Config.ZoneCenterZ(1) - Config.StageSize / 2 - 12 then return nil end
	local i = math.floor((z - Config.ZoneCenterZ(1) + Config.StagePitch / 2) / Config.StagePitch) + 1
	if i < 1 or i > #Config.Zones then return nil end
	return i
end
-- is the gate AFTER stage `index` open? (cleared once, or the next world was unlocked the old way)
function Config.GateOpen(bestWave, unlocked, index)
	local z, nxt = Config.Zones[index], Config.Zones[index + 1]
	if not z or not nxt then return true end
	return ((bestWave and bestWave[z.id]) or 0) >= 1 or (unlocked and unlocked[nxt.id]) == true
end
Config.WaveHpGrowth = 1.06 -- farming the same stage again makes foes a little tougher each round
Config.ArenaRadius = 70
Config.WaveRewardGrowth = 1.05
Config.BossEvery = 5

-- Upgrades: cost = base * growth ^ level
Config.Upgrades = {
	{ id = "Might",    name = "Damage",      desc = "+15% team damage",      base = 120,  growth = 1.55, max = 60 },
	{ id = "Slots",    name = "Team Slots",  desc = "+1 team slot",          base = 600,  growth = 3.2,  max = 7 },
	{ id = "Hoard",    name = "Flint Boost", desc = "+20% Flint from battle", base = 250, growth = 1.65, max = 50 },
	{ id = "Fortune",  name = "Luck",        desc = "+10% luck: better units", base = 1200, growth = 2.0,  max = 25 },
	{ id = "Vitality", name = "Health",      desc = "+40 max health",        base = 180,  growth = 1.6,  max = 40 },
	{ id = "Speed",    name = "Speed",       desc = "+1.5 walk speed",       base = 300,  growth = 1.7,  max = 12 },
}

-- Daily quests: 3 are picked each (UTC) day. Reward = highest unlocked zone's kill reward * mult.
Config.Quests = {
	Kill   = { name = "Monster Hunter", desc = "Defeat %d foes",        target = 30, mult = 40 },
	Waves  = { name = "Wave Clearer", desc = "Clear %d waves",        target = 8,  mult = 60 },
	Summon = { name = "Roll Master", desc = "Roll %d units",       target = 10, mult = 50 },
	Boss   = { name = "Boss Slayer", desc = "Defeat %d boss",    target = 1,  mult = 80 },
}

function Config.DailyReward(streak, zoneReward)
	streak = math.max(1, streak or 1)
	local r = zoneReward * 12 * math.min(streak, 7)
	if streak % 7 == 0 then r *= 2 end
	return math.floor(r)
end

function Config.UpgradeCost(up, level)
	return math.floor(up.base * up.growth ^ level)
end

function Config.GetUpgrade(id)
	for _, up in ipairs(Config.Upgrades) do
		if up.id == id then return up end
	end
	return nil
end

function Config.GetShrine(id)
	for _, s in ipairs(Config.Shrines) do
		if s.id == id then return s end
	end
	return nil
end

function Config.GetZone(id)
	for i, z in ipairs(Config.Zones) do
		if z.id == id then return z, i end
	end
	return nil
end

-- Rebirth: reset Flint/upgrades/zones, keep the tribe, gain permanent bonuses.
Config.MaxRebirths = 15
Config.RebirthBase = 100000
Config.RebirthGrowth = 5
Config.RebirthDamage = 0.5 -- +50% team damage per rebirth
Config.RebirthCash = 0.25 -- +25% Flint per rebirth

function Config.RebirthCost(n)
	if n >= Config.MaxRebirths then return nil end
	return math.floor(Config.RebirthBase * Config.RebirthGrowth ^ n)
end

-- Tribe Codex: every distinct unit you discover adds a little permanent damage,
-- and completing all units of a rarity pays a one-time Flint reward.
Config.CodexDamage = 0.02
Config.CodexRewardMult = { Common = 20, Uncommon = 40, Rare = 80, Epic = 150, Legendary = 300, Primal = 600 }

-- Offline earnings: while away the tribe hunts on its own at a fraction of the zone reward per second.
Config.OfflineRate = 0.02   -- zone rewards per second (before the cash multiplier)
Config.OfflineCap = 7200    -- seconds of absence that pay out (2h)
-- Battle Pass: earn XP from kills / waves, unlock tiers; free track for everyone, premium track via Robux (placeholder product id)
Config.PassTiers = 12
Config.PassProduct = 3747382333            -- developer product id for the premium pass (0 = not set up yet)
Config.InstantProduct = 3747382012         -- developer product id: Instant Roll (skips the lever reel)
Config.InstantPrice = 199
Config.AutoProduct = 3747382235            -- developer product id: Auto Roll + auto-sell menu
Config.AutoPrice = 399
Config.PassPrice = 399            -- Robux price shown on the button (set the real price on the product)
Config.PassXp = { Kill = 1, Boss = 10, Wave = 5 }
function Config.PassTierXp(tier) return 30 + 15 * (tier - 1) end
function Config.PassTotalXp(tier)
	local s = 0
	for t = 1, tier do s += Config.PassTierXp(t) end
	return s
end
function Config.PassTier(xp) -- highest tier reached (0..PassTiers)
	local t = 0
	while t < Config.PassTiers and xp >= Config.PassTotalXp(t + 1) do t += 1 end
	return t
end
-- unit rewards: the premium track hands out much better units than the free one
Config.PassUnits = {
	free = { [6] = "Flinthunt", [12] = "Ochre" },
	prem = { [3] = "Skyfin", [6] = "Tusk", [9] = "Cragtail", [12] = "Emberhorn" },
}
-- returns flint, boostMinutes, unitId for a tier on a track ("free" or "prem")
function Config.PassReward(tier, zoneReward, track)
	if track == "prem" then
		return math.floor(zoneReward * (10 + 5 * tier)), (tier % 3 == 0) and 20 or 0, Config.PassUnits.prem[tier]
	end
	return math.floor(zoneReward * (4 + 2 * tier)), (tier % 4 == 0) and 10 or 0, Config.PassUnits.free[tier]
end
Config.BoostMult = 2           -- Flint multiplier while a boost is active
Config.DailyBoostSecs = 1800   -- the daily reward also grants this much 2X Flint time
Config.FreeRollCooldown = 300  -- seconds between free Ember rolls
Config.OfflineMin = 300     -- shorter absences pay nothing

-- Tribe Goals: guided milestones, progress is derived from the profile (see Server goalProgress).
-- Reward = highest unlocked zone's kill reward * mult, claimed once.
Config.Goals = {
	{ id = "Summon1",  name = "First Roll",       desc = "Pull a lever to roll a unit",       stat = "summons",  target = 1,  mult = 15 },
	{ id = "Kills10",  name = "First Blood",      desc = "Defeat 10 foes",                  stat = "kills",    target = 10, mult = 25 },
	{ id = "Upgrade1", name = "Sharpen Up",       desc = "Buy 3 upgrade levels",            stat = "upgradeLevels", target = 3, mult = 40 },
	{ id = "Summon10", name = "Growing Team",    desc = "Roll 10 units",                 stat = "summons",  target = 10, mult = 60 },
	{ id = "Wave10",   name = "Hold the Line",    desc = "Reach wave 10 in any world",       stat = "maxWave",  target = 10, mult = 80 },
	{ id = "Fuse1",    name = "Golden Touch",     desc = "Merge a Golden unit",             stat = "maxTier",  target = 1,  mult = 100 },
	{ id = "Zone2",    name = "New World",       desc = "Unlock a second world",           stat = "zones",    target = 2,  mult = 120 },
	{ id = "Codex10",  name = "Collector",       desc = "Collect 10 units in the Index",  stat = "codex",    target = 10, mult = 150 },
	{ id = "Rare",     name = "Rare Find",        desc = "Own an Epic or better unit",      stat = "bestRarity", target = 4, mult = 200 },
	{ id = "Zone4",    name = "World Traveler",  desc = "Unlock 4 worlds",                  stat = "zones",    target = 4,  mult = 300 },
	{ id = "Rebirth1", name = "Reborn",           desc = "Rebirth once",                    stat = "rebirths", target = 1,  mult = 400 },
	{ id = "Primal",   name = "Primal Blood",     desc = "Own a Primal unit",               stat = "bestRarity", target = 6, mult = 800 },
}

-- ids of every unit of a rarity, weakest first
function Config.UnitsOfRarity(rarity)
	local list = {}
	for id, u in pairs(Config.Units) do
		if u.rarity == rarity then table.insert(list, id) end
	end
	table.sort(list, function(a, b)
		local ua, ub = Config.Units[a], Config.Units[b]
		if ua.power ~= ub.power then return ua.power < ub.power end
		return a < b
	end)
	return list
end

function Config.Multipliers(upgrades, rebirths, codex)
	upgrades = upgrades or {}
	rebirths = rebirths or 0
	codex = codex or 0
	return {
		damage = (1 + 0.15 * (upgrades.Might or 0)) * (1 + Config.RebirthDamage * rebirths) * (1 + Config.CodexDamage * codex),
		slots = Config.BaseSlots + (upgrades.Slots or 0) + math.floor(rebirths / 2),
		cash = (1 + 0.20 * (upgrades.Hoard or 0)) * (1 + Config.RebirthCash * rebirths),
		luck = 0.10 * (upgrades.Fortune or 0),
		health = 100 + 40 * (upgrades.Vitality or 0) + 150 * rebirths,
		speed = 16 + 1.5 * (upgrades.Speed or 0),
	}
end

-- odds with luck applied: boosts Rare and above
function Config.ShrineOdds(shrine, luck)
	local list, total = {}, 0
	for _, entry in ipairs(shrine.pool) do
		local unit = Config.Units[entry[1]]
		local w = entry[2]
		if Config.Rarities[unit.rarity].order >= 3 then
			w = w * (1 + (luck or 0))
		end
		table.insert(list, { id = entry[1], weight = w })
		total += w
	end
	for _, e in ipairs(list) do
		e.chance = e.weight / total
	end
	return list, total
end

local suffixes = { "", "K", "M", "B", "T", "Qa", "Qi" }
function Config.Format(n)
	n = math.floor(n or 0)
	if n < 1000 then return tostring(n) end
	local i = 1
	local v = n
	while v >= 1000 and i < #suffixes do
		v = v / 1000
		i += 1
	end
	if v >= 100 then
		return string.format("%d%s", math.floor(v), suffixes[i])
	elseif v >= 10 then
		return string.format("%.1f%s", math.floor(v * 10) / 10, suffixes[i])
	end
	return string.format("%.2f%s", math.floor(v * 100) / 100, suffixes[i])
end

Config.MaxTier = 3
Config.FuseCount = 3
local TIER_NAMES = { [0] = "", "Golden ", "Rainbow ", "Mythic " }

function Config.TierMult(tier)
	return 2.2 ^ (tier or 0)
end

function Config.TierName(tier)
	return TIER_NAMES[tier or 0] or ""
end

-- health a unit adds to the player's max health while equipped
function Config.UnitHealth(unitId, tier)
	local u = Config.Units[unitId]
	if not u then return 0 end
	return math.floor((10 + u.power * 0.6) * Config.TierMult(tier))
end

-- everything the stat panels show for one unit
function Config.UnitStats(unitId, damageMult, tier)
	local u = Config.Units[unitId]
	if not u then return nil end
	local per = u.power * (damageMult or 1) * Config.TierMult(tier)
	return { damage = per, speed = 1 / u.rate, dps = per / u.rate, range = u.range, health = Config.UnitHealth(unitId, tier) }
end

-- where a unit can be rolled: { { shrine = shrine, chance = 0..1 }, ... }
function Config.UnitOdds(unitId, luck)
	local out = {}
	for _, shrine in ipairs(Config.Shrines) do
		local list = Config.ShrineOdds(shrine, luck)
		for _, e in ipairs(list) do
			if e.id == unitId then table.insert(out, { shrine = shrine, chance = e.chance }) end
		end
	end
	return out
end

function Config.UnitPower(unitId, damageMult, tier)
	local u = Config.Units[unitId]
	if not u then return 0 end
	return u.power * u.rate * (damageMult or 1) * Config.TierMult(tier)
end

return Config
]=]
SOURCES.Models = [=[
-- Fang & Flint : procedural models (ServerScriptService.FangFlintServer.Models)
-- Every model's pivot is its "Root" part, placed at the feet, facing -Z.
local Models = {}

local AssetService = game:GetService("AssetService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Config = require(ReplicatedStorage:WaitForChild("FangFlint"):WaitForChild("Config"))
local meshTemplates = {}

-- Load every uploaded mesh once (yields); clones of these are cheap. Call before building any models.
function Models.LoadMeshes()
	local pending = 0
	for key, id in pairs(Config.Meshes or {}) do
		pending += 1
		task.spawn(function()
			local ok, mp = pcall(function() return AssetService:CreateMeshPartAsync(id) end)
			if ok and mp then
				mp.Anchored = true
				mp.CanCollide = false
				mp.CanQuery = false
				mp.CanTouch = false
				meshTemplates[key] = mp
			else
				warn("[Fang & Flint] mesh failed to load", key, mp)
			end
			pending -= 1
		end)
	end
	local t0 = os.clock()
	while pending > 0 and os.clock() - t0 < 30 do task.wait(0.1) end
end

local SKIN = {
	Color3.fromRGB(224, 182, 140), Color3.fromRGB(198, 148, 104),
	Color3.fromRGB(160, 112, 76), Color3.fromRGB(116, 80, 56),
}

local function part(parent, name, size, offset, color, material, shape)
	local p = Instance.new("Part")
	p.Name = name
	p.Size = size
	p.CFrame = offset
	p.Color = color
	p.Material = material or Enum.Material.SmoothPlastic
	p.Anchored = true
	p.CanCollide = false
	p.CanQuery = false
	p.CanTouch = false
	p.TopSurface = Enum.SurfaceType.Smooth
	p.BottomSurface = Enum.SurfaceType.Smooth
	if shape then p.Shape = shape end
	p.Parent = parent
	return p
end

-- a MeshPart stretched to `size` (same signature idea as part()); falls back to a plain block if the mesh is missing
local function mesh(key, parent, name, size, offset, color, material, fallbackShape)
	local tpl = meshTemplates[key]
	if not tpl then return part(parent, name, size, offset, color, material, fallbackShape) end
	local p = tpl:Clone()
	p.Name = name
	p.Size = size
	p.CFrame = offset
	p.Color = color
	p.Material = material or Enum.Material.SmoothPlastic
	p.Anchored = true
	p.CanCollide = false
	p.CanQuery = false
	p.CanTouch = false
	p.Parent = parent
	return p
end

local function wedge(parent, name, size, offset, color)
	local w = Instance.new("WedgePart")
	w.Name = name
	w.Size = size
	w.CFrame = offset
	w.Color = color
	w.Material = Enum.Material.SmoothPlastic
	w.Anchored = true
	w.CanCollide = false
	w.CanQuery = false
	w.CanTouch = false
	w.Parent = parent
	return w
end

local function newModel(name)
	local m = Instance.new("Model")
	m.Name = name
	local root = part(m, "Root", Vector3.new(1, 1, 1), CFrame.new(0, 0, 0), Color3.new(1, 1, 1))
	root.Transparency = 1
	m.PrimaryPart = root
	return m
end

local function eyes(m, s, y, z, xSpread, color)
	local eyeColor = color or Color3.fromRGB(20, 20, 20)
	part(m, "EyeL", Vector3.new(0.28, 0.28, 0.1) * s, CFrame.new(-xSpread * s, y * s, z * s), eyeColor, Enum.Material.Neon)
	part(m, "EyeR", Vector3.new(0.28, 0.28, 0.1) * s, CFrame.new(xSpread * s, y * s, z * s), eyeColor, Enum.Material.Neon)
end

-- Four-legged / two-legged reptile shape used for dinos and beasts.
-- species: which mesh family a creature uses (Cute = the original shared dino)
local UNIT_SPECIES = {
	Nibble = "Cute", Mudwaddle = "Armor", Snapjaw = "Rex", Thornback = "Horn", Skyfin = "Fly", Cragtail = "Armor",
	Emberhorn = "Rex", Glacier = "Titan", Stormcrest = "Fly", Venomfang = "Rex", Crystalback = "Armor", Bonewing = "Fly", Colossus = "Titan",
}
local function enemySpecies(name)
	local n = name:lower()
	if n:find("crawler") or n:find("beetle") or n:find("lurker") then return "Armor" end
	if n:find("boar") or n:find("brute") then return "Horn" end
	if n:find("mammoth") or n:find("colossus") or n:find("eater") or n:find("horror") then return "Titan" end
	if n:find("hound") or n:find("wolf") or n:find("stalker") or n:find("raptor") or n:find("wraith") then return "Rex" end
	return "Cute"
end
local LEG_SIZE = {
	Rex = Vector3.new(0.9, 1.7, 1.4), Horn = Vector3.new(1.0, 1.5, 1.3), Armor = Vector3.new(1.1, 1.3, 1.3),
	Titan = Vector3.new(1.1, 1.8, 1.3), Cute = Vector3.new(0.9, 1.7, 1.4),
}
local TRIBE_GEAR = {
	Flinthunt = { tip = "axe" }, Drummer = { drum = true }, Ochre = { headdress = true, tip = "orb" },
	Tusk = { helm = true, tip = "axe" }, Sunchief = { headdress = true, cape = true }, Scout = { hood = true },
	Huntress = { hood = true, cape = true }, Stormcaller = { hood = true, cape = true, tip = "orb" },
	Elder = { headdress = true, cape = true, tip = "orb" },
}

local function buildBeast(name, s, body, accent, opts)
	opts = opts or {}
	local m = newModel(name)
	local lift = opts.flies and 4 or 0
	local function at(x, y, z)
		return CFrame.new(x * s, y * s + lift, z * s)
	end
	local sp = opts.species or "Cute"
	local function key(partName)
		local k = sp ~= "Cute" and (sp .. partName) or nil
		if k and meshTemplates[k] then return k end
		return "Beast" .. partName
	end
	mesh(key("Body"), m, "Body", Vector3.new(2.4, 2.0, 3.4) * s, at(0, 1.9, 0.2), body, nil, Enum.PartType.Ball)
	part(m, "Belly", Vector3.new(1.8, 0.4, 2.6) * s, at(0, 1.05, 0.2), accent)
	mesh("BeastNeck", m, "Neck", Vector3.new(1.1, 1.3, 1.1) * s, at(0, 2.6, -1.3), body, nil, Enum.PartType.Ball)
	mesh(key("Head"), m, "Head", Vector3.new(1.5, 1.3, 2.0) * s, at(0, 3.1, -2.2), body, nil, Enum.PartType.Ball)
	mesh("BeastJaw", m, "Jaw", Vector3.new(1.2, 0.45, 1.5) * s, at(0, 2.45, -2.35), accent, nil, Enum.PartType.Ball)
	eyes(m, s, 3.35 + lift / s, -3.16, 0.45, opts.eyeColor)
	mesh("BeastTail1", m, "Tail1", Vector3.new(1.2, 1.0, 2.4) * s, at(0, 1.9, 2.6), body, nil, Enum.PartType.Ball)
	mesh(key("Tail2"), m, "Tail2", Vector3.new(0.7, 0.65, 2.0) * s, at(0, 1.7, 4.4), body, nil, Enum.PartType.Ball)
	if not opts.flies then
		for _, xz in ipairs({ { -0.75, -0.7 }, { 0.75, -0.7 }, { -0.8, 1.1 }, { 0.8, 1.1 } }) do
			if meshTemplates.BeastLeg then
				local ls = LEG_SIZE[sp] or LEG_SIZE.Cute
				mesh(key("Leg"), m, "Leg", ls * s, at(xz[1], ls.Y / 2, xz[2]), body)
			else
				part(m, "Leg", Vector3.new(1.2, 0.7, 0.7) * s, at(xz[1], 0.6, xz[2]) * CFrame.Angles(0, 0, math.rad(90)), body, nil, Enum.PartType.Cylinder)
			end
		end
	else
		if meshTemplates.FlyWing then
			mesh("FlyWing", m, "WingL", Vector3.new(3.4, 0.7, 2.2) * s, at(-2.6, 2.5, 0.2) * CFrame.Angles(0, 0, math.rad(22)) * CFrame.Angles(0, math.pi, 0), accent)
			mesh("FlyWing", m, "WingR", Vector3.new(3.4, 0.7, 2.2) * s, at(2.6, 2.5, 0.2) * CFrame.Angles(0, 0, math.rad(-22)), accent)
		else
			part(m, "WingL", Vector3.new(3.4, 0.2, 1.8) * s, at(-2.6, 2.3, 0.2) * CFrame.Angles(0, 0, math.rad(12)), accent)
			part(m, "WingR", Vector3.new(3.4, 0.2, 1.8) * s, at(2.6, 2.3, 0.2) * CFrame.Angles(0, 0, math.rad(-12)), accent)
		end
	end
	-- back spikes / crest
	for i, z in ipairs({ -0.9, 0.2, 1.3, 2.6 }) do
		local h = (i == 4) and 0.45 or 0.7
		if meshTemplates.BeastSpike then
			mesh("BeastSpike", m, "Spike", Vector3.new(0.5, h, 0.8) * s, at(0, 2.8 + h / 2, z), accent)
		else
			wedge(m, "Spike", Vector3.new(0.3, h, 0.7) * s, at(0, 2.8 + h / 2, z), accent)
		end
	end
	if opts.horns and sp ~= "Horn" and sp ~= "Titan" then
		part(m, "HornL", Vector3.new(0.25, 0.25, 1.0) * s, at(-0.45, 3.85, -2.6) * CFrame.Angles(math.rad(30), 0, 0), accent, Enum.Material.Neon)
		part(m, "HornR", Vector3.new(0.25, 0.25, 1.0) * s, at(0.45, 3.85, -2.6) * CFrame.Angles(math.rad(30), 0, 0), accent, Enum.Material.Neon)
	end
	return m
end

local function buildTribesman(name, s, cloth, accent, seed, gear)
	gear = gear or {}
	local m = newModel(name)
	local skin = SKIN[(seed % #SKIN) + 1]
	local function at(x, y, z)
		return CFrame.new(x * s, y * s, z * s)
	end
	if meshTemplates.TribeTorso then
		mesh("TribeLeg", m, "LegL", Vector3.new(0.7, 1.5, 0.9) * s, at(-0.35, 0.72, 0), skin)
		mesh("TribeLeg", m, "LegR", Vector3.new(0.7, 1.5, 0.9) * s, at(0.35, 0.72, 0), skin)
		mesh("TribeWrap", m, "Wrap", Vector3.new(1.5, 0.8, 1.0) * s, at(0, 1.65, 0), cloth, Enum.Material.Fabric)
		mesh("TribeTorso", m, "Torso", Vector3.new(1.7, 1.7, 0.95) * s, at(0, 2.55, 0), skin)
		part(m, "Sash", Vector3.new(0.4, 1.7, 1.05) * s, at(0.2, 2.55, 0) * CFrame.Angles(0, 0, math.rad(35)), cloth, Enum.Material.Fabric)
		mesh("TribeArm", m, "ArmL", Vector3.new(0.6, 1.6, 0.6) * s, at(-1.05, 2.4, 0), skin)
		mesh("TribeArm", m, "ArmR", Vector3.new(0.6, 1.6, 0.6) * s, at(1.05, 2.4, -0.2) * CFrame.Angles(math.rad(-25), 0, 0), skin)
		mesh("TribeHead", m, "Head", Vector3.new(1.1, 1.1, 1.1) * s, at(0, 3.85, 0), skin)
		if gear.hood and meshTemplates.TribeHood then
			mesh("TribeHood", m, "Hair", Vector3.new(1.3, 1.25, 1.4) * s, at(0, 3.95, 0.25), cloth)
		elseif gear.helm and meshTemplates.TribeTuskHelm then
			mesh("TribeTuskHelm", m, "Hair", Vector3.new(1.3, 1.0, 1.3) * s, at(0, 4.25, 0.05), Color3.fromRGB(96, 70, 52))
		else
			mesh("TribeHair", m, "Hair", Vector3.new(1.25, 0.95, 1.3) * s, at(0, 4.2, 0.1), Color3.fromRGB(45, 32, 25))
		end
		if gear.headdress and meshTemplates.TribeHeaddress then
			mesh("TribeHeaddress", m, "Headdress", Vector3.new(1.7, 1.4, 1.2) * s, at(0, 4.45, 0.25), accent)
		end
		if gear.cape and meshTemplates.TribeCape then
			mesh("TribeCape", m, "Cape", Vector3.new(1.9, 2.6, 0.3) * s, at(0, 2.35, 0.7), cloth, Enum.Material.Fabric)
		end
		if gear.drum and meshTemplates.TribeDrum then
			mesh("TribeDrum", m, "Drum", Vector3.new(1.5, 1.5, 0.9) * s, at(0, 1.9, -0.9), Color3.fromRGB(190, 128, 76))
		end
		part(m, "Paint", Vector3.new(1.14, 0.15, 0.1) * s, at(0, 3.8, -0.57), accent, Enum.Material.Neon)
		eyes(m, s, 3.9, -0.57, 0.24)
	else
		part(m, "LegL", Vector3.new(0.55, 1.4, 0.6) * s, at(-0.35, 0.7, 0), skin)
		part(m, "LegR", Vector3.new(0.55, 1.4, 0.6) * s, at(0.35, 0.7, 0), skin)
		part(m, "Wrap", Vector3.new(1.4, 0.6, 0.8) * s, at(0, 1.55, 0), cloth, Enum.Material.Fabric)
		part(m, "Torso", Vector3.new(1.5, 1.5, 0.8) * s, at(0, 2.5, 0), skin)
		part(m, "Sash", Vector3.new(0.4, 1.6, 0.85) * s, at(0.2, 2.5, 0) * CFrame.Angles(0, 0, math.rad(35)), cloth, Enum.Material.Fabric)
		part(m, "ArmL", Vector3.new(0.45, 1.4, 0.5) * s, at(-1.0, 2.45, 0), skin)
		part(m, "ArmR", Vector3.new(0.45, 1.4, 0.5) * s, at(1.0, 2.45, -0.2) * CFrame.Angles(math.rad(-25), 0, 0), skin)
		part(m, "Head", Vector3.new(1.0, 1.0, 1.0) * s, at(0, 3.75, 0), skin)
		part(m, "Hair", Vector3.new(1.08, 0.35, 1.08) * s, at(0, 4.3, 0.05), Color3.fromRGB(45, 32, 25))
		part(m, "Paint", Vector3.new(1.02, 0.15, 0.1) * s, at(0, 3.85, -0.5), accent, Enum.Material.Neon)
		eyes(m, s, 3.7, -0.52, 0.22)
	end
	part(m, "Feather", Vector3.new(0.18, 1.1, 0.3) * s, at(0.3, 4.9, 0.25) * CFrame.Angles(0, 0, math.rad(-15)), accent)
	part(m, "Shaft", Vector3.new(0.2, 3.2, 0.2) * s, at(1.2, 2.6, -0.6), Color3.fromRGB(110, 80, 50), Enum.Material.Wood)
	if gear.tip == "orb" and meshTemplates.TribeOrb then
		mesh("TribeOrb", m, "Tip", Vector3.new(0.9, 1.5, 0.9) * s, at(1.2, 4.9, -0.6), accent, Enum.Material.Neon)
	elseif gear.tip == "axe" and meshTemplates.TribeAxe then
		mesh("TribeAxe", m, "Tip", Vector3.new(1.6, 1.1, 0.3) * s, at(1.9, 4.5, -0.6), Color3.fromRGB(80, 80, 90))
	elseif meshTemplates.TribeTip then
		mesh("TribeTip", m, "Tip", Vector3.new(0.55, 0.9, 0.4) * s, at(1.2, 4.65, -0.6), Color3.fromRGB(70, 70, 80))
	else
		wedge(m, "Tip", Vector3.new(0.2, 0.6, 0.4) * s, at(1.2, 4.5, -0.6), Color3.fromRGB(70, 70, 80))
	end
	return m
end

function Models.Unit(unitId, cfg, seed)
	seed = seed or 1
	local m
	if cfg.kind == "Dino" then
		m = buildBeast(unitId, cfg.scale, cfg.color, cfg.accent, {
			flies = cfg.flies,
			species = UNIT_SPECIES[unitId],
			horns = (cfg.rarity == "Legendary" or cfg.rarity == "Primal" or cfg.rarity == "Epic"),
		})
	else
		m = buildTribesman(unitId, cfg.scale, cfg.color, cfg.accent, seed, TRIBE_GEAR[unitId])
	end
	Models.Rig(m, cfg.kind == "Dino" and "beast" or "tribe", cfg.scale, cfg.flies)
	-- rarity name tag (like the reference game): unit name in its rarity colour above its head
	do
		local rar = Config.Rarities[cfg.rarity]
		local bb = Instance.new("BillboardGui")
		bb.Name = "Tag"
		bb.Size = UDim2.fromOffset(112, 22)
		bb.StudsOffsetWorldSpace = Vector3.new(0, (cfg.kind == "Dino" and 4.4 or 5.6) * cfg.scale + (cfg.flies and 4 or 0) + 0.8 + ((seed or 1) % 3) * 1.1, 0)
		bb.MaxDistance = 55
		bb.Adornee = m.PrimaryPart
		local label = Instance.new("TextLabel")
		label.BackgroundTransparency = 1
		label.Size = UDim2.fromScale(1, 1)
		label.Font = Enum.Font.FredokaOne
		label.TextScaled = true
		label.TextColor3 = rar and rar.color or Color3.new(1, 1, 1)
		label.TextStrokeTransparency = 0
		label.TextStrokeColor3 = Color3.fromRGB(20, 14, 10)
		label.Text = cfg.name or unitId
		label.Parent = bb
		bb.Parent = m.PrimaryPart
	end
	-- rarity aura: a soft glow and sparkles on the strongest units
	local auraColor = ({ Rare = Color3.fromRGB(90, 170, 255), Epic = Color3.fromRGB(190, 110, 240), Legendary = Color3.fromRGB(255, 190, 60), Primal = Color3.fromRGB(255, 70, 55) })[cfg.rarity]
	if auraColor then
		local root = m.PrimaryPart
		local order = ({ Rare = 1, Epic = 2, Legendary = 3, Primal = 4 })[cfg.rarity]
		local light = Instance.new("PointLight")
		light.Color = auraColor
		light.Range = 6 + order * 3
		light.Brightness = 0.6 + order * 0.3
		light.Parent = root
		if order >= 2 then
			local e = Instance.new("ParticleEmitter")
			e.Color = ColorSequence.new(auraColor)
			e.LightEmission = 1
			e.Rate = 4 + order * 4
			e.Lifetime = NumberRange.new(1, 2)
			e.Speed = NumberRange.new(1, 2.5)
			e.SpreadAngle = Vector2.new(180, 180)
			e.EmissionDirection = Enum.NormalId.Top
			e.Size = NumberSequence.new(0.5 * cfg.scale, 0)
			e.Transparency = NumberSequence.new(0.2, 1)
			e.Parent = root
		end
	end
	for _, d in ipairs(m:GetDescendants()) do if d:IsA("BasePart") then d.CastShadow = false end end
	return m
end

function Models.Enemy(name, color, scale, isBoss)
	local accent = isBoss and Color3.fromRGB(255, 60, 40) or color:Lerp(Color3.new(0, 0, 0), 0.35)
	local m = buildBeast(name, scale, color, accent, {
		species = enemySpecies(name),
		horns = isBoss,
		eyeColor = Color3.fromRGB(255, 70, 50),
	})
	local s = scale
	local function add(pname, size, x, y, z, color, mat, shape, rot)
		local p = part(m, pname, size * s, CFrame.new(x * s, y * s, z * s) * (rot or CFrame.new()), color, mat, shape)
		return p
	end
	local n = name:lower()
	local BALL, CYL = Enum.PartType.Ball, Enum.PartType.Cylinder
	local bone = Color3.fromRGB(245, 238, 215)
	if n:find("boar") or n:find("mammoth") then
		local big = n:find("mammoth") and 1.7 or 1
		for _, sx in ipairs({ -0.55, 0.55 }) do
			add("Tusk", Vector3.new(1.5 * big, 0.28, 0.28), sx, 2.55, -2.9, bone, nil, CYL, CFrame.Angles(math.rad(35), math.rad(90), 0))
		end
		for k = 0, 3 do add("Fur", Vector3.new(0.9, 0.5, 0.9), 0, 3.0, -0.9 + k * 0.9, accent, nil, BALL) end
	end
	if n:find("crawler") or n:find("beetle") or n:find("lurker") then
		local armored = meshTemplates.ArmorBody ~= nil
		if not armored then add("Shell", Vector3.new(2.4, 1.2, 2.8), 0, 2.85, 0.2, accent, Enum.Material.Slate, BALL) end
		add("ShellGem", Vector3.new(0.6, 0.6, 0.6), 0, armored and 3.1 or 3.5, 0.2, Color3.fromRGB(140, 235, 90), Enum.Material.Neon, BALL)
	end
	if n:find("hound") or n:find("horror") then
		for k = 0, 4 do add("Flame", Vector3.new(0.8, 1.0, 0.8), 0, 3.4 + (k % 2) * 0.2, -1.6 + k * 0.8, Color3.fromRGB(255, 140, 40), Enum.Material.Neon, BALL) end
	end
	if n:find("wolf") then
		for _, sx in ipairs({ -0.45, 0.45 }) do add("Ear", Vector3.new(0.35, 0.7, 0.3), sx, 3.9, -2.0, accent, nil, BALL) end
	end
	if n:find("geode") or n:find("prism") then
		for k = 0, 3 do
			local c = add("Gem", Vector3.new(0.45, 1.3, 0.45), (k % 2 - 0.5) * 0.9, 3.3, -0.5 + k * 0.8, Color3.fromRGB(190, 130, 255), Enum.Material.Neon, nil, CFrame.Angles(0, 0, math.rad((k % 2 - 0.5) * 30)))
			c.Transparency = 0.2
		end
	end
	if n:find("raptor") or n:find("colossus") or n:find("wraith") or n:find("eater") then
		for k = 0, 3 do add("Rib", Vector3.new(1.9, 0.18, 0.18), 0, 2.3 + k * 0.01, -0.5 + k * 0.7, bone, nil, CYL, CFrame.Angles(0, math.rad(90), math.rad(0))) end
		if n:find("wraith") then
			for _, d in ipairs(m:GetChildren()) do
				if d:IsA("BasePart") and d.Name ~= "Root" and d.Material ~= Enum.Material.Neon then d.Transparency = 0.3 end
			end
		end
	end
	if n:find("brute") or n:find("colossus") or n:find("eater") or n:find("mammoth") then
		for _, sx in ipairs({ -1.3, 1.3 }) do add("Shoulder", Vector3.new(0.8, 1.2, 0.8), sx, 3.0, -0.4, accent, nil, BALL) end
	end
	if isBoss then
		for k = -2, 2 do
			add("Crown", Vector3.new(0.22, 0.7 - math.abs(k) * 0.12, 0.22), k * 0.24, 4.15, -2.3, Color3.fromRGB(255, 200, 60), Enum.Material.SmoothPlastic, nil, CFrame.Angles(math.rad(-10), 0, math.rad(-k * 8)))
		end
		for _, sx in ipairs({ -1.2, 1.2 }) do
			local horn = add("BossHorn", Vector3.new(1.0, 0.3, 0.3), sx * 0.55, 4.05, -2.35, Color3.fromRGB(70, 20, 24), nil, Enum.PartType.Cylinder, CFrame.Angles(0, 0, math.rad(90 + sx * -25)))
			add("BossHornTip", Vector3.new(0.34, 0.34, 0.34), sx * 0.95, 4.5, -2.35, Color3.fromRGB(255, 90, 50), Enum.Material.Neon, Enum.PartType.Ball)
		end
		local ring = add("BossRing", Vector3.new(0.12, 4.6, 4.6), 0, 0.08, 0.3, Color3.fromRGB(255, 70, 40), Enum.Material.Neon, Enum.PartType.Cylinder, CFrame.Angles(0, 0, math.rad(90)))
		ring.Transparency = 0.6
		local l = Instance.new("PointLight")
		l.Color = Color3.fromRGB(255, 80, 50)
		l.Range = 14
		l.Brightness = 1.2
		l.Parent = m.PrimaryPart
	end
	Models.Rig(m, "beast", scale, false)
	-- health bar
	local bb = Instance.new("BillboardGui")
	bb.Name = "HP"
	bb.Size = UDim2.fromOffset(isBoss and 180 or 90, isBoss and 34 or 22)
	bb.StudsOffsetWorldSpace = Vector3.new(0, 4.6 * scale + 1, 0)
	bb.AlwaysOnTop = true
	bb.MaxDistance = 160
	bb.Adornee = m.PrimaryPart
	local label = Instance.new("TextLabel")
	label.Name = "Name"
	label.BackgroundTransparency = 1
	label.Size = UDim2.new(1, 0, 0.5, 0)
	label.Font = Enum.Font.FredokaOne
	label.TextScaled = true
	label.TextColor3 = isBoss and Color3.fromRGB(255, 120, 90) or Color3.fromRGB(255, 240, 220)
	label.TextStrokeTransparency = 0.3
	label.Text = name
	label.Parent = bb
	local back = Instance.new("Frame")
	back.Name = "Back"
	back.Position = UDim2.new(0, 0, 0.55, 0)
	back.Size = UDim2.new(1, 0, 0.4, 0)
	back.BackgroundColor3 = Color3.fromRGB(40, 20, 15)
	back.BorderSizePixel = 0
	back.Parent = bb
	Instance.new("UICorner", back).CornerRadius = UDim.new(0.5, 0)
	local fill = Instance.new("Frame")
	fill.Name = "Fill"
	fill.Size = UDim2.new(1, 0, 1, 0)
	fill.BackgroundColor3 = Color3.fromRGB(220, 60, 45)
	fill.BorderSizePixel = 0
	fill.Parent = back
	Instance.new("UICorner", fill).CornerRadius = UDim.new(0.5, 0)
	bb.Parent = m
	for _, d in ipairs(m:GetDescendants()) do if d:IsA("BasePart") then d.CastShadow = false end end
	return m
end

---------------------------------------------------------------- animation rig
local rigs = setmetatable({}, { __mode = "k" })
local TweenService = game:GetService("TweenService")
local Debris = game:GetService("Debris")
local RunService = game:GetService("RunService")

local function pr(pivot, rx, ry, rz)
	return CFrame.new(pivot) * CFrame.Angles(rx or 0, ry or 0, rz or 0) * CFrame.new(-pivot)
end

-- Record every part's rest pose relative to the model's Root (the model is built at the origin).
function Models.Rig(model, kind, s, flies)
	local parts, bases, names = {}, {}, {}
	local legN = 0
	for _, d in ipairs(model:GetChildren()) do
		if d:IsA("BasePart") then
			table.insert(parts, d)
			table.insert(bases, d.CFrame)
			local n = d.Name
			if n == "Leg" and kind == "beast" then
				legN += 1
				n = "Leg" .. legN
			end
			table.insert(names, n)
		end
	end
	rigs[model] = { parts = parts, bases = bases, names = names, kind = kind, s = s or 1, flies = flies }
end

local TRIBE_BODY = { Cape = true, Headdress = true, Drum = true, Wrap = true, Torso = true, Sash = true, ArmL = true, Head = true, Hair = true, Paint = true, EyeL = true, EyeR = true, Feather = true }
local TRIBE_SPEAR = { ArmR = true, Shaft = true, Tip = true }
local BEAST_HEAD = { Neck = true, Head = true, Jaw = true, EyeL = true, EyeR = true, HornL = true, HornR = true }
local BEAST_TAIL = { Tail1 = true, Tail2 = true }

-- t = clock, moving = walking, atk = nil or 0..1 progress of an attack swing, phase = per-unit offset
function Models.Animate(model, rootCF, t, moving, atk, phase)
	local rig = rigs[model]
	if not rig then model:PivotTo(rootCF) return end
	local s = rig.s
	phase = phase or 0
	local walk = moving and math.sin(t * 9 + phase) * 0.6 or 0
	local breathe = math.sin(t * 2.2 + phase) * 0.05 * s
	local bounce = moving and math.abs(math.sin(t * 9 + phase)) * 0.18 * s or 0
	local w = atk and math.sin(math.pi * math.clamp(atk, 0, 1)) or 0
	local dy = breathe + bounce
	local cfs = table.create(#rig.parts)
	for i, name in ipairs(rig.names) do
		local base = rig.bases[i]
		local d = CFrame.identity
		if rig.kind == "tribe" then
			if name == "LegL" then d = pr(Vector3.new(-0.35 * s, 1.4 * s, 0), walk, 0, 0)
			elseif name == "LegR" then d = pr(Vector3.new(0.35 * s, 1.4 * s, 0), -walk, 0, 0)
			elseif name == "ArmL" then d = CFrame.new(0, dy, 0) * pr(Vector3.new(-1.0 * s, 3.2 * s, 0), -walk, 0, 0)
			elseif name == "ArmR" then d = CFrame.new(0, dy, -0.9 * s * w) * pr(Vector3.new(1.0 * s, 3.2 * s, 0), walk * 0.4 + w * 1.2, 0, 0)
			elseif name == "Shaft" or name == "Tip" then
				-- the spear tips forward and jabs on an attack
				d = CFrame.new(0, dy, -1.4 * s * w) * pr(Vector3.new(1.2 * s, 2.6 * s, -0.6 * s), -w * 1.25 + walk * 0.1, 0, 0)
			elseif TRIBE_BODY[name] then d = CFrame.new(0, dy, -0.25 * s * w)
			end
		else
			if name == "Leg1" or name == "Leg4" or name == "Leg2" or name == "Leg3" then
				local sign = (name == "Leg1" or name == "Leg4") and 1 or -1
				local p = base.Position
				d = pr(Vector3.new(p.X, 1.2 * s, p.Z), sign * walk * 1.1, 0, 0)
			elseif BEAST_HEAD[name] then
				local jaw = (name == "Jaw") and pr(Vector3.new(0, 2.45 * s, -1.6 * s), -w * 0.7, 0, 0) or CFrame.identity
				d = CFrame.new(0, dy, -1.3 * s * w) * jaw
			elseif BEAST_TAIL[name] then
				d = CFrame.new(0, dy, 0) * pr(Vector3.new(0, 1.9 * s, 1.5 * s), 0, math.sin(t * 3 + phase) * 0.3 * (moving and 1.5 or 1), 0)
			elseif name == "WingL" then
				d = pr(Vector3.new(-1.0 * s, 2.3 * s + 4, 0.2 * s), 0, 0, math.sin(t * 8 + phase) * 0.55)
			elseif name == "WingR" then
				d = pr(Vector3.new(1.0 * s, 2.3 * s + 4, 0.2 * s), 0, 0, -math.sin(t * 8 + phase) * 0.55)
			else
				d = CFrame.new(0, dy, 0.15 * s * w)
			end
		end
		cfs[i] = rootCF * d * base
	end
	workspace:BulkMoveTo(rig.parts, cfs, Enum.BulkMoveMode.FireCFrameChanged)
end

---------------------------------------------------------------- projectiles & impacts
function Models.AttackStyle(unitId, cfg)
	if cfg.kind == "Dino" then return "glob" end
	if unitId == "Pebbler" then return "pebble" end
	if unitId == "Ochre" or unitId == "Stormcaller" or unitId == "Elder" then return "bolt" end
	return "spear"
end

local function flyPart(parts, from, to, dur, arc, onDone)
	task.spawn(function()
		local t0 = os.clock()
		local dir = (to - from)
		while true do
			local a = (os.clock() - t0) / dur
			if a >= 1 then break end
			local pos = from + dir * a + Vector3.new(0, math.sin(math.pi * a) * arc, 0)
			local ahead = from + dir * math.min(1, a + 0.05) + Vector3.new(0, math.sin(math.pi * math.min(1, a + 0.05)) * arc, 0)
			local cf = CFrame.lookAt(pos, ahead == pos and pos + dir or ahead)
			for _, p in ipairs(parts) do
				if p.part.Parent then p.part.CFrame = cf * p.off end
			end
			RunService.Heartbeat:Wait()
		end
		for _, p in ipairs(parts) do p.part:Destroy() end
		if onDone then onDone() end
	end)
end

function Models.Impact(parent, pos, color, big)
	local p = Instance.new("Part")
	p.Anchored = true
	p.CanCollide = false
	p.CanQuery = false
	p.CanTouch = false
	p.Transparency = 1
	p.Size = Vector3.new(0.2, 0.2, 0.2)
	p.Position = pos
	p.Parent = parent
	local e = Instance.new("ParticleEmitter")
	e.Rate = 0
	e.LightEmission = 1
	e.Color = ColorSequence.new(color, Color3.new(1, 1, 1))
	e.Lifetime = NumberRange.new(0.25, 0.5)
	e.Speed = NumberRange.new(big and 14 or 8, big and 26 or 16)
	e.SpreadAngle = Vector2.new(180, 180)
	e.Size = NumberSequence.new(big and 1.1 or 0.6, 0)
	e.Transparency = NumberSequence.new(0, 1)
	e.Parent = p
	e:Emit(big and 16 or 9)
	Debris:AddItem(p, 0.8)
end

function Models.Projectile(parent, style, from, to, color, scale, onHit)
	scale = math.clamp(scale or 1, 0.8, 2.2)
	local dist = (to - from).Magnitude
	local parts = {}
	local function mk(shape, size, mat, col, off)
		local p = Instance.new("Part")
		p.Anchored = true
		p.CanCollide = false
		p.CanQuery = false
		p.CanTouch = false
		p.CastShadow = false
		if shape then p.Shape = shape end
		p.Size = size
		p.Material = mat
		p.Color = col
		p.CFrame = CFrame.new(from)
		p.Parent = parent
		table.insert(parts, { part = p, off = off or CFrame.identity })
		return p
	end
	local speed = 80
	local arc = math.min(dist * 0.12, 6)
	if style == "spear" or style == "heroSpear" then
		local big = style == "heroSpear"
		local len = (big and 7 or 4.2) * math.max(1, scale * 0.8)
		local wood = big and Color3.fromRGB(255, 214, 110) or Color3.fromRGB(120, 86, 54)
		mk(nil, Vector3.new(0.22, 0.22, len) * (big and 1.6 or 1), Enum.Material.Wood, wood)
		local tip = mk(nil, Vector3.new(0.5, 0.5, 1.3), Enum.Material.Metal, big and Color3.new(1, 1, 1) or Color3.fromRGB(80, 80, 92), CFrame.new(0, 0, -len / 2 - 0.3))
		tip.Shape = Enum.PartType.Block
		local glow = mk(Enum.PartType.Ball, Vector3.new(0.5, 0.5, 0.5), Enum.Material.Neon, color, CFrame.new(0, 0, len / 2))
		local trail
		do
			local a0, a1 = Instance.new("Attachment"), Instance.new("Attachment")
			a0.Position = Vector3.new(0, 0.2, 0)
			a1.Position = Vector3.new(0, -0.2, 0)
			a0.Parent, a1.Parent = glow, glow
			trail = Instance.new("Trail")
			trail.Attachment0, trail.Attachment1 = a0, a1
			trail.Lifetime = 0.22
			trail.Color = ColorSequence.new(color)
			trail.LightEmission = 1
			trail.Transparency = NumberSequence.new(0.2, 1)
			trail.Parent = glow
		end
		speed = big and 140 or 85
		arc = big and 1 or arc
	elseif style == "pebble" then
		mk(Enum.PartType.Ball, Vector3.new(0.9, 0.8, 0.9), Enum.Material.Slate, Color3.fromRGB(150, 140, 130))
		speed = 70
		arc = math.min(dist * 0.2, 8)
	elseif style == "bolt" then
		local orb = mk(Enum.PartType.Ball, Vector3.new(1.3, 1.3, 1.3), Enum.Material.Neon, color)
		local l = Instance.new("PointLight")
		l.Color = color
		l.Range = 10
		l.Brightness = 2
		l.Parent = orb
		local a0, a1 = Instance.new("Attachment"), Instance.new("Attachment")
		a0.Position = Vector3.new(0, 0.6, 0)
		a1.Position = Vector3.new(0, -0.6, 0)
		a0.Parent, a1.Parent = orb, orb
		local trail = Instance.new("Trail")
		trail.Attachment0, trail.Attachment1 = a0, a1
		trail.Lifetime = 0.3
		trail.Color = ColorSequence.new(color, Color3.new(1, 1, 1))
		trail.LightEmission = 1
		trail.Transparency = NumberSequence.new(0.1, 1)
		trail.Parent = orb
		speed = 95
		arc = 1.5
	else -- glob: a spat blob
		local g = mk(Enum.PartType.Ball, Vector3.new(1.4, 1.2, 1.6) * scale * 0.7, Enum.Material.Neon, color)
		local a0, a1 = Instance.new("Attachment"), Instance.new("Attachment")
		a0.Position = Vector3.new(0, 0.5, 0)
		a1.Position = Vector3.new(0, -0.5, 0)
		a0.Parent, a1.Parent = g, g
		local trail = Instance.new("Trail")
		trail.Attachment0, trail.Attachment1 = a0, a1
		trail.Lifetime = 0.25
		trail.Color = ColorSequence.new(color)
		trail.LightEmission = 0.8
		trail.Transparency = NumberSequence.new(0.2, 1)
		trail.Parent = g
		speed = 75
		arc = math.min(dist * 0.15, 7)
	end
	flyPart(parts, from, to, math.max(0.12, dist / speed), arc, function()
		Models.Impact(parent, to, color, style == "heroSpear")
		if onHit then onHit() end
	end)
end

function Models.Part(parent, name, size, cf, color, material, shape)
	local p = part(parent, name, size, cf, color, material, shape)
	return p
end

return Models
]=]
SOURCES.World = [=[
-- Fang & Flint : world builder (ServerScriptService.FangFlintServer.World)
-- Builds Workspace.FangFlintMap once. Safe to call again: returns the existing map.
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local Config = require(ReplicatedStorage:WaitForChild("FangFlint"):WaitForChild("Config"))

local AssetService = game:GetService("AssetService")

local World = {}

-- Blender world props (blender/gen_world.py). Templates load once; any prop without a mesh id falls back to blocks.
local meshT = {}
local meshesLoaded = false
local function loadMeshes()
	if meshesLoaded then return end
	meshesLoaded = true
	for key, id in pairs(Config.Meshes or {}) do
		if key:match("^W%u") and id and id ~= "" then
			local ok, mp = pcall(function() return AssetService:CreateMeshPartAsync(id) end)
			if ok and mp then meshT[key] = mp end
		end
	end
end

-- a stretched Blender mesh: size is the final bounding size (meshes are modelled in a unit box)
local function wmesh(parent, key, name, size, cf, color, material)
	local t = meshT[key]
	if not t then return nil end
	local p = t:Clone()
	p.Name = name
	p.Size = size
	p.CFrame = cf
	p.Color = color
	p.Material = material or Enum.Material.SmoothPlastic
	p.Anchored = true
	p.CanQuery = false
	p.Parent = parent
	return p
end

World.LobbySpawn = Vector3.new(0, 4, 30)

function World.ZoneCenter(index)
	return Vector3.new(0, 0, Config.ZoneCenterZ(index))
end

function World.ZoneEntry(index)
	return World.ZoneCenter(index) + Vector3.new(0, 4, -55)
end

local ZONE_MATERIALS = {
	Fern = Enum.Material.Grass,
	Ash = Enum.Material.Sand,
	Tar = Enum.Material.Mud,
	Frost = Enum.Material.Snow,
	Magma = Enum.Material.Basalt,
	Crystal = Enum.Material.Granite,
	Peaks = Enum.Material.Limestone,
	Heart = Enum.Material.Slate,
}

local function block(parent, name, size, cf, color, material, shape)
	local p = Instance.new("Part")
	p.Name = name
	p.Size = size
	p.CFrame = cf
	p.Color = color
	p.Material = material or Enum.Material.Slate
	p.Anchored = true
	p.TopSurface = Enum.SurfaceType.Smooth
	p.BottomSurface = Enum.SurfaceType.Smooth
	if shape then p.Shape = shape end
	p.Parent = parent
	return p
end

local function sign(adornee, title, sub, color, height, maxDistance, scale)
	local bb = Instance.new("BillboardGui")
	bb.Name = "Sign"
	bb.Size = UDim2.fromOffset(260 * (scale or 1), 80 * (scale or 1))
	bb.StudsOffset = Vector3.new(0, height or 8, 0)
	bb.MaxDistance = maxDistance or 140
	bb.LightInfluence = 0
	bb.Adornee = adornee
	local t = Instance.new("TextLabel")
	t.Name = "Title"
	t.BackgroundTransparency = 1
	t.Size = UDim2.new(1, 0, 0.58, 0)
	t.Font = Enum.Font.FredokaOne
	t.TextScaled = true
	t.TextColor3 = color
	t.TextStrokeColor3 = Color3.fromRGB(35, 22, 12)
	t.TextStrokeTransparency = 0
	t.Text = title
	t.Parent = bb
	local s = Instance.new("TextLabel")
	s.Name = "Sub"
	s.BackgroundTransparency = 1
	s.Position = UDim2.new(0, 0, 0.58, 0)
	s.Size = UDim2.new(1, 0, 0.42, 0)
	s.Font = Enum.Font.FredokaOne
	s.TextScaled = true
	s.TextColor3 = Color3.fromRGB(255, 244, 222)
	s.TextStrokeColor3 = Color3.fromRGB(35, 22, 12)
	s.TextStrokeTransparency = 0
	s.Text = sub
	s.Parent = bb
	bb.Parent = adornee
	return bb
end

local function prompt(parent, action, object, attrName, attrValue)
	local p = Instance.new("ProximityPrompt")
	p.ActionText = action
	p.ObjectText = object
	p.HoldDuration = 0.25
	p.MaxActivationDistance = 14
	p.RequiresLineOfSight = false
	p:SetAttribute(attrName, attrValue)
	p.Parent = parent
	return p
end

local function scatterRocks(folder, center, rng, color, count, spread)
	for _ = 1, count do
		local x = rng:NextNumber(-spread, spread)
		local z = rng:NextNumber(-spread, spread)
		if math.abs(x) > 18 or math.abs(z) > 18 then
			local s = rng:NextNumber(2, 6)
			local rcf = CFrame.new(center + Vector3.new(x, s * 0.3, z)) * CFrame.Angles(0, rng:NextNumber(0, 6.28), 0)
			local rcol = color:Lerp(Color3.new(1, 1, 1), 0.12)
			if not wmesh(folder, "WRock" .. rng:NextInteger(1, 3), "Rock", Vector3.new(s * 1.9, s * 1.15, s * 1.6), rcf * CFrame.new(0, s * 0.18, 0), rcol, Enum.Material.Slate) then
				block(folder, "Rock", Vector3.new(s * 1.4, s * 0.85, s * 1.1), rcf, rcol, Enum.Material.SmoothPlastic, Enum.PartType.Ball)
			end
		end
	end
end

local function tree(folder, pos, rng, leafColor)
	local h = rng:NextNumber(9, 14)
	if meshT.WTreeTrunk and meshT.WLeaves then
		local d = rng:NextNumber(9, 12)
		local yaw = CFrame.Angles(0, rng:NextNumber(0, 6.28), 0)
		wmesh(folder, "WTreeTrunk", "Trunk", Vector3.new(3.4, h + 1.2, 3.4), CFrame.new(pos + Vector3.new(0, (h + 1.2) / 2 - 0.4, 0)) * yaw, Color3.fromRGB(118, 82, 52), Enum.Material.Wood)
		wmesh(folder, "WLeaves", "Canopy", Vector3.new(d * 1.15, d * 0.95, d * 1.15), CFrame.new(pos + Vector3.new(0, h + d * 0.28, 0)) * yaw, leafColor)
		return
	end
	block(folder, "Trunk", Vector3.new(h, 1.5, 1.5), CFrame.new(pos + Vector3.new(0, h / 2, 0)) * CFrame.Angles(0, 0, math.rad(90)),
		Color3.fromRGB(118, 82, 52), Enum.Material.SmoothPlastic, Enum.PartType.Cylinder)
	local d = rng:NextNumber(9, 12)
	block(folder, "Canopy", Vector3.new(d, d * 0.85, d), CFrame.new(pos + Vector3.new(0, h + d * 0.25, 0)), leafColor, Enum.Material.SmoothPlastic, Enum.PartType.Ball)
	block(folder, "CanopyTop", Vector3.new(d * 0.6, d * 0.55, d * 0.6), CFrame.new(pos + Vector3.new(d * 0.12, h + d * 0.78, d * 0.08)), leafColor:Lerp(Color3.new(1, 1, 1), 0.18), Enum.Material.SmoothPlastic, Enum.PartType.Ball)
end

local function emitter(parent, props)
	local e = Instance.new("ParticleEmitter")
	e.LightEmission = 1
	e.LightInfluence = 0
	e.Rotation = NumberRange.new(0, 360)
	for k, v in pairs(props) do e[k] = v end
	e.Parent = parent
	return e
end

-- invisible slab that rains / rises particles over an area
local function emitterField(parent, center, size, props)
	local p = Instance.new("Part")
	p.Name = "AmbientFX"
	p.Size = size
	p.CFrame = CFrame.new(center)
	p.Anchored = true
	p.CanCollide = false
	p.CanQuery = false
	p.CanTouch = false
	p.Transparency = 1
	p.Parent = parent
	emitter(p, props)
	return p
end

local function torch(folder, pos)
	if meshT.WTorchPole and meshT.WTorchBowl then
		wmesh(folder, "WTorchPole", "TorchPole", Vector3.new(1.3, 7, 1.3), CFrame.new(pos + Vector3.new(0, 3.5, 0)), Color3.fromRGB(96, 64, 40), Enum.Material.Wood)
		wmesh(folder, "WTorchBowl", "TorchBowl", Vector3.new(3.0, 2.0, 3.0), CFrame.new(pos + Vector3.new(0, 7.8, 0)), Color3.fromRGB(205, 150, 70))
	else
	block(folder, "TorchPole", Vector3.new(7, 0.7, 0.7), CFrame.new(pos + Vector3.new(0, 3.5, 0)) * CFrame.Angles(0, 0, math.rad(90)),
		Color3.fromRGB(96, 64, 40), Enum.Material.Wood, Enum.PartType.Cylinder)
	block(folder, "TorchBowl", Vector3.new(1.4, 2.2, 2.2), CFrame.new(pos + Vector3.new(0, 7.2, 0)) * CFrame.Angles(0, 0, math.rad(90)), Color3.fromRGB(205, 150, 70), Enum.Material.SmoothPlastic, Enum.PartType.Cylinder)
	end
	local flame = block(folder, "TorchFlame", Vector3.new(1.3, 1.6, 1.3), CFrame.new(pos + Vector3.new(0, 8.4, 0)), Color3.fromRGB(255, 160, 60), Enum.Material.Neon, Enum.PartType.Ball)
	flame.CanCollide = false
	local fire = Instance.new("Fire")
	fire.Size = 4
	fire.Heat = 6
	fire.Color = Color3.fromRGB(255, 170, 60)
	fire.SecondaryColor = Color3.fromRGB(220, 60, 20)
	fire.Parent = flame
	local light = Instance.new("PointLight")
	light.Color = Color3.fromRGB(255, 170, 90)
	light.Range = 26
	light.Brightness = 1.8
	light.Shadows = true
	light.Parent = flame
end

-- base look of the whole world; the client then shifts the mood per zone
function World.ApplyLighting()
	local L = game:GetService("Lighting")
	L.ClockTime = 15.2
	L.Brightness = 2.6
	L.GeographicLatitude = 28
	L.Ambient = Color3.fromRGB(78, 82, 98)
	L.OutdoorAmbient = Color3.fromRGB(128, 132, 148)
	L.ColorShift_Top = Color3.fromRGB(255, 236, 200)
	L.EnvironmentDiffuseScale = 0.7
	L.EnvironmentSpecularScale = 0.5
	L.ShadowSoftness = 0.25
	L.ExposureCompensation = 0
	for _, c in ipairs(L:GetChildren()) do
		if c.Name:sub(1, 3) == "FF_" then c:Destroy() end
	end
	local function fx(class, name, props)
		local i = Instance.new(class)
		i.Name = "FF_" .. name
		for k, v in pairs(props) do i[k] = v end
		i.Parent = L
		return i
	end
	fx("Atmosphere", "Atmo", { Density = 0.32, Offset = 0.2, Color = Color3.fromRGB(198, 214, 236), Decay = Color3.fromRGB(255, 214, 168), Glare = 0.1, Haze = 1.4 })
	fx("BloomEffect", "Bloom", { Intensity = 0.15, Size = 20, Threshold = 2.4 })
	fx("ColorCorrectionEffect", "Grade", { Saturation = 0.18, Contrast = 0.12, Brightness = 0, TintColor = Color3.fromRGB(255, 247, 238) })
	fx("SunRaysEffect", "Rays", { Intensity = 0, Spread = 0.6 }) -- off: facing the low sun with glare caused the white-out
end


---------------------------------------------------------------- camp scenery (v2: prehistoric plateau)
local PAL = {
	tileA = Color3.fromRGB(238, 212, 158), tileB = Color3.fromRGB(220, 182, 126),
	teal = Color3.fromRGB(34, 190, 178), gold = Color3.fromRGB(255, 196, 60),
	terra = Color3.fromRGB(214, 96, 54), rust = Color3.fromRGB(166, 60, 44),
	ochre = Color3.fromRGB(244, 166, 64), cream = Color3.fromRGB(252, 224, 152),
	grass = Color3.fromRGB(108, 200, 84), bone = Color3.fromRGB(248, 240, 216),
	dark = Color3.fromRGB(58, 44, 48), lava = Color3.fromRGB(255, 120, 36),
}
local PLAZA = 96 -- half-size of the tiled courtyard

local function wedge(parent, name, size, cf, color, material)
	local p = Instance.new("WedgePart")
	p.Name = name
	p.Size = size
	p.CFrame = cf
	p.Color = color
	p.Material = material or Enum.Material.Slate
	p.Anchored = true
	p.TopSurface = Enum.SurfaceType.Smooth
	p.BottomSurface = Enum.SurfaceType.Smooth
	p.Parent = parent
	return p
end

local function ball(parent, name, dia, pos, color, material)
	return block(parent, name, Vector3.new(dia, dia, dia), CFrame.new(pos), color, material or Enum.Material.SmoothPlastic, Enum.PartType.Ball)
end

-- vertical cylinder (flat disc when tall = thin)
local function post(parent, name, height, dia, pos, color, material)
	return block(parent, name, Vector3.new(height, dia, dia), CFrame.new(pos + Vector3.new(0, height / 2, 0)) * CFrame.Angles(0, 0, math.rad(90)), color, material or Enum.Material.Slate, Enum.PartType.Cylinder)
end

local function disc(parent, name, dia, y, thick, pos, color, material)
	return block(parent, name, Vector3.new(thick, dia, dia), CFrame.new(pos.X, y, pos.Z) * CFrame.Angles(0, 0, math.rad(90)), color, material or Enum.Material.Slate, Enum.PartType.Cylinder)
end

-- cylinder from point a to point b
local function beam(parent, name, a, b, dia, color, material)
	local len = (b - a).Magnitude
	local cf = CFrame.lookAt((a + b) / 2, b) * CFrame.Angles(0, math.rad(90), 0)
	return block(parent, name, Vector3.new(len, dia, dia), cf, color, material or Enum.Material.Slate, Enum.PartType.Cylinder)
end

local function glow(part, color, range, brightness)
	local l = Instance.new("PointLight")
	l.Color = color
	l.Range = range
	l.Brightness = brightness
	l.Parent = part
	return l
end

local function buildTerrain(rng)
	local T = workspace.Terrain
	-- reset only the strip we own, so anything built elsewhere is left alone
	T:FillBlock(CFrame.new(0, 90, -210), Vector3.new(1700, 260, 1000), Enum.Material.Air)
	T:FillBlock(CFrame.new(0, -20, -210), Vector3.new(1700, 40, 1000), Enum.Material.Grass)
	local mats = { Enum.Material.Grass, Enum.Material.Grass, Enum.Material.Ground, Enum.Material.Rock }
	for _ = 1, 46 do
		local x = rng:NextNumber(-760, 760)
		local z = rng:NextNumber(-680, 240)
		if math.abs(x) > 190 or math.abs(z) > 190 then
			local r = rng:NextNumber(28, 80)
			T:FillBall(Vector3.new(x, rng:NextNumber(-12, 6), z), r, mats[rng:NextInteger(1, #mats)])
		end
	end
	-- a few tall rocky peaks far away
	for _ = 1, 9 do
		local x = rng:NextNumber(-700, 700)
		local z = rng:NextNumber(-680, -330)
		T:FillBall(Vector3.new(x, 20, z), rng:NextNumber(55, 90), Enum.Material.Rock)
		T:FillBall(Vector3.new(x, 62, z), rng:NextNumber(30, 45), Enum.Material.Slate)
	end
	-- hollow out under the camp so terrain grass can't poke through the tiles
	T:FillBlock(CFrame.new(0, -20, 0), Vector3.new(276, 40, 276), Enum.Material.Air)
	-- lake east of the camp
	T:FillBlock(CFrame.new(330, -8, -90), Vector3.new(160, 16, 120), Enum.Material.Air)
	T:FillBlock(CFrame.new(330, -10, -90), Vector3.new(160, 16, 120), Enum.Material.Water)
end

local function buildFloor(lobby, rng)
	block(lobby, "Foundation", Vector3.new(276, 10, 276), CFrame.new(0, -5.1, 0), Color3.fromRGB(122, 78, 56), Enum.Material.Slate)
	block(lobby, "Ground", Vector3.new(268, 1, 268), CFrame.new(0, -0.4, 0), PAL.grass, Enum.Material.Grass)
	-- tiled courtyard: warm hand-laid tiles with a little colour variance
	local n = (PLAZA * 2) / 12
	for ix = 0, n - 1 do
		for iz = 0, n - 1 do
			local x = -PLAZA + 6 + ix * 12
			local z = -PLAZA + 6 + iz * 12
			local c = ((ix + iz) % 2 == 0) and PAL.tileA or PAL.tileB
			c = c:Lerp(Color3.new(1, 1, 1), rng:NextNumber(-0.03, 0.05))
			block(lobby, "Tile", Vector3.new(11.6, 0.5, 11.6), CFrame.new(x, 0.05, z), c, Enum.Material.Sandstone)
		end
	end
	-- courtyard curb: gold inner line + teal outer line
	local span = PLAZA * 2 + 4
	for _, s in ipairs({ { 0, -1 }, { 0, 1 }, { -1, 0 }, { 1, 0 } }) do
		local horiz = s[1] == 0
		local off = (PLAZA + 1) * (horiz and s[2] or s[1])
		local sz = horiz and Vector3.new(span, 1.2, 2) or Vector3.new(2, 1.2, span)
		local pos = horiz and Vector3.new(0, 0.2, off) or Vector3.new(off, 0.2, 0)
		block(lobby, "CurbGold", sz, CFrame.new(pos), PAL.gold, Enum.Material.SmoothPlastic)
		local off2 = off + (horiz and s[2] or s[1]) * 2
		local sz2 = horiz and Vector3.new(span + 4, 1.2, 2) or Vector3.new(2, 1.2, span + 4)
		local pos2 = horiz and Vector3.new(0, 0.2, off2) or Vector3.new(off2, 0.2, 0)
		block(lobby, "CurbTeal", sz2, CFrame.new(pos2), PAL.teal, Enum.Material.SmoothPlastic)
	end
	-- tribal road: checkered terracotta/gold squares
	local function road(x0, z0, cols, rows, step)
		for i = 0, cols - 1 do
			for j = 0, rows - 1 do
				local c = ((i + j) % 2 == 0) and PAL.terra or PAL.ochre
				block(lobby, "Road", Vector3.new(step - 0.2, 0.2, step - 0.2), CFrame.new(x0 + i * step, 0.4, z0 + j * step), c, Enum.Material.Slate)
			end
		end
	end
	road(-7 + 3.5, -63 + 3.5, 2, 21, 7)       -- main road, x -7..7, z -63..84
	road(7 + 3.5, -17 + 3.5, 12, 2, 7)         -- east road to the gates
	-- courtyard medallion around the campfire
	disc(lobby, "MedalRim", 40, 0.45, 0.25, Vector3.new(0, 0, 0), PAL.teal, Enum.Material.SmoothPlastic)
	disc(lobby, "MedalGold", 36, 0.55, 0.25, Vector3.new(0, 0, 0), PAL.gold, Enum.Material.SmoothPlastic)
	disc(lobby, "MedalCream", 32, 0.65, 0.25, Vector3.new(0, 0, 0), PAL.cream, Enum.Material.Sandstone)
	for k = 0, 7 do -- sun rays
		local a = k * math.pi / 4
		block(lobby, "MedalRay", Vector3.new(1.6, 0.25, 12), CFrame.new(math.cos(a) * 11, 0.8, math.sin(a) * 11) * CFrame.Angles(0, -a + math.pi / 2, 0), PAL.terra, Enum.Material.Slate)
	end
	disc(lobby, "MedalCore", 12, 0.85, 0.25, Vector3.new(0, 0, 0), Color3.fromRGB(70, 56, 52), Enum.Material.Slate)
end

local function buildWalls(lobby, rng)
	local L, H = 272, 34
	local bands = { PAL.rust, PAL.terra, PAL.ochre, PAL.cream }
	-- the +Z wall has a 36-wide doorway in the middle: the way into the battle hallway
	local sides = {
		{ pos = Vector3.new(0, 0, -127), yaw = 0, len = 272, inw = 1 },
		{ pos = Vector3.new(-77, 0, 127), yaw = 0, len = 118, inw = -1 },
		{ pos = Vector3.new(77, 0, 127), yaw = 0, len = 118, inw = -1 },
		{ pos = Vector3.new(127, 0, 0), yaw = 90, len = 240, inw = -1 },
		{ pos = Vector3.new(-127, 0, 0), yaw = 90, len = 240, inw = 1 },
	}
	for si, s in ipairs(sides) do
		local folder = Instance.new("Folder")
		folder.Name = "Wall" .. si
		folder.Parent = lobby
		local base = CFrame.new(s.pos) * CFrame.Angles(0, math.rad(s.yaw), 0)
		-- inward direction in local space: for z = -127 wall it is +Z, so flip for others
		local inward = s.inw
		-- wall parts are mirrored by flipping the local z offset
		for k, c in ipairs(bands) do
			block(folder, "Band", Vector3.new(s.len, H / #bands, 14), base * CFrame.new(0, (k - 0.5) * H / #bands, 0), c, Enum.Material.Slate)
		end
		-- checker patterned strip on the inner face (two rows)
		local sq = 8
		local cols = math.floor(s.len / sq)
		for row = 0, 1 do
			for col = 0, cols - 1 do
				local lx = -s.len / 2 + sq / 2 + col * sq
				local c = ((row + col) % 2 == 0) and PAL.rust or PAL.cream
				block(folder, "Check", Vector3.new(sq - 0.2, sq - 0.2, 0.5), base * CFrame.new(lx, H / 2 + (row - 0.5) * sq + 1, inward * 7.2), c, Enum.Material.SmoothPlastic)
			end
		end
		-- turf cap + battlements
		block(folder, "Cap", Vector3.new(s.len, 2, 16), base * CFrame.new(0, H + 1, 0), PAL.grass, Enum.Material.Grass)
		for m = 0, math.floor(s.len / 16) - 1 do
			local lx = -s.len / 2 + 8 + m * 16
			local c = (m % 2 == 0) and PAL.cream or PAL.terra
			if not wmesh(folder, "WMerlon", "Merlon", Vector3.new(9, 7, 9), base * CFrame.new(lx, H + 5.5, inward * 3), c, Enum.Material.Slate) then
				block(folder, "Merlon", Vector3.new(9, 7, 9), base * CFrame.new(lx, H + 5.5, inward * 3), c, Enum.Material.Slate)
			end
			if m % 3 == 1 then -- little pennant
				block(folder, "Pole", Vector3.new(0.4, 12, 0.4), base * CFrame.new(lx, H + 15, inward * 3), PAL.bone, Enum.Material.Wood)
				local pcol = (m % 2 == 0) and PAL.teal or PAL.gold
				if not wmesh(folder, "WPennant", "Pennant", Vector3.new(7, 4, 0.5), base * CFrame.new(lx, H + 19, inward * 3 + 3.5) * CFrame.Angles(0, math.rad(90), 0), pcol, Enum.Material.SmoothPlastic) then
					wedge(folder, "Pennant", Vector3.new(0.3, 4, 7), base * CFrame.new(lx, H + 19, inward * 3 + 3.5) * CFrame.Angles(0, math.rad(0), 0), pcol, Enum.Material.SmoothPlastic)
				end
			end
		end
	end
end

local function cornerTowers(lobby)
	if not meshT.WTower then return end
	for _, sx in ipairs({ -1, 1 }) do
		for _, sz in ipairs({ -1, 1 }) do
			local x, z = sx * 129, sz * 129
			wmesh(lobby, "WTower", "CornerTower", Vector3.new(28, 64, 28), CFrame.new(x, 32, z), PAL.terra, Enum.Material.Slate)
			local orb = ball(lobby, "TowerOrb", 2.8, Vector3.new(x, 66.5, z), PAL.gold, Enum.Material.Neon)
			orb.CanCollide = false
			glow(orb, PAL.gold, 30, 1.4)
		end
	end
end

local function totem(parent, pos, colors, scale)
	scale = scale or 1
	local look = CFrame.lookAt(pos, Vector3.new(0, pos.Y, 0))
	local f = Instance.new("Model")
	f.Name = "Totem"
	f.Parent = parent
	for i = 1, 4 do
		local c = colors[(i - 1) % #colors + 1]
		if not wmesh(f, "WTotemSeg", "Seg", Vector3.new(5.4 * scale, 5.2 * scale, 5.4 * scale), look * CFrame.new(0, (i - 0.5) * 5 * scale + 0.6, 0), c, Enum.Material.Slate) then
			block(f, "Seg", Vector3.new(5 * scale, 5 * scale, 5 * scale), look * CFrame.new(0, (i - 0.5) * 5 * scale + 0.6, 0), c, Enum.Material.Slate)
		end
		-- glowing carved eyes + mouth, facing the plaza
		for _, ex in ipairs({ -1.1, 1.1 }) do
			local eye = block(f, "Eye", Vector3.new(0.9 * scale, 0.9 * scale, 0.4), look * CFrame.new(ex * scale, (i - 0.5) * 5 * scale + 1 * scale, -2.6 * scale), PAL.bone, Enum.Material.Neon)
			eye.CanCollide = false
		end
		local mouth = block(f, "Mouth", Vector3.new(2.4 * scale, 0.6 * scale, 0.4), look * CFrame.new(0, (i - 0.5) * 5 * scale - 1 * scale, -2.6 * scale), PAL.dark, Enum.Material.Slate)
		mouth.CanCollide = false
		if i == 2 or i == 3 then -- wings
			wedge(f, "Wing", Vector3.new(0.8 * scale, 3.4 * scale, 5 * scale), look * CFrame.new(-3.2 * scale, (i - 0.5) * 5 * scale, 0) * CFrame.Angles(0, 0, math.rad(0)), PAL.teal, Enum.Material.SmoothPlastic)
			wedge(f, "Wing", Vector3.new(0.8 * scale, 3.4 * scale, 5 * scale), look * CFrame.new(3.2 * scale, (i - 0.5) * 5 * scale, 0) * CFrame.Angles(0, math.rad(180), 0), PAL.teal, Enum.Material.SmoothPlastic)
		end
	end
	local orb = ball(f, "Orb", 3.4 * scale, pos + Vector3.new(0, 21.8 * scale, 0), PAL.gold, Enum.Material.Neon)
	orb.CanCollide = false
	glow(orb, PAL.gold, 24, 1.6)
	emitter(orb, { Rate = 8, Lifetime = NumberRange.new(1.5, 2.5), Speed = NumberRange.new(2, 4), SpreadAngle = Vector2.new(180, 180),
		Size = NumberSequence.new(0.5, 0), Color = ColorSequence.new(PAL.gold), Transparency = NumberSequence.new(0, 1) })
end

local function skullGate(lobby, z)
	local f = Instance.new("Model")
	f.Name = "SkullGate"
	f.Parent = lobby
	local h = 26
	for _, sx in ipairs({ -15, 15 }) do
		post(f, "Pillar", h, 3.8, Vector3.new(sx, 0, z), PAL.bone, Enum.Material.Marble)
		ball(f, "KnobTop", 6, Vector3.new(sx, h + 0.5, z), PAL.bone, Enum.Material.Marble)
		ball(f, "KnobBase", 6.4, Vector3.new(sx, 1.2, z), PAL.bone, Enum.Material.Marble)
	end
	block(f, "Lintel", Vector3.new(36, 3.8, 3.8), CFrame.new(0, h + 1, z), PAL.bone, Enum.Material.Marble, Enum.PartType.Cylinder)
	-- skull
	local sk = Vector3.new(0, h + 8.2, z)
	local skullMesh = wmesh(f, "WSkull", "SkullCranium", Vector3.new(21.7, 18.2, 16.9), CFrame.new(sk + Vector3.new(0, 2.9, -2.6)) * CFrame.Angles(0, math.pi, 0), PAL.bone, Enum.Material.Marble)
	if not skullMesh then
		block(f, "SkullCranium", Vector3.new(15, 9, 11), CFrame.new(sk), PAL.bone, Enum.Material.Marble)
		block(f, "SkullSnout", Vector3.new(9, 5, 7), CFrame.new(sk + Vector3.new(0, -2, 8)), PAL.bone, Enum.Material.Marble)
	end
	for _, ex in ipairs({ -3.6, 3.6 }) do
		local eoff = skullMesh and Vector3.new(0, -0.2, 0.8) or Vector3.new(0, 0, 0)
		local e = ball(f, "Socket", 3.4, sk + Vector3.new(ex, 1.2, 5.4) + eoff, PAL.dark, Enum.Material.Slate)
		local eg = ball(f, "EyeGlow", 1.6, sk + Vector3.new(ex, 1.2, 6.5) + eoff, PAL.lava, Enum.Material.Neon)
		eg.CanCollide = false
		glow(eg, PAL.lava, 14, 1.4)
		if not skullMesh then
			wedge(f, "Horn", Vector3.new(1.6, 6, 3), CFrame.new(sk + Vector3.new(ex * 2.1, 6.5, -1)) * CFrame.Angles(0, 0, math.rad(ex > 0 and -14 or 14)), PAL.cream, Enum.Material.Marble)
		end
	end
	if not skullMesh then
		for t = -3, 3 do -- teeth
			wedge(f, "Tooth", Vector3.new(1.1, 2.2, 1.1), CFrame.new(sk + Vector3.new(t * 1.2, -5.3, 11.4)) * CFrame.Angles(math.rad(180), 0, 0), Color3.new(1, 1, 1), Enum.Material.Marble)
		end
	end
	sign(f:FindFirstChild("SkullCranium"), "Path of the Tribe", "Rollers ahead", PAL.gold, 9, 40)
end

local function lightString(parent, a, b, sag)
	local n = 12
	local colors = { Color3.fromRGB(255, 90, 90), Color3.fromRGB(255, 210, 70), Color3.fromRGB(90, 220, 120), Color3.fromRGB(90, 170, 255), Color3.fromRGB(220, 110, 255) }
	local prev = a
	for i = 1, n do
		local t = i / n
		local p = a:Lerp(b, t) - Vector3.new(0, math.sin(t * math.pi) * sag, 0)
		beam(parent, "Wire", prev, p, 0.12, PAL.dark, Enum.Material.SmoothPlastic).CanCollide = false
		prev = p
		if i < n then
			local bulb = ball(parent, "Bulb", 0.9, p - Vector3.new(0, 0.5, 0), colors[(i - 1) % #colors + 1], Enum.Material.Neon)
			bulb.CanCollide = false
		end
	end
end

local function volcano(parent)
	local f = Instance.new("Model")
	f.Name = "Volcano"
	f.Parent = parent
	local cx, cz = 0, -300
	local radii = { 170, 146, 122, 98, 74, 52, 34 }
	local th = 26
	local rockCols = { Color3.fromRGB(78, 62, 66), Color3.fromRGB(96, 70, 66), Color3.fromRGB(70, 56, 64), Color3.fromRGB(110, 76, 66) }
	local vmesh = wmesh(f, "WVolcano", "Mountain", Vector3.new(374.9, 192.2, 373.2), CFrame.new(cx + 0.4, 88.2 - 1, cz - 1.6), rockCols[1], Enum.Material.Basalt)
	for i, r in ipairs(vmesh and {} or radii) do
		post(f, "Tier", th + 1, r * 2, Vector3.new(cx, (i - 1) * th - 4, cz), rockCols[(i - 1) % #rockCols + 1], Enum.Material.Basalt)
		-- glowing lava ring + drips down the near side
		local ring = disc(f, "LavaRing", r * 2 + 1, (i - 1) * th - 3.5 + th, 1, Vector3.new(cx, 0, cz), PAL.lava, Enum.Material.Neon)
		ring.CanCollide = false
		ring.Transparency = 0.15
	end
	local topY = #radii * th - 4
	local crater = disc(f, "Crater", 40, topY + 1, 2, Vector3.new(cx, 0, cz), PAL.lava, Enum.Material.Neon)
	crater.CanCollide = false
	glow(crater, PAL.lava, 60, 1.8)
	emitter(crater, { Rate = 40, Lifetime = NumberRange.new(4, 7), Speed = NumberRange.new(25, 45), SpreadAngle = Vector2.new(30, 30),
		EmissionDirection = Enum.NormalId.Top, Size = NumberSequence.new(3, 0.5), Color = ColorSequence.new(PAL.lava, Color3.fromRGB(120, 40, 20)),
		Acceleration = Vector3.new(0, -12, 0), Transparency = NumberSequence.new(0, 1) })
	local smoke = Instance.new("Smoke")
	smoke.Size = 40
	smoke.Opacity = 0.5
	smoke.RiseVelocity = 14
	smoke.Color = Color3.fromRGB(70, 60, 64)
	smoke.Parent = crater
	for k = 1, 9 do -- lava streams
		local a = math.rad(200 + k * 14)
		local r0, r1, d = 30, 150, 3.5
		if vmesh then r0, r1, d = 58, 198, 7 end
		local sx, sz = cx + math.cos(a) * r0, cz + math.sin(a) * r0
		local ex, ez = cx + math.cos(a) * r1, cz + math.sin(a) * r1
		local s = beam(f, "LavaStream", Vector3.new(sx, topY - 4, sz), Vector3.new(ex, 6, ez), d, PAL.lava, Enum.Material.Neon)
		s.CanCollide = false
		s.Transparency = 0.1
	end
end

local function sauropod(parent, base, yaw, col, accent)
	local f = Instance.new("Model")
	f.Name = "SauropodStatue"
	f.Parent = parent
	local cf = CFrame.new(base) * CFrame.Angles(0, math.rad(yaw), 0)
	local function at(v) return cf:PointToWorldSpace(v) end
	local smesh = wmesh(f, "WSauro", "Body", Vector3.new(51, 130.7, 174.6), cf * CFrame.new(0, 64.9, -15.2) * CFrame.Angles(0, math.pi, 0), col, Enum.Material.Slate)
	if smesh then
		ball(f, "Eye", 2.4, at(Vector3.new(4.6, 127, -63)), Color3.new(1, 1, 1), Enum.Material.SmoothPlastic)
		ball(f, "Eye", 2.4, at(Vector3.new(-4.6, 127, -63)), Color3.new(1, 1, 1), Enum.Material.SmoothPlastic)
	else
	local body = ball(f, "Body", 56, at(Vector3.new(0, 44, 0)), col, Enum.Material.Slate)
	beam(f, "Neck", at(Vector3.new(0, 52, -18)), at(Vector3.new(0, 96, -52)), 12, col, Enum.Material.Slate)
	beam(f, "NeckUp", at(Vector3.new(0, 96, -52)), at(Vector3.new(0, 118, -50)), 9, col, Enum.Material.Slate)
	ball(f, "Head", 14, at(Vector3.new(0, 122, -56)), col, Enum.Material.Slate)
	ball(f, "Eye", 2.4, at(Vector3.new(5, 124, -61)), Color3.new(1, 1, 1), Enum.Material.SmoothPlastic)
	ball(f, "Eye", 2.4, at(Vector3.new(-5, 124, -61)), Color3.new(1, 1, 1), Enum.Material.SmoothPlastic)
	beam(f, "Tail1", at(Vector3.new(0, 38, 18)), at(Vector3.new(0, 22, 60)), 20, col, Enum.Material.Slate)
	beam(f, "Tail2", at(Vector3.new(0, 22, 60)), at(Vector3.new(0, 10, 100)), 11, col, Enum.Material.Slate)
	for _, lx in ipairs({ -16, 16 }) do
		for _, lz in ipairs({ -14, 14 }) do
			post(f, "Leg", 30, 13, at(Vector3.new(lx, 0, lz)), col, Enum.Material.Slate)
		end
	end
	end
	for k = 1, 6 do -- back plates
		wedge(f, "Plate", Vector3.new(2, 9, 9), cf * CFrame.new(0, 71 - math.abs(k - 3.5) * 2.2, -20 + k * 7) * CFrame.Angles(0, math.rad(90), 0), accent, Enum.Material.SmoothPlastic)
	end
end

local function floatingIsland(parent, pos, size)
	local f = Instance.new("Model")
	f.Name = "FloatingIsland"
	f.Parent = parent
	local d = size * 0.86
	local y = pos.Y - 2
	local itop = wmesh(f, "WIslandTop", "Top", Vector3.new(size * 1.0, 5.9, size * 1.05), CFrame.new(pos.X, pos.Y + 0.3, pos.Z), PAL.grass, Enum.Material.Grass)
	local irock = wmesh(f, "WIslandRock", "Rock", Vector3.new(size * 0.9, 24, size * 0.9), CFrame.new(pos.X, pos.Y - 13.5, pos.Z), Color3.fromRGB(140, 102, 80), Enum.Material.Rock)
	if itop and irock then
		y -= 16
	else
		disc(f, "Top", size, pos.Y, 4, pos, PAL.grass, Enum.Material.Grass)
		for i, k in ipairs({ 0.86, 0.62, 0.4, 0.2 }) do
			y -= 4
			disc(f, "Rock", size * k, y, 6, pos, (i % 2 == 0) and Color3.fromRGB(132, 96, 78) or Color3.fromRGB(150, 110, 84), Enum.Material.Rock)
		end
	end
	-- crystal tip + palm
	wedge(f, "Tip", Vector3.new(size * 0.16, 12, size * 0.16), CFrame.new(pos.X, y - 8, pos.Z) * CFrame.Angles(math.rad(180), 0, 0), PAL.teal, Enum.Material.Neon).CanCollide = false
	local trunk = Vector3.new(pos.X + size * 0.1, pos.Y + 2, pos.Z)
	post(f, "PalmTrunk", 12, 1.6, trunk, Color3.fromRGB(118, 80, 52), Enum.Material.Wood)
	for k = 0, 4 do
		local a = k * math.pi * 2 / 5
		wedge(f, "Frond", Vector3.new(0.6, 2, 9), CFrame.new(trunk + Vector3.new(math.cos(a) * 3, 12, math.sin(a) * 3)) * CFrame.Angles(math.rad(-20), -a + math.pi / 2, 0), Color3.fromRGB(60, 170, 80), Enum.Material.Grass)
	end
	-- little waterfall off the edge
	local w = block(f, "Fall", Vector3.new(4, 34, 0.8), CFrame.new(pos.X + size * 0.4, pos.Y - 14, pos.Z), Color3.fromRGB(130, 210, 255), Enum.Material.Neon)
	w.CanCollide = false
	w.Transparency = 0.45
	emitter(w, { Rate = 12, Lifetime = NumberRange.new(2, 3), Speed = NumberRange.new(3, 6), SpreadAngle = Vector2.new(30, 30), EmissionDirection = Enum.NormalId.Bottom,
		Size = NumberSequence.new(2, 5), Color = ColorSequence.new(Color3.new(1, 1, 1)), Transparency = NumberSequence.new(0.5, 1) })
end

local function waterfall(lobby)
	local f = Instance.new("Model")
	f.Name = "Waterfall"
	f.Parent = lobby
	local sheet = block(f, "Sheet", Vector3.new(14, 34, 1.2), CFrame.new(-96, 17, -118.6), Color3.fromRGB(120, 205, 255), Enum.Material.Neon)
	sheet.CanCollide = false
	sheet.Transparency = 0.35
	emitter(sheet, { Rate = 20, Lifetime = NumberRange.new(2, 3), Speed = NumberRange.new(2, 5), SpreadAngle = Vector2.new(60, 20), EmissionDirection = Enum.NormalId.Front,
		Size = NumberSequence.new(3, 8), Color = ColorSequence.new(Color3.new(1, 1, 1)), Transparency = NumberSequence.new(0.5, 1) })
	local lagoon = disc(f, "Lagoon", 40, 0.3, 0.6, Vector3.new(-96, 0, -104), Color3.fromRGB(60, 170, 220), Enum.Material.Glass)
	lagoon.Transparency = 0.25
	lagoon.Reflectance = 0.1
	lagoon.CanCollide = false
	for k = 1, 10 do
		local a = k / 10 * math.pi * 2
		block(f, "LagoonRock", Vector3.new(5, 4, 4), CFrame.new(-96 + math.cos(a) * 21, 1.4, -104 + math.sin(a) * 21) * CFrame.Angles(0, a, 0), Color3.fromRGB(130, 112, 100), Enum.Material.Slate, Enum.PartType.Ball)
	end
end


---------------------------------------------------------------- themed props shared by gates and arenas
local SM = Enum.Material.SmoothPlastic
local NEONM = Enum.Material.Neon

local function squash(parent, name, size, pos, color, material)
	return block(parent, name, size, CFrame.new(pos), color, material or SM, Enum.PartType.Ball)
end

local function mushroom(parent, pos, s, cap)
	if meshT.WMushStem and meshT.WMushCap then
		wmesh(parent, "WMushStem", "Stem", Vector3.new(1.9 * s, 2.3 * s, 1.9 * s), CFrame.new(pos + Vector3.new(0, 1.15 * s, 0)), Color3.fromRGB(240, 232, 214))
		wmesh(parent, "WMushCap", "Cap", Vector3.new(3.8 * s, 2.3 * s, 3.8 * s), CFrame.new(pos + Vector3.new(0, 2.7 * s, 0)), cap)
		for k = 0, 3 do
			local a = k * 1.6
			local dot = squash(parent, "Spot", Vector3.new(0.6 * s, 0.4 * s, 0.6 * s), pos + Vector3.new(math.cos(a) * 1.2 * s, 3.4 * s, math.sin(a) * 1.2 * s), Color3.new(1, 1, 1), SM)
			dot.CanCollide = false
		end
		return
	end
	block(parent, "Stem", Vector3.new(2.2 * s, 1.1 * s, 1.1 * s), CFrame.new(pos + Vector3.new(0, 1.1 * s, 0)) * CFrame.Angles(0, 0, math.rad(90)), Color3.fromRGB(240, 232, 214), SM, Enum.PartType.Cylinder)
	squash(parent, "Cap", Vector3.new(3.4 * s, 2.2 * s, 3.4 * s), pos + Vector3.new(0, 2.5 * s, 0), cap, SM)
	for k = 0, 3 do
		local a = k * 1.6
		local dot = squash(parent, "Spot", Vector3.new(0.6 * s, 0.4 * s, 0.6 * s), pos + Vector3.new(math.cos(a) * 1.1 * s, 3.2 * s, math.sin(a) * 1.1 * s), Color3.new(1, 1, 1), SM)
		dot.CanCollide = false
	end
end

local function cactus(parent, pos, h, color)
	if wmesh(parent, "WCactus", "Cactus", Vector3.new(h * 0.62, h * 1.05, h * 0.24), CFrame.new(pos + Vector3.new(0, h * 0.52, 0)) * CFrame.Angles(0, math.rad(90 * math.random(0, 3)), 0), color) then return end
	block(parent, "Cactus", Vector3.new(h, 2, 2), CFrame.new(pos + Vector3.new(0, h / 2, 0)) * CFrame.Angles(0, 0, math.rad(90)), color, SM, Enum.PartType.Cylinder)
	squash(parent, "CactusTop", Vector3.new(2, 2, 2), pos + Vector3.new(0, h, 0), color, SM)
	for _, sx in ipairs({ -1, 1 }) do
		block(parent, "Arm", Vector3.new(h * 0.35, 1.2, 1.2), CFrame.new(pos + Vector3.new(sx * 1.9, h * 0.55, 0)) * CFrame.Angles(0, 0, math.rad(90)), color, SM, Enum.PartType.Cylinder)
		block(parent, "ArmSide", Vector3.new(1.6, 1.2, 1.2), CFrame.new(pos + Vector3.new(sx * 1.1, h * 0.42, 0)), color, SM, Enum.PartType.Cylinder)
	end
end

-- a cluster of tilted glowing crystals
local function crystalCluster(parent, pos, rng, color, h)
	local cm = wmesh(parent, "WCrystals", "Crystal", Vector3.new(h * 0.55, h, h * 0.55), CFrame.new(pos + Vector3.new(0, h / 2 - 0.5, 0)) * CFrame.Angles(0, rng:NextNumber(0, 6.28), 0), color:Lerp(Color3.new(1, 1, 1), 0.15), NEONM)
	if cm then
		cm.Transparency = 0.2
		local l2 = Instance.new("PointLight")
		l2.Color = color
		l2.Range = 18
		l2.Brightness = 1.2
		l2.Parent = cm
		return
	end
	for k = 1, 5 do
		local hh = h * rng:NextNumber(0.5, 1)
		local tilt = rng:NextNumber(-0.35, 0.35)
		local c = block(parent, "Crystal", Vector3.new(h * 0.18, hh, h * 0.18),
			CFrame.new(pos + Vector3.new(rng:NextNumber(-2, 2), hh / 2 - 0.5, rng:NextNumber(-2, 2))) * CFrame.Angles(tilt, rng:NextNumber(0, 6.28), tilt * 0.7), color:Lerp(Color3.new(1, 1, 1), k % 2 == 0 and 0.25 or 0), NEONM)
		c.Transparency = 0.2
		c.CanCollide = k == 1
	end
	local l = Instance.new("PointLight")
	l.Color = color
	l.Range = 18
	l.Brightness = 1.2
	l.Parent = parent:FindFirstChild("Crystal")
end

local function spike(parent, pos, h, w, color, material, tilt, yaw)
	if wmesh(parent, "WIce", "Spike", Vector3.new(w * 1.5, h, w * 1.5), CFrame.new(pos + Vector3.new(0, h / 2, 0)) * CFrame.Angles(0, yaw or 0, 0), color, material or SM) then return end
	local cf = CFrame.new(pos + Vector3.new(0, h / 2, 0)) * CFrame.Angles(0, yaw or 0, 0)
	for _, flip in ipairs({ 0, math.pi }) do
		wedge(parent, "Spike", Vector3.new(w, h, w), cf * CFrame.Angles(0, flip, tilt or 0), color, material or SM)
	end
end

local function boneArch(parent, pos, yaw, s, color)
	if wmesh(parent, "WBoneArch", "BoneArch", Vector3.new(9.6 * s, 11.2 * s, 2.6 * s), CFrame.new(pos + Vector3.new(0, 5.6 * s, 0)) * CFrame.Angles(0, yaw, 0), color) then return end
	local f = CFrame.new(pos) * CFrame.Angles(0, yaw, 0)
	for _, sx in ipairs({ -1, 1 }) do
		block(parent, "ArchBone", Vector3.new(10 * s, 1.4 * s, 1.4 * s), f * CFrame.new(sx * 4 * s, 5 * s, 0) * CFrame.Angles(0, 0, math.rad(90 - sx * 8)), color, SM, Enum.PartType.Cylinder)
		squash(parent, "ArchKnob", Vector3.new(2.4 * s, 2.4 * s, 2.4 * s), f.Position + f.RightVector * (sx * 4.6 * s) + Vector3.new(0, 0.6 * s, 0), color, SM)
	end
	block(parent, "ArchBone", Vector3.new(9 * s, 1.4 * s, 1.4 * s), f * CFrame.new(0, 10.4 * s, 0), color, SM, Enum.PartType.Cylinder)
	squash(parent, "ArchKnob", Vector3.new(2.2 * s, 2.2 * s, 2.2 * s), (f * CFrame.new(-4.6 * s, 10.4 * s, 0)).Position, color, SM)
	squash(parent, "ArchKnob", Vector3.new(2.2 * s, 2.2 * s, 2.2 * s), (f * CFrame.new(4.6 * s, 10.4 * s, 0)).Position, color, SM)
end

-- a hill/mountain built from four sloped wedges
local function mountain(parent, pos, w, h, color, capColor, capFrac)
	for k = 0, 3 do
		local cf = CFrame.new(pos + Vector3.new(0, h / 2, 0)) * CFrame.Angles(0, k * math.pi / 2, 0) * CFrame.new(0, 0, -w / 4)
		wedge(parent, "Mountain", Vector3.new(w, h, w / 2), cf, color, Enum.Material.Slate)
		if capColor then
			local ch = h * (capFrac or 0.3)
			local cw = w * (capFrac or 0.3)
			wedge(parent, "Snow", Vector3.new(cw, ch, cw / 2), CFrame.new(pos + Vector3.new(0, h - ch / 2, 0)) * CFrame.Angles(0, k * math.pi / 2, 0) * CFrame.new(0, 0, -cw / 4), capColor, SM)
		end
	end
end

-- themed ornament above a zone gate; origin = top centre of the lintel
local CRESTS = {
	Fern = { "WCrestLeaf", 9.5, 6, 1.4, Color3.fromRGB(80, 190, 90), SM, 0 },
	Ash = { "WCrestSun", 10.4, 5.4, 2, Color3.fromRGB(255, 170, 70), NEONM, 0 },
	Tar = { "WCrestTar", 10.5, 5, 3.4, Color3.fromRGB(34, 38, 44), SM, 0 },
	Frost = { "WCrestFrost", 10, 6, 2.2, Color3.fromRGB(170, 220, 255), NEONM, 0.25 },
	Magma = { "WCrestFlame", 9, 6.2, 2, Color3.fromRGB(255, 110, 35), NEONM, 0 },
	Crystal = { "WCrestGem", 8.6, 6.2, 2.6, Color3.fromRGB(180, 120, 255), NEONM, 0.2 },
	Peaks = { "WCrestBones", 7.4, 5.6, 2.4, Color3.fromRGB(246, 240, 224), SM, 0 },
	Heart = { "WCrestHeart", 8, 6.6, 2.6, Color3.fromRGB(255, 60, 90), NEONM, 0 },
}

local function gateCrest(gate, base, zone, s)
	local id = zone.id
	local g = zone.ground
	local function at(x, y, z) return base * CFrame.new(x * s, y * s, z * s) end
	local cr = CRESTS[id]
	if cr and meshT[cr[1]] then
		local cm = wmesh(gate, cr[1], "Crest", Vector3.new(cr[2] * s, cr[3] * s, cr[4] * s), at(0, cr[3] / 2, 0), cr[5], cr[6])
		cm.Transparency = cr[7]
		cm.CanCollide = false
		return
	end
	if id == "Fern" then
		for k = -2, 2 do
			local leaf = block(gate, "Leaf", Vector3.new(1.6 * s, 5.5 * s, 0.4 * s), at(k * 1.7, 3 - math.abs(k) * 0.35, 0) * CFrame.Angles(0, 0, math.rad(-k * 22)), Color3.fromRGB(70 + math.abs(k) * 20, 170, 80), SM, Enum.PartType.Ball)
			leaf.CanCollide = false
		end
	elseif id == "Ash" then
		squash(gate, "Sun", Vector3.new(5 * s, 5 * s, 1 * s), at(0, 2.6, 0).Position, Color3.fromRGB(255, 170, 70), NEONM).CanCollide = false
		for _, sx in ipairs({ -1, 1 }) do
			wedge(gate, "Horn", Vector3.new(1.2 * s, 5 * s, 2 * s), at(sx * 3.6, 2.6, 0) * CFrame.Angles(0, 0, math.rad(-sx * 15)) * CFrame.Angles(0, sx > 0 and 0 or math.pi, 0), Color3.fromRGB(230, 214, 180), SM)
		end
	elseif id == "Tar" then
		for k = -1, 1 do
			local b = squash(gate, "Bubble", Vector3.new(3.4 * s, 3.4 * s, 3.4 * s), at(k * 3.2, 2.2 + (k == 0 and 1.2 or 0), 0).Position, Color3.fromRGB(30, 34, 38), SM)
			b.CanCollide = false
			local r = squash(gate, "BubbleGlow", Vector3.new(1.3 * s, 1.3 * s, 1.3 * s), at(k * 3.2 + 0.5, 2.9 + (k == 0 and 1.2 or 0), -1.4).Position, Color3.fromRGB(150, 230, 90), NEONM)
			r.CanCollide = false
		end
	elseif id == "Frost" then
		for k = -2, 2 do
			local sh = block(gate, "Shard", Vector3.new(1.3 * s, (5 - math.abs(k)) * s, 1.3 * s), at(k * 1.8, 2.2 + (3 - math.abs(k)) * 0.2, 0) * CFrame.Angles(0, math.rad(20 * k), math.rad(-k * 12)), Color3.fromRGB(170, 220, 255), NEONM)
			sh.Transparency = 0.25
			sh.CanCollide = false
		end
	elseif id == "Magma" then
		for k = -1, 1 do
			for _, flip in ipairs({ 0, math.pi }) do
				local fl = wedge(gate, "Flame", Vector3.new(1.6 * s, (k == 0 and 6 or 4) * s, 1.6 * s), at(k * 2.6, (k == 0 and 3 or 2), 0) * CFrame.Angles(0, flip, 0), Color3.fromRGB(255, 110, 35), NEONM)
				fl.CanCollide = false
			end
		end
	elseif id == "Crystal" then
		for k = -1, 1 do
			local cr = block(gate, "Gem", Vector3.new(1.8 * s, (k == 0 and 6 or 4) * s, 1.8 * s), at(k * 2.4, (k == 0 and 3.2 or 2.2), 0) * CFrame.Angles(0, math.rad(30), math.rad(-k * 16)), Color3.fromRGB(180, 120, 255), NEONM)
			cr.Transparency = 0.2
			cr.CanCollide = false
		end
	elseif id == "Peaks" then
		block(gate, "Bone", Vector3.new(7 * s, 0.9 * s, 0.9 * s), at(0, 2.4, 0) * CFrame.Angles(0, 0, math.rad(25)), Color3.fromRGB(244, 238, 220), SM, Enum.PartType.Cylinder)
		block(gate, "Bone", Vector3.new(7 * s, 0.9 * s, 0.9 * s), at(0, 2.4, 0) * CFrame.Angles(0, 0, math.rad(-25)), Color3.fromRGB(244, 238, 220), SM, Enum.PartType.Cylinder)
		squash(gate, "Skull", Vector3.new(3.4 * s, 3 * s, 3 * s), at(0, 3.6, 0).Position, Color3.fromRGB(250, 246, 232), SM)
		for _, ex in ipairs({ -0.7, 0.7 }) do
			squash(gate, "Eye", Vector3.new(0.8 * s, 0.8 * s, 0.4 * s), at(ex, 3.8, -1.4).Position, Color3.fromRGB(40, 30, 40), SM).CanCollide = false
		end
	elseif id == "Heart" then
		for _, sx in ipairs({ -1.1, 1.1 }) do
			local lobe = squash(gate, "Lobe", Vector3.new(3.6 * s, 3.6 * s, 2.2 * s), at(sx, 3.4, 0).Position, Color3.fromRGB(255, 60, 90), NEONM)
			lobe.CanCollide = false
		end
		local tip = block(gate, "HeartTip", Vector3.new(3.4 * s, 3.4 * s, 2 * s), at(0, 2.2, 0) * CFrame.Angles(0, 0, math.rad(45)), Color3.fromRGB(255, 60, 90), NEONM)
		tip.CanCollide = false
	end
end

-- big themed portal: stone pillars, glowing bands, crest, swirling veil. base = floor CFrame facing out (-Z)
local function zoneGate(gate, base, zone, s)
	s = s or 1
	local rock = zone.rock
	local g = zone.ground
	local function at(x, y, z) return base * CFrame.new(x * s, y * s, z * s) end
	-- stepped footing
	block(gate, "Step1", Vector3.new(18 * s, 0.9, 7 * s), at(0, 0.45, -1), rock:Lerp(Color3.new(1, 1, 1), 0.15), Enum.Material.Slate)
	block(gate, "Step2", Vector3.new(15.5 * s, 0.9, 4.6 * s), at(0, 1.2, -0.4), rock, Enum.Material.Slate)
	for _, sx in ipairs({ -6, 6 }) do
		local gp = wmesh(gate, "WPillar", "Pillar", Vector3.new(4.6 * s, 16 * s, 4.6 * s), at(sx, 8.4, 0), rock, Enum.Material.Slate)
		if not gp then
			squash(gate, "Collar", Vector3.new(4.6 * s, 3.4 * s, 4.6 * s), at(sx, 1.6, 0).Position, rock:Lerp(Color3.new(1, 1, 1), 0.2), SM)
			block(gate, "Pillar", Vector3.new(14 * s, 3.2 * s, 3.2 * s), at(sx, 8.4, 0) * CFrame.Angles(0, 0, math.rad(90)), rock, SM, Enum.PartType.Cylinder)
		end
		for _, y in ipairs({ 4.5, 8.5, 12.5 }) do
			local band = block(gate, "Band", Vector3.new(0.5 * s, 3.7 * s, 3.7 * s), at(sx, y, 0) * CFrame.Angles(0, 0, math.rad(90)), g, NEONM, Enum.PartType.Cylinder)
			band.CanCollide = false
		end
		if not gp then
			squash(gate, "Capital", Vector3.new(4.4 * s, 3 * s, 4.4 * s), at(sx, 15.6, 0).Position, rock:Lerp(Color3.new(1, 1, 1), 0.2), SM)
		end
	end
	block(gate, "Lintel", Vector3.new(17 * s, 2.6 * s, 2.6 * s), at(0, 16.2, 0), rock, SM, Enum.PartType.Cylinder)
	local trim = block(gate, "Trim", Vector3.new(14 * s, 0.6 * s, 3 * s), at(0, 14.6, 0), g, NEONM)
	trim.CanCollide = false
	gateCrest(gate, base * CFrame.new(0, 17.6 * s, 0), zone, s)
	local veil = block(gate, "Veil", Vector3.new(9.6 * s, 13 * s, 0.4), at(0, 7.6, 0), g, Enum.Material.ForceField)
	veil.CanCollide = false
	veil.Transparency = 0.1
	emitter(veil, { Rate = 24, Lifetime = NumberRange.new(1.2, 2.2), Speed = NumberRange.new(1, 3), SpreadAngle = Vector2.new(30, 30), EmissionDirection = Enum.NormalId.Front,
		Size = NumberSequence.new(0.9 * s, 0), Color = ColorSequence.new(g, Color3.new(1, 1, 1)), Transparency = NumberSequence.new(0.1, 1) })
	local vl = Instance.new("PointLight")
	vl.Color = g
	vl.Range = 22
	vl.Brightness = 1.4
	vl.Parent = veil
	return veil
end

local function buildLobby(map)
	local lobby = Instance.new("Folder")
	lobby.Name = "Camp"
	lobby.Parent = map
	local rng = Random.new(7)

	buildFloor(lobby, rng)
	buildWalls(lobby, rng)
	cornerTowers(lobby)

	-- campfire
	local fireBase = block(lobby, "FirePit", Vector3.new(1, 10, 10), CFrame.new(0, 0.2, 0) * CFrame.Angles(0, 0, math.rad(90)),
		Color3.fromRGB(90, 85, 80), Enum.Material.Cobblestone, Enum.PartType.Cylinder)
	for i = 0, 2 do
		block(lobby, "Log", Vector3.new(7, 1.2, 1.2), CFrame.new(0, 1.1, 0) * CFrame.Angles(0, math.rad(60 * i), 0),
			Color3.fromRGB(95, 62, 38), Enum.Material.Wood)
	end
	local flame = block(lobby, "Flame", Vector3.new(2.5, 2.5, 2.5), CFrame.new(0, 2.4, 0), Color3.fromRGB(255, 140, 40), Enum.Material.Neon)
	flame.CanCollide = false
	flame.Transparency = 0.2
	local fire = Instance.new("Fire")
	fire.Size = 8
	fire.Heat = 12
	fire.Parent = flame
	local light = Instance.new("PointLight")
	light.Color = Color3.fromRGB(255, 160, 80)
	light.Range = 30
	light.Brightness = 2
	light.Parent = flame
	emitter(flame, { Rate = 22, Lifetime = NumberRange.new(1.2, 2.4), Speed = NumberRange.new(5, 10), SpreadAngle = Vector2.new(25, 25),
		EmissionDirection = Enum.NormalId.Top, Size = NumberSequence.new(0.35, 0), Color = ColorSequence.new(Color3.fromRGB(255, 190, 80), Color3.fromRGB(255, 90, 30)),
		Acceleration = Vector3.new(0, 2, 0), Transparency = NumberSequence.new(0, 1) })
	local smoke = Instance.new("Smoke")
	smoke.Size = 3
	smoke.Opacity = 0.18
	smoke.RiseVelocity = 4
	smoke.Color = Color3.fromRGB(150, 140, 130)
	smoke.Parent = flame
	sign(fireBase, Config.GameName, "Roll units. Beat the wild.", Color3.fromRGB(255, 196, 90), 13, 26, 0.9)

	-- landing pad: a big, bright, unmissable ritual circle with a light beam
	do
		local sp = Vector3.new(0, 0, 30)
		disc(lobby, "LandRim", 36, 0.6, 0.25, sp, PAL.teal, Enum.Material.SmoothPlastic)
		disc(lobby, "LandGold", 32, 0.7, 0.25, sp, PAL.gold, Enum.Material.SmoothPlastic)
		disc(lobby, "LandCream", 28, 0.8, 0.25, sp, PAL.cream, Enum.Material.Sandstone)
		disc(lobby, "LandTerra", 20, 0.9, 0.25, sp, PAL.terra, Enum.Material.Slate)
		local ring = disc(lobby, "LandGlow", 30, 0.95, 0.2, sp, Color3.fromRGB(255, 226, 140), Enum.Material.SmoothPlastic)
		ring.Transparency = 0.88
		ring.CanCollide = false
		local spawn = Instance.new("SpawnLocation")
		spawn.Name = "CampSpawn"
		spawn.Size = Vector3.new(12, 0.8, 12)
		spawn.CFrame = CFrame.new(0, 1.3, 30)
		spawn.Anchored = true
		spawn.Neutral = true
		spawn.Duration = 0
		spawn.Color = PAL.gold
		spawn.Material = Enum.Material.SmoothPlastic
		spawn.TopSurface = Enum.SurfaceType.Smooth
		spawn.Parent = lobby
		local sg = Instance.new("SurfaceGui")
		sg.Face = Enum.NormalId.Top
		sg.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize
		sg.CanvasSize = Vector2.new(300, 300)
		sg.LightInfluence = 0
		sg.Parent = spawn
		local t = Instance.new("TextLabel")
		t.BackgroundTransparency = 1
		t.Size = UDim2.fromScale(1, 1)
		t.Font = Enum.Font.FredokaOne
		t.Text = "START"
		t.TextScaled = true
		t.TextColor3 = Color3.fromRGB(140, 70, 30)
		t.Rotation = 90
		t.Parent = sg
		local column = block(lobby, "LandBeam", Vector3.new(80, 4, 4), CFrame.new(0, 40, 30) * CFrame.Angles(0, 0, math.rad(90)), Color3.fromRGB(255, 236, 150), Enum.Material.SmoothPlastic, Enum.PartType.Cylinder)
		column.Transparency = 0.96
		column.CanCollide = false
		column.CanQuery = false
		emitter(column, { Rate = 16, Lifetime = NumberRange.new(2, 3), Speed = NumberRange.new(8, 14), EmissionDirection = Enum.NormalId.Right, SpreadAngle = Vector2.new(10, 10),
			Size = NumberSequence.new(0.7, 0), Color = ColorSequence.new(PAL.gold), Transparency = NumberSequence.new(0, 1) })
	end

	-- huts
	for _, pos in ipairs({ Vector3.new(-70, 0, 40), Vector3.new(-80, 0, 0), Vector3.new(-60, 0, 75), Vector3.new(60, 0, 70) }) do
		block(lobby, "HutBase", Vector3.new(6, 14, 14), CFrame.new(pos + Vector3.new(0, 3, 0)) * CFrame.Angles(0, 0, math.rad(90)),
			Color3.fromRGB(150, 110, 70), Enum.Material.WoodPlanks, Enum.PartType.Cylinder)
		local roof = Instance.new("Part")
		roof.Name = "HutRoof"
		roof.Shape = Enum.PartType.Ball
		roof.Size = Vector3.new(15, 15, 15)
		roof.CFrame = CFrame.new(pos + Vector3.new(0, 6, 0))
		roof.Color = Color3.fromRGB(196, 168, 92)
		roof.Material = Enum.Material.Grass
		roof.Anchored = true
		roof.Parent = lobby
	end
	for _ = 1, 46 do
		local side = rng:NextInteger(1, 4)
		local t = rng:NextNumber(-112, 112)
		local d = rng:NextNumber(103, 116)
		local pos = (side == 1 and Vector3.new(t, 0, -d)) or (side == 2 and Vector3.new(t, 0, d)) or (side == 3 and Vector3.new(d, 0, t)) or Vector3.new(-d, 0, t)
		if not (side == 2 and math.abs(t) < 30) then -- keep the hallway doorway clear
			tree(lobby, pos, rng, (rng:NextInteger(1, 3) == 1) and Color3.fromRGB(80, 190, 90) or Color3.fromRGB(52, 150, 70))
		end
	end
	for _ = 1, 14 do
		local a = rng:NextNumber(0, math.pi * 2)
		local r = rng:NextNumber(100, 118)
		local s = rng:NextNumber(3, 7)
		block(lobby, "Boulder", Vector3.new(s * 1.4, s * 0.85, s * 1.1), CFrame.new(math.cos(a) * r, s * 0.3, math.sin(a) * r) * CFrame.Angles(0, a, 0), Color3.fromRGB(172, 142, 120), Enum.Material.Slate, Enum.PartType.Ball)
	end
	-- tribal landmarks
	skullGate(lobby, -24)
	waterfall(lobby)
	volcano(map)
	sauropod(map, Vector3.new(-250, -2, -70), -90, Color3.fromRGB(108, 168, 98), Color3.fromRGB(250, 190, 70))
	sauropod(map, Vector3.new(260, -2, 120), 90, Color3.fromRGB(96, 150, 170), Color3.fromRGB(250, 120, 80))
	for i, p in ipairs({ Vector3.new(-200, 95, -170), Vector3.new(175, 125, -190), Vector3.new(210, 85, 30), Vector3.new(-215, 105, 95), Vector3.new(120, 140, 230), Vector3.new(-90, 120, 220) }) do
		floatingIsland(map, p, 34 + (i % 3) * 8)
	end

	-- torches line the main path
	local torchZ = { -40, -8, 24, 52 }
	for i, z in ipairs(torchZ) do
		torch(lobby, Vector3.new(-9.5, 0, z))
		torch(lobby, Vector3.new(9.5, 0, z))
	end

	-- leaderboard board (text is filled in by the server)
	do
		local look = CFrame.lookAt(Vector3.new(-30, 11, 14), Vector3.new(0, 11, 14))
		local wood = Color3.fromRGB(96, 64, 40)
		block(lobby, "BoardPostL", Vector3.new(1.4, 12, 1.4), look * CFrame.new(-8, -5, 0.6), wood, Enum.Material.Wood)
		block(lobby, "BoardPostR", Vector3.new(1.4, 12, 1.4), look * CFrame.new(8, -5, 0.6), wood, Enum.Material.Wood)
		block(lobby, "BoardFrame", Vector3.new(19, 19, 0.8), look * CFrame.new(0, 0, 0.5), Color3.fromRGB(120, 84, 52), Enum.Material.WoodPlanks)
		local panel = block(lobby, "LeaderboardPanel", Vector3.new(17, 17, 0.6), look, Color3.fromRGB(40, 30, 24), Enum.Material.SmoothPlastic)
		local sg = Instance.new("SurfaceGui")
		sg.Name = "Gui"
		sg.Face = Enum.NormalId.Front
		sg.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize
		sg.CanvasSize = Vector2.new(510, 510)
		sg.LightInfluence = 0
		sg.Parent = panel
		local function text(name, str, y, h, color, size)
			local t = Instance.new("TextLabel")
			t.Name = name
			t.BackgroundTransparency = 1
			t.Position = UDim2.fromOffset(20, y)
			t.Size = UDim2.new(1, -40, 0, h)
			t.Font = Enum.Font.FredokaOne
			t.TextColor3 = color
			t.TextSize = size
			t.TextXAlignment = Enum.TextXAlignment.Left
			t.Text = str
			t.Parent = sg
		end
		text("Title", "TOP TRIBES", 12, 52, Color3.fromRGB(255, 196, 92), 46)
		text("Sub", "Best team Power", 62, 26, Color3.fromRGB(190, 170, 145), 22)
		for i = 1, 10 do
			text("Row" .. i, i .. ".  ---", 92 + (i - 1) * 40, 36, i <= 3 and Color3.fromRGB(255, 224, 140) or Color3.fromRGB(250, 238, 216), 28)
		end
	end

	-- flowers
	local petals = { Color3.fromRGB(255, 130, 170), Color3.fromRGB(255, 214, 90), Color3.fromRGB(250, 250, 240), Color3.fromRGB(150, 170, 255) }
	for _ = 1, 50 do
		local x, z = rng:NextNumber(-124, 124), rng:NextNumber(-124, 124)
		if math.abs(x) > 10 and (x * x + z * z) > 400 and math.max(math.abs(x), math.abs(z)) > 100 then
			block(lobby, "Stem", Vector3.new(0.2, 1.1, 0.2), CFrame.new(x, 0.2, z), Color3.fromRGB(70, 130, 60), Enum.Material.Grass).CanCollide = false
			local bloom = block(lobby, "Bloom", Vector3.new(0.9, 0.9, 0.9), CFrame.new(x, 0.9, z), petals[rng:NextInteger(1, #petals)], Enum.Material.SmoothPlastic, Enum.PartType.Ball)
			bloom.CanCollide = false
		end
	end

	-- pond
	local pond = block(lobby, "Pond", Vector3.new(0.5, 30, 30), CFrame.new(46, 0.55, 34) * CFrame.Angles(0, 0, math.rad(90)),
		Color3.fromRGB(70, 150, 200), Enum.Material.Glass, Enum.PartType.Cylinder)
	disc(lobby, "PondRim", 35, 0.5, 0.3, Vector3.new(46, 0, 34), PAL.teal, Enum.Material.SmoothPlastic)
	pond.Transparency = 0.25
	pond.Reflectance = 0.15
	pond.CanCollide = false
	for k = 1, 9 do
		local a = k / 9 * math.pi * 2
		local s = rng:NextNumber(2, 3.6)
		block(lobby, "PondRock", Vector3.new(s * 1.3, s * 0.8, s), CFrame.new(46 + math.cos(a) * 15.5, s * 0.25, 34 + math.sin(a) * 15.5) * CFrame.Angles(0, a, 0),
			Color3.fromRGB(150, 140, 128), Enum.Material.Slate, Enum.PartType.Ball)
	end

	-- fireflies over camp
	emitterField(lobby, Vector3.new(0, 8, 20), Vector3.new(180, 8, 160), { Rate = 5, Lifetime = NumberRange.new(5, 9), Speed = NumberRange.new(0.5, 1.5),
		SpreadAngle = Vector2.new(180, 180), Size = NumberSequence.new(0.5), Color = ColorSequence.new(Color3.fromRGB(255, 240, 140)),
		Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.2, 0.2), NumberSequenceKeypoint.new(0.8, 0.2), NumberSequenceKeypoint.new(1, 1) }) })


	-- shrines
	-- ONE roller, plus a second pedestal next to it (client shows it solid once the player owns it); one lever pulls both
	local rollerSlots = {
		{ pos = Vector3.new(-17, 0, -62), name = Config.Shrines[1].id .. "Shrine", lever = true },
		{ pos = Vector3.new(17, 0, -62), name = "Roller2Shrine", second = true },
	}
	for _, slot in ipairs(rollerSlots) do
		local shrine = Config.Shrines[1]
		local pos = slot.pos
		local folder = Instance.new("Model")
		folder.Name = slot.name
		folder.Parent = lobby
		local col = shrine.color
		local id = shrine.id
		local SM, NEON = Enum.Material.SmoothPlastic, Enum.Material.Neon
		local stone, stone2 = Color3.fromRGB(150, 140, 128), Color3.fromRGB(196, 186, 170)
		local theme = ({
			Ember = { pillar = Color3.fromRGB(184, 104, 70), top = Color3.fromRGB(120, 70, 50) },
			Fossil = { pillar = Color3.fromRGB(205, 182, 130), top = Color3.fromRGB(70, 120, 66) },
			Sky = { pillar = Color3.fromRGB(120, 160, 205), top = Color3.fromRGB(70, 110, 170) },
			Primal = { pillar = Color3.fromRGB(48, 40, 48), top = Color3.fromRGB(70, 30, 36) },
		})[id] or { pillar = stone2, top = col }
		local function D(name, dia, y, th, color, mat)
			return disc(folder, name, dia, y, th, pos, color, mat or SM)
		end
		-- stepped plinth
		local base = D("Base", 23, 0.7, 1.4, stone, Enum.Material.Slate)
		D("Rim", 23.6, 1.3, 0.35, theme.pillar, SM)
		D("Tier2", 18, 1.75, 1.1, stone2, Enum.Material.Slate)
		local ring = D("GlowRing", 18.5, 2.3, 0.3, col, NEON)
		ring.CanCollide = false
		D("Tier3", 12, 2.5, 0.9, theme.top, SM)
		-- glowing stud ring
		for k = 0, 11 do
			local a = k * math.pi / 6
			local s = ball(folder, "Stud", 1.3, pos + Vector3.new(math.cos(a) * 10.6, 1.9, math.sin(a) * 10.6), col, NEON)
			s.CanCollide = false
		end
		-- four themed pillars
		for k = 0, 3 do
			local a = math.rad(45 + 90 * k)
			local p = pos + Vector3.new(math.cos(a) * 8.4, 2.2, math.sin(a) * 8.4)
			if not wmesh(folder, "WPillar", "Pillar", Vector3.new(3.6, 11.4, 3.6), CFrame.new(p + Vector3.new(0, 5.4, 0)), theme.pillar, Enum.Material.Slate) then
				ball(folder, "Collar", 3.4, p + Vector3.new(0, 0.5, 0), theme.pillar, SM)
				post(folder, "Pillar", 9.5, 2.1, p, theme.pillar, SM)
			end
			local band = block(folder, "Band", Vector3.new(0.7, 2.6, 2.6), CFrame.new(p + Vector3.new(0, 6.2, 0)) * CFrame.Angles(0, 0, math.rad(90)), col, NEON, Enum.PartType.Cylinder)
			band.CanCollide = false
			local topY = p + Vector3.new(0, 11.7, 0)
			if id == "Ember" then
				block(folder, "Bowl", Vector3.new(1.4, 3.6, 3.6), CFrame.new(topY) * CFrame.Angles(0, 0, math.rad(90)), Color3.fromRGB(70, 56, 50), SM, Enum.PartType.Cylinder)
				local fl = ball(folder, "Flame", 1.9, topY + Vector3.new(0, 1.1, 0), Color3.fromRGB(255, 160, 50), NEON)
				fl.CanCollide = false
				local f = Instance.new("Fire")
				f.Size = 5
				f.Heat = 6
				f.Parent = fl
				glow(fl, Color3.fromRGB(255, 150, 70), 14, 1.2)
			elseif id == "Fossil" then
				ball(folder, "Cap", 3.2, topY, theme.pillar, SM)
				for _, sx in ipairs({ -0.9, 0.9 }) do
					block(folder, "Tusk", Vector3.new(3.4, 0.55, 0.55), CFrame.new(topY + Vector3.new(0, 0.9, 0)) * CFrame.Angles(0, -a, 0) * CFrame.new(0, 0, sx) * CFrame.Angles(0, 0, math.rad(55)), Color3.fromRGB(250, 244, 226), SM, Enum.PartType.Cylinder)
				end
			elseif id == "Sky" then
				block(folder, "Cup", Vector3.new(0.8, 3, 3), CFrame.new(topY) * CFrame.Angles(0, 0, math.rad(90)), Color3.fromRGB(190, 215, 240), SM, Enum.PartType.Cylinder)
				local o = ball(folder, "Orb", 1.9, topY + Vector3.new(0, 2.4, 0), col, NEON)
				o.CanCollide = false
				glow(o, col, 12, 1)
			else
				for _, flip in ipairs({ 0, math.pi }) do
					wedge(folder, "Spike", Vector3.new(1.6, 4.2, 1.6), CFrame.new(topY + Vector3.new(0, 1.4, 0)) * CFrame.Angles(0, a + flip, 0), Color3.fromRGB(36, 30, 38), SM)
				end
				local t = ball(folder, "Tip", 0.9, topY + Vector3.new(0, 3.6, 0), col, NEON)
				t.CanCollide = false
			end
		end
		-- themed centrepiece
		local cy = 3.0
		if id == "Ember" then
			if not wmesh(folder, "WShrineBrazier", "Brazier", Vector3.new(6.8, 3.0, 6.8), CFrame.new(pos + Vector3.new(0, cy + 1.5, 0)), Color3.fromRGB(86, 66, 58), SM) then
				block(folder, "Brazier", Vector3.new(2.2, 6.2, 6.2), CFrame.new(pos + Vector3.new(0, cy + 1.1, 0)) * CFrame.Angles(0, 0, math.rad(90)), Color3.fromRGB(80, 62, 54), SM, Enum.PartType.Cylinder)
				for _, off in ipairs({ { 2.8, 0 }, { -2.8, 0 }, { 0, 2.8 }, { 0, -2.8 } }) do
					block(folder, "Leg", Vector3.new(2.6, 1, 1), CFrame.new(pos + Vector3.new(off[1], cy + 0.5, off[2])) * CFrame.Angles(0, math.atan2(off[2], off[1]), math.rad(60)), Color3.fromRGB(96, 74, 62), SM, Enum.PartType.Cylinder)
				end
			end
			local coals = D("Coals", 5, cy + 2.35, 0.4, Color3.fromRGB(255, 120, 40), NEON)
			coals.CanCollide = false
			local fire = Instance.new("Fire")
			fire.Size = 10
			fire.Heat = 10
			fire.Parent = coals
			glow(coals, Color3.fromRGB(255, 150, 60), 24, 1.6)
		elseif id == "Fossil" then
			if not wmesh(folder, "WShrineRibs", "Ribs", Vector3.new(7.4, 5.6, 7.4), CFrame.new(pos + Vector3.new(0, cy + 2.8, 0)), Color3.fromRGB(226, 208, 160), SM) then
				for k = 0, 5 do
					local a = k * math.pi / 3
					block(folder, "Rib", Vector3.new(6, 0.7, 0.7), CFrame.new(pos + Vector3.new(math.cos(a) * 2.6, cy + 2.6, math.sin(a) * 2.6)) * CFrame.Angles(0, -a, 0) * CFrame.Angles(0, 0, math.rad(72)), Color3.fromRGB(226, 208, 160), SM, Enum.PartType.Cylinder)
				end
			end
			local egg = ball(folder, "Egg", 4.6, pos + Vector3.new(0, cy + 2.6, 0), Color3.fromRGB(236, 232, 200), SM)
			egg.Size = Vector3.new(4.4, 5.8, 4.4)
			for k = 0, 6 do
				local a = k * 2.4
				local sp = ball(folder, "Spot", 1.0, pos + Vector3.new(math.cos(a) * 2.0, cy + 1.6 + (k % 3) * 1.2, math.sin(a) * 2.0), Color3.fromRGB(110, 170, 90), SM)
				sp.CanCollide = false
			end
		elseif id == "Sky" then
			if not wmesh(folder, "WShrineSpire", "Spire", Vector3.new(10.4, 8.2, 10.4), CFrame.new(pos + Vector3.new(0, cy + 4.1, 0)), Color3.fromRGB(170, 200, 235), SM) then
				block(folder, "Spire", Vector3.new(5, 2.4, 2.4), CFrame.new(pos + Vector3.new(0, cy + 2.5, 0)) * CFrame.Angles(0, 0, math.rad(90)), Color3.fromRGB(150, 185, 225), SM, Enum.PartType.Cylinder)
				for k = 0, 9 do
					local a = k * math.pi / 5
					local seg = block(folder, "BoneRing", Vector3.new(2.2, 0.8, 0.8), CFrame.new(pos + Vector3.new(math.cos(a) * 4.6, cy + 7.4, math.sin(a) * 4.6)) * CFrame.Angles(0, -a + math.pi / 2, 0), Color3.fromRGB(246, 242, 232), SM, Enum.PartType.Cylinder)
					seg.CanCollide = false
				end
			end
			for k = 0, 4 do
				local a = k * 1.26
				local cloud = ball(folder, "Cloud", 4 + (k % 2), pos + Vector3.new(math.cos(a) * 7.6, 1.7, math.sin(a) * 7.6), Color3.fromRGB(246, 250, 255), SM)
				cloud.Transparency = 0.45
				cloud.CanCollide = false
			end
		else
			local lava = D("Lava", 9, cy + 0.2, 0.4, Color3.fromRGB(255, 70, 40), NEON)
			lava.CanCollide = false
			if not wmesh(folder, "WShrineSpikes", "Obsidian", Vector3.new(9.6, 6.6, 9.6), CFrame.new(pos + Vector3.new(0, cy + 3.3, 0)), Color3.fromRGB(30, 26, 34), SM) then
				for k = 0, 6 do
					local a = k * math.pi * 2 / 7
					for _, flip in ipairs({ 0, math.pi }) do
						wedge(folder, "Obsidian", Vector3.new(1.6, 4.4 + (k % 3), 1.6), CFrame.new(pos + Vector3.new(math.cos(a) * 3.8, cy + 2.2, math.sin(a) * 3.8)) * CFrame.Angles(0, a + flip, math.rad(8)), Color3.fromRGB(30, 26, 34), SM)
					end
				end
			end
			emitter(lava, { Rate = 10, Lifetime = NumberRange.new(1.5, 3), Speed = NumberRange.new(3, 7), SpreadAngle = Vector2.new(30, 30), EmissionDirection = Enum.NormalId.Top,
				Size = NumberSequence.new(0.8, 0), Color = ColorSequence.new(Color3.fromRGB(255, 160, 60), Color3.fromRGB(255, 60, 30)), Transparency = NumberSequence.new(0, 1) })
		end
		-- the floating crystal (spins; the guide arrow points at it)
		local crystal = block(folder, "Crystal", Vector3.new(3.4, 5.4, 3.4), CFrame.new(pos + Vector3.new(0, 11, 0)) * CFrame.Angles(0, math.rad(45), 0), col, NEON, Enum.PartType.Block)
		crystal.CanCollide = false
		for _, rot in ipairs({ CFrame.Angles(math.rad(45), 0, 0), CFrame.Angles(0, 0, math.rad(45)) }) do
			local facet = block(folder, "Facet", Vector3.new(2.4, 4.4, 2.4), crystal.CFrame * rot, col:Lerp(Color3.new(1, 1, 1), 0.35), NEON)
			facet.CanCollide = false
			facet.Transparency = 0.35
		end
		emitter(crystal, { Rate = 14, Lifetime = NumberRange.new(1.5, 3), Speed = NumberRange.new(1, 3), SpreadAngle = Vector2.new(180, 180),
			Size = NumberSequence.new(0.7, 0), Color = ColorSequence.new(col), Transparency = NumberSequence.new(0.1, 1) })
		glow(crystal, col, 26, 1.8)
		if slot.second then
			sign(crystal, "2nd Roller", "Adds a second unit to every pull", col, 6, 38, 0.9)
		else
			sign(crystal, shrine.name, "Pull the lever, then buy the soldier you like", col, 6, 38, 0.9)
		end
		-- mystery prize teaser like the reference roller: "???" with the odds of the rarest unit this roller can give
		do
			local odds = Config.ShrineOdds(shrine, 0)
			local best = 1
			for _, e in ipairs(odds) do
				if e.chance < best then best = e.chance end
			end
			sign(crystal, "???", "1 in " .. Config.Format(math.max(2, math.floor(1 / best + 0.5))), Color3.fromRGB(240, 240, 250), 26, 70, 0.9)
		end
		-- the roller lever (one, between the two pedestals): pull it to roll a soldier
		if slot.lever then
			local dir = Vector3.new(0, 0, 1)
			local lp = Vector3.new(0, 0, -44)
			local woodC, metalC = Color3.fromRGB(150, 100, 64), Color3.fromRGB(196, 186, 170)
			disc(folder, "LeverBase", 5.4, 0.45, 0.9, lp, stone, Enum.Material.Slate)
			disc(folder, "LeverBaseTop", 4.2, 1.05, 0.35, lp, col, NEON).CanCollide = false
			post(folder, "LeverPost", 3.2, 1.5, lp + Vector3.new(0, 0.9, 0), metalC, SM)
			local hingePos = lp + Vector3.new(0, 4.1, 0)
			local hingeCF = CFrame.lookAt(hingePos, hingePos + dir) -- local X = across, local Z = toward the player's side
			local a0, a1 = -0.65, 0.75
			local lv = Instance.new("Model")
			lv.Name = "Lever"
			lv.Parent = folder
			local off, arm, knob
			if meshT.WLvStem and meshT.WLvGrip and meshT.WLvCap and meshT.WLvHousing then
				-- Blender lever (blender/gen_lever.py): bracket + rod + horizontal cylinder grip with gold end caps
				local housing = wmesh(folder, "WLvHousing", "LeverHousing", Vector3.new(4.6, 3.4, 2.7), hingeCF * CFrame.new(0, -0.7, 0), Color3.fromRGB(150, 128, 112), Enum.Material.Slate)
				housing.CanCollide = false
				off = CFrame.new(0, 2.8, 0)
				arm = wmesh(lv, "WLvStem", "LeverArm", Vector3.new(1.8, 5.6, 1.8), hingeCF * CFrame.Angles(a0, 0, 0) * off, Color3.fromRGB(205, 196, 182))
				knob = wmesh(lv, "WLvGrip", "Knob", Vector3.new(4.2, 1.9, 1.9), hingeCF * CFrame.Angles(a0, 0, 0) * CFrame.new(0, 5.4, 0), Color3.fromRGB(232, 56, 46))
				for _, sx in ipairs({ -1, 1 }) do
					local capCF = hingeCF * CFrame.Angles(a0, 0, 0) * CFrame.new(sx * 2.35, 5.4, 0) * (sx == 1 and CFrame.new() or CFrame.Angles(0, math.pi, 0))
					local cap = wmesh(lv, "WLvCap", "GripCap", Vector3.new(0.5, 1.24, 1.24), capCF, Color3.fromRGB(255, 200, 70))
					cap.CanCollide = false
				end
			else
				ball(folder, "LeverHinge", 2.2, hingePos, col, NEON).CanCollide = false
				off = CFrame.new(0, 2.6, 0) * CFrame.Angles(0, 0, math.pi / 2)
				arm = block(lv, "LeverArm", Vector3.new(5.2, 0.8, 0.8), hingeCF * CFrame.Angles(a0, 0, 0) * off, woodC, SM, Enum.PartType.Cylinder)
				knob = ball(lv, "Knob", 3, (hingeCF * CFrame.Angles(a0, 0, 0) * CFrame.new(0, 5.2, 0)).Position, Color3.fromRGB(235, 55, 45), NEON)
			end
			arm.CanCollide = false
			lv.PrimaryPart = arm
			knob.CanCollide = false
			glow(knob, Color3.fromRGB(255, 90, 70), 14, 1.2)
			sign(knob, "Pull to Roll!", "Free rolls - buy the soldiers you like", Color3.fromRGB(255, 240, 200), 5.2, 30, 0.75)
			lv:SetAttribute("HingeCF", hingeCF)
			lv:SetAttribute("Offset", off)
			lv:SetAttribute("A0", a0)
			lv:SetAttribute("A1", a1)
			local pr = prompt(knob, "Pull Lever (free)", shrine.name, "ShrineId", shrine.id)
			pr:SetAttribute("Lever", true)
			pr.MaxActivationDistance = 12
			-- upgrade board next to the lever: Luck + Army Size buttons live on its face (client SurfaceGui, see Client.lua)
			do
				local side = dir:Cross(Vector3.new(0, 1, 0)).Unit
				local bp = lp + side * 9 + Vector3.new(0, 6.4, 0)
				local boardCF = CFrame.lookAt(bp, bp + dir)
				local wood, trim = Color3.fromRGB(120, 78, 48), Color3.fromRGB(246, 196, 70)
				for _, sx in ipairs({ -4.4, 4.4 }) do
					local leg = block(folder, "BoardLeg", Vector3.new(0.9, 6.2, 0.9), boardCF * CFrame.new(sx, -3.3, 0.9), wood, SM)
					leg.CanCollide = false
				end
				local frame = block(folder, "BoardFrame", Vector3.new(11.8, 7.8, 0.6), boardCF * CFrame.new(0, 0, 0.12), trim, SM)
				frame.CanCollide = false
				local board = block(folder, "UpgradeBoard", Vector3.new(11, 7, 0.6), boardCF, Color3.fromRGB(34, 28, 52), Enum.Material.SmoothPlastic)
				board.CanCollide = false
				board:SetAttribute("UpgradeBoard", true)
			end
		end
	end

	-- portals to zones (east side)
	for i, zone in ipairs(Config.Zones) do
		if i > 1 then break end -- the other worlds are reached by walking the hallway (or the Worlds menu)
		local pos = (i == 1) and Vector3.new(100, 0, 58) or Vector3.new(92, 0, -60 + (i - 2) * 20)
		local gate = Instance.new("Model")
		gate.Name = zone.id .. "Gate"
		gate.Parent = lobby
		local look = CFrame.lookAt(pos, pos + Vector3.new(-1, 0, 0))
		local gs = (i == 1) and 1.25 or 1
		zoneGate(gate, look, zone, gs)
		local pad = block(gate, "Pad", Vector3.new(12 * gs, 0.6, 6 * gs), look * CFrame.new(0, 1.7, -3.2 * gs), zone.ground, Enum.Material.Slate)
		local sub = zone.unlock > 0 and ("Unlock: " .. Config.Format(zone.unlock) .. " " .. Config.CurrencyName) or "Open"
		if i == 1 then
			sign(pad, "WORLD TRAVEL", "Jump to any world you have cleared", Color3.fromRGB(255, 120, 90), 24, 160, 1.0)
		else
			sign(pad, zone.name, sub, Color3.fromRGB(255, 214, 120), 20, 36, 0.75)
		end
		prompt(pad, "Open World Map", "World Travel", "OpenWorlds", true)
	end
end

local function buildArena(map, zone, index)
	local folder = Instance.new("Folder")
	folder.Name = "Arena_" .. zone.id
	folder.Parent = map
	local c = World.ZoneCenter(index)
	local rng = Random.new(index * 31)
	local size = Config.ArenaRadius * 2 + 30
	local floor = block(folder, "Floor", Vector3.new(size, 1, size), CFrame.new(c + Vector3.new(0, -0.4, 0)), zone.ground, ZONE_MATERIALS[zone.id])
	floor:SetAttribute("ZoneId", zone.id)
	-- walls: the two long sides of the hallway, plus an end cap on the first and last stage
	local wallDirs = { Vector3.new(1, 0, 0), Vector3.new(-1, 0, 0) }
	if index == 1 then table.insert(wallDirs, Vector3.new(0, 0, -1)) end
	if index == #Config.Zones then table.insert(wallDirs, Vector3.new(0, 0, 1)) end
	for _, d in ipairs(wallDirs) do
		local wallCol = zone.rock:Lerp(Color3.new(1, 1, 1), 0.08)
		local bandCol = zone.ground:Lerp(Color3.new(1, 1, 1), 0.1)
		if index == 1 and d.Z == -1 then
			-- the entrance from the lobby corridor: leave a 40-wide opening in the middle
			local seg = (size - 40) / 2
			for _, sx in ipairs({ -1, 1 }) do
				local off = sx * (20 + seg / 2)
				block(folder, "Wall", Vector3.new(seg, 16, 6), CFrame.new(c + Vector3.new(off, 7.5, -size / 2)), wallCol, Enum.Material.SmoothPlastic)
				block(folder, "WallBand", Vector3.new(seg, 4, 0.6), CFrame.new(c + Vector3.new(off, 9.5, -size / 2 + 3.2)), bandCol, Enum.Material.SmoothPlastic)
			end
		else
			local wallSize = (d.X ~= 0) and Vector3.new(6, 16, size) or Vector3.new(size, 16, 6)
			block(folder, "Wall", wallSize, CFrame.new(c + d * (size / 2) + Vector3.new(0, 7.5, 0)), wallCol, Enum.Material.SmoothPlastic)
			local bandSize = (d.X ~= 0) and Vector3.new(0.6, 4, size) or Vector3.new(size, 4, 0.6)
			block(folder, "WallBand", bandSize, CFrame.new(c + d * (size / 2 - 3.2) + Vector3.new(0, 9.5, 0)), bandCol, Enum.Material.SmoothPlastic)
		end
	end
	scatterRocks(folder, c, rng, zone.rock, 10, size / 2 - 10)
	local ground = zone.ground
	-- raised combat stage with a glowing rim
	disc(folder, "Stage", 118, c.Y + 0.15, 0.5, c, ground:Lerp(Color3.new(1, 1, 1), 0.12), SM)
	local RIM = { Magma = Color3.fromRGB(255, 110, 40), Heart = Color3.fromRGB(255, 70, 110), Tar = Color3.fromRGB(80, 180, 70), Crystal = Color3.fromRGB(180, 120, 255), Ash = Color3.fromRGB(240, 140, 60) }
	local rim = disc(folder, "StageRim", 119, c.Y + 0.3, 0.3, c, RIM[zone.id] or ground:Lerp(Color3.new(1, 1, 1), 0.3), NEONM)
	rim.CanCollide = false
	rim.Transparency = 0.25
	disc(folder, "StageInner", 90, c.Y + 0.4, 0.2, c, ground:Lerp(Color3.new(0, 0, 0), 0.12), SM).CanCollide = false
	-- accent trim along the top of the walls
	for _, d in ipairs(wallDirs) do
		local tsize = (d.X ~= 0) and Vector3.new(1.4, 1, size) or Vector3.new(size, 1, 1.4)
		local t = block(folder, "WallTrim", tsize, CFrame.new(c + d * (size / 2 - d.Magnitude * 2.4) + Vector3.new(0, 15.6, 0)), ground:Lerp(Color3.new(1, 1, 1), 0.2), NEONM)
		t.CanCollide = false
	end
	-- themed set dressing around the edge (the middle stays clear for the fight)
	local half = size / 2 - 9
	local function edgeSpot()
		for _ = 1, 20 do
			local x = rng:NextNumber(-half, half)
			local z = rng:NextNumber(-half, half)
			if math.abs(x) > 54 or math.abs(z) > 58 then
				if not (z < -half + 26 and math.abs(x) < 30) then return c + Vector3.new(x, 0, z) end
			end
		end
		return c + Vector3.new(half, 0, half)
	end
	local id = zone.id
	if id == "Fern" then
		for _ = 1, 20 do tree(folder, edgeSpot(), rng, rng:NextInteger(1, 2) == 1 and Color3.fromRGB(80, 190, 90) or Color3.fromRGB(52, 150, 70)) end
		for _ = 1, 9 do mushroom(folder, edgeSpot(), rng:NextNumber(0.9, 1.7), rng:NextInteger(1, 2) == 1 and Color3.fromRGB(230, 70, 70) or Color3.fromRGB(240, 170, 60)) end
		for _ = 1, 10 do
			local p = edgeSpot()
			squash(folder, "Bush", Vector3.new(7, 4.6, 7), p + Vector3.new(0, 1.6, 0), Color3.fromRGB(70, 160, 70), SM)
			squash(folder, "Berry", Vector3.new(0.9, 0.9, 0.9), p + Vector3.new(2, 3.2, 1), Color3.fromRGB(255, 90, 120), SM).CanCollide = false
		end
		for _ = 1, 4 do
			local p = edgeSpot()
			block(folder, "Log", Vector3.new(9, 2.4, 2.4), CFrame.new(p + Vector3.new(0, 1.2, 0)) * CFrame.Angles(0, rng:NextNumber(0, 3), 0), Color3.fromRGB(118, 82, 52), SM, Enum.PartType.Cylinder)
		end
	elseif id == "Ash" then
		for _ = 1, 16 do cactus(folder, edgeSpot(), rng:NextNumber(7, 12), Color3.fromRGB(110, 150, 80)) end
		for _ = 1, 7 do
			local p = edgeSpot()
			squash(folder, "Dune", Vector3.new(rng:NextNumber(16, 26), rng:NextNumber(4, 8), rng:NextNumber(14, 22)), p + Vector3.new(0, 0, 0), Color3.fromRGB(214, 176, 118), SM)
		end
		for _ = 1, 3 do boneArch(folder, edgeSpot(), rng:NextNumber(0, 3), 1.1, Color3.fromRGB(238, 226, 200)) end
		for _ = 1, 5 do
			local p = edgeSpot()
			block(folder, "DeadTrunk", Vector3.new(11, 1.2, 1.2), CFrame.new(p + Vector3.new(0, 5.5, 0)) * CFrame.Angles(0, 0, math.rad(90 + rng:NextNumber(-12, 12))), Color3.fromRGB(96, 72, 56), SM, Enum.PartType.Cylinder)
		end
	elseif id == "Tar" then
		for _ = 1, 8 do
			local p = edgeSpot()
			local pool = block(folder, "TarPool", Vector3.new(0.3, rng:NextNumber(10, 18), rng:NextNumber(10, 18)), CFrame.new(p + Vector3.new(0, 0.5, 0)) * CFrame.Angles(0, 0, math.rad(90)), Color3.fromRGB(18, 20, 24), Enum.Material.Glass, Enum.PartType.Cylinder)
			pool.CanCollide = false
			local trim = block(folder, "TarRim", Vector3.new(0.25, pool.Size.Y + 1.6, pool.Size.Z + 1.6), pool.CFrame * CFrame.new(-0.12, 0, 0), Color3.fromRGB(120, 220, 90), NEONM, Enum.PartType.Cylinder)
			trim.CanCollide = false
			trim.Transparency = 0.35
			for k = 1, 3 do
				local b = squash(folder, "TarBubble", Vector3.new(1.6, 1.6, 1.6), p + Vector3.new(rng:NextNumber(-4, 4), 1.2, rng:NextNumber(-4, 4)), Color3.fromRGB(130, 220, 90), NEONM)
				b.CanCollide = false
			end
		end
		for _ = 1, 8 do
			local p = edgeSpot()
			block(folder, "Snag", Vector3.new(13, 1.4, 1.4), CFrame.new(p + Vector3.new(0, 6.5, 0)) * CFrame.Angles(0, 0, math.rad(90 + rng:NextNumber(-20, 20))), Color3.fromRGB(46, 42, 44), SM, Enum.PartType.Cylinder)
			for _, sx in ipairs({ -1, 1 }) do
				block(folder, "SnagBranch", Vector3.new(5, 0.7, 0.7), CFrame.new(p + Vector3.new(sx * 1.6, 9, 0)) * CFrame.Angles(0, 0, math.rad(sx * 50)), Color3.fromRGB(46, 42, 44), SM, Enum.PartType.Cylinder)
			end
		end
		for _ = 1, 6 do mushroom(folder, edgeSpot(), rng:NextNumber(1, 1.8), Color3.fromRGB(90, 200, 120)) end
	elseif id == "Frost" then
		for _ = 1, 12 do
			local p = edgeSpot()
			local h = rng:NextNumber(8, 20)
			local s = block(folder, "IceSpike", Vector3.new(3, h, 3), CFrame.new(p + Vector3.new(0, h / 2, 0)) * CFrame.Angles(rng:NextNumber(-0.15, 0.15), rng:NextNumber(0, 6), rng:NextNumber(-0.15, 0.15)), Color3.fromRGB(170, 220, 255), NEONM)
			s.Transparency = 0.3
		end
		for _ = 1, 10 do
			local p = edgeSpot()
			squash(folder, "Snowdrift", Vector3.new(rng:NextNumber(10, 18), rng:NextNumber(4, 7), rng:NextNumber(10, 16)), p, Color3.fromRGB(246, 250, 255), SM)
		end
		for _ = 1, 4 do
			local p = edgeSpot()
			for k = 0, 2 do
				squash(folder, "Snowman", Vector3.new(6 - k * 1.6, 6 - k * 1.6, 6 - k * 1.6), p + Vector3.new(0, 2.6 + k * 3.4, 0), Color3.fromRGB(250, 252, 255), SM)
			end
			squash(folder, "Nose", Vector3.new(0.7, 0.7, 1.8), p + Vector3.new(0, 9.2, -1.2), Color3.fromRGB(255, 140, 50), SM).CanCollide = false
		end
		for _ = 1, 6 do
			local p = edgeSpot()
			tree(folder, p, rng, Color3.fromRGB(190, 225, 235))
		end
	elseif id == "Magma" then
		-- glowing lava cracks running across the floor so it reads as a volcano, not a plain disc
		for _ = 1, 16 do
			local x, z = c.X + rng:NextNumber(-size * 0.42, size * 0.42), c.Z + rng:NextNumber(-size * 0.42, size * 0.42)
			local ang = rng:NextNumber(0, math.pi)
			for k = 1, 4 do
				local len = rng:NextNumber(7, 14)
				local cr = block(folder, "LavaCrack", Vector3.new(len, 0.3, rng:NextNumber(1.2, 2.2)), CFrame.new(x, c.Y + 0.15, z) * CFrame.Angles(0, ang, 0), Color3.fromRGB(255, rng:NextInteger(90, 140), 30), NEONM)
				cr.CanCollide = false
				x, z = x + math.cos(ang) * len * 0.9, z - math.sin(ang) * len * 0.9
				ang = ang + rng:NextNumber(-0.7, 0.7)
			end
		end
		for _ = 1, 10 do
			local p = edgeSpot()
			local ember = squash(folder, "Ember", Vector3.new(0.9, 0.9, 0.9), p + Vector3.new(rng:NextNumber(-8, 8), rng:NextNumber(1, 5), rng:NextNumber(-8, 8)), Color3.fromRGB(255, 150, 50), NEONM)
			ember.CanCollide = false
		end
		for _ = 1, 8 do
			local p = edgeSpot()
			local lava = block(folder, "LavaPool", Vector3.new(0.4, rng:NextNumber(10, 18), rng:NextNumber(10, 18)), CFrame.new(p + Vector3.new(0, 0.5, 0)) * CFrame.Angles(0, 0, math.rad(90)), Color3.fromRGB(255, 100, 30), NEONM, Enum.PartType.Cylinder)
			lava.CanCollide = false
			glow(lava, Color3.fromRGB(255, 110, 40), 26, 1.5)
		end
		for _ = 1, 14 do
			local p = edgeSpot()
			spike(folder, p, rng:NextNumber(8, 18), rng:NextNumber(3, 5), Color3.fromRGB(34, 28, 30), SM, 0, rng:NextNumber(0, 6))
			local t = squash(folder, "EmberTip", Vector3.new(1, 1, 1), p + Vector3.new(0, rng:NextNumber(9, 18), 0), Color3.fromRGB(255, 120, 40), NEONM)
			t.CanCollide = false
		end
		for _ = 1, 5 do
			local p = edgeSpot()
			squash(folder, "BasaltMound", Vector3.new(12, 7, 12), p, Color3.fromRGB(70, 56, 52), Enum.Material.Basalt)
		end
	elseif id == "Crystal" then
		for _ = 1, 12 do crystalCluster(folder, edgeSpot(), rng, rng:NextInteger(1, 2) == 1 and Color3.fromRGB(170, 110, 255) or Color3.fromRGB(110, 200, 255), rng:NextNumber(10, 20)) end
		for _ = 1, 9 do mushroom(folder, edgeSpot(), rng:NextNumber(1, 2), Color3.fromRGB(190, 120, 240)) end
		for _ = 1, 8 do
			local p = edgeSpot()
			local sh = block(folder, "Shard", Vector3.new(2, 4, 2), CFrame.new(p + Vector3.new(0, rng:NextNumber(12, 22), 0)) * CFrame.Angles(rng:NextNumber(0, 6), rng:NextNumber(0, 6), 0), Color3.fromRGB(200, 160, 255), NEONM)
			sh.Transparency = 0.2
			sh.CanCollide = false
			sh:SetAttribute("Spin", true)
		end
	elseif id == "Peaks" then
		for _ = 1, 4 do boneArch(folder, edgeSpot(), rng:NextNumber(0, 3), 1.5, Color3.fromRGB(244, 238, 220)) end
		for _ = 1, 10 do
			local p = edgeSpot()
			local h = rng:NextNumber(10, 22)
			block(folder, "BonePillar", Vector3.new(h, 2.6, 2.6), CFrame.new(p + Vector3.new(0, h / 2, 0)) * CFrame.Angles(0, 0, math.rad(90)), Color3.fromRGB(240, 232, 208), SM, Enum.PartType.Cylinder)
			squash(folder, "BoneKnob", Vector3.new(4, 4, 4), p + Vector3.new(0, h + 0.4, 0), Color3.fromRGB(240, 232, 208), SM)
		end
		for _ = 1, 8 do
			local p = edgeSpot()
			squash(folder, "SnowMound", Vector3.new(rng:NextNumber(10, 16), 5, rng:NextNumber(10, 14)), p, Color3.fromRGB(250, 250, 255), SM)
		end
		do -- giant skull landmark in the back corner
			local p = c + Vector3.new(0, 0, half - 4)
			squash(folder, "GiantSkull", Vector3.new(26, 20, 24), p + Vector3.new(0, 10, 0), Color3.fromRGB(246, 240, 224), SM)
			for _, ex in ipairs({ -6, 6 }) do
				squash(folder, "GiantEye", Vector3.new(7, 7, 4), p + Vector3.new(ex, 12, -10), Color3.fromRGB(30, 24, 36), SM)
				local g = squash(folder, "GiantEyeGlow", Vector3.new(3, 3, 2), p + Vector3.new(ex, 12, -11.2), Color3.fromRGB(120, 220, 255), NEONM)
				g.CanCollide = false
			end
			for t = -3, 3 do block(folder, "GiantTooth", Vector3.new(2.6, 4, 2.6), CFrame.new(p + Vector3.new(t * 3, 2, -10.5)), Color3.new(1, 1, 1), SM) end
		end
	elseif id == "Heart" then
		for _ = 1, 12 do
			local p = edgeSpot()
			local h = rng:NextNumber(12, 24)
			block(folder, "Sinew", Vector3.new(h, 3, 3), CFrame.new(p + Vector3.new(0, h / 2, 0)) * CFrame.Angles(0, 0, math.rad(90 + rng:NextNumber(-8, 8))), Color3.fromRGB(150, 40, 70), SM, Enum.PartType.Cylinder)
			local v = block(folder, "Vein", Vector3.new(h * 0.9, 0.7, 0.7), CFrame.new(p + Vector3.new(1.5, h / 2, 0)) * CFrame.Angles(0, 0, math.rad(90)), Color3.fromRGB(255, 70, 100), NEONM, Enum.PartType.Cylinder)
			v.CanCollide = false
			squash(folder, "SinewBulb", Vector3.new(5, 5, 5), p + Vector3.new(0, h + 0.5, 0), Color3.fromRGB(170, 50, 80), SM)
		end
		for _ = 1, 7 do
			local p = edgeSpot()
			local pool = block(folder, "BloodPool", Vector3.new(0.4, rng:NextNumber(10, 16), rng:NextNumber(10, 16)), CFrame.new(p + Vector3.new(0, 0.5, 0)) * CFrame.Angles(0, 0, math.rad(90)), Color3.fromRGB(255, 60, 90), NEONM, Enum.PartType.Cylinder)
			pool.CanCollide = false
			glow(pool, Color3.fromRGB(255, 70, 100), 24, 1.4)
		end
		do -- a great beating heart in the back
			local p = c + Vector3.new(0, 0, half - 6)
			local lobeA = squash(folder, "HeartLobe", Vector3.new(18, 18, 14), p + Vector3.new(-6, 16, 0), Color3.fromRGB(220, 40, 76), NEONM)
			local lobeB = squash(folder, "HeartLobe", Vector3.new(18, 18, 14), p + Vector3.new(6, 16, 0), Color3.fromRGB(220, 40, 76), NEONM)
			local tip = block(folder, "HeartTip", Vector3.new(15, 15, 13), CFrame.new(p + Vector3.new(0, 10, 0)) * CFrame.Angles(0, 0, math.rad(45)), Color3.fromRGB(220, 40, 76), NEONM)
			for _, part in ipairs({ lobeA, lobeB, tip }) do part.CanCollide = false part.Transparency = 0.1 end
			glow(lobeA, Color3.fromRGB(255, 60, 100), 40, 2)
			local pulse = TweenService:Create(lobeA, TweenInfo.new(0.7, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { Size = Vector3.new(20, 20, 15) })
			pulse:Play()
		end
	end
	-- detail layer shared by every stage: wall braziers + banners, ground patches, pebbles, and a big landmark
	do
		local accents = {
			Fern = Color3.fromRGB(120, 230, 110), Ash = Color3.fromRGB(255, 190, 90), Tar = Color3.fromRGB(130, 230, 100),
			Frost = Color3.fromRGB(150, 220, 255), Magma = Color3.fromRGB(255, 120, 40), Crystal = Color3.fromRGB(190, 130, 255),
			Peaks = Color3.fromRGB(140, 230, 255), Heart = Color3.fromRGB(255, 80, 120),
		}
		local accent = accents[id] or Color3.fromRGB(255, 200, 100)
		-- braziers and banners down both long walls
		for _, sx in ipairs({ -1, 1 }) do
			for k = -2, 2 do
				local z = k * 34
				local px = sx * (size / 2 - 6)
				local post = block(folder, "BrazierPost", Vector3.new(6, 1.6, 1.6), CFrame.new(c + Vector3.new(px, 3, z)) * CFrame.Angles(0, 0, math.rad(90)), Color3.fromRGB(70, 60, 56), SM, Enum.PartType.Cylinder)
				local bowl = block(folder, "BrazierBowl", Vector3.new(1.6, 4, 4), CFrame.new(c + Vector3.new(px, 6.4, z)) * CFrame.Angles(0, 0, math.rad(90)), Color3.fromRGB(110, 96, 90), SM, Enum.PartType.Cylinder)
				local flame = squash(folder, "BrazierFlame", Vector3.new(2.6, 3.4, 2.6), c + Vector3.new(px, 8.2, z), accent, NEONM)
				flame.CanCollide = false
				flame.Transparency = 0.15
				glow(flame, accent, 24, 1.3)
				-- banner hanging on the wall between braziers
				local bz = z + 17
				if k < 2 then
					local bx = sx * (size / 2 - 3.5)
					block(folder, "BannerPole", Vector3.new(0.5, 5, 0.5), CFrame.new(c + Vector3.new(bx, 13.6, bz)) * CFrame.Angles(math.rad(90), 0, 0), Color3.fromRGB(70, 56, 46), SM)
					local cloth = block(folder, "Banner", Vector3.new(0.3, 9, 4.2), CFrame.new(c + Vector3.new(bx - sx * 0.2, 9, bz)), accent:Lerp(Color3.new(0.12, 0.1, 0.14), 0.45), Enum.Material.Fabric)
					cloth.CanCollide = false
					local emblem = block(folder, "BannerEmblem", Vector3.new(0.35, 3, 2.2), CFrame.new(c + Vector3.new(bx - sx * 0.45, 10, bz)), accent, NEONM)
					emblem.CanCollide = false
					local tail = block(folder, "BannerTail", Vector3.new(0.3, 2.4, 2.6), CFrame.new(c + Vector3.new(bx - sx * 0.2, 3.9, bz)) * CFrame.Angles(math.rad(45), 0, 0), accent:Lerp(Color3.new(0.12, 0.1, 0.14), 0.45), Enum.Material.Fabric)
					tail.CanCollide = false
				end
			end
		end
		-- flat patches of colour and a scatter of pebbles so the ground is not one flat tone
		for _ = 1, 16 do
			local p = edgeSpot()
			local pd = rng:NextNumber(7, 15)
			local tint = zone.ground:Lerp(rng:NextInteger(1, 2) == 1 and Color3.new(1, 1, 1) or Color3.new(0, 0, 0), rng:NextNumber(0.06, 0.16))
			local patch = disc(folder, "GroundPatch", pd, c.Y + 0.14, 0.15, p, tint, SM)
			patch.CanCollide = false
		end
		for _ = 1, 40 do
			local p = edgeSpot()
			local s = rng:NextNumber(0.7, 1.7)
			local peb = squash(folder, "Pebble", Vector3.new(s * 1.4, s, s * 1.2), p + Vector3.new(0, s * 0.3, 0), zone.rock:Lerp(Color3.new(1, 1, 1), rng:NextNumber(0, 0.2)), SM)
			peb.CanCollide = false
		end
		-- a landmark in the far corner (off-centre, so the walkway to the next gate stays clear)
		local lp = c + Vector3.new(-62, 0, half - 14)
		if id == "Fern" then
			local trunk = block(folder, "GiantTrunk", Vector3.new(38, 9, 9), CFrame.new(lp + Vector3.new(0, 19, 0)) * CFrame.Angles(0, 0, math.rad(90)), Color3.fromRGB(110, 76, 50), Enum.Material.Wood, Enum.PartType.Cylinder)
			for _, o in ipairs({ { 0, 44, 0, 38 }, { -14, 38, 6, 26 }, { 13, 40, -5, 28 }, { 2, 52, 4, 22 } }) do
				squash(folder, "GiantLeaves", Vector3.new(o[4], o[4] * 0.8, o[4]), lp + Vector3.new(o[1], o[2], o[3]), Color3.fromRGB(70, 175, 80):Lerp(Color3.fromRGB(100, 210, 110), (o[4] % 3) / 3), SM)
			end
			for k = 1, 9 do
				local a = k * 0.7
				local fr = squash(folder, "GlowFruit", Vector3.new(2, 2, 2), lp + Vector3.new(math.cos(a) * 15, 38 + (k % 3) * 3, math.sin(a) * 15), Color3.fromRGB(255, 220, 90), NEONM)
				fr.CanCollide = false
				glow(fr, Color3.fromRGB(255, 220, 90), 14, 1)
			end
		elseif id == "Ash" then
			for _, sx in ipairs({ -1, 1 }) do
				block(folder, "ArchPillar", Vector3.new(7, 34, 7), CFrame.new(lp + Vector3.new(sx * 14, 17, 0)), Color3.fromRGB(196, 148, 96), Enum.Material.Sandstone)
				block(folder, "ArchCap", Vector3.new(9, 2, 9), CFrame.new(lp + Vector3.new(sx * 14, 35, 0)), Color3.fromRGB(226, 180, 120), Enum.Material.Sandstone)
			end
			block(folder, "ArchLintel", Vector3.new(38, 7, 8), CFrame.new(lp + Vector3.new(0, 38, 0)), Color3.fromRGB(210, 162, 108), Enum.Material.Sandstone)
			local sun = squash(folder, "ArchSun", Vector3.new(8, 8, 2), lp + Vector3.new(0, 38, -4.2), Color3.fromRGB(255, 200, 90), NEONM)
			sun.CanCollide = false
			glow(sun, Color3.fromRGB(255, 200, 100), 30, 1.4)
		elseif id == "Tar" then
			for k = -2, 2 do
				boneArch(folder, lp + Vector3.new(0, 0, k * 9), math.rad(90), 2.4, Color3.fromRGB(226, 218, 196))
			end
			local pool = block(folder, "RibPool", Vector3.new(0.3, 30, 30), CFrame.new(lp + Vector3.new(0, 0.5, 0)) * CFrame.Angles(0, 0, math.rad(90)), Color3.fromRGB(18, 20, 24), Enum.Material.Glass, Enum.PartType.Cylinder)
			pool.CanCollide = false
			local g = block(folder, "RibPoolGlow", Vector3.new(0.2, 24, 24), CFrame.new(lp + Vector3.new(0, 0.7, 0)) * CFrame.Angles(0, 0, math.rad(90)), Color3.fromRGB(120, 230, 90), NEONM, Enum.PartType.Cylinder)
			g.CanCollide = false
			g.Transparency = 0.6
			glow(g, Color3.fromRGB(130, 230, 100), 30, 1.2)
		elseif id == "Frost" then
			for _, o in ipairs({ { 0, 0, 44, 9 }, { -12, 6, 30, 7 }, { 12, -4, 34, 7 }, { 4, 12, 22, 6 } }) do
				local s = block(folder, "GlacierSpire", Vector3.new(o[4], o[3], o[4]), CFrame.new(lp + Vector3.new(o[1], o[3] / 2, o[2])) * CFrame.Angles(rng:NextNumber(-0.08, 0.08), rng:NextNumber(0, 6), rng:NextNumber(-0.08, 0.08)), Color3.fromRGB(170, 222, 255), NEONM)
				s.Transparency = 0.35
			end
			local fg = squash(folder, "GlacierGlow", Vector3.new(6, 6, 6), lp + Vector3.new(0, 14, 0), Color3.fromRGB(150, 220, 255), NEONM)
			fg.CanCollide = false
			fg.Transparency = 0.5
			glow(fg, Color3.fromRGB(150, 220, 255), 34, 1.3)
		elseif id == "Magma" then
			spike(folder, lp, 40, 14, Color3.fromRGB(40, 32, 34), SM, 0, 0)
			local crater = squash(folder, "VentGlow", Vector3.new(11, 5, 11), lp + Vector3.new(0, 39, 0), Color3.fromRGB(255, 110, 30), NEONM)
			crater.CanCollide = false
			glow(crater, Color3.fromRGB(255, 120, 40), 40, 1.6)
			for k = 1, 5 do
				local a = k * 1.25
				local rv = block(folder, "LavaStream", Vector3.new(1.6, 20, 1.6), CFrame.new(lp + Vector3.new(math.cos(a) * 6, 25, math.sin(a) * 6)) * CFrame.Angles(math.sin(a) * 0.4, 0, -math.cos(a) * 0.4), Color3.fromRGB(255, 120, 40), NEONM)
				rv.CanCollide = false
			end
		elseif id == "Crystal" then
			crystalCluster(folder, lp, rng, Color3.fromRGB(170, 110, 255), 46)
			crystalCluster(folder, lp + Vector3.new(-14, 0, 8), rng, Color3.fromRGB(110, 200, 255), 32)
			crystalCluster(folder, lp + Vector3.new(13, 0, -6), rng, Color3.fromRGB(230, 130, 255), 28)
		end
	end
	-- portal arch behind the return pad
	do
		local archBase = CFrame.new(c + Vector3.new(0, 0, -size / 2 + 6)) * CFrame.Angles(0, math.pi, 0)
		zoneGate(folder, archBase, zone, 1)
	end
	-- rest area + gate to the next stage (walk forward; the gate stays shut until this stage is cleared)
	local nextZone = Config.Zones[index + 1]
	if nextZone then
		local depth = Config.StagePitch - size
		local cz = c + Vector3.new(0, 0, size / 2 + depth / 2)
		local blend = zone.ground:Lerp(nextZone.ground, 0.5)
		block(folder, "RestFloor", Vector3.new(size, 1, depth), CFrame.new(cz + Vector3.new(0, -0.4, 0)), blend, Enum.Material.Slate)
		for _, sx in ipairs({ -1, 1 }) do
			block(folder, "RestWall", Vector3.new(6, 16, depth), CFrame.new(cz + Vector3.new(sx * (size / 2), 7.5, 0)), zone.rock:Lerp(nextZone.rock, 0.5), Enum.Material.SmoothPlastic)
		end
		-- glowing gate frame: two pillars, a lintel, and a see-through barrier
		local gateCol = nextZone.ground:Lerp(Color3.new(1, 1, 1), 0.25)
		for _, sx in ipairs({ -1, 1 }) do
			block(folder, "GatePillar", Vector3.new(5, 24, 5), CFrame.new(cz + Vector3.new(sx * (size / 2 - 6), 11.5, 0)), zone.rock, Enum.Material.SmoothPlastic)
			local orb = ball(folder, "GateOrb", 4, cz + Vector3.new(sx * (size / 2 - 6), 25, 0), gateCol, NEONM)
			orb.CanCollide = false
			glow(orb, gateCol, 30, 1.2)
		end
		local lintel = block(folder, "GateLintel", Vector3.new(size - 6, 3, 4), CFrame.new(cz + Vector3.new(0, 23, 0)), zone.rock:Lerp(Color3.new(1, 1, 1), 0.1), Enum.Material.SmoothPlastic)
		local bar = block(folder, "GateBarrier", Vector3.new(size - 12, 22, 1.2), CFrame.new(cz + Vector3.new(0, 11.2, 0)), gateCol, NEONM)
		bar.Transparency = 0.55
		bar.CanCollide = true
		bar:SetAttribute("StageIndex", index)
		bar:SetAttribute("StageName", zone.name)
		bar:SetAttribute("NextName", nextZone.name)
		bar:SetAttribute("NextPower", Config.ZoneRecPower(nextZone))
		local gsg = sign(lintel, "GATE LOCKED", "Defeat everything in " .. zone.name .. " to pass", Color3.fromRGB(255, 120, 100), 6, 160, 1.0)
		gsg.Name = "GateSign"
		-- a lantern pair so the rest area reads as a calm checkpoint
		for _, sx in ipairs({ -1, 1 }) do
			local post = block(folder, "RestPost", Vector3.new(1, 8, 1), CFrame.new(cz + Vector3.new(sx * 30, 4, -18)), Color3.fromRGB(110, 78, 50), Enum.Material.Wood)
			local lamp = ball(folder, "RestLamp", 2.4, cz + Vector3.new(sx * 30, 9, -18), Color3.fromRGB(255, 214, 120), NEONM)
			lamp.CanCollide = false
			glow(lamp, Color3.fromRGB(255, 200, 120), 26, 1.3)
		end
		local nextSign = block(folder, "NextSign", Vector3.new(9, 1, 1), CFrame.new(cz + Vector3.new(0, 0.6, 22)), blend, Enum.Material.SmoothPlastic)
		nextSign.CanCollide = false
		sign(nextSign, "Next: " .. nextZone.name, "Recommended power " .. Config.Format(Config.ZoneRecPower(nextZone)), Color3.fromRGB(255, 226, 150), 7)
	end
	local fxs = {
		Fern    = { y = 8,  dir = Enum.NormalId.Top,    rate = 18, speed = 1,  color = Color3.fromRGB(230, 255, 140), size = 0.5, life = 7 },
		Ash     = { y = 3,  dir = Enum.NormalId.Top,    rate = 40, speed = 5,  color = Color3.fromRGB(255, 170, 100), size = 0.45, life = 6 },
		Tar     = { y = 3,  dir = Enum.NormalId.Top,    rate = 24, speed = 2,  color = Color3.fromRGB(140, 220, 110), size = 0.7, life = 8 },
		Frost   = { y = 50, dir = Enum.NormalId.Bottom, rate = 90, speed = 7,  color = Color3.fromRGB(255, 255, 255), size = 0.5, life = 9 },
		Magma   = { y = 2,  dir = Enum.NormalId.Top,    rate = 60, speed = 9,  color = Color3.fromRGB(255, 110, 40),  size = 0.5, life = 5 },
		Crystal = { y = 10, dir = Enum.NormalId.Top,    rate = 30, speed = 1,  color = Color3.fromRGB(200, 150, 255), size = 0.8, life = 8 },
		Peaks   = { y = 50, dir = Enum.NormalId.Bottom, rate = 50, speed = 4,  color = Color3.fromRGB(245, 240, 225), size = 0.6, life = 10 },
		Heart   = { y = 2,  dir = Enum.NormalId.Top,    rate = 55, speed = 8,  color = Color3.fromRGB(255, 60, 90),   size = 0.55, life = 6 },
	}
	local fx = fxs[zone.id]
	if fx then
		emitterField(folder, c + Vector3.new(0, fx.y, 0), Vector3.new(size - 10, 1, size - 10), {
			Rate = fx.rate, Lifetime = NumberRange.new(fx.life * 0.7, fx.life), Speed = NumberRange.new(fx.speed * 0.6, fx.speed),
			EmissionDirection = fx.dir, SpreadAngle = Vector2.new(20, 20), Size = NumberSequence.new(fx.size),
			Color = ColorSequence.new(fx.color),
			Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.15, 0.15), NumberSequenceKeypoint.new(0.85, 0.15), NumberSequenceKeypoint.new(1, 1) }),
		})
	end
	local back = block(folder, "CampPad", Vector3.new(12, 0.6, 8), CFrame.new(c + Vector3.new(0, 0.2, -size / 2 + 10)), Color3.fromRGB(190, 150, 100), Enum.Material.Sandstone)
	sign(back, "Back to Lobby", zone.name, Color3.fromRGB(255, 214, 120), 8)
	prompt(back, "Return", "Lobby", "Return", true)
	local center = block(folder, "Center", Vector3.new(1, 1, 1), CFrame.new(c), zone.ground)
	center.Transparency = 1
	center.CanCollide = false
end

-- walkway from the lobby's +Z doorway to the first stage
local function buildEntrance(map)
	local f = Instance.new("Folder")
	f.Name = "Entrance"
	f.Parent = map
	local z0, z1 = 134, Config.ZoneCenterZ(1) - Config.StageSize / 2 - 3 -- lobby wall outer edge -> stage-1 wall
	local depth, mid = z1 - z0, (z0 + z1) / 2
	local z1zone = Config.Zones[1]
	block(f, "Floor", Vector3.new(40, 1, depth), CFrame.new(0, -0.4, mid), PAL.terra, Enum.Material.Slate)
	-- checkered path down the middle
	for k = 0, math.floor(depth / 8) - 1 do
		for j = -1, 0 do
			local col = ((k + j) % 2 == 0) and PAL.ochre or PAL.cream
			block(f, "Path", Vector3.new(7.8, 0.2, 7.8), CFrame.new(j * 8 + 4, 0.15, z0 + 4 + k * 8), col, Enum.Material.Slate).CanCollide = false
		end
	end
	for _, sx in ipairs({ -1, 1 }) do
		block(f, "Wall", Vector3.new(4, 16, depth), CFrame.new(sx * 22, 7.5, mid), PAL.rust, Enum.Material.Slate)
		block(f, "WallBand", Vector3.new(0.6, 4, depth), CFrame.new(sx * 19.8, 9.5, mid), PAL.gold, Enum.Material.SmoothPlastic).CanCollide = false
		for z = z0 + 14, z1 - 10, 26 do
			torch(f, Vector3.new(sx * 17, 0, z))
		end
	end
	-- the gateway over the doorway in the lobby wall: pillars, lintel and a big sign
	local gz = 127
	for _, sx in ipairs({ -1, 1 }) do
		block(f, "GatePillar", Vector3.new(5, 30, 6), CFrame.new(sx * 21, 15, gz), PAL.terra, Enum.Material.Slate)
		local orb = ball(f, "GateOrb", 4, Vector3.new(sx * 21, 32, gz), PAL.gold, Enum.Material.Neon)
		orb.CanCollide = false
		glow(orb, PAL.gold, 30, 1.2)
	end
	local lintel = block(f, "GateLintel", Vector3.new(48, 5, 6), CFrame.new(0, 28, gz), PAL.rust, Enum.Material.Slate)
	sign(lintel, "BATTLE HALLWAY", "Walk forward - clear each stage to open the next gate", Color3.fromRGB(255, 150, 110), 12, 220, 1.6)
end

function World.Build()
	loadMeshes()
	local existing = workspace:FindFirstChild("FangFlintMap")
	if existing then return existing end
	local map = Instance.new("Folder")
	map.Name = "FangFlintMap"
	-- the template's grey baseplate and default spawn would hide the new terrain
	local bp = workspace:FindFirstChild("Baseplate")
	if bp and bp:IsA("BasePart") and bp.Size.X >= 500 then bp:Destroy() end
	local ds = workspace:FindFirstChild("SpawnLocation")
	if ds and ds:IsA("SpawnLocation") then ds:Destroy() end
	buildTerrain(Random.new(11))
	buildLobby(map)
	for i, zone in ipairs(Config.Zones) do
		buildArena(map, zone, i)
	end
	buildEntrance(map)
	-- lag: decorative parts never need touch/raycast events, and tiny/glowing parts never need shadows
	for _, d in ipairs(map:GetDescendants()) do
		if d:IsA("BasePart") then
			if d.Size.Magnitude < 6 or d.Material == Enum.Material.Neon or d.Transparency > 0.3 then d.CastShadow = false end
			if not d.CanCollide and not d:FindFirstChildOfClass("ProximityPrompt") and not d:GetAttribute("UpgradeBoard") and not d:IsA("SpawnLocation") then
				d.CanTouch = false
				d.CanQuery = false
			end
		end
	end
	map.Parent = workspace
	return map
end

return World
]=]
SOURCES.Server = [=[
-- Fang & Flint : server (ServerScriptService.FangFlintServer)
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local DataStoreService = game:GetService("DataStoreService")
local TweenService = game:GetService("TweenService")
local Debris = game:GetService("Debris")
local MarketplaceService = game:GetService("MarketplaceService")

local Shared = ReplicatedStorage:WaitForChild("FangFlint")
local Config = require(Shared:WaitForChild("Config"))
local Models = require(script:WaitForChild("Models"))
Models.LoadMeshes()
local World = require(script:WaitForChild("World"))

---------------------------------------------------------------- roller pedestal silhouettes
-- a dark mystery silhouette of the rarest unit each roller can give floats above it (like the reference game's rollers)
task.spawn(function()
	local map = workspace:WaitForChild("FangFlintMap", 30)
	if not map then return end
	task.wait(1)
	for _, shrine in ipairs(Config.Shrines) do
		local folder = map:FindFirstChild("Camp") and map.Camp:FindFirstChild(shrine.id .. "Shrine")
		local crystal = folder and folder:FindFirstChild("Crystal")
		if crystal then
			local odds = Config.ShrineOdds(shrine, 0)
			local best = odds[1]
			for _, e in ipairs(odds) do
				if e.chance < best.chance then best = e end
			end
			local cfg = Config.Units[best.id]
			local ok, model = pcall(Models.Unit, best.id, cfg, 1)
			if ok and model then
				model.Name = "Silhouette"
				for _, d in ipairs(model:GetDescendants()) do
					if d:IsA("BillboardGui") or d:IsA("Light") or d:IsA("ParticleEmitter") or d:IsA("Trail") then
						d:Destroy()
					elseif d:IsA("BasePart") then
						d.Color = Color3.fromRGB(14, 12, 24)
						d.Material = Enum.Material.SmoothPlastic
						d.Anchored = true
						d.CanCollide = false
						d.CanTouch = false
						d.CanQuery = false
					end
				end
				local base = crystal.Position + Vector3.new(0, 18, 0)
				model:PivotTo(CFrame.lookAt(base, Vector3.new(0, base.Y, 10)) * CFrame.Angles(0, math.rad(180), 0))
				local sz = model:GetExtentsSize()
				local k = 9 / math.max(sz.Y, 1)
				if math.abs(k - 1) > 0.05 then pcall(function() model:ScaleTo(k) end) end
				model.Parent = folder
			end
		end
	end
end)

---------------------------------------------------------------- remotes
local Remotes = Shared:FindFirstChild("Remotes")
if not Remotes then
	Remotes = Instance.new("Folder")
	Remotes.Name = "Remotes"
	Remotes.Parent = Shared
end
local function remote(className, name)
	local r = Remotes:FindFirstChild(name)
	if not r then
		r = Instance.new(className)
		r.Name = name
		r.Parent = Remotes
	end
	return r
end
local RequestFn = remote("RemoteFunction", "Request")
local EventRE = remote("RemoteEvent", "Event")

---------------------------------------------------------------- world
local map = World.Build()
World.ApplyLighting()
local unitFolder = workspace:FindFirstChild("FangFlintUnits") or Instance.new("Folder")
unitFolder.Name = "FangFlintUnits"
unitFolder.Parent = workspace
local enemyFolder = workspace:FindFirstChild("FangFlintEnemies") or Instance.new("Folder")
enemyFolder.Name = "FangFlintEnemies"
enemyFolder.Parent = workspace

for _, d in ipairs(map:GetDescendants()) do
	if d:IsA("BasePart") and d:GetAttribute("Spin") then
		local start = d.CFrame
		TweenService:Create(d, TweenInfo.new(6, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1),
			{ CFrame = start * CFrame.Angles(0, math.rad(180), 0) }):Play()
	end
end

---------------------------------------------------------------- data
local STORE_NAME = "FangFlint_v1"
local store
do
	local ok, err = pcall(function()
		store = DataStoreService:GetDataStore(STORE_NAME)
	end)
	if not ok then
		warn("[Fang & Flint] DataStore unavailable:", err)
		store = nil
	end
end

local function defaultProfile()
	return {
		cash = Config.StartingCash,
		units = { { uid = 1, id = "Pebbler" } },
		nextUid = 2,
		equipped = { 1 },
		upgrades = {},
		unlocked = { Fern = true },
		bestWave = {},
		summons = 0,
		pity = 0,
		kills = 0,
		daily = { last = 0, streak = 0 },
		rebirths = 0,
		codex = { Pebbler = true },
		codexClaimed = {},
		bestPower = 0,
		goalsClaimed = {},
		lastSeen = 0,
		freeAt = 0,
		boostUntil = 0,
		passXp = 0,
		passPremium = false,
		instantRoll = false,
		autoRoll = false,
		rollerTwo = false,
		autoSell = {},
		passFree = {},
		passPrem = {},
		introSeen = false,
		rollers = { Ember = true },
	}
end

local function sanitize(data)
	local p = defaultProfile()
	if type(data) ~= "table" then return p end
	p.cash = tonumber(data.cash) or p.cash
	p.nextUid = tonumber(data.nextUid) or p.nextUid
	p.summons = tonumber(data.summons) or 0
	p.pity = tonumber(data.pity) or 0
	p.kills = tonumber(data.kills) or 0
	p.rebirths = math.clamp(math.floor(tonumber(data.rebirths) or 0), 0, Config.MaxRebirths)
	p.bestPower = math.max(0, math.floor(tonumber(data.bestPower) or 0))
	p.introSeen = data.introSeen == true
	p.lastSeen = math.max(0, math.floor(tonumber(data.lastSeen) or 0))
	p.freeAt = math.max(0, math.floor(tonumber(data.freeAt) or 0))
	p.boostUntil = math.max(0, math.floor(tonumber(data.boostUntil) or 0))
	p.passXp = math.max(0, math.floor(tonumber(data.passXp) or 0))
	p.passPremium = data.passPremium == true
	p.instantRoll = data.instantRoll == true
	p.autoRoll = data.autoRoll == true
	if type(data.autoSell) == "table" then
		for r in pairs(Config.Rarities) do
			if data.autoSell[r] == true and Config.Rarities[r].order <= 3 then p.autoSell[r] = true end
		end
	end
	for _, key in ipairs({ "passFree", "passPrem" }) do
		if type(data[key]) == "table" then
			for t = 1, Config.PassTiers do
				if data[key][tostring(t)] or data[key][t] then p[key][tostring(t)] = true end
			end
		end
	end
	p.rollerTwo = data.rollerTwo == true
	if type(data.rollers) == "table" then
		for id, v in pairs(data.rollers) do
			if Config.GetShrine(id) and v then p.rollers[id] = true end
		end
	elseif (tonumber(data.summons) or 0) > 0 then
		p.rollers.Fossil = true -- saves from before rollers existed keep the Fossil roller
	end
	if type(data.codex) == "table" then
		for id, v in pairs(data.codex) do
			if Config.Units[id] and v then p.codex[id] = true end
		end
	end
	if type(data.codexClaimed) == "table" then
		for r, v in pairs(data.codexClaimed) do
			if Config.Rarities[r] and v then p.codexClaimed[r] = true end
		end
	end
	if type(data.goalsClaimed) == "table" then
		for _, g in ipairs(Config.Goals) do
			if data.goalsClaimed[g.id] then p.goalsClaimed[g.id] = true end
		end
	end
	if type(data.units) == "table" then
		p.units = {}
		for _, u in ipairs(data.units) do
			if type(u) == "table" and Config.Units[u.id] and tonumber(u.uid) then
				table.insert(p.units, { uid = tonumber(u.uid), id = u.id, tier = math.clamp(math.floor(tonumber(u.tier) or 0), 0, Config.MaxTier) })
				p.nextUid = math.max(p.nextUid, tonumber(u.uid) + 1)
			end
		end
	end
	for _, u in ipairs(p.units) do p.codex[u.id] = true end -- owned units always count as discovered
	if type(data.equipped) == "table" then
		p.equipped = {}
		for _, uid in ipairs(data.equipped) do table.insert(p.equipped, tonumber(uid)) end
	end
	if type(data.upgrades) == "table" then
		for _, up in ipairs(Config.Upgrades) do
			p.upgrades[up.id] = math.clamp(tonumber(data.upgrades[up.id]) or 0, 0, up.max)
		end
	end
	if type(data.unlocked) == "table" then
		for k, v in pairs(data.unlocked) do
			if Config.GetZone(k) and v then p.unlocked[k] = true end
		end
	end
	if type(data.bestWave) == "table" then
		for k, v in pairs(data.bestWave) do
			if Config.GetZone(k) then p.bestWave[k] = tonumber(v) or 0 end
		end
	end
	if type(data.daily) == "table" then
		p.daily = { last = tonumber(data.daily.last) or 0, streak = tonumber(data.daily.streak) or 0 }
	end
	if type(data.quests) == "table" and type(data.quests.list) == "table" then
		local list = {}
		for _, q in ipairs(data.quests.list) do
			if type(q) == "table" and Config.Quests[q.id] then
				table.insert(list, { id = q.id, progress = tonumber(q.progress) or 0, claimed = q.claimed == true })
			end
		end
		p.quests = { day = tonumber(data.quests.day) or 0, list = list }
	end
	return p
end

local states = {} -- [player] = state

local function key(player)
	return "p_" .. player.UserId
end

-- global leaderboards (ordered data stores); only exist when saving works
local lbStores = {}
if store then
	pcall(function()
		lbStores.Power = DataStoreService:GetOrderedDataStore("FangFlint_LB_Power_v1")
		lbStores.Rebirths = DataStoreService:GetOrderedDataStore("FangFlint_LB_Rebirths_v1")
	end)
end
local submitScores -- assigned once teamPower exists

local function loadProfile(player)
	if not store then return defaultProfile(), false end
	local ok, result
	for attempt = 1, 3 do
		ok, result = pcall(function()
			return store:GetAsync(key(player))
		end)
		if ok then break end
		warn("[Fang & Flint] load attempt", attempt, "failed:", result)
		task.wait(1.5)
	end
	if not ok then return defaultProfile(), false end
	return sanitize(result), true
end

local function saveProfile(player, st)
	if not st or not st.canSave or not store then return end
	st.profile.lastSeen = os.time()
	local copy = table.clone(st.profile)
	local ok, err = pcall(function()
		store:SetAsync(key(player), copy, { player.UserId })
	end)
	if not ok then
		warn("[Fang & Flint] save failed for", player.Name, err)
	else
		st.dirty = false
		if submitScores then submitScores(player, st) end
	end
end

---------------------------------------------------------------- helpers
local function codexCount(p)
	local n = 0
	for id in pairs(p.codex) do
		if Config.Units[id] then n += 1 end
	end
	return n
end

local function mults(st)
	return Config.Multipliers(st.profile.upgrades, st.profile.rebirths, codexCount(st.profile))
end

-- max health = upgrades/rebirths + a bonus from every equipped unit
local function maxHp(st)
	local hp = mults(st).health
	for _, uid in ipairs(st.profile.equipped) do
		for _, u in ipairs(st.profile.units) do
			if u.uid == uid then hp += Config.UnitHealth(u.id, u.tier) break end
		end
	end
	return hp
end

local function findUnit(profile, uid)
	for i, u in ipairs(profile.units) do
		if u.uid == uid then return u, i end
	end
	return nil
end

local function isEquipped(profile, uid)
	for i, e in ipairs(profile.equipped) do
		if e == uid then return true, i end
	end
	return false
end

local function cleanEquipped(st)
	local p = st.profile
	local slots = mults(st).slots
	local clean, seen = {}, {}
	for _, uid in ipairs(p.equipped) do
		if not seen[uid] and findUnit(p, uid) and #clean < slots then
			table.insert(clean, uid)
			seen[uid] = true
		end
	end
	p.equipped = clean
end

local function teamPower(st)
	local m = mults(st)
	local total = 0
	for _, uid in ipairs(st.profile.equipped) do
		local u = findUnit(st.profile, uid)
		if u then total += Config.UnitPower(u.id, m.damage, u.tier) end
	end
	return math.floor(total)
end

local function today()
	return math.floor(os.time() / 86400)
end

local function highestZoneReward(p)
	local best = Config.Zones[1].reward
	for _, z in ipairs(Config.Zones) do
		if p.unlocked[z.id] then best = z.reward end
	end
	return best
end

local function ensureQuests(p)
	local day = today()
	if p.quests and p.quests.day == day and #p.quests.list == 3 then return end
	local rng = Random.new(day)
	local pool = {}
	for id in pairs(Config.Quests) do table.insert(pool, id) end
	table.sort(pool)
	local list = {}
	for _ = 1, 3 do
		local idx = rng:NextInteger(1, #pool)
		table.insert(list, { id = table.remove(pool, idx), progress = 0, claimed = false })
	end
	p.quests = { day = day, list = list }
end

local function questView(st)
	local p = st.profile
	ensureQuests(p)
	local zr = highestZoneReward(p)
	local out = {}
	for i, q in ipairs(p.quests.list) do
		local def = Config.Quests[q.id]
		out[i] = {
			id = q.id, name = def.name, desc = string.format(def.desc, def.target),
			progress = math.min(q.progress, def.target), target = def.target,
			claimed = q.claimed, reward = math.floor(zr * def.mult),
		}
	end
	local d = p.daily
	local day = today()
	local ready = d.last ~= day
	local nextStreak = d.streak
	if ready then nextStreak = (d.last == day - 1) and d.streak + 1 or 1 end
	return out, { ready = ready, streak = d.streak, nextStreak = nextStreak, reward = Config.DailyReward(nextStreak, zr) }
end

local function goalStat(p, stat)
	if stat == "summons" then return p.summons
	elseif stat == "kills" then return p.kills
	elseif stat == "rebirths" then return p.rebirths
	elseif stat == "codex" then return codexCount(p)
	elseif stat == "upgradeLevels" then
		local n = 0
		for _, v in pairs(p.upgrades) do n += v end
		return n
	elseif stat == "maxWave" then
		local m = 0
		for _, v in pairs(p.bestWave) do m = math.max(m, v) end
		return m
	elseif stat == "maxTier" then
		local m = 0
		for _, u in ipairs(p.units) do m = math.max(m, u.tier or 0) end
		return m
	elseif stat == "zones" then
		local n = 0
		for _ in pairs(p.unlocked) do n += 1 end
		return n
	elseif stat == "bestRarity" then
		local m = 0
		for _, u in ipairs(p.units) do m = math.max(m, Config.Rarities[Config.Units[u.id].rarity].order) end
		return m
	end
	return 0
end

local function goalView(p)
	local zr = highestZoneReward(p)
	local out = {}
	for _, g in ipairs(Config.Goals) do
		table.insert(out, {
			id = g.id, name = g.name, desc = g.desc, target = g.target, stat = g.stat,
			progress = math.min(g.target, goalStat(p, g.stat)),
			reward = math.floor(zr * g.mult), claimed = p.goalsClaimed[g.id] == true,
		})
	end
	return out
end

local function pushGoals(player, st, force)
	local now = os.clock()
	if not force and st.goalPushAt and now - st.goalPushAt < 1.5 then return end
	st.goalPushAt = now
	EventRE:FireClient(player, "Goals", goalView(st.profile))
end

local function pushQuests(player, st)
	local q, d = questView(st)
	EventRE:FireClient(player, "Quests", q, d)
end

local function addProgress(player, st, kind, n)
	local p = st.profile
	ensureQuests(p)
	local changed = false
	for _, q in ipairs(p.quests.list) do
		if q.id == kind and not q.claimed then
			local target = Config.Quests[kind].target
			if q.progress < target then
				q.progress = math.min(target, q.progress + (n or 1))
				changed = true
			end
		end
	end
	if changed then
		st.dirty = true
		pushQuests(player, st)
	end
end

local function clientData(st)
	local p = st.profile
	local quests, daily = questView(st)
	return {
		quests = quests,
		daily = daily,
		goals = goalView(p),
		introSeen = p.introSeen or p.summons > 0 or p.kills > 0,
		freeAt = p.freeAt or 0,
		boostUntil = p.boostUntil or 0,
		passXp = p.passXp or 0,
		passPremium = p.passPremium == true,
		instantRoll = p.instantRoll == true,
		autoRoll = p.autoRoll == true,
		autoSell = p.autoSell,
		passFree = p.passFree,
		passPrem = p.passPrem,
		passZr = highestZoneReward(p),
		rebirths = p.rebirths,
		rebirthCost = Config.RebirthCost(p.rebirths),
		codex = p.codex,
		codexClaimed = p.codexClaimed,
		codexCount = codexCount(p),
		codexReward = (function()
			local out, zr = {}, highestZoneReward(p)
			for r, m in pairs(Config.CodexRewardMult) do out[r] = math.floor(zr * m) end
			return out
		end)(),
		cash = p.cash,
		units = p.units,
		equipped = p.equipped,
		upgrades = p.upgrades,
		unlocked = p.unlocked,
		rollers = p.rollers,
		rollerTwo = p.rollerTwo,
		bestWave = p.bestWave,
		summons = p.summons,
		power = teamPower(st),
		slots = mults(st).slots,
		canSave = st.canSave,
	}
end

local function pushData(player)
	local st = states[player]
	if st then EventRE:FireClient(player, "Data", clientData(st)) end
end

local function toast(player, text, color)
	EventRE:FireClient(player, "Toast", text, color)
end

local function setLeaderstats(player, st)
	local ls = player:FindFirstChild("leaderstats")
	if not ls then return end
	ls.Flint.Value = math.floor(st.profile.cash)
	local pw = teamPower(st)
	ls.Power.Value = pw
	if pw > (st.profile.bestPower or 0) then
		st.profile.bestPower = pw
		st.dirty = true
	end
	if ls:FindFirstChild("Rebirths") then ls.Rebirths.Value = st.profile.rebirths end
end

submitScores = function(player, st)
	st.submitted = st.submitted or {}
	for name, ods in pairs(lbStores) do
		local value = math.floor(name == "Power" and (st.profile.bestPower or 0) or st.profile.rebirths)
		if value > 0 and st.submitted[name] ~= value then
			local ok, err = pcall(function()
				ods:SetAsync(tostring(player.UserId), value)
			end)
			if ok then
				st.submitted[name] = value
			else
				warn("[Fang & Flint] leaderboard submit failed:", err)
			end
		end
	end
end

local nameCache = {}
local function nameOf(userId)
	if nameCache[userId] then return nameCache[userId] end
	local ok, n = pcall(function()
		return Players:GetNameFromUserIdAsync(userId)
	end)
	nameCache[userId] = ok and n or ("Player" .. userId)
	return nameCache[userId]
end

local lbCache = {}
local function fetchBoard(board)
	local ods = lbStores[board]
	if not ods then return nil end
	local c = lbCache[board]
	if c and os.clock() - c.t < 60 then return c.rows end
	local ok, page = pcall(function()
		return ods:GetSortedAsync(false, 20):GetCurrentPage()
	end)
	if not ok then
		warn("[Fang & Flint] leaderboard fetch failed:", page)
		return nil
	end
	local rows = {}
	for i, e in ipairs(page) do
		local uid = tonumber(e.key)
		table.insert(rows, { rank = i, userId = uid, name = nameOf(uid), value = e.value })
	end
	lbCache[board] = { t = os.clock(), rows = rows }
	return rows
end

local function addCash(player, st, amount)
	st.profile.cash += amount
	st.dirty = true
	EventRE:FireClient(player, "Cash", st.profile.cash, amount)
	setLeaderstats(player, st)
end

local function getRoot(player)
	local char = player.Character
	if not char then return nil end
	local hum = char:FindFirstChildOfClass("Humanoid")
	local root = char:FindFirstChild("HumanoidRootPart")
	if not hum or not root or hum.Health <= 0 then return nil end
	return root, hum
end

local function groundY(root, hum)
	return root.Position.Y - (hum.HipHeight + root.Size.Y / 2)
end

---------------------------------------------------------------- team models
local function clearTeam(st)
	for _, u in ipairs(st.team) do
		if u.model then u.model:Destroy() end
	end
	st.team = {}
end

local function rebuildTeam(player)
	local st = states[player]
	if not st then return end
	clearTeam(st)
	cleanEquipped(st)
	do -- equipped units change max health: keep the same fraction of it
		local _, hum = getRoot(player)
		if hum and hum.Health > 0 then
			local frac = hum.Health / math.max(1, hum.MaxHealth)
			local hp = maxHp(st)
			hum.MaxHealth = hp
			hum.Health = hp * frac
		end
	end
	local root = getRoot(player)
	for i, uid in ipairs(st.profile.equipped) do
		local unit = findUnit(st.profile, uid)
		if unit then
			local cfg = Config.Units[unit.id]
			local model = Models.Unit(unit.id, cfg, uid)
			model.Name = player.Name .. "_" .. cfg.name
			local start = root and root.CFrame * CFrame.new(0, -3, 6) or CFrame.new(World.LobbySpawn)
			model:PivotTo(start)
			model.Parent = unitFolder
			table.insert(st.team, { uid = uid, id = unit.id, cfg = cfg, model = model, cf = start, cd = math.random() * 0.8, index = i, tier = unit.tier or 0 })
		end
	end
	setLeaderstats(player, st)
end

local function formationOffset(i)
	local row = math.floor((i - 1) / 5)
	local col = (i - 1) % 5
	local r = 8 + row * 6
	local a = (col - 2) * 0.5
	return Vector3.new(math.sin(a) * r, 0, math.cos(a) * r)
end

---------------------------------------------------------------- waves / enemies
local function clearEnemies(st)
	for _, e in ipairs(st.enemies) do
		if e.model then e.model:Destroy() end
	end
	st.enemies = {}
	st.waveActive = false
	st.waveToken += 1
end

local function waveInfo(player, st)
	local zone = st.zone and Config.GetZone(st.zone)
	if not zone then
		EventRE:FireClient(player, "Wave", nil)
		return
	end
	local alive = 0
	for _, e in ipairs(st.enemies) do
		if e.hp > 0 then alive += 1 end
	end
	EventRE:FireClient(player, "Wave", {
		zone = zone.name,
		wave = st.wave,
		alive = alive,
		total = st.waveTotal or alive,
		boss = (st.wave % Config.BossEvery == 0),
		best = st.profile.bestWave[zone.id] or 0,
	})
end

local spawnWave -- forward
local enterStage -- forward
local addPassXp -- forward (defined below the wave code)

local function leaveZone(player, st, silent)
	clearEnemies(st)
	st.zone = nil
	st.wave = 1
	if not silent then waveInfo(player, st) end
end

enterStage = function(player, st, zoneId)
	leaveZone(player, st, true)
	st.zone = zoneId
	st.zoneGrace = os.clock() + 3
	st.wave = 1
	local token = st.waveToken
	task.delay(1.5, function()
		if states[player] == st and st.zone == zoneId and st.waveToken == token then
			spawnWave(player, st)
		end
	end)
	waveInfo(player, st)
end

spawnWave = function(player, st)
	local zone, index = Config.GetZone(st.zone)
	if not zone then return end
	clearEnemies(st)
	local wave = st.wave
	local isBoss = wave % Config.BossEvery == 0
	local hp = zone.hp * Config.WaveHpGrowth ^ (wave - 1)
	local dmg = zone.dmg * 1.07 ^ (wave - 1)
	local reward = zone.reward * Config.WaveRewardGrowth ^ (wave - 1)
	local center = World.ZoneCenter(index)
	local list = {}
	if isBoss then
		table.insert(list, { name = "Alpha " .. zone.enemies[2], hp = hp * 10, dmg = dmg * 2.5, reward = reward * 12, scale = 2.4, boss = true, speed = 9 })
		for _ = 1, 2 do
			table.insert(list, { name = zone.enemies[1], hp = hp, dmg = dmg, reward = reward, scale = 1, speed = 13 })
		end
	else
		local count = math.min(6 + math.floor(wave / 3), 10)
		for k = 1, count do
			local tough = (k % 3 == 0)
			table.insert(list, {
				name = tough and zone.enemies[2] or zone.enemies[1],
				hp = tough and hp * 1.8 or hp,
				dmg = dmg,
				reward = tough and reward * 1.8 or reward,
				scale = tough and 1.35 or 1,
				speed = tough and 10 or 14,
			})
		end
		-- one big brute every round: lots of health and a hard hit, pays well
		table.insert(list, { name = "Great " .. zone.enemies[2], hp = hp * 6, dmg = dmg * 1.8, reward = reward * 6, scale = 1.9, speed = 9 })
	end
	local ringBase = math.random() * math.pi * 2
	for k, info in ipairs(list) do
		info.ang = ringBase + (k - 1) * (math.pi * 2 / #list)
		local pos = center + Vector3.new(math.random(-60, 60), 0, math.random(10, 70))
		local model = Models.Enemy(info.name, zone.enemyColor, info.scale, info.boss)
		local cf = CFrame.lookAt(pos, pos + Vector3.new(0, 0, -1))
		model:PivotTo(cf)
		model.Parent = enemyFolder
		table.insert(st.enemies, {
			model = model, cf = cf, hp = info.hp, maxHp = info.hp, dmg = info.dmg,
			reward = info.reward, speed = info.speed, atk = 0, scale = info.scale, boss = info.boss, ang = info.ang,
		})
	end
	st.waveTotal = #list
	st.waveActive = true
	EventRE:FireClient(player, "Banner", isBoss and ("BOSS WAVE " .. wave) or ("Wave " .. wave), isBoss)
	waveInfo(player, st)
end

local function waveCleared(player, st)
	st.waveActive = false
	local zone = Config.GetZone(st.zone)
	if not zone then return end
	addProgress(player, st, "Waves")
	addPassXp(player, st, Config.PassXp.Wave)
	local firstClear = (st.profile.bestWave[zone.id] or 0) < 1
	if st.wave > (st.profile.bestWave[zone.id] or 0) then
		st.profile.bestWave[zone.id] = st.wave
		st.dirty = true
	end
	if firstClear then
		local _, zi = Config.GetZone(zone.id)
		local nxt = Config.Zones[zi + 1]
		if nxt then
			st.profile.unlocked[nxt.id] = true
			toast(player, zone.name .. " cleared! The gate to " .. nxt.name .. " is open - walk forward!", Color3.fromRGB(150, 255, 170))
			EventRE:FireClient(player, "Banner", "GATE OPEN!", true)
		else
			toast(player, zone.name .. " cleared! You beat the last stage!", Color3.fromRGB(150, 255, 170))
		end
		pushData(player)
	end
	st.wave += 1
	pushGoals(player, st, true)
	waveInfo(player, st)
	local token = st.waveToken
	task.delay(2.5, function()
		if states[player] == st and st.zone == zone.id and st.waveToken == token then
			spawnWave(player, st)
		end
	end)
end

local function updateHpBar(e)
	local bb = e.model:FindFirstChild("HP")
	local fill = bb and bb:FindFirstChild("Back") and bb.Back:FindFirstChild("Fill")
	if fill then
		fill.Size = UDim2.new(math.clamp(e.hp / e.maxHp, 0, 1), 0, 1, 0)
	end
end

addPassXp = function(player, st, n)
	local p = st.profile
	local before = Config.PassTier(p.passXp or 0)
	p.passXp = (p.passXp or 0) + n
	st.dirty = true
	EventRE:FireClient(player, "Pass", p.passXp)
	if Config.PassTier(p.passXp) > before then
		toast(player, "Battle Pass tier " .. Config.PassTier(p.passXp) .. " reached!", Color3.fromRGB(255, 220, 110))
	end
end

local function killEnemy(player, st, e)
	local m = mults(st)
	local boost = os.time() < (st.profile.boostUntil or 0) and Config.BoostMult or 1
	local amount = math.max(1, math.floor(e.reward * m.cash * boost))
	addCash(player, st, amount)
	st.profile.kills += 1
	addPassXp(player, st, e.boss and Config.PassXp.Boss or Config.PassXp.Kill)
	addProgress(player, st, "Kill")
	pushGoals(player, st)
	if e.boss then addProgress(player, st, "Boss") end
	EventRE:FireClient(player, "Pop", e.cf.Position + Vector3.new(0, 4 * e.scale, 0), amount)
	local model = e.model
	e.model = nil
	for _, d in ipairs(model:GetDescendants()) do
		if d:IsA("BasePart") then
			TweenService:Create(d, TweenInfo.new(0.35), { Transparency = 1, Size = d.Size * 0.4 }):Play()
		elseif d:IsA("BillboardGui") then
			d.Enabled = false
		end
	end
	Debris:AddItem(model, 0.4)
end

local function tracer(fromPos, toPos, color)
	local p = Instance.new("Part")
	p.Name = "Shot"
	p.Size = Vector3.new(0.6, 0.6, 0.6)
	p.Shape = Enum.PartType.Ball
	p.Material = Enum.Material.Neon
	p.Color = color
	p.Anchored = true
	p.CanCollide = false
	p.CanQuery = false
	p.CanTouch = false
	p.CFrame = CFrame.new(fromPos)
	p.Parent = enemyFolder
	TweenService:Create(p, TweenInfo.new(0.14, Enum.EasingStyle.Linear), { CFrame = CFrame.new(toPos) }):Play()
	Debris:AddItem(p, 0.16)
end

local function damageEnemy(player, st, e, hit)
	e.hp -= hit
	EventRE:FireClient(player, "Dmg", e.cf.Position + Vector3.new(0, 5 * e.scale, 0), hit)
	if e.hp <= 0 then
		killEnemy(player, st, e)
		waveInfo(player, st)
	else
		updateHpBar(e)
	end
end

---------------------------------------------------------------- per-frame simulation
local TICK = 1 / 20
local acc = 0
RunService.Heartbeat:Connect(function(dt)
	acc += dt
	if acc < TICK then return end
	local step = acc
	acc = 0
	local now = os.clock()
	for player, st in pairs(states) do
		local root, hum = getRoot(player)
		if root then
			local gy = groundY(root, hum)
			local m = mults(st)

			-- hallway: which stage are we in, and are we allowed to be there?
			do
				local pos = root.Position
				local idx = (math.abs(pos.X) < 100 and pos.Y > -30 and pos.Y < 80) and Config.ZoneIndexAtZ(pos.Z) or nil
				if idx then
					-- gate guard: never let anyone past a gate that is still shut (the barrier is also solid)
					for g = 1, idx - 1 do
						if not Config.GateOpen(st.profile.bestWave, st.profile.unlocked, g) then
							local gz = Config.ZoneCenterZ(g) + Config.GateOffset
							root.CFrame = CFrame.new(pos.X, pos.Y + 1, gz - 8)
							toast(player, "Defeat everything in " .. Config.Zones[g].name .. " to open the gate!", Color3.fromRGB(255, 150, 110))
							idx = g
							break
						end
					end
					local z = Config.Zones[idx]
					if z and st.zone ~= z.id and now > (st.zoneGrace or 0) then
						enterStage(player, st, z.id)
					end
				elseif st.zone and now > (st.zoneGrace or 0) then
					leaveZone(player, st)
				end
			end

			-- enemies chase the player
			for _, e in ipairs(st.enemies) do
				if e.model and e.hp > 0 then
					local pos = e.cf.Position
					local target = Vector3.new(root.Position.X, gy, root.Position.Z)
					local reach = 4 + 2.5 * e.scale
					-- each enemy aims for its own spot on a ring around the player so they surround instead of stacking
					local ang = e.ang or 0
					local slot = Vector3.new(target.X + math.cos(ang) * reach * 0.9, gy, target.Z + math.sin(ang) * reach * 0.9)
					local delta = Vector3.new(slot.X - pos.X, 0, slot.Z - pos.Z)
					local slotDist = delta.Magnitude
					local dist = Vector3.new(target.X - pos.X, 0, target.Z - pos.Z).Magnitude
					local eMoving = slotDist > 1.2 and dist > reach * 0.6
					if eMoving then
						local move = delta.Unit * math.min(slotDist, e.speed * step)
						pos = Vector3.new(pos.X + move.X, gy, pos.Z + move.Z)
					else
						pos = Vector3.new(pos.X, gy, pos.Z)
						e.atk -= step
						if e.atk <= 0 then
							e.atk = 1
							e.atkT = 0
							hum:TakeDamage(e.dmg)
						end
					end
					if e.atkT then
						e.atkT += step / 0.35
						if e.atkT >= 1 then e.atkT = nil end
					end
					if dist > 0.1 then
						e.cf = CFrame.lookAt(pos, Vector3.new(target.X, gy, target.Z))
					else
						e.cf = CFrame.new(pos) * e.cf.Rotation
					end
					Models.Animate(e.model, e.cf, now, eMoving, e.atkT, e.scale * 3)
				end
			end

			-- team follows and fights
			local facing = root.CFrame.LookVector
			facing = Vector3.new(facing.X, 0, facing.Z)
			if facing.Magnitude < 0.01 then facing = Vector3.new(0, 0, -1) end
			facing = facing.Unit
			local basis = CFrame.lookAt(Vector3.new(root.Position.X, gy, root.Position.Z), Vector3.new(root.Position.X, gy, root.Position.Z) + facing)
			for _, u in ipairs(st.team) do
				if u.model and u.model.Parent then
					local goal = (basis * CFrame.new(formationOffset(u.index))).Position
					local cur = u.cf.Position
					local alpha = math.clamp(step * 7, 0, 1)
					local newPos = cur:Lerp(goal, alpha)
					if (goal - cur).Magnitude > 80 then newPos = goal end
					local bob = 0
					if u.cfg.flies then
						bob = math.sin(now * 2 + u.index) * 0.6
					elseif (goal - cur).Magnitude > 1.5 then
						bob = math.abs(math.sin(now * 9 + u.index)) * 0.35
					end
					newPos = Vector3.new(newPos.X, gy + bob, newPos.Z)

					-- find target
					local best, bestDist = nil, u.cfg.range
					if st.waveActive then
						for _, e in ipairs(st.enemies) do
							if e.model and e.hp > 0 then
								local d = (e.cf.Position - newPos).Magnitude
								if d < bestDist then
									best, bestDist = e, d
								end
							end
						end
					end
					local lookAt = newPos + facing
					if best then
						local tp = best.cf.Position
						lookAt = Vector3.new(tp.X, newPos.Y, tp.Z)
					end
					if (lookAt - newPos).Magnitude > 0.05 then
						u.cf = CFrame.lookAt(newPos, lookAt)
					else
						u.cf = CFrame.new(newPos) * u.cf.Rotation
					end
					if u.atkT then
						u.atkT += step / 0.32
						if u.atkT >= 1 then u.atkT = nil end
					end
					Models.Animate(u.model, u.cf, now, (goal - cur).Magnitude > 1.5, u.atkT, u.index * 1.7)

					u.cd -= step
					if best and u.cd <= 0 then
						u.cd = 1 / u.cfg.rate
						local hit = u.cfg.power * m.damage * Config.TierMult(u.tier)
						u.atkT = 0
						Models.Projectile(enemyFolder, Models.AttackStyle(u.id, u.cfg),
							newPos + Vector3.new(0, 3 * u.cfg.scale + (u.cfg.flies and 4 or 0), 0) + u.cf.LookVector * (u.cfg.scale * 1.2),
							best.cf.Position + Vector3.new(0, 2 * best.scale, 0), u.cfg.accent, u.cfg.scale)
						damageEnemy(player, st, best, hit)
					end
				end
			end

			-- wave cleared?
			if st.waveActive then
				local anyAlive = false
				for _, e in ipairs(st.enemies) do
					if e.model and e.hp > 0 then anyAlive = true break end
				end
				if not anyAlive then
					waveCleared(player, st)
				end
			end
		end
	end
end)

---------------------------------------------------------------- actions
-- minOrder (optional) restricts the roll to that rarity order or better: used for the new-player and "pity" guarantees
local function rollUnit(shrine, luck, minOrder)
	local odds, total = Config.ShrineOdds(shrine, luck)
	if minOrder then
		local kept, t = {}, 0
		for _, e in ipairs(odds) do
			if Config.Rarities[Config.Units[e.id].rarity].order >= minOrder then
				table.insert(kept, e)
				t += e.weight
			end
		end
		if #kept > 0 then odds, total = kept, t end
	end
	local r = math.random() * total
	for _, e in ipairs(odds) do
		r -= e.weight
		if r <= 0 then return e.id end
	end
	return odds[#odds].id
end

-- early guarantees (roll #3 is Uncommon+, roll #8 is Rare+) and a "pity" rule: never more than PITY_AT rolls in a row without a Rare+
local PITY_AT = 30
local function guaranteeFor(p)
	local n = p.summons + 1
	if n == 8 then return 3 end
	if n == 3 then return 2 end
	if (p.pity or 0) >= PITY_AT - 1 then return 3 end
	return nil
end

local MAX_UNITS = 300

local function teleport(player, pos, lookAt)
	local char = player.Character
	if not char then return end
	if lookAt then
		char:PivotTo(CFrame.lookAt(pos, Vector3.new(lookAt.X, pos.Y, lookAt.Z)))
	else
		char:PivotTo(CFrame.new(pos))
	end
	EventRE:FireClient(player, "Teleported", lookAt and Vector3.new(lookAt.X, pos.Y, lookAt.Z) or nil)
end

local Actions = {}

-- hands the chosen units to the player (equip, index, goals); used by buying an offer and by the free roll
local function deliver(player, st, shrine, ids)
	local p = st.profile
	local results = {}
	local slots = mults(st).slots
	local changedTeam = false
	local newFound, newRarities = 0, {}
	for _, id in ipairs(ids) do
		local uid = p.nextUid
		p.nextUid += 1
		table.insert(p.units, { uid = uid, id = id, tier = 0 })
		table.insert(results, { uid = uid, id = id, tier = 0 })
		if not p.codex[id] then
			p.codex[id] = true
			newFound += 1
			newRarities[Config.Units[id].rarity] = true
		end
		p.summons += 1
		if #p.equipped < slots then
			table.insert(p.equipped, uid)
			changedTeam = true
		else
			local weakIdx, weakPow
			for i, eq in ipairs(p.equipped) do
				local eu = findUnit(p, eq)
				local pw = eu and Config.UnitPower(eu.id, 1, eu.tier) or -1
				if not weakPow or pw < weakPow then weakIdx, weakPow = i, pw end
			end
			if weakIdx and Config.UnitPower(id, 1, 0) > weakPow then
				p.equipped[weakIdx] = uid
				changedTeam = true
			end
		end
	end
	st.dirty = true
	if newFound > 0 then
		toast(player, "Index: " .. newFound .. " new discover" .. (newFound == 1 and "y" or "ies") .. "! +" .. math.floor(newFound * Config.CodexDamage * 100) .. "% damage", Color3.fromRGB(190, 230, 255))
		for r in pairs(newRarities) do
			local complete = true
			for _, uid in ipairs(Config.UnitsOfRarity(r)) do
				if not p.codex[uid] then complete = false break end
			end
			if complete and not p.codexClaimed[r] then
				toast(player, "Codex set complete: " .. r .. "! Open the Index to claim your reward.", Config.Rarities[r].color)
			end
		end
	end
	addProgress(player, st, "Summon", #ids)
	if changedTeam then rebuildTeam(player) end
	setLeaderstats(player, st)
	pushData(player)
	return results
end

-- only the free roll uses this now (the lever rolls offers; you buy the soldier you like)
function Actions.Summon(player, st, shrineId, count, free)
	if not free then return { ok = false, msg = "Pull the lever at the Roller!" } end
	local shrine = Config.GetShrine(shrineId)
	if not shrine then return { ok = false, msg = "Unknown roller" } end
	local p = st.profile
	if #p.units + 1 > MAX_UNITS then return { ok = false, msg = "Unit storage is full! Sell some units." } end
	local id = rollUnit(shrine, mults(st).luck, guaranteeFor(p))
	if Config.Rarities[Config.Units[id].rarity].order >= 3 then p.pity = 0 else p.pity = (p.pity or 0) + 1 end
	local results = deliver(player, st, shrine, { id })
	EventRE:FireClient(player, "Summoned", results, shrine.id)
	return { ok = true }
end

-- the lever: rolls a soldier for each roller you own (free). They stand on the pedestals; buy the ones you like or pull again.
function Actions.Roll(player, st)
	local p = st.profile
	if st.rollLock and os.clock() < st.rollLock then return { ok = false, msg = "Wait for the roll to finish!" } end
	local shrine = Config.Shrines[1]
	local luck = mults(st).luck
	local offers = {}
	for i = 1, (p.rollerTwo and 2 or 1) do
		local id = rollUnit(shrine, luck, guaranteeFor(p))
		if Config.Rarities[Config.Units[id].rarity].order >= 3 then p.pity = 0 else p.pity = (p.pity or 0) + 1 end
		p.rolled = (p.rolled or 0) + 1
		offers[i] = { id = id, price = Config.OfferPrice(id) }
	end
	st.offers = offers
	local fast = p.instantRoll or (st.autoOn and p.autoRoll)
	st.rollLock = os.clock() + (fast and 0.35 or 2.3)
	st.dirty = true
	EventRE:FireClient(player, "Offers", offers, fast and true or false)
	return { ok = true }
end

function Actions.BuyOffer(player, st, slot)
	local p = st.profile
	local offer = st.offers and st.offers[slot]
	if not offer then return { ok = false, msg = "Pull the lever to roll a soldier first!" } end
	if st.rollLock and os.clock() < st.rollLock then return { ok = false, msg = "Wait for the roll to finish!" } end
	if p.cash < offer.price then return { ok = false, msg = "Need " .. Config.Format(offer.price - p.cash) .. " more " .. Config.CurrencyName } end
	if #p.units + 1 > MAX_UNITS then return { ok = false, msg = "Unit storage is full! Sell some units." } end
	p.cash -= offer.price
	st.offers[slot] = nil
	local results = deliver(player, st, Config.Shrines[1], { offer.id })
	EventRE:FireClient(player, "Offers", { [slot] = false }, true)
	local cfg = Config.Units[offer.id]
	toast(player, "Added " .. cfg.name .. " to your army!", Config.Rarities[cfg.rarity].color)
	return { ok = true }
end

-- a free Ember roll every Config.FreeRollCooldown seconds
function Actions.FreeRoll(player, st)
	local p = st.profile
	local now = os.time()
	if now < (p.freeAt or 0) then return { ok = false, msg = "Free roll in " .. ((p.freeAt or 0) - now) .. "s" } end
	local prev = p.freeAt
	p.freeAt = now + Config.FreeRollCooldown
	local res = Actions.Summon(player, st, "Ember", 1, true)
	if not res.ok then p.freeAt = prev end
	st.dirty = true
	pushData(player)
	return res
end

-- the player fights too: a thrown spear at the nearest foe (cooldown 0.4s)
function Actions.Attack(player, st)
	local now = os.clock()
	if now - (st.lastHit or 0) < 0.38 then return { ok = false } end
	if not st.zone or not st.waveActive then return { ok = false } end
	local root = getRoot(player)
	if not root then return { ok = false } end
	local best, bestD = nil, 90
	for _, e in ipairs(st.enemies) do
		if e.model and e.hp > 0 then
			local d = (e.cf.Position - root.Position).Magnitude
			if d < bestD then best, bestD = e, d end
		end
	end
	if not best then return { ok = false } end
	st.lastHit = now
	local hit = math.max(3, teamPower(st) * 0.25)
	local crit = math.random() < 0.15
	if crit then hit *= 2.5 end
	Models.Projectile(enemyFolder, "heroSpear", root.Position + Vector3.new(0, 1.5, 0) + root.CFrame.LookVector * 2,
		best.cf.Position + Vector3.new(0, 2 * best.scale, 0), crit and Color3.fromRGB(255, 120, 60) or Color3.fromRGB(255, 214, 110), 1.5)
	damageEnemy(player, st, best, hit)
	return { ok = true, crit = crit }
end

function Actions.Equip(player, st, uid)
	uid = tonumber(uid)
	local p = st.profile
	if not uid or not findUnit(p, uid) then return { ok = false } end
	local eq, idx = isEquipped(p, uid)
	if eq then
		table.remove(p.equipped, idx)
	else
		if #p.equipped >= mults(st).slots then
			return { ok = false, msg = "Team is full - buy Team Slots in Upgrades, or unequip a unit" }
		end
		table.insert(p.equipped, uid)
	end
	st.dirty = true
	rebuildTeam(player)
	pushData(player)
	return { ok = true }
end

function Actions.EquipBest(player, st)
	local p = st.profile
	local m = mults(st)
	local sorted = table.clone(p.units)
	table.sort(sorted, function(a, b)
		return Config.UnitPower(a.id, 1, a.tier) > Config.UnitPower(b.id, 1, b.tier)
	end)
	p.equipped = {}
	for i = 1, math.min(m.slots, #sorted) do
		table.insert(p.equipped, sorted[i].uid)
	end
	st.dirty = true
	rebuildTeam(player)
	pushData(player)
	return { ok = true }
end

function Actions.Release(player, st, uid)
	uid = tonumber(uid)
	local p = st.profile
	local unit, idx = findUnit(p, uid)
	if not unit then return { ok = false } end
	if isEquipped(p, uid) then return { ok = false, msg = "Unequip it first" } end
	local value = Config.Rarities[Config.Units[unit.id].rarity].sell
	table.remove(p.units, idx)
	addCash(player, st, value)
	pushData(player)
	return { ok = true, msg = "Sold for " .. Config.Format(value) .. " " .. Config.CurrencyName }
end

function Actions.ReleaseCommons(player, st)
	local p = st.profile
	local keep, total, n = {}, 0, 0
	for _, u in ipairs(p.units) do
		local cfg = Config.Units[u.id]
		if cfg.rarity == "Common" and (u.tier or 0) == 0 and not isEquipped(p, u.uid) then
			total += Config.Rarities.Common.sell
			n += 1
		else
			table.insert(keep, u)
		end
	end
	if n == 0 then return { ok = false, msg = "No spare Commons to sell" } end
	p.units = keep
	addCash(player, st, total)
	pushData(player)
	return { ok = true, msg = "Sold " .. n .. " Commons for " .. Config.Format(total) }
end

local function fuseOnce(st, unitId, tier)
	local p = st.profile
	local matches = {}
	for _, u in ipairs(p.units) do
		if u.id == unitId and (u.tier or 0) == tier then table.insert(matches, u) end
	end
	if #matches < Config.FuseCount then return false end
	table.sort(matches, function(a, b)
		local ea, eb = isEquipped(p, a.uid) and 1 or 0, isEquipped(p, b.uid) and 1 or 0
		if ea ~= eb then return ea < eb end
		return a.uid < b.uid
	end)
	local wasEquipped = false
	for i = 1, Config.FuseCount do
		local u = matches[i]
		local eq, eqIdx = isEquipped(p, u.uid)
		if eq then
			table.remove(p.equipped, eqIdx)
			wasEquipped = true
		end
		local _, idx = findUnit(p, u.uid)
		table.remove(p.units, idx)
	end
	local uid = p.nextUid
	p.nextUid += 1
	table.insert(p.units, { uid = uid, id = unitId, tier = tier + 1 })
	if wasEquipped then table.insert(p.equipped, uid) end
	return { uid = uid, id = unitId, tier = tier + 1 }
end

function Actions.FuseAll(player, st)
	local made = {}
	for tier = 0, Config.MaxTier - 1 do
		for id in pairs(Config.Units) do
			while true do
				local r = fuseOnce(st, id, tier)
				if not r then break end
				table.insert(made, r)
			end
		end
	end
	if #made == 0 then
		return { ok = false, msg = "Need " .. Config.FuseCount .. " matching units to merge" }
	end
	st.dirty = true
	cleanEquipped(st)
	rebuildTeam(player)
	pushData(player)
	-- show the best few results
	table.sort(made, function(a, b)
		return Config.UnitPower(a.id, 1, a.tier) > Config.UnitPower(b.id, 1, b.tier)
	end)
	local shown = {}
	for i = 1, math.min(3, #made) do shown[i] = made[i] end
	EventRE:FireClient(player, "Summoned", shown, "Fuse")
	return { ok = true, msg = "Merged " .. #made .. " time" .. (#made > 1 and "s" or "") .. "!" }
end

function Actions.Leaderboard(player, st, board)
	if board ~= "Power" and board ~= "Rebirths" then return { ok = false } end
	if not lbStores[board] then
		return { ok = false, msg = "Leaderboards need saving to be on (publish the place and enable API access)" }
	end
	local rows = fetchBoard(board)
	if not rows then return { ok = false, msg = "Could not load the leaderboard - try again soon" } end
	return { ok = true, board = board, rows = rows }
end

function Actions.ClaimCodex(player, st, rarity)
	local p = st.profile
	if type(rarity) ~= "string" or not Config.CodexRewardMult[rarity] then return { ok = false } end
	if p.codexClaimed[rarity] then return { ok = false, msg = "Already claimed" } end
	for _, id in ipairs(Config.UnitsOfRarity(rarity)) do
		if not p.codex[id] then return { ok = false, msg = "Discover every " .. rarity .. " unit first" } end
	end
	p.codexClaimed[rarity] = true
	local reward = math.floor(highestZoneReward(p) * Config.CodexRewardMult[rarity])
	addCash(player, st, reward)
	pushData(player)
	return { ok = true, msg = rarity .. " set complete! +" .. Config.Format(reward) .. " " .. Config.CurrencyName }
end

function Actions.SeenIntro(player, st)
	st.profile.introSeen = true
	st.dirty = true
	return { ok = true }
end

function Actions.ClaimGoal(player, st, id)
	local p = st.profile
	local g
	for _, def in ipairs(Config.Goals) do
		if def.id == id then g = def end
	end
	if not g then return { ok = false } end
	if p.goalsClaimed[g.id] then return { ok = false, msg = "Already claimed" } end
	if goalStat(p, g.stat) < g.target then return { ok = false, msg = "Goal not finished yet" } end
	p.goalsClaimed[g.id] = true
	local reward = math.floor(highestZoneReward(p) * g.mult)
	addCash(player, st, reward)
	pushData(player)
	return { ok = true, msg = "Goal complete: " .. g.name .. "! +" .. Config.Format(reward) .. " " .. Config.CurrencyName }
end

function Actions.ClaimQuest(player, st, index)
	index = tonumber(index)
	local p = st.profile
	ensureQuests(p)
	local q = index and p.quests.list[index]
	if not q then return { ok = false } end
	local def = Config.Quests[q.id]
	if q.claimed then return { ok = false, msg = "Already claimed" } end
	if q.progress < def.target then return { ok = false, msg = "Quest not finished yet" } end
	q.claimed = true
	local reward = math.floor(highestZoneReward(p) * def.mult)
	addCash(player, st, reward)
	pushQuests(player, st)
	return { ok = true, msg = "Quest complete! +" .. Config.Format(reward) .. " " .. Config.CurrencyName }
end

function Actions.ClaimDaily(player, st)
	local p = st.profile
	local day = today()
	if p.daily.last == day then
		return { ok = false, msg = "Already claimed today - come back tomorrow" }
	end
	local streak = (p.daily.last == day - 1) and p.daily.streak + 1 or 1
	local reward = Config.DailyReward(streak, highestZoneReward(p))
	p.daily = { last = day, streak = streak }
	addCash(player, st, reward)
	-- also starts (or extends) a timed 2X Flint boost, shown with a countdown on the HUD
	p.boostUntil = math.max(os.time(), p.boostUntil or 0) + Config.DailyBoostSecs
	EventRE:FireClient(player, "Boost", p.boostUntil)
	pushQuests(player, st)
	return { ok = true, msg = "Daily reward! Day " .. streak .. ": +" .. Config.Format(reward) .. " " .. Config.CurrencyName .. " and 2X Flint for " .. math.floor(Config.DailyBoostSecs / 60) .. " min!" }
end

function Actions.Rebirth(player, st)
	local p = st.profile
	local cost = Config.RebirthCost(p.rebirths)
	if not cost then return { ok = false, msg = "You have reached the maximum rebirth!" } end
	if p.cash < cost then
		return { ok = false, msg = "Need " .. Config.Format(cost) .. " " .. Config.CurrencyName .. " to rebirth" }
	end
	if st.zone then Actions.Home(player, st) end
	p.rebirths += 1
	p.cash = Config.StartingCash
	p.upgrades = {}
	p.unlocked = { Fern = true }
	st.dirty = true
	cleanEquipped(st)
	local _, hum = getRoot(player)
	if hum then
		local hp = maxHp(st)
		hum.MaxHealth = hp
		hum.Health = hp
	end
	rebuildTeam(player)
	setLeaderstats(player, st)
	pushData(player)
	EventRE:FireClient(player, "Banner", "REBIRTH " .. p.rebirths .. "!", false)
	return { ok = true, msg = "Reborn! +" .. math.floor(Config.RebirthDamage * 100 * p.rebirths) .. "% damage, +" .. math.floor(Config.RebirthCash * 100 * p.rebirths) .. "% Flint" }
end

local function grantRoller(player, st, id)
	st.profile.rollers[id] = true
	st.dirty = true
	setLeaderstats(player, st)
	pushData(player)
	toast(player, Config.GetShrine(id).name .. " roller unlocked!", Color3.fromRGB(140, 230, 120))
end

function Actions.BuyRoller(player, st, id)
	if id == "Second" then
		local p = st.profile
		if p.rollerTwo then return { ok = false, msg = "You already own the second roller" } end
		if p.cash < Config.SecondRollerCost then return { ok = false, msg = "Need " .. Config.Format(Config.SecondRollerCost) .. " " .. Config.CurrencyName } end
		p.cash -= Config.SecondRollerCost
		p.rollerTwo = true
		st.dirty = true
		setLeaderstats(player, st)
		pushData(player)
		toast(player, "Second roller added! Every pull now gives you 2 units.", Color3.fromRGB(140, 230, 120))
		return { ok = true }
	end
	local shrine = Config.GetShrine(id)
	if not shrine then return { ok = false } end
	local p = st.profile
	if p.rollers[id] then return { ok = false, msg = "You already own this roller" } end
	if shrine.buyCost then
		if p.cash < shrine.buyCost then return { ok = false, msg = "Need " .. Config.Format(shrine.buyCost) .. " " .. Config.CurrencyName } end
		p.cash -= shrine.buyCost
		grantRoller(player, st, id)
		return { ok = true }
	end
	if shrine.robux then
		local productId = Config.RollerProducts[id] or 0
		if productId > 0 then
			MarketplaceService:PromptProductPurchase(player, productId)
			return { ok = true }
		end
		if RunService:IsStudio() then
			grantRoller(player, st, id) -- Studio-only test unlock until the product id is set in Config.RollerProducts
			return { ok = true, msg = "(Studio test unlock - set a product id for real Robux)" }
		end
		return { ok = false, msg = "Coming soon!" }
	end
	return { ok = false }
end

local function grantPass(player, st)
	st.profile.passPremium = true
	st.dirty = true
	pushData(player)
	toast(player, "Premium Battle Pass unlocked!", Color3.fromRGB(190, 140, 255))
end

function Actions.BuyPass(player, st)
	local p = st.profile
	if p.passPremium then return { ok = false, msg = "You already have the Premium pass" } end
	if Config.PassProduct > 0 then
		MarketplaceService:PromptProductPurchase(player, Config.PassProduct)
		return { ok = true }
	end
	if RunService:IsStudio() then
		grantPass(player, st) -- Studio-only test unlock until Config.PassProduct is set
		return { ok = true, msg = "(Studio test unlock - set Config.PassProduct for real Robux)" }
	end
	return { ok = false, msg = "Coming soon!" }
end

function Actions.SetAuto(player, st, on)
	st.autoOn = (on == true) and st.profile.autoRoll == true
	return { ok = true }
end

function Actions.SetAutoSell(player, st, rarity, on)
	local r = Config.Rarities[rarity]
	if not r or r.order > 3 then return { ok = false, msg = "Only Common, Uncommon and Rare can be auto-sold" } end
	st.profile.autoSell[rarity] = (on == true) or nil
	st.dirty = true
	pushData(player)
	return { ok = true }
end

local function grantFlag(player, st, key, text)
	st.profile[key] = true
	st.dirty = true
	pushData(player)
	toast(player, text, Color3.fromRGB(190, 140, 255))
end

function Actions.BuyInstant(player, st)
	local p = st.profile
	if p.instantRoll then return { ok = false, msg = "You already own Instant Roll" } end
	if Config.InstantProduct > 0 then
		MarketplaceService:PromptProductPurchase(player, Config.InstantProduct)
		return { ok = true }
	end
	if RunService:IsStudio() then
		grantFlag(player, st, "instantRoll", "Instant Roll unlocked!")
		return { ok = true, msg = "(Studio test unlock - set Config.InstantProduct for real Robux)" }
	end
	return { ok = false, msg = "Coming soon!" }
end

function Actions.BuyAutoRoll(player, st)
	local p = st.profile
	if p.autoRoll then return { ok = false, msg = "You already own Auto Roll" } end
	if Config.AutoProduct > 0 then
		MarketplaceService:PromptProductPurchase(player, Config.AutoProduct)
		return { ok = true }
	end
	if RunService:IsStudio() then
		grantFlag(player, st, "autoRoll", "Auto Roll unlocked!")
		return { ok = true, msg = "(Studio test unlock - set Config.AutoProduct for real Robux)" }
	end
	return { ok = false, msg = "Coming soon!" }
end

function Actions.ClaimPass(player, st, tier, track)
	local p = st.profile
	tier = math.floor(tonumber(tier) or 0)
	if tier < 1 or tier > Config.PassTiers then return { ok = false } end
	if track ~= "free" and track ~= "prem" then return { ok = false } end
	if Config.PassTier(p.passXp or 0) < tier then return { ok = false, msg = "Tier not reached yet" } end
	local key = track == "prem" and "passPrem" or "passFree"
	if track == "prem" and not p.passPremium then return { ok = false, msg = "Unlock the Premium pass first" } end
	local _, _, unitId = Config.PassReward(tier, 0, track)
	if unitId and #p.units >= MAX_UNITS then return { ok = false, msg = "Unit storage is full! Sell some units first." } end
	if p[key][tostring(tier)] then return { ok = false, msg = "Already claimed" } end
	p[key][tostring(tier)] = true
	local flint, mins, rewardUnit = Config.PassReward(tier, highestZoneReward(p), track)
	addCash(player, st, flint)
	local msg = "Tier " .. tier .. ": +" .. Config.Format(flint) .. " " .. Config.CurrencyName
	if rewardUnit then
		local uid = p.nextUid
		p.nextUid += 1
		table.insert(p.units, { uid = uid, id = rewardUnit, tier = 0 })
		p.codex[rewardUnit] = true
		if #p.equipped < mults(st).slots then
			table.insert(p.equipped, uid)
			rebuildTeam(player)
		end
		msg = msg .. " and a " .. Config.Units[rewardUnit].name .. "!"
	end
	if mins > 0 then
		p.boostUntil = math.max(os.time(), p.boostUntil or 0) + mins * 60
		EventRE:FireClient(player, "Boost", p.boostUntil)
		msg = msg .. " and 2X Flint for " .. mins .. " min!"
	end
	pushData(player)
	return { ok = true, msg = msg }
end

function Actions.Upgrade(player, st, id)
	local up = Config.GetUpgrade(id)
	if not up then return { ok = false } end
	local p = st.profile
	local level = p.upgrades[id] or 0
	if level >= up.max then return { ok = false, msg = "Maxed out!" } end
	local cost = Config.UpgradeCost(up, level)
	if p.cash < cost then return { ok = false, msg = "Not enough " .. Config.CurrencyName } end
	p.cash -= cost
	p.upgrades[id] = level + 1
	st.dirty = true
	if id == "Speed" then
		local _, hum = getRoot(player)
		if hum then hum.WalkSpeed = mults(st).speed end
	end
	if id == "Vitality" then
		local _, hum = getRoot(player)
		if hum then
			local hp = maxHp(st)
			hum.MaxHealth = hp
			hum.Health = math.min(hum.Health + 40, hp)
		end
	end
	setLeaderstats(player, st)
	pushData(player)
	return { ok = true }
end

function Actions.Unlock(player, st, zoneId)
	local zone = Config.GetZone(zoneId)
	if not zone then return { ok = false } end
	local p = st.profile
	if p.unlocked[zoneId] then return { ok = true } end
	if p.cash < zone.unlock then return { ok = false, msg = "Need " .. Config.Format(zone.unlock) .. " " .. Config.CurrencyName } end
	p.cash -= zone.unlock
	p.unlocked[zoneId] = true
	st.dirty = true
	setLeaderstats(player, st)
	pushData(player)
	return { ok = true, msg = zone.name .. " unlocked!" }
end

function Actions.Travel(player, st, zoneId)
	local zone, index = Config.GetZone(zoneId)
	if not zone then return { ok = false } end
	-- you can jump to any stage whose gate you already opened (stage 1 is always open)
	if index > 1 and not Config.GateOpen(st.profile.bestWave, st.profile.unlocked, index - 1) then
		return { ok = false, msg = "Clear " .. Config.Zones[index - 1].name .. " first to open the gate!" }
	end
	if not getRoot(player) then return { ok = false } end
	teleport(player, World.ZoneEntry(index), World.ZoneCenter(index))
	enterStage(player, st, zoneId)
	return { ok = true }
end

function Actions.Home(player, st)
	leaveZone(player, st)
	teleport(player, World.LobbySpawn, Vector3.new(0, 0, -60))
	return { ok = true }
end

function Actions.GetData(player, st)
	return { ok = true, data = clientData(st) }
end

function Actions.Odds(player, st, shrineId)
	local shrine = Config.GetShrine(shrineId)
	if not shrine then return { ok = false } end
	local odds = Config.ShrineOdds(shrine, mults(st).luck)
	return { ok = true, odds = odds }
end

local lastRequest = {}
RequestFn.OnServerInvoke = function(player, action, a, b)
	local st = states[player]
	if not st or not st.loaded then return { ok = false, msg = "Still loading..." } end
	if type(action) ~= "string" or not Actions[action] then return { ok = false } end
	local now = os.clock()
	if lastRequest[player] and now - lastRequest[player] < 0.12 then
		return { ok = false, msg = "Slow down!" }
	end
	lastRequest[player] = now
	local ok, res = pcall(Actions[action], player, st, a, b)
	if not ok then
		warn("[Fang & Flint] action error", action, res)
		return { ok = false, msg = "Something went wrong" }
	end
	return res
end

---------------------------------------------------------------- prompts in the world
for _, d in ipairs(map:GetDescendants()) do
	if d:IsA("ProximityPrompt") then
		d.Triggered:Connect(function(player)
			local st = states[player]
			if not st or not st.loaded then return end
			local res
			if d:GetAttribute("ShrineId") then
				res = Actions.Roll(player, st)
				local lever = d:GetAttribute("Lever") and d.Parent and d.Parent.Parent
				if lever and lever:IsA("Model") and not lever:GetAttribute("Busy") then
					lever:SetAttribute("Busy", true)
					local hinge, off = lever:GetAttribute("HingeCF"), lever:GetAttribute("Offset")
					local a0, a1 = lever:GetAttribute("A0"), lever:GetAttribute("A1")
					local nv = Instance.new("NumberValue")
					nv.Changed:Connect(function(t)
						lever:PivotTo(hinge * CFrame.Angles(a0 + (a1 - a0) * t, 0, 0) * off)
					end)
					-- pull all the way down (hold a beat), then spring back with a little overshoot
					local down = TweenService:Create(nv, TweenInfo.new(0.32, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { Value = 1 })
					local up = TweenService:Create(nv, TweenInfo.new(0.7, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out), { Value = 0 })
					down:Play()
					down.Completed:Connect(function()
						task.wait(0.15)
						up:Play()
						up.Completed:Connect(function()
							lever:SetAttribute("Busy", nil)
							nv:Destroy()
						end)
					end)
					task.delay(2, function() lever:SetAttribute("Busy", nil) end)
				end
			elseif d:GetAttribute("ZoneId") then
				res = Actions.Travel(player, st, d:GetAttribute("ZoneId"))
			elseif d:GetAttribute("Return") then
				res = Actions.Home(player, st)
			end
			if res and res.msg then
				toast(player, res.msg, res.ok and Color3.fromRGB(140, 230, 120) or Color3.fromRGB(255, 120, 100))
			end
		end)
	end
end

MarketplaceService.ProcessReceipt = function(info)
	local player = Players:GetPlayerByUserId(info.PlayerId)
	if not player then return Enum.ProductPurchaseDecision.NotProcessedYet end
	local st = states[player]
	if not st or not st.loaded then return Enum.ProductPurchaseDecision.NotProcessedYet end
	if Config.PassProduct > 0 and info.ProductId == Config.PassProduct then
		grantPass(player, st)
		saveProfile(player, st)
		return Enum.ProductPurchaseDecision.PurchaseGranted
	end
	if Config.InstantProduct > 0 and info.ProductId == Config.InstantProduct then
		grantFlag(player, st, "instantRoll", "Instant Roll unlocked!")
		saveProfile(player, st)
		return Enum.ProductPurchaseDecision.PurchaseGranted
	end
	if Config.AutoProduct > 0 and info.ProductId == Config.AutoProduct then
		grantFlag(player, st, "autoRoll", "Auto Roll unlocked!")
		saveProfile(player, st)
		return Enum.ProductPurchaseDecision.PurchaseGranted
	end
	for id, productId in pairs(Config.RollerProducts) do
		if productId > 0 and productId == info.ProductId then
			grantRoller(player, st, id)
			saveProfile(player, st)
			return Enum.ProductPurchaseDecision.PurchaseGranted
		end
	end
	return Enum.ProductPurchaseDecision.NotProcessedYet
end

---------------------------------------------------------------- players
local function onCharacter(player, char)
	local st = states[player]
	if not st then return end
	local hum = char:WaitForChild("Humanoid", 10)
	if not hum then return end
	local hp = maxHp(st)
	hum.MaxHealth = hp
	hum.Health = hp
	hum.WalkSpeed = mults(st).speed
	hum.Died:Connect(function()
		if states[player] ~= st then return end
		if st.zone then
			leaveZone(player, st)
			toast(player, "Your team was knocked out! Upgrade or roll better units and try again!", Color3.fromRGB(255, 150, 110))
		end
		clearTeam(st)
	end)
	task.wait(0.2)
	rebuildTeam(player)
end

local function onPlayerAdded(player)
	local st = {
		profile = defaultProfile(), loaded = false, canSave = false, dirty = false,
		team = {}, enemies = {}, zone = nil, wave = 1, waveActive = false, waveToken = 0,
	}
	states[player] = st

	local ls = Instance.new("Folder")
	ls.Name = "leaderstats"
	local flint = Instance.new("IntValue")
	flint.Name = "Flint"
	flint.Parent = ls
	local power = Instance.new("IntValue")
	power.Name = "Power"
	power.Parent = ls
	local rebirthStat = Instance.new("IntValue")
	rebirthStat.Name = "Rebirths"
	rebirthStat.Parent = ls
	ls.Parent = player

	local profile, canSave = loadProfile(player)
	if states[player] ~= st then return end
	st.profile = profile
	st.canSave = canSave
	st.loaded = true
	cleanEquipped(st)
	setLeaderstats(player, st)

	player.CharacterAdded:Connect(function(char)
		onCharacter(player, char)
	end)
	if player.Character then
		task.spawn(onCharacter, player, player.Character)
	end
	pushData(player)
	local away = os.time() - (profile.lastSeen or 0)
	if profile.lastSeen > 0 and away >= Config.OfflineMin then
		local secs = math.min(away, Config.OfflineCap)
		local reward = math.floor(highestZoneReward(profile) * mults(st).cash * Config.OfflineRate * secs)
		if reward > 0 then
			addCash(player, st, reward)
			local mins = math.floor(secs / 60)
			task.delay(4, function()
				toast(player, "Welcome back! Your team farmed for " .. (mins >= 60 and (math.floor(mins / 60) .. "h " .. (mins % 60) .. "m") or (mins .. "m")) .. ": +" .. Config.Format(reward) .. " " .. Config.CurrencyName, Color3.fromRGB(140, 230, 120))
			end)
		end
	end
	profile.lastSeen = os.time()
	st.dirty = true
	if not canSave then
		task.delay(3, function()
			toast(player, "Saving is off here. In Studio: Game Settings > Security > Enable Studio Access to API Services.", Color3.fromRGB(255, 200, 90))
		end)
	end
end

Players.PlayerAdded:Connect(onPlayerAdded)
for _, p in ipairs(Players:GetPlayers()) do
	task.spawn(onPlayerAdded, p)
end

Players.PlayerRemoving:Connect(function(player)
	local st = states[player]
	if not st then return end
	clearTeam(st)
	clearEnemies(st)
	states[player] = nil
	lastRequest[player] = nil
	if st.loaded then saveProfile(player, st) end
end)

-- the big board at camp shows the top 10 by Power
task.spawn(function()
	local camp = map:FindFirstChild("Camp")
	local panel = camp and camp:FindFirstChild("LeaderboardPanel")
	local gui = panel and panel:FindFirstChild("Gui")
	if not gui then return end
	while true do
		local rows = fetchBoard("Power")
		for i = 1, 10 do
			local label = gui:FindFirstChild("Row" .. i)
			if label then
				local r = rows and rows[i]
				label.Text = r and (i .. ".  " .. r.name .. "  -  " .. Config.Format(r.value)) or (i .. ".  ---")
			end
		end
		task.wait(65)
	end
end)

task.spawn(function()
	while true do
		task.wait(90)
		for player, st in pairs(states) do
			if st.loaded and st.dirty then
				task.spawn(saveProfile, player, st)
			end
		end
	end
end)

game:BindToClose(function()
	if RunService:IsStudio() and not store then return end
	local pending = 0
	for player, st in pairs(states) do
		if st.loaded then
			pending += 1
			task.spawn(function()
				saveProfile(player, st)
				pending -= 1
			end)
		end
	end
	local t = os.clock()
	while pending > 0 and os.clock() - t < 25 do
		task.wait(0.2)
	end
end)
]=]
SOURCES.Client = [=[
-- Fang & Flint : client UI (StarterPlayer.StarterPlayerScripts.FangFlintClient)
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local Debris = game:GetService("Debris")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local Shared = ReplicatedStorage:WaitForChild("FangFlint")
local Config = require(Shared:WaitForChild("Config"))
local Remotes = Shared:WaitForChild("Remotes")
local RequestFn = Remotes:WaitForChild("Request")
local EventRE = Remotes:WaitForChild("Event")

---------------------------------------------------------------- palette
local C = {
	panel = Color3.fromRGB(50, 37, 28),
	inner = Color3.fromRGB(72, 54, 40),
	edge = Color3.fromRGB(150, 112, 72),
	dark = Color3.fromRGB(30, 21, 15),
	title = Color3.fromRGB(255, 196, 92),
	text = Color3.fromRGB(250, 238, 216),
	muted = Color3.fromRGB(190, 170, 145),
	moss = Color3.fromRGB(102, 156, 70),
	clay = Color3.fromRGB(204, 104, 58),
	stone = Color3.fromRGB(112, 102, 92),
	sky = Color3.fromRGB(78, 150, 210),
	good = Color3.fromRGB(140, 230, 120),
	bad = Color3.fromRGB(255, 120, 100),
}
local FONT = Enum.Font.FredokaOne

---------------------------------------------------------------- tiny UI kit
local function new(className, props, children)
	local inst = Instance.new(className)
	for k, v in pairs(props or {}) do
		if k ~= "Parent" then inst[k] = v end
	end
	for _, child in ipairs(children or {}) do
		child.Parent = inst
	end
	if props and props.Parent then inst.Parent = props.Parent end
	return inst
end

local function corner(r)
	return new("UICorner", { CornerRadius = UDim.new(0, r or 10) })
end

local function stroke(color, thickness)
	return new("UIStroke", { Color = color or C.dark, Thickness = thickness or 2, ApplyStrokeMode = Enum.ApplyStrokeMode.Border })
end

local function textStroke()
	return new("UIStroke", { Color = C.dark, Thickness = 1.5 })
end

local function pad(px)
	return new("UIPadding", {
		PaddingLeft = UDim.new(0, px), PaddingRight = UDim.new(0, px),
		PaddingTop = UDim.new(0, px), PaddingBottom = UDim.new(0, px),
	})
end

local function label(props)
	props.BackgroundTransparency = props.BackgroundTransparency or 1
	props.Font = props.Font or FONT
	props.TextColor3 = props.TextColor3 or C.text
	if props.TextScaled == nil and not props.TextSize then props.TextScaled = true end
	local l = new("TextLabel", props)
	textStroke().Parent = l
	return l
end

local function button(props, onClick)
	local color = props.Color or C.moss
	props.Color = nil
	props.BackgroundColor3 = color
	props.AutoButtonColor = false
	props.Font = props.Font or FONT
	props.TextColor3 = props.TextColor3 or C.text
	if props.TextScaled == nil and not props.TextSize then props.TextScaled = true end
	local b = new("TextButton", props)
	corner(10).Parent = b
	stroke(color:Lerp(Color3.new(0, 0, 0), 0.62), 2.5).Parent = b
	textStroke().Parent = b
	new("UIGradient", {
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
			ColorSequenceKeypoint.new(0.45, Color3.fromRGB(232, 232, 232)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(160, 160, 160)),
		}),
		Rotation = 90,
	}).Parent = b
	new("Frame", {
		Name = "Gloss", BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.88, BorderSizePixel = 0,
		Position = UDim2.new(0, 4, 0, 3), Size = UDim2.new(1, -8, 0.38, 0), Active = false, Parent = b,
	}, { corner(7) })
	local scale = new("UIScale", { Name = "ButtonScale", Parent = b })
	-- a button can only have one UIScale, so screen-fit scaling goes through the "BaseScale" attribute
	local function base() return b:GetAttribute("BaseScale") or 1 end
	b.MouseEnter:Connect(function()
		TweenService:Create(scale, TweenInfo.new(0.1), { Scale = base() * 1.05 }):Play()
	end)
	b.MouseLeave:Connect(function()
		TweenService:Create(scale, TweenInfo.new(0.1), { Scale = base() }):Play()
	end)
	b.MouseButton1Down:Connect(function()
		TweenService:Create(scale, TweenInfo.new(0.06), { Scale = base() * 0.95 }):Play()
	end)
	b.MouseButton1Up:Connect(function()
		TweenService:Create(scale, TweenInfo.new(0.08), { Scale = base() * 1.05 }):Play()
	end)
	if onClick then b.Activated:Connect(onClick) end
	return b
end

local gui = new("ScreenGui", {
	Name = "FangFlintUI",
	ResetOnSpawn = false,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	Parent = player:WaitForChild("PlayerGui"),
})

local data = nil
local waveState = nil
local atkBtn = nil
local goalTracker
local updateRight -- right-side HUD refresher (defined later)
local hintedAttack = false

local function setBaseScale(btn, s)
	btn:SetAttribute("BaseScale", s)
	local u = btn:FindFirstChild("ButtonScale")
	if u then u.Scale = s end
end

-- phones/small windows: shrink the UI so nothing overlaps
-- the screen size the layout should assume (a "TestViewport" attribute on the gui lets me simulate phones in Studio)
local function viewport()
	local t = gui:GetAttribute("TestViewport")
	if typeof(t) == "Vector2" then return t end
	local cam = workspace.CurrentCamera
	return cam and cam.ViewportSize or Vector2.new(1280, 720)
end

local function baseScale()
	local vp = viewport()
	local h, w = vp.Y, vp.X
	return math.clamp(math.min(h / 720, w * 0.95 / 940), 0.4, 1)
end

---------------------------------------------------------------- toasts
local toastHolder = new("Frame", {
	Name = "Toasts", BackgroundTransparency = 1,
	AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -110),
	Size = UDim2.fromOffset(520, 200), Parent = gui,
}, {
	new("UIListLayout", { VerticalAlignment = Enum.VerticalAlignment.Bottom, HorizontalAlignment = Enum.HorizontalAlignment.Center, Padding = UDim.new(0, 6) }),
})

do
	local ts = new("UIScale", { Scale = baseScale(), Parent = toastHolder })
	local function fit() ts.Scale = baseScale() end
	gui:GetAttributeChangedSignal("TestViewport"):Connect(fit)
	local cam = workspace.CurrentCamera
	if cam then cam:GetPropertyChangedSignal("ViewportSize"):Connect(fit) end
end
local function toast(text, color)
	local f = new("Frame", {
		BackgroundColor3 = C.panel, BackgroundTransparency = 0.1,
		Size = UDim2.fromOffset(500, 34), Parent = toastHolder,
	}, { corner(17), stroke(color or C.edge, 2.5) })
	label({ Text = text, TextColor3 = color or C.text, Size = UDim2.new(1, -24, 1, -8), Position = UDim2.fromOffset(12, 4), Parent = f })
	f.Size = UDim2.fromOffset(440, 30)
	TweenService:Create(f, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Size = UDim2.fromOffset(500, 34) }):Play()
	task.delay(3.2, function()
		TweenService:Create(f, TweenInfo.new(0.3), { BackgroundTransparency = 1 }):Play()
		task.wait(0.3)
		f:Destroy()
	end)
end

local function request(action, a, b)
	local ok, res = pcall(function()
		return RequestFn:InvokeServer(action, a, b)
	end)
	if not ok then
		toast("Connection hiccup - try again", C.bad)
		return nil
	end
	if res and res.msg then
		toast(res.msg, res.ok and C.good or C.bad)
	end
	return res
end


---------------------------------------------------------------- drawn icons (no image assets needed)
local function rgb(r, g, b) return Color3.fromRGB(r, g, b) end
local function shade(col, k) return col:Lerp(Color3.new(0, 0, 0), k) end
local function drawIcon(parent, kind, size)
	local s = size or 44
	local root = new("Frame", { Name = "Icon_" .. kind, BackgroundTransparency = 1, Size = UDim2.fromOffset(s, s), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = parent })
	local imgKey = Config.IconFor and Config.IconFor[kind]
	local imgId = imgKey and Config.Icons and Config.Icons[imgKey]
	if imgId then
		-- the rendered art has a transparent background; let it pop slightly past its box like the reference menu
		new("ImageLabel", {
			Name = "Art", BackgroundTransparency = 1, Image = "rbxassetid://" .. imgId, ScaleType = Enum.ScaleType.Fit,
			AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1.2, 1.2), Parent = root,
		})
		return root
	end
	local function box(x, y, w, h, col, radius, rot, outline)
		local f = new("Frame", {
			BackgroundColor3 = col, BorderSizePixel = 0, AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(x, y), Size = UDim2.fromScale(w, h), Rotation = rot or 0, Parent = root,
		}, {
			new("UICorner", { CornerRadius = radius or UDim.new(0.2, 0) }),
			new("UIStroke", { Color = shade(col, 0.6), Thickness = outline or 2 }),
			new("UIGradient", { Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(175, 175, 175)), Rotation = 90 }),
		})
		return f
	end
	local round = UDim.new(0.5, 0)
	if kind == "tribe" then -- two tribesmen
		box(0.32, 0.3, 0.3, 0.3, rgb(240, 200, 150), round)
		box(0.32, 0.68, 0.36, 0.38, rgb(90, 190, 100), UDim.new(0.35, 0))
		box(0.68, 0.34, 0.3, 0.3, rgb(220, 170, 120), round)
		box(0.68, 0.72, 0.36, 0.38, rgb(240, 150, 70), UDim.new(0.35, 0))
	elseif kind == "shrine" then -- glowing crystal on a plinth
		box(0.5, 0.86, 0.7, 0.16, rgb(160, 150, 140), UDim.new(0.4, 0))
		box(0.5, 0.42, 0.42, 0.42, rgb(200, 110, 255), UDim.new(0.12, 0), 45)
		box(0.43, 0.34, 0.1, 0.1, rgb(255, 255, 255), round, 0, 0)
	elseif kind == "upgrade" then -- stacked chevrons
		for i, y in ipairs({ 0.28, 0.52, 0.76 }) do
			box(0.35, y, 0.46, 0.14, i == 1 and rgb(255, 235, 120) or rgb(120, 200, 255), UDim.new(0.5, 0), -28)
			box(0.65, y, 0.46, 0.14, i == 1 and rgb(255, 235, 120) or rgb(120, 200, 255), UDim.new(0.5, 0), 28)
		end
	elseif kind == "map" then -- map pin
		box(0.5, 0.82, 0.3, 0.1, rgb(60, 50, 60), round)
		box(0.5, 0.58, 0.34, 0.34, rgb(235, 70, 70), UDim.new(0.18, 0), 45)
		box(0.5, 0.38, 0.5, 0.5, rgb(235, 70, 70), round)
		box(0.5, 0.38, 0.2, 0.2, rgb(255, 255, 255), round, 0, 1.5)
	elseif kind == "quest" then -- scroll
		box(0.5, 0.5, 0.58, 0.72, rgb(250, 232, 186), UDim.new(0.12, 0))
		box(0.5, 0.17, 0.76, 0.14, rgb(200, 140, 70), round)
		box(0.5, 0.83, 0.76, 0.14, rgb(200, 140, 70), round)
		for _, y in ipairs({ 0.38, 0.5, 0.62 }) do box(0.5, y, 0.36, 0.05, rgb(150, 110, 70), UDim.new(0.5, 0), 0, 0) end
	elseif kind == "book" then -- codex
		box(0.5, 0.52, 0.72, 0.7, rgb(130, 90, 210), UDim.new(0.14, 0))
		box(0.56, 0.52, 0.5, 0.58, rgb(250, 240, 220), UDim.new(0.1, 0))
		box(0.28, 0.52, 0.1, 0.7, rgb(95, 60, 170), UDim.new(0.3, 0))
		box(0.58, 0.38, 0.26, 0.07, rgb(130, 90, 210), UDim.new(0.5, 0), 0, 0)
		box(0.58, 0.54, 0.26, 0.07, rgb(130, 90, 210), UDim.new(0.5, 0), 0, 0)
	elseif kind == "trophy" then
		box(0.2, 0.34, 0.22, 0.26, rgb(255, 200, 60), round)
		box(0.8, 0.34, 0.22, 0.26, rgb(255, 200, 60), round)
		box(0.5, 0.36, 0.5, 0.5, rgb(255, 205, 70), UDim.new(0.3, 0))
		box(0.5, 0.72, 0.14, 0.24, rgb(255, 190, 50), UDim.new(0.1, 0))
		box(0.5, 0.87, 0.46, 0.12, rgb(200, 120, 50), UDim.new(0.3, 0))
		box(0.4, 0.3, 0.08, 0.2, rgb(255, 255, 255), round, 0, 0)
	elseif kind == "flint" then -- grey gem
		box(0.5, 0.5, 0.6, 0.6, rgb(150, 160, 175), UDim.new(0.14, 0), 45)
		box(0.4, 0.38, 0.12, 0.12, rgb(255, 255, 255), round, 0, 0)
	elseif kind == "power" then -- burst
		box(0.5, 0.5, 0.56, 0.56, rgb(255, 120, 50), UDim.new(0.1, 0), 0)
		box(0.5, 0.5, 0.56, 0.56, rgb(255, 190, 60), UDim.new(0.1, 0), 45)
		box(0.5, 0.5, 0.26, 0.26, rgb(255, 250, 200), round, 0, 0)
	elseif kind == "lock" then
		box(0.5, 0.3, 0.4, 0.4, rgb(190, 195, 205), round)
		box(0.5, 0.36, 0.22, 0.3, rgb(60, 60, 70), round, 0, 0)
		box(0.5, 0.62, 0.62, 0.46, rgb(255, 200, 70), UDim.new(0.18, 0))
		box(0.5, 0.62, 0.1, 0.18, rgb(120, 80, 30), round, 0, 0)
	elseif kind == "gift" then
		box(0.5, 0.66, 0.7, 0.5, rgb(235, 70, 80), UDim.new(0.12, 0))
		box(0.5, 0.36, 0.78, 0.2, rgb(250, 100, 110), UDim.new(0.2, 0))
		box(0.5, 0.56, 0.12, 0.8, rgb(255, 230, 120), UDim.new(0.1, 0), 0, 1.5)
		box(0.36, 0.18, 0.22, 0.16, rgb(255, 230, 120), round, -25, 1.5)
		box(0.64, 0.18, 0.22, 0.16, rgb(255, 230, 120), round, 25, 1.5)
	elseif kind == "team" then
		box(0.5, 0.32, 0.36, 0.36, rgb(240, 200, 150), round)
		box(0.5, 0.74, 0.62, 0.38, rgb(90, 190, 100), UDim.new(0.4, 0))
	end
	return root
end

---------------------------------------------------------------- HUD (left)
local hud = new("Frame", {
	Name = "HUD", BackgroundTransparency = 1,
	AnchorPoint = Vector2.new(0, 0), Position = UDim2.new(0, 14, 0, 58),
	Size = UDim2.fromOffset(190, 500), Parent = gui,
}, {
	new("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }),
})

-- currency rows (bottom-left, like the reference): big rendered icon popping out of a dark pill + big outlined number
local statsBox = new("Frame", {
	Name = "Currency", BackgroundTransparency = 1, AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 22, 1, -16),
	Size = UDim2.fromOffset(200, 3 * 46 + 2 * 8), Parent = gui,
}, { new("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder, VerticalAlignment = Enum.VerticalAlignment.Bottom }) })
local currencyScale = new("UIScale", { Parent = statsBox })
local function fitCurrency() currencyScale.Scale = math.max(baseScale(), 0.6) end
fitCurrency()
gui:GetAttributeChangedSignal("TestViewport"):Connect(fitCurrency)
do
	local cam = workspace.CurrentCamera
	if cam then cam:GetPropertyChangedSignal("ViewportSize"):Connect(fitCurrency) end
end

local function statRow(dotColor, order, icon)
	local row = new("Frame", { BackgroundColor3 = Color3.fromRGB(24, 22, 44), BackgroundTransparency = 0.12, Size = UDim2.new(1, 0, 0, 40), LayoutOrder = order, Parent = statsBox }, { corner(14), stroke(Color3.fromRGB(10, 8, 24), 3) })
	local dot = new("Frame", { BackgroundTransparency = 1, Size = UDim2.fromOffset(54, 54), Position = UDim2.fromOffset(-10, -8), ZIndex = 3, Parent = row })
	drawIcon(dot, icon, 50)
	local value = label({ Text = "...", TextXAlignment = Enum.TextXAlignment.Left, Position = UDim2.fromOffset(50, 0), Size = UDim2.new(1, -56, 1, 0), TextSize = 22, TextScaled = false, Parent = row })
	value.TextColor3 = Color3.new(1, 1, 1)
	value.TextStrokeColor3 = Color3.fromRGB(10, 8, 24)
	value.TextStrokeTransparency = 0
	return value, dot, row
end
local teamLabel, _, teamRow = statRow(C.moss, 1, "team")
local powerLabel = statRow(C.clay, 2, "power")
local cashLabel = statRow(Color3.fromRGB(120, 125, 135), 3, "flint")
teamLabel.Size = UDim2.new(1, -118, 1, 0)
local slotBtn = button({ Text = "+", Color = C.good, Size = UDim2.fromOffset(62, 28), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -6, 0.5, 0), Parent = teamRow }, function()
	request("Upgrade", "Slots")
end)
slotBtn.TextSize = 13


local function drawUnit(parent, cfg, size)
	local s = size or 64
	local root = new("Frame", { Name = "Portrait", BackgroundTransparency = 1, Size = UDim2.fromOffset(s, s), Parent = parent })
	local function box(x, y, w, h, col, radius, rot, outline)
		return new("Frame", {
			BackgroundColor3 = col, BorderSizePixel = 0, AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(x, y), Size = UDim2.fromScale(w, h), Rotation = rot or 0, Parent = root,
		}, {
			new("UICorner", { CornerRadius = radius or UDim.new(0.2, 0) }),
			new("UIStroke", { Color = shade(col, 0.62), Thickness = outline or 2 }),
			new("UIGradient", { Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(180, 180, 180)), Rotation = 90 }),
		})
	end
	local round = UDim.new(0.5, 0)
	local dark = rgb(25, 20, 20)
	if cfg.kind == "Dino" then
		for _, x in ipairs({ 0.34, 0.6 }) do box(x, 0.86, 0.12, 0.2, shade(cfg.color, 0.15), UDim.new(0.3, 0)) end
		for i, x in ipairs({ 0.3, 0.42, 0.54 }) do box(x, 0.3 + i * 0.01, 0.11, 0.16, cfg.accent, UDim.new(0.2, 0), 45) end
		box(0.14, 0.62, 0.28, 0.2, cfg.color, round, 20) -- tail
		box(0.42, 0.62, 0.52, 0.4, cfg.color, round) -- body
		box(0.42, 0.7, 0.34, 0.14, cfg.accent, round, 0, 0) -- belly
		box(0.72, 0.4, 0.2, 0.3, cfg.color, UDim.new(0.4, 0), -10) -- neck
		box(0.8, 0.3, 0.34, 0.26, cfg.color, round) -- head
		box(0.84, 0.36, 0.2, 0.08, cfg.accent, round, 0, 0)
		box(0.8, 0.26, 0.07, 0.07, dark, round, 0, 0)
		if cfg.flies then
			box(0.34, 0.38, 0.4, 0.14, cfg.accent, round, -30)
		end
	else
		box(0.5, 0.82, 0.12, 0.24, rgb(210, 165, 120), UDim.new(0.3, 0)) -- legs
		box(0.5, 0.62, 0.42, 0.36, cfg.color, UDim.new(0.3, 0)) -- cloth body
		box(0.5, 0.6, 0.1, 0.42, cfg.accent, UDim.new(0.3, 0), 25, 0) -- sash
		box(0.5, 0.32, 0.34, 0.34, rgb(236, 190, 140), round) -- head
		box(0.5, 0.2, 0.36, 0.16, rgb(55, 38, 30), UDim.new(0.5, 0), 0, 1.5) -- hair
		box(0.62, 0.1, 0.06, 0.18, cfg.accent, round, 15, 1) -- feather
		box(0.43, 0.33, 0.05, 0.05, dark, round, 0, 0)
		box(0.57, 0.33, 0.05, 0.05, dark, round, 0, 0)
		box(0.5, 0.4, 0.14, 0.03, cfg.accent, round, 0, 0)
		box(0.82, 0.48, 0.05, 0.84, rgb(130, 95, 60), round, 8, 1) -- spear shaft
		box(0.86, 0.08, 0.1, 0.14, rgb(200, 205, 215), UDim.new(0.2, 0), 8, 1)
	end
	return root
end

local function iconTile(parent, kind, color, size, pos)
	local t = new("Frame", { BackgroundColor3 = color, Position = pos or UDim2.fromOffset(8, 8), Size = UDim2.fromOffset(size, size), Parent = parent },
		{ corner(12), stroke(shade(color, 0.6), 2.5), new("UIGradient", { Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(165, 165, 165)), Rotation = 90 }) })
	drawIcon(t, kind, size - 14)
	return t
end

local windows = {}
local shrineButtons = {}
local openWindow = nil
local refreshers = {}

local menuGrid = new("Frame", { Name = "Menu", BackgroundTransparency = 1, Size = UDim2.fromOffset(190, 4 * 90), LayoutOrder = 2, Parent = hud }, {
	new("UIGridLayout", { CellSize = UDim2.fromOffset(91, 88), CellPadding = UDim2.fromOffset(8, 10), SortOrder = Enum.SortOrder.LayoutOrder }),
})
local TOOLTIPS = {
	Units = "Your units: equip the best ones, sell spares, or merge 3 into a stronger Golden unit.  (T)",
	Roll = "Spend Flint to roll new units. Rarer units hit much harder.  (G)",
	Upgrades = "Spend Flint to deal more damage, get more health, luck and team slots.  (U)",
	Worlds = "Teleport to a world and fight. Later worlds pay far more Flint.  (Z)",
	Quests = "Daily goals and a daily reward, all pay Flint.  (Q)",
	Index = "Your collection. Complete a rarity for a Flint reward and a damage bonus.  (C)",
	Ranks = "See the strongest players.",
	["Free Roll"] = "A free unit every 5 minutes. Come back often!",
}
local tooltip = new("Frame", { Name = "Tooltip", Visible = false, BackgroundColor3 = C.dark, Size = UDim2.fromOffset(250, 62), ZIndex = 70, Parent = gui }, { corner(10), stroke(C.title, 2) })
local tooltipText = label({ Text = "", TextSize = 14, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, Size = UDim2.new(1, -16, 1, -8), Position = UDim2.fromOffset(8, 4), ZIndex = 71, Parent = tooltip })
local tooltipToken = 0
local function showTooltip(btn, text)
	tooltipToken += 1
	local token = tooltipToken
	tooltipText.Text = text
	local s = viewport()
	local x = btn.AbsolutePosition.X + btn.AbsoluteSize.X + 10
	tooltip.Position = UDim2.fromOffset(math.min(x, s.X - 262), btn.AbsolutePosition.Y)
	tooltip.Visible = true
	task.delay(3, function()
		if tooltipToken == token then tooltip.Visible = false end
	end)
end
local function menuButton(text, color, order, windowName, icon)
	local b = button({
		Text = text, Color = color, LayoutOrder = order, Parent = menuGrid,
		TextScaled = false, TextSize = 16, TextYAlignment = Enum.TextYAlignment.Bottom,
	}, function()
		local w = windows[windowName]
		if not w then return end
		if openWindow == w then
			w.Visible = false
			openWindow = nil
		else
			if openWindow then openWindow.Visible = false end
			w.Visible = true
			openWindow = w
			if refreshers[windowName] then refreshers[windowName]() end
		end
	end)
	b.Text = text
	b.MouseEnter:Connect(function()
		if TOOLTIPS[text] then showTooltip(b, TOOLTIPS[text]) end
	end)
	b.MouseLeave:Connect(function()
		tooltipToken += 1
		tooltip.Visible = false
	end)
	if windowName == "Quests" or windowName == "Tribe" or windowName == "Shrines" or windowName == "Upgrades" then
		new("Frame", { Name = "Badge", Visible = false, BackgroundColor3 = Color3.fromRGB(255, 96, 64), Size = UDim2.fromOffset(12, 12), AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -3, 0, 3), Parent = b }, { corner(6), stroke(Color3.new(1, 1, 1), 1.5),
			(function()
				local u = new("UIScale", { Scale = 1 })
				TweenService:Create(u, TweenInfo.new(0.55, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { Scale = 1.12 }):Play()
				return u
			end)() })
	end
	-- rendered art pops out over the top edge of the tile, label sits on a heavy outline (like the reference menu)
	local holder = new("Frame", { Name = "Icon", BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(60, 60), Position = UDim2.new(0.5, 0, 0.4, 0), Parent = b })
	drawIcon(holder, icon, 54)
	b.TextStrokeColor3 = Color3.fromRGB(10, 10, 25)
	b.TextStrokeTransparency = 0
	b.TextColor3 = Color3.new(1, 1, 1)
	b.TextSize = 17
	return b
end
local unitsBtn = menuButton("Units", C.moss, 1, "Tribe", "tribe")
local rollBtn = menuButton("Roll", C.clay, 2, "Shrines", "shrine")
local upgBtn = menuButton("Upgrades", C.sky, 3, "Upgrades", "upgrade")
menuButton("Worlds", Color3.fromRGB(120, 110, 150), 4, "Zones", "map")
local questBtn = menuButton("Quests", Color3.fromRGB(214, 160, 50), 5, "Quests", "quest")
menuButton("Index", Color3.fromRGB(126, 96, 190), 6, "Codex", "book")
menuButton("Ranks", Color3.fromRGB(52, 150, 140), 7, "Ranks", "trophy")
local freeBtn = menuButton("Free Roll", Color3.fromRGB(60, 160, 90), 8, "__none", "gift")
freeBtn.MouseButton1Click:Connect(function()
	if data and os.time() >= (data.freeAt or 0) then
		request("FreeRoll")
	end
end)
task.spawn(function()
	while true do
		if data then
			local left = (data.freeAt or 0) - os.time()
			if left <= 0 then
				freeBtn.Text = "FREE!"
				freeBtn.BackgroundColor3 = Color3.fromRGB(60, 190, 100)
			else
				freeBtn.Text = string.format("%d:%02d", math.floor(left / 60), left % 60)
				freeBtn.BackgroundColor3 = C.stone
			end
		end
		task.wait(0.5)
	end
end)

local refreshBoards -- lever upgrade boards (defined later)
local function refreshHUD()
	if not data then return end
	if refreshBoards then refreshBoards() end
	cashLabel.Text = Config.Format(data.cash)
	powerLabel.Text = Config.Format(data.power)
	teamLabel.Text = #data.equipped .. "/" .. data.slots
	do
		local up = Config.GetUpgrade("Slots")
		local lvl = (data.upgrades and data.upgrades.Slots) or 0
		if lvl >= up.max then
			slotBtn.Visible = false
		else
			local cost = Config.UpgradeCost(up, lvl)
			slotBtn.Visible = true
			slotBtn.Text = "+ " .. Config.Format(cost)
			slotBtn.BackgroundColor3 = data.cash >= cost and C.good or C.stone
		end
	end
	local claimable = 0
	if data.daily and data.daily.ready then claimable += 1 end
	for _, q in ipairs(data.quests or {}) do
		if not q.claimed and q.progress >= q.target then claimable += 1 end
	end
	questBtn.Text = claimable > 0 and ("Quests (" .. claimable .. ")") or "Quests"
	local badge = questBtn:FindFirstChild("Badge")
	if badge then badge.Visible = claimable > 0 end
	-- red dots that tell a new player what to do next
	local function setBadge(btn, on)
		local bd = btn:FindFirstChild("Badge")
		if bd then bd.Visible = on end
	end
	do -- Units: an unequipped unit is stronger than one on the team (or a team slot is empty)
		local eq, weakest = {}, math.huge
		for _, uid in ipairs(data.equipped) do eq[uid] = true end
		local best = 0
		for _, u in ipairs(data.units) do
			local p = Config.UnitPower(u.id, 1, u.tier)
			if eq[u.uid] then weakest = math.min(weakest, p) else best = math.max(best, p) end
		end
		local better = best > 0 and (#data.equipped < data.slots or best > weakest)
		setBadge(unitsBtn, better)
	end
	do -- Roll: you can afford a roll at an owned roller
		local can = false
		for _, sh in ipairs(Config.Shrines) do
			if data.rollers and data.rollers[sh.id] and data.cash >= sh.cost then can = true end
		end
		setBadge(rollBtn, can)
	end
	do -- Upgrades: you can afford one
		local can = false
		for _, up in ipairs(Config.Upgrades) do
			local lvl = (data.upgrades and data.upgrades[up.id]) or 0
			if lvl < up.max and data.cash >= Config.UpgradeCost(up, lvl) then can = true end
		end
		setBadge(upgBtn, can)
	end
end

---------------------------------------------------------------- windows
local function makeWindow(name, title, accent, size)
	local w = new("Frame", {
		Name = name, Visible = false, BackgroundColor3 = C.panel,
		AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 40, 0.5, 0),
		Size = size or UDim2.fromOffset(640, 430), Parent = gui,
	}, { corner(16), stroke(C.edge, 4) })
	new("UISizeConstraint", { MaxSize = Vector2.new(900, 600) }).Parent = w
	new("UIGradient", { Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(200, 190, 180)), Rotation = 90 }).Parent = w
	local popScale = new("UIScale", { Scale = 1, Parent = w })
	w:GetPropertyChangedSignal("Visible"):Connect(function()
		if w.Visible then
			-- fit this window to the screen (wide windows like Rollers shrink further on portrait phones)
			local vp = viewport()
			local ww = math.min(w.Size.X.Offset, 900)
			local hh = math.min(w.Size.Y.Offset, 600)
			local target = math.clamp(math.min(baseScale(), vp.X * 0.96 / ww, vp.Y * 0.96 / hh), 0.2, 1)
			w.Position = UDim2.new(0.5, viewport().X < 700 and 0 or 40, 0.5, 0) -- narrow screens: centre it fully
			popScale.Scale = target * 0.9
			TweenService:Create(popScale, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = target }):Play()
		end
	end)
	local bar = new("Frame", {
		BackgroundColor3 = accent, Size = UDim2.new(1, 0, 0, 54), Parent = w,
	}, { corner(16), stroke(C.dark, 2) })
	new("UIGradient", { Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(170, 170, 170)), Rotation = 90 }).Parent = bar
	label({ Text = title, TextColor3 = Color3.new(1, 1, 1), Size = UDim2.new(1, -120, 0, 42), Position = UDim2.fromOffset(18, 6), TextXAlignment = Enum.TextXAlignment.Left, Parent = bar })
	new("Frame", { BackgroundColor3 = C.title, BorderSizePixel = 0, AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 14, 1, -3), Size = UDim2.new(0, 70, 0, 3), Parent = bar }, { corner(2) })
	local closeBtn = button({ Text = "X", Color = Color3.fromRGB(214, 70, 60), Size = UDim2.fromOffset(40, 40), AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -8, 0, 7), Parent = bar }, function()
		w.Visible = false
		if openWindow == w then openWindow = nil end
	end)
	closeBtn:FindFirstChildOfClass("UICorner").CornerRadius = UDim.new(0.5, 0)
	local body = new("Frame", {
		Name = "Body", BackgroundTransparency = 1, Position = UDim2.fromOffset(14, 64), Size = UDim2.new(1, -28, 1, -78), Parent = w,
	})
	windows[name] = w
	return w, body
end

local function clearChildren(frame, keepClass)
	for _, c in ipairs(frame:GetChildren()) do
		if not (keepClass and c:IsA(keepClass)) then c:Destroy() end
	end
end

local function rarityOf(unitId)
	local cfg = Config.Units[unitId]
	return Config.Rarities[cfg.rarity], cfg
end

local autoShrineId = "Ember"
local function showWindow(name)
	local w = windows[name]
	if not w then return end
	if openWindow and openWindow ~= w then openWindow.Visible = false end
	w.Visible = true
	openWindow = w
	if refreshers[name] then refreshers[name]() end
end
local currentOffers = nil -- the soldiers standing on the pedestals right now: { [slot] = { id, price } }
local autoRolling = false -- true while an Auto Roll is running: the lever animation is skipped

local function myMults()
	if not data then return { damage = 1, luck = 0 } end
	return Config.Multipliers(data.upgrades, data.rebirths, data.codexCount)
end

-- the five stats every panel shows: { name, value text, colour }
local function statList(unitId, tier)
	local s = Config.UnitStats(unitId, myMults().damage, tier)
	return {
		{ "Damage", Config.Format(s.damage), rgb(255, 170, 120) },
		{ "Speed", string.format("%.1f/s", s.speed), rgb(150, 220, 255) },
		{ "DPS", Config.Format(s.dps), rgb(255, 225, 120) },
		{ "Range", tostring(s.range), rgb(190, 235, 150) },
		{ "Health", "+" .. Config.Format(s.health), rgb(255, 130, 140) },
	}
end

-- "Ember 1 in 2  -  Fossil 1 in 9"
local function oddsText(unitId)
	local parts = {}
	for _, o in ipairs(Config.UnitOdds(unitId, myMults().luck)) do
		local nm = (o.shrine.name:gsub(" Roller", ""))
		table.insert(parts, nm .. " 1 in " .. Config.Format(math.max(1, math.floor(1 / o.chance + 0.5))))
	end
	return #parts > 0 and table.concat(parts, "   -   ") or "Merge only"
end

-- detail strip: portrait, name, rarity, where to roll it, and the stat chips
local function fillDetail(content, unitId, tier, seen)
	for _, ch in ipairs(content:GetChildren()) do ch:Destroy() end
	if seen == nil then seen = true end
	local rar, cfg = rarityOf(unitId)
	local med = new("Frame", {
		BackgroundColor3 = seen and rar.color or C.panel, AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 10, 0.5, 0), Size = UDim2.fromOffset(72, 72), Parent = content,
	}, { corner(14), stroke(shade(seen and rar.color or C.panel, 0.55), 2.5),
		new("UIGradient", { Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(150, 150, 150)), Rotation = 90 }) })
	local pcfg = seen and cfg or { kind = cfg.kind, color = rgb(34, 28, 28), accent = rgb(34, 28, 28), flies = cfg.flies, rarity = cfg.rarity }
	local pf = drawUnit(med, pcfg, 64)
	pf.AnchorPoint = Vector2.new(0.5, 0.5)
	pf.Position = UDim2.fromScale(0.5, 0.5)
	label({ Text = seen and (Config.TierName(tier) .. cfg.name) or "???", TextColor3 = C.title, TextXAlignment = Enum.TextXAlignment.Left, Size = UDim2.new(0.42, 0, 0, 28), Position = UDim2.fromOffset(92, 8), Parent = content })
	label({ Text = cfg.rarity .. "  -  " .. (cfg.kind == "Dino" and "Dino" or "Tribesman"), TextColor3 = rar.color, TextXAlignment = Enum.TextXAlignment.Left, Size = UDim2.new(0.42, 0, 0, 22), Position = UDim2.fromOffset(92, 38), Parent = content })
	label({ Text = oddsText(unitId), TextColor3 = C.muted, TextSize = 14, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Size = UDim2.new(0.5, -10, 0, 20), Position = UDim2.fromOffset(92, 62), Parent = content })
	local chips = statList(unitId, tier)
	for k, row in ipairs(chips) do
		local chip = new("Frame", { BackgroundColor3 = C.dark, BackgroundTransparency = 0.35, Position = UDim2.new(0.52 + (k - 1) * 0.095, 0, 0.5, 0), AnchorPoint = Vector2.new(0, 0.5), Size = UDim2.new(0.09, 0, 0, 56), Parent = content }, { corner(8) })
		label({ Text = row[1], TextColor3 = C.muted, TextSize = 12, Size = UDim2.new(1, 0, 0, 16), Position = UDim2.fromOffset(0, 5), Parent = chip })
		label({ Text = seen and row[2] or "?", TextColor3 = row[3], TextSize = 16, Size = UDim2.new(1, 0, 0, 22), Position = UDim2.fromOffset(0, 26), Parent = chip })
	end
end

---------------------------------------------------------------- Tribe window
do
	local _, body = makeWindow("Tribe", "Your Units", C.moss, UDim2.fromOffset(680, 580))
	local top = new("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 40), Parent = body })
	local info = label({ Text = "", Size = UDim2.new(0.26, 0, 1, -6), Position = UDim2.fromOffset(0, 3), TextXAlignment = Enum.TextXAlignment.Left, Parent = top })
	button({ Text = "Equip Best", Color = C.moss, Size = UDim2.new(0.2, -6, 1, 0), Position = UDim2.new(0.26, 0, 0, 0), Parent = top }, function()
		request("EquipBest")
	end)
	button({ Text = "Sell Commons", Color = C.clay, Size = UDim2.new(0.32, -6, 1, 0), Position = UDim2.new(0.68, 6, 0, 0), Parent = top }, function()
		request("ReleaseCommons")
	end)
	button({ Text = "Merge x3", Color = C.sky, Size = UDim2.new(0.22, -6, 1, 0), Position = UDim2.new(0.46, 0, 0, 0), Parent = top }, function()
		request("FuseAll")
	end)
	local grid = new("ScrollingFrame", {
		BackgroundColor3 = C.inner, Position = UDim2.fromOffset(0, 48), Size = UDim2.new(1, 0, 1, -158),
		CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollBarThickness = 8,
		ScrollBarImageColor3 = C.edge, BorderSizePixel = 0, Parent = body,
	}, { corner(10), pad(8) })
	local detailPanel = new("Frame", { BackgroundColor3 = C.inner, Position = UDim2.new(0, 0, 1, -104), Size = UDim2.new(1, 0, 0, 104), Parent = body }, { corner(10), stroke(C.dark, 2) })
	local detail = new("Frame", { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Parent = detailPanel })
	local selectedUid = nil
	local layout = new("UIGridLayout", { CellSize = UDim2.fromOffset(112, 138), CellPadding = UDim2.fromOffset(8, 8), SortOrder = Enum.SortOrder.LayoutOrder, Parent = grid })

	refreshers.Tribe = function()
		if not data then return end
		info.Text = "Team " .. #data.equipped .. "/" .. data.slots .. "  (" .. #data.units .. ")"
		clearChildren(grid, "UIGridLayout")
		pad(8).Parent = grid
		corner(10).Parent = grid
		local equippedSet = {}
		for _, uid in ipairs(data.equipped) do equippedSet[uid] = true end
		local list = table.clone(data.units)
		table.sort(list, function(a, b)
			local ea, eb = equippedSet[a.uid] and 1 or 0, equippedSet[b.uid] and 1 or 0
			if ea ~= eb then return ea > eb end
			local pa, pb = Config.UnitPower(a.id, 1, a.tier), Config.UnitPower(b.id, 1, b.tier)
			if pa ~= pb then return pa > pb end
			return a.uid > b.uid
		end)
		local damage = Config.Multipliers(data.upgrades, data.rebirths, data.codexCount).damage
		for i, u in ipairs(list) do
			local rar, cfg = rarityOf(u.id)
			local isEq = equippedSet[u.uid]
			local card = new("TextButton", {
				Text = "", AutoButtonColor = false, LayoutOrder = i,
				BackgroundColor3 = rar.color:Lerp(C.panel, 0.55), Parent = grid,
			}, { corner(10), stroke(isEq and C.title or C.dark, isEq and 3 or 2) })
			-- portrait on a rarity-coloured medallion
			local med = new("Frame", {
				BackgroundColor3 = rar.color, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 8), Size = UDim2.fromOffset(60, 60), Parent = card,
			}, { corner(14), stroke(shade(rar.color, 0.55), 2.5),
				new("UIGradient", { Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(150, 150, 150)), Rotation = 90 }) })
			local pf = drawUnit(med, cfg, 54)
			pf.AnchorPoint = Vector2.new(0.5, 0.5)
			pf.Position = UDim2.fromScale(0.5, 0.5)
			label({ Text = Config.TierName(u.tier) .. cfg.name, TextColor3 = (u.tier or 0) > 0 and C.title or C.text, Size = UDim2.new(1, -8, 0, 20), Position = UDim2.fromOffset(4, 70), Parent = card })
			label({ Text = cfg.rarity, TextColor3 = rar.color, Size = UDim2.new(1, -8, 0, 16), Position = UDim2.fromOffset(4, 91), Parent = card })
			label({ Text = Config.Format(Config.UnitPower(u.id, damage, u.tier)) .. " pwr", TextColor3 = C.title, Size = UDim2.new(1, -8, 0, 18), Position = UDim2.fromOffset(4, 111), Parent = card })
			if isEq then
				new("Frame", { BackgroundColor3 = C.moss, Position = UDim2.fromOffset(4, 4), Size = UDim2.fromOffset(44, 18), Parent = card }, {
					corner(6), stroke(C.dark, 1),
					label({ Text = "TEAM", Size = UDim2.fromScale(1, 1) }),
				})
			else
				button({ Text = "x", Color = C.clay, Size = UDim2.fromOffset(22, 22), AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -4, 0, 4), Parent = card }, function()
					request("Release", u.uid)
				end)
			end
			card.MouseEnter:Connect(function()
				selectedUid = u.uid
				fillDetail(detail, u.id, u.tier)
			end)
			card.Activated:Connect(function()
				selectedUid = u.uid
				fillDetail(detail, u.id, u.tier)
				request("Equip", u.uid)
			end)
		end
		local pick = list[1]
		for _, u in ipairs(list) do
			if u.uid == selectedUid then pick = u break end
		end
		if pick then fillDetail(detail, pick.id, pick.tier) end
	end
	layout.Parent = grid
end

---------------------------------------------------------------- Shrines window
do
	local _, body = makeWindow("Shrines", "Rollers - pull the lever to get new units", C.clay, UDim2.fromOffset(900, 540))
	new("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 10), Parent = body })
	local oddsLabels = {}
	shrineButtons = {}
	autoShrineId = "Ember"
	for i, shrine in ipairs(Config.Shrines) do
		local card = new("Frame", {
			BackgroundColor3 = C.inner, Size = UDim2.new(1 / #Config.Shrines, -8, 1, 0), LayoutOrder = i, Parent = body,
		}, { corner(12), stroke(shrine.color, 3) })
		local medal = new("Frame", { BackgroundColor3 = shrine.color, AnchorPoint = Vector2.new(0, 0), Position = UDim2.fromOffset(8, 8), Size = UDim2.fromOffset(54, 54), Parent = card },
			{ corner(27), stroke(shade(shrine.color, 0.55), 3), new("UIGradient", { Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(150, 150, 150)), Rotation = 90 }) })
		drawIcon(medal, "shrine", 40)
		label({ Text = shrine.name, TextColor3 = shrine.color:Lerp(Color3.new(1, 1, 1), 0.25), TextXAlignment = Enum.TextXAlignment.Left, Size = UDim2.new(1, -76, 0, 28), Position = UDim2.fromOffset(70, 8), Parent = card })
		label({ Text = shrine.subtitle, TextColor3 = C.muted, TextXAlignment = Enum.TextXAlignment.Left, Size = UDim2.new(1, -76, 0, 20), Position = UDim2.fromOffset(70, 38), Parent = card })
		local odds = new("Frame", { BackgroundTransparency = 1, Position = UDim2.fromOffset(8, 72), Size = UDim2.new(1, -16, 1, -240), Parent = card }, {
			new("UIListLayout", { Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder }),
		})
		oddsLabels[shrine.id] = odds
		local b1 = button({ Text = "Roll (free)", Color = C.moss, Size = UDim2.new(1, -16, 0, 38), Position = UDim2.new(0, 8, 1, -150), Parent = card }, function()
			request("Roll")
		end)
		local b3 = button({ Text = "Add 2nd Roller  (" .. Config.Format(Config.SecondRollerCost) .. ")", Color = C.clay, Size = UDim2.new(1, -16, 0, 38), Position = UDim2.new(0, 8, 1, -106), Parent = card }, function()
			request("BuyRoller", "Second")
		end)
		local bl = button({ Text = "Luck", Color = C.sky, Size = UDim2.new(0.62, -10, 0, 38), Position = UDim2.new(0, 8, 1, -62), Parent = card }, function()
			request("Upgrade", "Fortune")
		end)
		local autoOn = false
		local ba
		ba = button({ Text = "Auto Roll", Color = C.stone, Size = UDim2.new(0.38, -10, 0, 38), Position = UDim2.new(0.62, 2, 1, -62), Parent = card }, function()
			autoShrineId = shrine.id
			if not (data and data.autoRoll) then
				request("BuyAutoRoll")
			end
			showWindow("AutoRoll")
		end)
		local priceText = shrine.buyCost and ("Buy Roller  (" .. Config.Format(shrine.buyCost) .. " Flint)") or ("Buy with Robux  (R$ " .. tostring(shrine.robux) .. ")")
		local bb = button({ Text = priceText, Color = shrine.robux and Color3.fromRGB(60, 160, 90) or C.title, Size = UDim2.new(1, -16, 0, 60), Position = UDim2.new(0, 8, 1, -106), Parent = card }, function()
			request("BuyRoller", shrine.id)
		end)
		local lockNote = label({ Text = "Locked", TextColor3 = C.muted, TextSize = 14, TextScaled = false, Size = UDim2.new(1, -16, 0, 34), Position = UDim2.new(0, 8, 1, -142), Parent = card })
		shrineButtons[shrine.id] = { b1, b3, luck = bl, auto = ba, buy = bb, note = lockNote }
	end
	refreshers.Shrines = function()
		for _, shrine in ipairs(Config.Shrines) do
			local bs = shrineButtons[shrine.id]
			if bs and data then
				local owned = data.rollers and data.rollers[shrine.id]
				bs[1].Visible, bs[2].Visible, bs.luck.Visible, bs.auto.Visible = owned == true, owned == true and not data.rollerTwo, owned == true, owned == true
				bs.buy.Visible, bs.note.Visible = not owned, not owned
				bs[1].BackgroundColor3 = C.moss
				bs[2].BackgroundColor3 = data.cash >= Config.SecondRollerCost and C.clay or C.stone
				local up = Config.GetUpgrade("Fortune")
				local lvl = (data.upgrades and data.upgrades.Fortune) or 0
				if lvl >= up.max then
					bs.luck.Text = "Luck MAX (+" .. (lvl * 10) .. "%)"
					bs.luck.BackgroundColor3 = C.stone
				else
					local cost = Config.UpgradeCost(up, lvl)
					bs.luck.Text = "Luck " .. lvl .. "  (" .. Config.Format(cost) .. ")"
					bs.luck.BackgroundColor3 = data.cash >= cost and C.sky or C.stone
				end
				if not owned then
					bs.buy.BackgroundColor3 = (not shrine.buyCost) and Color3.fromRGB(60, 160, 90) or (data.cash >= shrine.buyCost and C.title or C.stone)
				end
			end
		end
		local luck = data and Config.Multipliers(data.upgrades, data.rebirths).luck or 0
		for _, shrine in ipairs(Config.Shrines) do
			local frame = oddsLabels[shrine.id]
			clearChildren(frame, "UIListLayout")
			local list = Config.ShrineOdds(shrine, luck)
			local byRarity, best, bestOrder = {}, nil, 0
			for _, e in ipairs(list) do
				local rar, cfg = rarityOf(e.id)
				byRarity[cfg.rarity] = (byRarity[cfg.rarity] or 0) + e.chance * 100
				if rar.order > bestOrder or (rar.order == bestOrder and best and e.chance < best.chance) then best, bestOrder = e, rar.order end
			end
			local n = 0
			for _, name in ipairs({ "Common", "Uncommon", "Rare", "Epic", "Legendary", "Primal" }) do
				local pct = byRarity[name]
				if pct then
					n += 1
					local rc = Config.Rarities[name].color
					local row = new("Frame", { BackgroundColor3 = C.dark, Size = UDim2.new(1, 0, 0, 24), LayoutOrder = n, Parent = frame }, { corner(8) })
					new("Frame", { BackgroundColor3 = rc, Size = UDim2.new(math.clamp(pct / 100, 0.04, 1), 0, 1, 0), Parent = row }, {
						corner(8), new("UIGradient", { Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(150, 150, 150)), Rotation = 90 }) })
					label({ Text = name, TextXAlignment = Enum.TextXAlignment.Left, Size = UDim2.new(0.6, 0, 1, 0), Position = UDim2.fromOffset(8, 0), TextSize = 14, TextScaled = false, Parent = row })
					label({ Text = (pct >= 1 and string.format("%.1f%%", pct) or string.format("%.2f%%", pct)) .. (pct < 50 and ("  1 in " .. Config.Format(math.max(2, math.floor(100 / pct + 0.5)))) or ""), TextXAlignment = Enum.TextXAlignment.Right, Size = UDim2.new(0.4, -8, 1, 0), Position = UDim2.new(0.6, 0, 0, 0), TextSize = 14, TextScaled = false, Parent = row })
				end
			end
			if best then
				local rar, cfg = rarityOf(best.id)
				local isNew = data and data.codex and not data.codex[best.id]
				local chase = new("Frame", { BackgroundColor3 = rar.color:Lerp(C.panel, 0.6), Size = UDim2.new(1, 0, 0, 46), LayoutOrder = 20, Parent = frame }, { corner(10), stroke(rar.color, 2) })
				local pm = new("Frame", { BackgroundColor3 = rar.color, Position = UDim2.fromOffset(4, 4), Size = UDim2.fromOffset(38, 38), Parent = chase }, { corner(8), new("UIGradient", { Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(150, 150, 150)), Rotation = 90 }) })
				local pp = drawUnit(pm, cfg, 34)
				pp.AnchorPoint = Vector2.new(0.5, 0.5)
				pp.Position = UDim2.fromScale(0.5, 0.5)
				label({ Text = "Top prize" .. (isNew and "  - NEW!" or ""), TextColor3 = isNew and C.good or C.muted, TextXAlignment = Enum.TextXAlignment.Left, TextSize = 12, TextScaled = false, Size = UDim2.new(1, -50, 0, 16), Position = UDim2.fromOffset(48, 4), Parent = chase })
				label({ Text = cfg.name, TextColor3 = rar.color:Lerp(Color3.new(1, 1, 1), 0.3), TextXAlignment = Enum.TextXAlignment.Left, Size = UDim2.new(1, -50, 0, 22), Position = UDim2.fromOffset(48, 20), Parent = chase })
			end
		end
	end
end

---------------------------------------------------------------- Auto Roll window (gamepass): start/stop + which rarities to auto-sell
do
	local _, body = makeWindow("AutoRoll", "Auto Roll", C.moss, UDim2.fromOffset(520, 400))
	local info = label({ Text = "", TextColor3 = C.muted, TextWrapped = true, TextScaled = false, TextSize = 16, Size = UDim2.new(1, 0, 0, 44), Parent = body })
	local chips = {}
	new("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder, Parent = body })
	info.LayoutOrder = 1
	local hdr = label({ Text = "Auto Roll buys these rarities and skips the rest:", TextColor3 = C.title, TextScaled = false, TextSize = 16, Size = UDim2.new(1, 0, 0, 24), LayoutOrder = 2, TextXAlignment = Enum.TextXAlignment.Left, Parent = body })
	local row = new("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 56), LayoutOrder = 3, Parent = body }, {
		new("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 10) }),
	})
	for i, name in ipairs({ "Common", "Uncommon", "Rare" }) do
		local col = Config.Rarities[name].color
		chips[name] = button({ Text = name, Color = col, Size = UDim2.new(1 / 3, -7, 1, 0), LayoutOrder = i, Parent = row }, function()
			local on = not (data and data.autoSell and data.autoSell[name])
			request("SetAutoSell", name, on)
		end)
	end
	local go
	go = button({ Text = "", Color = C.moss, Size = UDim2.new(1, 0, 0, 64), LayoutOrder = 4, Parent = body }, function()
		if not (data and data.autoRoll) then
			request("BuyAutoRoll")
			return
		end
		if autoRolling then
			autoRolling = false
			return
		end
		autoRolling = true
		request("SetAuto", true)
		task.spawn(function()
			while autoRolling and data and data.rollers do
				local res = request("Roll")
				if res and res.ok then
					task.wait(0.9)
					for slot = 1, 2 do
						local o = currentOffers and currentOffers[slot]
						if o and data then
							local cfg = Config.Units[o.id]
							if not (data.autoSell and data.autoSell[cfg.rarity]) and data.cash >= o.price then
								request("BuyOffer", slot)
								task.wait(0.2)
							end
						end
					end
				end
				if refreshers.AutoRoll then refreshers.AutoRoll() end
				task.wait(1.0)
			end
			autoRolling = false
			request("SetAuto", false)
			if refreshers.AutoRoll then refreshers.AutoRoll() end
		end)
		if refreshers.AutoRoll then refreshers.AutoRoll() end
	end)
	refreshers.AutoRoll = function()
		if not data then return end
		local owned = data.autoRoll == true
		local shrine = Config.GetShrine(autoShrineId)
		info.Text = owned and ("Rolls the " .. (shrine and shrine.name or "Ember Shrine") .. " over and over without the reel. Stops when you run out of Flint.")
			or "Roll hands-free and auto-sell the units you don't want. Unlock the Auto Roll pass to use it."
		for name, chip in pairs(chips) do
			local on = data.autoSell and data.autoSell[name]
			chip.Text = (on and "SKIP  " or "BUY  ") .. name
			chip.BackgroundColor3 = on and Config.Rarities[name].color or C.stone
		end
		if not owned then
			go.Text = "Unlock Auto Roll  R$" .. Config.AutoPrice
			go.BackgroundColor3 = Color3.fromRGB(60, 160, 90)
		elseif autoRolling then
			go.Text = "STOP Auto Roll"
			go.BackgroundColor3 = Color3.fromRGB(214, 70, 60)
		else
			go.Text = "START Auto Roll"
			go.BackgroundColor3 = C.moss
		end
	end
end

---------------------------------------------------------------- Upgrades window
do
	local _, body = makeWindow("Upgrades", "Upgrades", C.sky)
	local list = new("ScrollingFrame", {
		BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, -76), CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollBarThickness = 8, BorderSizePixel = 0, Parent = body,
	}, { new("UIListLayout", { Padding = UDim.new(0, 8) }) })
	local rbBar = new("Frame", { BackgroundColor3 = C.inner, Position = UDim2.new(0, 0, 1, -66), Size = UDim2.new(1, 0, 0, 62), Parent = body }, { corner(10), stroke(C.title, 2) })
	local rbInfo = label({ Text = "", TextColor3 = C.title, TextXAlignment = Enum.TextXAlignment.Left, Size = UDim2.new(0.58, 0, 0, 26), Position = UDim2.fromOffset(12, 5), Parent = rbBar })
	label({ Text = "Resets Flint, upgrades & worlds. Keeps your units!", TextColor3 = C.muted, TextXAlignment = Enum.TextXAlignment.Left, Size = UDim2.new(0.58, 0, 0, 20), Position = UDim2.fromOffset(12, 34), Parent = rbBar })
	local confirmUntil = 0
	local rbBtn
	rbBtn = button({ Text = "", Color = C.clay, Size = UDim2.new(0.4, -10, 0, 46), Position = UDim2.new(0.6, 0, 0, 8), Parent = rbBar }, function()
		if os.clock() > confirmUntil then
			confirmUntil = os.clock() + 3
			rbBtn.Text = "Tap again!"
			task.delay(3.1, function()
				if refreshers.Upgrades then refreshers.Upgrades() end
			end)
			return
		end
		confirmUntil = 0
		request("Rebirth")
	end)
	local rows = {}
	for i, up in ipairs(Config.Upgrades) do
		local row = new("Frame", { BackgroundColor3 = C.inner, Size = UDim2.new(1, -10, 0, 72), LayoutOrder = i, Parent = list }, { corner(12), stroke(C.dark, 2) })
		local UICONS = { Might = "power", Slots = "tribe", Hoard = "flint", Fortune = "shrine", Vitality = "upgrade", Speed = "upgrade" }
		iconTile(row, UICONS[up.id] or "flint", Color3.fromRGB(70, 110, 150), 56)
		label({ Text = up.name, TextColor3 = C.title, TextXAlignment = Enum.TextXAlignment.Left, Size = UDim2.new(0.42, 0, 0, 24), Position = UDim2.fromOffset(74, 6), Parent = row })
		label({ Text = up.desc, TextColor3 = C.muted, TextXAlignment = Enum.TextXAlignment.Left, Size = UDim2.new(0.42, 0, 0, 18), Position = UDim2.fromOffset(74, 30), Parent = row })
		local barBack = new("Frame", { BackgroundColor3 = C.dark, Position = UDim2.fromOffset(74, 52), Size = UDim2.new(0.38, 0, 0, 12), Parent = row }, { corner(6) })
		local barFill = new("Frame", { BackgroundColor3 = C.sky, Size = UDim2.fromScale(0, 1), Parent = barBack }, {
			corner(6), new("UIGradient", { Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(170, 170, 170)), Rotation = 90 }) })
		local lvl = label({ Text = "", Size = UDim2.fromScale(1, 1), TextSize = 11, TextScaled = false, Parent = barBack })
		local buy = button({ Text = "", Color = C.moss, Size = UDim2.new(0.3, -10, 0, 46), Position = UDim2.new(0.7, 0, 0, 13), Parent = row }, function()
			request("Upgrade", up.id)
		end)
		rows[up.id] = { lvl = lvl, buy = buy, fill = barFill }
	end
	refreshers.Upgrades = function()
		if not data then return end
		local rb = data.rebirths or 0
		rbInfo.Text = "Rebirth " .. rb .. "  (+" .. math.floor(rb * Config.RebirthDamage * 100) .. "% dmg, +" .. math.floor(rb * Config.RebirthCash * 100) .. "% Flint)"
		if not data.rebirthCost then
			rbBtn.Text = "MAX"
			rbBtn.BackgroundColor3 = C.stone
		elseif os.clock() > confirmUntil then
			rbBtn.Text = "Rebirth " .. Config.Format(data.rebirthCost)
			rbBtn.BackgroundColor3 = data.cash >= data.rebirthCost and C.clay or C.stone
		end
		for _, up in ipairs(Config.Upgrades) do
			local level = data.upgrades[up.id] or 0
			local r = rows[up.id]
			r.lvl.Text = "Lv " .. level .. "/" .. up.max
			r.fill.Size = UDim2.new(math.clamp(level / up.max, 0, 1), 0, 1, 0)
			if level >= up.max then
				r.buy.Text = "MAXED"
				r.buy.BackgroundColor3 = C.stone
			else
				local cost = Config.UpgradeCost(up, level)
				r.buy.Text = Config.Format(cost) .. " " .. Config.CurrencyName
				r.buy.BackgroundColor3 = data.cash >= cost and C.moss or C.stone
			end
		end
	end
end

---------------------------------------------------------------- Zones window
do
	local _, body = makeWindow("Zones", "Worlds", C.stone)
	local list = new("ScrollingFrame", {
		BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, -50), CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollBarThickness = 8, BorderSizePixel = 0, Parent = body,
	}, { new("UIListLayout", { Padding = UDim.new(0, 8) }) })
	button({ Text = "Back to Lobby", Color = C.clay, Size = UDim2.new(1, 0, 0, 42), Position = UDim2.new(0, 0, 1, -42), Parent = body }, function()
		request("Home")
	end)
	local rows = {}
	for i, zone in ipairs(Config.Zones) do
		local row = new("Frame", { BackgroundColor3 = zone.ground:Lerp(C.panel, 0.6), Size = UDim2.new(1, -10, 0, 68), LayoutOrder = i, Parent = list }, { corner(12), stroke(zone.ground:Lerp(C.dark, 0.3), 2.5) })
		local ztile = iconTile(row, "map", zone.ground, 52, UDim2.fromOffset(8, 8))
		local lockIcon = drawIcon(ztile, "lock", 38)
		lockIcon.Visible = false
		for _, d in ipairs(ztile:GetChildren()) do
			if d.Name == "Icon_map" then lockIcon.ZIndex = 5 end
		end
		label({ Text = zone.name, TextColor3 = C.title, TextXAlignment = Enum.TextXAlignment.Left, Size = UDim2.new(0.55, 0, 0, 26), Position = UDim2.fromOffset(70, 6), Parent = row })
		local sub = label({ Text = "", TextColor3 = C.muted, TextXAlignment = Enum.TextXAlignment.Left, Size = UDim2.new(0.6, 0, 0, 20), Position = UDim2.fromOffset(70, 38), Parent = row })
		local go = button({ Text = "", Color = C.moss, Size = UDim2.new(0.3, -10, 0, 46), Position = UDim2.new(0.7, 0, 0, 11), Parent = row }, function()
			local res = request("Travel", zone.id)
			if res and res.ok and openWindow then
				openWindow.Visible = false
				openWindow = nil
			end
		end)
		rows[zone.id] = { sub = sub, go = go, lock = lockIcon, tile = ztile }
	end
	refreshers.Zones = function()
		if not data then return end
		for _, zone in ipairs(Config.Zones) do
			local r = rows[zone.id]
			local best = data.bestWave[zone.id] or 0
			local _, zi = Config.GetZone(zone.id)
			local open = zi == 1 or Config.GateOpen(data.bestWave, data.unlocked, zi - 1)
			r.lock.Visible = not open
			if r.tile:FindFirstChild("Icon_map") then r.tile.Icon_map.Visible = open end
			if open then
				local rec = Config.ZoneRecPower(zone)
				local ok = (data.power or 0) >= rec
				r.sub.Text = "Best wave: " .. best .. "   |   Recommended power: " .. Config.Format(rec) .. (ok and "  (ready!)" or "  (yours: " .. Config.Format(data.power or 0) .. ")")
				r.sub.TextColor3 = ok and C.good or Color3.fromRGB(255, 190, 120)
				r.go.Text = "Teleport"
				r.go.BackgroundColor3 = C.moss
			else
				-- locked: tease what waits there
				r.sub.Text = "Recommended power " .. Config.Format(Config.ZoneRecPower(zone)) .. "  |  " .. Config.Format(zone.reward) .. " Flint per foe"
				r.sub.TextColor3 = C.muted
				r.go.Text = "Locked"
				r.go.BackgroundColor3 = C.stone
				r.sub.Text = "Clear " .. Config.Zones[zi - 1].name .. " to open the gate  |  Recommended power " .. Config.Format(Config.ZoneRecPower(zone))
			end
		end
	end
end

---------------------------------------------------------------- Quests window
do
	local _, body = makeWindow("Quests", "Daily Quests", Color3.fromRGB(196, 150, 60))
	local dailyRow = new("Frame", { BackgroundColor3 = C.inner, Size = UDim2.new(1, 0, 0, 74), Parent = body }, { corner(12), stroke(C.title, 3) })
	iconTile(dailyRow, "gift", Color3.fromRGB(214, 70, 80), 58, UDim2.fromOffset(8, 8))
	label({ Text = "Daily Reward", TextColor3 = C.title, TextXAlignment = Enum.TextXAlignment.Left, Size = UDim2.new(0.5, 0, 0, 28), Position = UDim2.fromOffset(76, 8), Parent = dailyRow })
	local dailySub = label({ Text = "", TextColor3 = C.muted, TextXAlignment = Enum.TextXAlignment.Left, Size = UDim2.new(0.5, 0, 0, 22), Position = UDim2.fromOffset(76, 42), Parent = dailyRow })
	local dailyBtn = button({ Text = "", Color = C.moss, Size = UDim2.new(0.38, -10, 0, 48), Position = UDim2.new(0.62, 0, 0, 13), Parent = dailyRow }, function()
		request("ClaimDaily")
	end)
	local list = new("Frame", { BackgroundTransparency = 1, Position = UDim2.fromOffset(0, 84), Size = UDim2.new(1, 0, 1, -84), Parent = body }, {
		new("UIListLayout", { Padding = UDim.new(0, 8) }),
	})
	local rows = {}
	for i = 1, 3 do
		local row = new("Frame", { BackgroundColor3 = C.inner, Size = UDim2.new(1, 0, 0, 74), LayoutOrder = i, Parent = list }, { corner(12), stroke(C.dark, 2) })
		local qtile = iconTile(row, "power", Color3.fromRGB(70, 110, 150), 58, UDim2.fromOffset(8, 8))
		local name = label({ Text = "", TextColor3 = C.title, TextXAlignment = Enum.TextXAlignment.Left, Size = UDim2.new(0.55, 0, 0, 28), Position = UDim2.fromOffset(76, 6), Parent = row })
		local back = new("Frame", { BackgroundColor3 = C.dark, Position = UDim2.fromOffset(76, 44), Size = UDim2.new(0.5, 0, 0, 18), Parent = row }, { corner(9) })
		local fill = new("Frame", { BackgroundColor3 = C.moss, Size = UDim2.fromScale(0, 1), Parent = back }, { corner(9) })
		local prog = label({ Text = "", Size = UDim2.fromScale(1, 1), Parent = back })
		prog.ZIndex = 2
		local btn = button({ Text = "", Color = C.stone, Size = UDim2.new(0.38, -10, 0, 48), Position = UDim2.new(0.62, 0, 0, 13), Parent = row }, function()
			request("ClaimQuest", i)
		end)
		rows[i] = { row = row, name = name, fill = fill, prog = prog, btn = btn, tile = qtile }
	end
	refreshers.Quests = function()
		if not data then return end
		local d = data.daily
		if d then
			if d.ready then
				dailyBtn.Text = "Claim " .. Config.Format(d.reward)
				dailyBtn.BackgroundColor3 = C.moss
				dailySub.Text = "Streak: day " .. d.nextStreak .. " of 7"
			else
				dailyBtn.Text = "Claimed"
				dailyBtn.BackgroundColor3 = C.stone
				dailySub.Text = "Streak: " .. d.streak .. " - back tomorrow"
			end
		end
		for i, r in ipairs(rows) do
			local q = data.quests and data.quests[i]
			r.row.Visible = q ~= nil
			if q then
				r.name.Text = q.desc
				local QICON = { ["Monster Hunter"] = "power", ["Wave Clearer"] = "map", ["Roll Master"] = "shrine" }
				local want = QICON[q.name] or "trophy"
				for _, d in ipairs(r.tile:GetChildren()) do
					if d.Name:sub(1, 5) == "Icon_" then d:Destroy() end
				end
				drawIcon(r.tile, want, 44)
				r.fill.Size = UDim2.new(math.clamp(q.progress / q.target, 0, 1), 0, 1, 0)
				r.prog.Text = q.progress .. " / " .. q.target
				if q.claimed then
					r.btn.Text = "Done"
					r.btn.BackgroundColor3 = C.stone
				elseif q.progress >= q.target then
					r.btn.Text = "Claim " .. Config.Format(q.reward)
					r.btn.BackgroundColor3 = C.moss
				else
					r.btn.Text = Config.Format(q.reward) .. " " .. Config.CurrencyName
					r.btn.BackgroundColor3 = C.stone
				end
			end
		end
	end
end

---------------------------------------------------------------- Codex window
do
	local _, body = makeWindow("Codex", "Unit Index", Color3.fromRGB(126, 96, 190), UDim2.fromOffset(720, 590))
	local summary = label({ Text = "", TextColor3 = C.title, TextSize = 15, TextXAlignment = Enum.TextXAlignment.Left, Size = UDim2.new(0.5, 0, 0, 34), Parent = body })
	local kindFilter, missingOnly = "All", false
	local filterBtns = {}
	local function addFilter(key, text, x)
		filterBtns[key] = button({ Text = text, Color = C.stone, Size = UDim2.new(0.12, -4, 0, 32), Position = UDim2.new(x, 0, 0, 1), Parent = body }, function()
			if key == "Missing" then missingOnly = not missingOnly else kindFilter = key end
			if refreshers.Codex then refreshers.Codex() end
		end)
	end
	addFilter("All", "All", 0.5)
	addFilter("Tribe", "Tribe", 0.62)
	addFilter("Dino", "Dino", 0.74)
	addFilter("Missing", "Missing", 0.86)
	local detailPanel = new("Frame", { BackgroundColor3 = C.inner, Position = UDim2.new(0, 0, 1, -104), Size = UDim2.new(1, 0, 0, 104), Parent = body }, { corner(10), stroke(C.dark, 2) })
	local detail = new("Frame", { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Parent = detailPanel })
	local scroll = new("ScrollingFrame", {
		BackgroundTransparency = 1, BorderSizePixel = 0, Position = UDim2.fromOffset(0, 38), Size = UDim2.new(1, 0, 1, -148),
		ScrollBarThickness = 6, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, Parent = body,
	}, { new("UIListLayout", { Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder }) })
	local order = { "Common", "Uncommon", "Rare", "Epic", "Legendary", "Primal" }
	refreshers.Codex = function()
		if not data then return end
		local found = data.codexCount or 0
		local total, kt, kd, gt, gd = 0, 0, 0, 0, 0
		for id, u in pairs(Config.Units) do
			total += 1
			local got = data.codex and data.codex[id]
			if u.kind == "Dino" then kd += 1 if got then gd += 1 end else kt += 1 if got then gt += 1 end end
		end
		summary.Text = "Collected " .. found .. " / " .. total .. "  (+" .. math.floor(found * Config.CodexDamage * 100) .. "% damage)\nTribe " .. gt .. "/" .. kt .. "   Dino " .. gd .. "/" .. kd
		for key, b in pairs(filterBtns) do
			local on = (key == "Missing" and missingOnly) or key == kindFilter
			b.BackgroundColor3 = on and C.moss or C.stone
		end
		if #detail:GetChildren() == 0 then
			local first = Config.UnitsOfRarity("Common")[1]
			if first then fillDetail(detail, first, 0, data.codex and data.codex[first] and true or false) end
		end
		clearChildren(scroll, "UIListLayout")
		for idx, rarity in ipairs(order) do
			local ids = Config.UnitsOfRarity(rarity)
			local shown = {}
			for _, id in ipairs(ids) do
				local cu = Config.Units[id]
				local okKind = kindFilter == "All" or cu.kind == kindFilter
				local okMiss = (not missingOnly) or not (data.codex and data.codex[id])
				if okKind and okMiss then table.insert(shown, id) end
			end
			if #shown > 0 then
				local rc = Config.Rarities[rarity].color
				local got = 0
				for _, id in ipairs(ids) do
					if data.codex and data.codex[id] then got += 1 end
				end
				local section = new("Frame", { BackgroundColor3 = C.inner, AutomaticSize = Enum.AutomaticSize.Y, Size = UDim2.new(1, -8, 0, 0), LayoutOrder = idx, Parent = scroll },
					{ corner(10), stroke(rc, 2), pad(8), new("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }) })
				local head = new("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 34), LayoutOrder = 1, Parent = section })
				label({ Text = rarity .. "  " .. got .. "/" .. #ids, TextColor3 = rc, TextXAlignment = Enum.TextXAlignment.Left, Size = UDim2.new(0.5, 0, 1, 0), Parent = head })
				local claimed = data.codexClaimed and data.codexClaimed[rarity]
				local complete = got == #ids
				local reward = data.codexReward and data.codexReward[rarity] or 0
				button({
					Text = claimed and "Claimed" or (complete and ("Claim " .. Config.Format(reward)) or (Config.Format(reward) .. " " .. Config.CurrencyName)),
					Color = (complete and not claimed) and C.moss or C.stone, Size = UDim2.new(0.4, 0, 0, 30),
					AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Parent = head,
				}, function()
					if complete and not claimed then request("ClaimCodex", rarity) end
				end)
				local grid = new("Frame", { BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.Y, Size = UDim2.new(1, 0, 0, 0), LayoutOrder = 2, Parent = section },
					{ new("UIGridLayout", { CellSize = UDim2.fromOffset(150, 62), CellPadding = UDim2.fromOffset(6, 6), SortOrder = Enum.SortOrder.LayoutOrder }) })
				for i, id in ipairs(shown) do
					local cfg = Config.Units[id]
					local seen = data.codex and data.codex[id]
					local cell = new("TextButton", { Text = "", AutoButtonColor = false, BackgroundColor3 = seen and C.panel or C.dark, LayoutOrder = i, Parent = grid }, { corner(8), stroke(seen and rc or C.panel, 2) })
					local pmed = new("Frame", { BackgroundColor3 = seen and rc or C.panel, Position = UDim2.fromOffset(5, 5), Size = UDim2.fromOffset(52, 52), Parent = cell },
						{ corner(10), stroke(shade(seen and rc or C.panel, 0.5), 2), new("UIGradient", { Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(150, 150, 150)), Rotation = 90 }) })
					local pcfg = seen and cfg or { kind = cfg.kind, color = rgb(34, 28, 28), accent = rgb(34, 28, 28), flies = cfg.flies, rarity = cfg.rarity }
					local pp = drawUnit(pmed, pcfg, 46)
					pp.AnchorPoint = Vector2.new(0.5, 0.5)
					pp.Position = UDim2.fromScale(0.5, 0.5)
					label({ Text = seen and cfg.name or "???", TextColor3 = seen and C.text or C.muted, TextXAlignment = Enum.TextXAlignment.Left, Size = UDim2.new(1, -66, 0, 26), Position = UDim2.fromOffset(62, 6), Parent = cell })
					label({ Text = seen and (Config.Format(cfg.power) .. " dmg  +" .. Config.UnitHealth(id, 0) .. " hp") or "Undiscovered", TextColor3 = C.muted, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left, Size = UDim2.new(1, -66, 0, 18), Position = UDim2.fromOffset(62, 34), Parent = cell })
					cell.MouseEnter:Connect(function() fillDetail(detail, id, 0, seen and true or false) end)
					cell.Activated:Connect(function() fillDetail(detail, id, 0, seen and true or false) end)
				end
			end
		end
	end
end

---------------------------------------------------------------- Ranks window (global leaderboard)
do
	local teal = Color3.fromRGB(52, 150, 140)
	local _, body = makeWindow("Ranks", "Leaderboard", teal, UDim2.fromOffset(560, 470))
	local board = "Power"
	local lastFetch, lastBoard = 0, nil
	local tabs = {}
	local status = label({ Text = "", TextColor3 = C.muted, Size = UDim2.new(1, 0, 0, 24), Position = UDim2.fromOffset(0, 44), Parent = body })
	local scroll = new("ScrollingFrame", {
		BackgroundTransparency = 1, BorderSizePixel = 0, Position = UDim2.fromOffset(0, 72), Size = UDim2.new(1, 0, 1, -72),
		ScrollBarThickness = 6, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, Parent = body,
	}, { new("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }) })
	local function medal(rank)
		if rank == 1 then return Color3.fromRGB(255, 214, 90) end
		if rank == 2 then return Color3.fromRGB(215, 220, 230) end
		if rank == 3 then return Color3.fromRGB(214, 150, 96) end
		return C.text
	end
	local function load()
		status.Text = "Loading..."
		clearChildren(scroll, "UIListLayout")
		local mine = board
		local res = request("Leaderboard", mine)
		if mine ~= board then return end -- tab changed while waiting
		lastFetch, lastBoard = os.clock(), board
		if not res or not res.ok then
			status.Text = "Leaderboard unavailable right now"
			lastFetch = 0
			return
		end
		status.Text = (#res.rows == 0) and "No scores yet - be the first!" or ""
		for _, r in ipairs(res.rows) do
			local you = r.userId == player.UserId
			local row = new("Frame", { BackgroundColor3 = you and C.panel or C.inner, Size = UDim2.new(1, -8, 0, 44), LayoutOrder = r.rank, Parent = scroll },
				{ corner(10), stroke(you and C.title or C.dark, you and 3 or 1.5) })
			local mc = (r.rank <= 3) and medal(r.rank) or C.stone
			local mdl = new("Frame", { BackgroundColor3 = mc, Position = UDim2.fromOffset(6, 6), Size = UDim2.fromOffset(32, 32), Parent = row },
				{ corner(16), stroke(shade(mc, 0.55), 2), new("UIGradient", { Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(160, 160, 160)), Rotation = 90 }) })
			label({ Text = tostring(r.rank), TextColor3 = Color3.new(1, 1, 1), Size = UDim2.fromScale(1, 1), Parent = mdl })
			label({ Text = r.name .. (you and "  (you)" or ""), TextColor3 = you and C.title or C.text, Size = UDim2.new(0.55, 0, 1, -10), Position = UDim2.fromOffset(48, 5), TextXAlignment = Enum.TextXAlignment.Left, Parent = row })
			label({ Text = Config.Format(r.value), TextColor3 = C.muted, Size = UDim2.new(0.25, 0, 1, -10), AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -10, 0, 5), TextXAlignment = Enum.TextXAlignment.Right, Parent = row })
		end
	end
	local function setTab(name)
		board = name
		for n, b in pairs(tabs) do
			b.BackgroundColor3 = (n == name) and teal or C.stone
		end
		task.spawn(load)
	end
	local tabRow = new("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 36), Parent = body }, {
		new("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 8) }),
	})
	for _, t in ipairs({ { "Power", "Team Power" }, { "Rebirths", "Rebirths" } }) do
		tabs[t[1]] = button({ Text = t[2], Color = C.stone, Size = UDim2.fromOffset(160, 34), Parent = tabRow }, function() setTab(t[1]) end)
	end
	refreshers.Ranks = function()
		-- called on open and on every data push: only refetch when stale
		for n, b in pairs(tabs) do b.BackgroundColor3 = (n == board) and teal or C.stone end
		if lastBoard ~= board or os.clock() - lastFetch > 30 then
			lastBoard = board
			lastFetch = os.clock()
			task.spawn(load)
		end
	end
end

---------------------------------------------------------------- wave panel (top)
local wavePanel = new("Frame", {
	Visible = false, BackgroundColor3 = C.panel, AnchorPoint = Vector2.new(0.5, 0),
	Position = UDim2.new(0.5, 0, 0, 46), Size = UDim2.fromOffset(300, 46), BackgroundTransparency = 0.25, Parent = gui,
}, { corner(12), stroke(C.edge, 2), new("UIScale", { Scale = 0.9 }) })
local waveTitle = label({ Text = "", TextColor3 = C.title, Size = UDim2.new(1, -80, 0, 20), Position = UDim2.fromOffset(10, 3), TextXAlignment = Enum.TextXAlignment.Left, Parent = wavePanel })
local waveSub = label({ Text = "", Size = UDim2.new(1, -80, 0, 16), Position = UDim2.fromOffset(10, 26), TextXAlignment = Enum.TextXAlignment.Left, Parent = wavePanel })
button({ Text = "Lobby", Color = C.clay, Size = UDim2.fromOffset(62, 34), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0), Parent = wavePanel }, function()
	request("Home")
end)

local function refreshWave()
	if atkBtn then atkBtn.Visible = waveState ~= nil end
	if goalTracker then goalTracker.Position = UDim2.new(0.5, 0, 0, waveState and 100 or 62) end
	if not waveState then
		wavePanel.Visible = false
		return
	end
	wavePanel.Visible = true
	waveTitle.Text = waveState.zone
	local foes = waveState.alive > 0 and (waveState.alive .. " foes left") or "Next wave..."
	waveSub.Text = (waveState.boss and "BOSS " or "") .. "Wave " .. waveState.wave .. "  |  " .. foes
	waveSub.TextColor3 = waveState.boss and C.bad or C.text
end

---------------------------------------------------------------- banner
local banner = label({
	Text = "", Visible = false, TextColor3 = C.title, AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.fromScale(0.5, 0.18), Size = UDim2.fromOffset(360, 54), TextTransparency = 0.1, Parent = gui,
})
local function showBanner(text, isBoss)
	banner.Text = text
	banner.TextColor3 = isBoss and C.bad or C.title
	banner.Visible = true
	banner.TextTransparency = 0
	banner.Size = UDim2.fromOffset(200, 30)
	TweenService:Create(banner, TweenInfo.new(0.3, Enum.EasingStyle.Back), { Size = UDim2.fromOffset(360, 54) }):Play()
	task.delay(1.1, function()
		TweenService:Create(banner, TweenInfo.new(0.4), { TextTransparency = 1 }):Play()
		task.wait(0.4)
		if banner.TextTransparency >= 0.99 then banner.Visible = false end
	end)
end

---------------------------------------------------------------- summon reveal
local reveal = new("Frame", {
	Visible = false, BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 0.45,
	Size = UDim2.fromScale(1, 1), ZIndex = 20, Parent = gui,
})
local revealRow = new("Frame", {
	BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
	Size = UDim2.fromOffset(640, 300), ZIndex = 21, Parent = reveal,
}, {
	new("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, HorizontalAlignment = Enum.HorizontalAlignment.Center, Padding = UDim.new(0, 16) }),
})
local revealToken = 0
local revealBusy = false -- true while the lever reel is spinning: the card cannot be dismissed
local lastShrine, lastCount = nil, 1
local againBtn = button({
	Text = "", Color = C.moss, Size = UDim2.fromOffset(280, 50), AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0.5, 168), ZIndex = 40, Parent = reveal,
}, function()
	if revealBusy then return end
	request("Roll")
end)
againBtn.Visible = false
local instantBtn
local function hideReveal()
	revealBusy = false
	reveal.Visible = false
	againBtn.Visible = false
	if instantBtn then instantBtn.Visible = false end
end
reveal.InputBegan:Connect(function(input)
	if revealBusy then return end
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		hideReveal()
	end
end)

instantBtn = button({
	Text = "Skip the wait: Instant Roll  R$" .. Config.InstantPrice, Color = Color3.fromRGB(60, 160, 90), Size = UDim2.fromOffset(300, 40),
	AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0.5, 226), ZIndex = 40, TextSize = 16, TextScaled = false, Parent = reveal,
}, function()
	request("BuyInstant")
end)
instantBtn.Visible = false

local function showSummon(results, shrineId)
	revealToken += 1
	lastShrine, lastCount = shrineId, #results
	local shrine = Config.GetShrine(shrineId)
	againBtn.Visible = false
	local token = revealToken
	clearChildren(revealRow, "UIListLayout")
	reveal.Visible = true
	local oddsList = shrine and Config.ShrineOdds(shrine, myMults().luck)
	local fast = autoRolling or shrine == nil or (data and data.instantRoll == true) -- Auto Roll, fusing and the Instant Roll pass skip the reel
	revealBusy = not fast
	local pending = #results
	if instantBtn then instantBtn.Visible = not fast and not (data and data.instantRoll) end
	local pool = {}
	if shrine then
		for _, e in ipairs(shrine.pool) do table.insert(pool, e[1]) end
	else
		for id in pairs(Config.Units) do table.insert(pool, id) end
		table.sort(pool)
	end
	for i, r in ipairs(results) do
		local rar, cfg = rarityOf(r.id)
		local oneIn
		if oddsList and (r.tier or 0) == 0 then
			for _, e in ipairs(oddsList) do
				if e.id == r.id then oneIn = math.max(1, math.floor(1 / e.chance + 0.5)) end
			end
		end
		local card = new("Frame", {
			BackgroundColor3 = C.panel, Size = UDim2.fromOffset(190, 300), LayoutOrder = i, ZIndex = 22, Parent = revealRow,
		}, { corner(14), stroke(C.edge, 4) })
		local cardStroke = card:FindFirstChildOfClass("UIStroke")
		local sc = new("UIScale", { Scale = 0.1, Parent = card })
		local tag = new("Frame", { BackgroundColor3 = C.dark, Position = UDim2.fromOffset(10, 8), Size = UDim2.new(1, -20, 0, 28), ZIndex = 23, Parent = card }, { corner(10), stroke(C.edge, 2) })
		local tagText = label({ Text = "Rolling...", TextColor3 = C.muted, Size = UDim2.fromScale(1, 1), ZIndex = 24, Parent = tag })
		local med = new("Frame", {
			BackgroundColor3 = C.stone, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 44), Size = UDim2.fromOffset(100, 100), ZIndex = 23, Parent = card,
		}, { corner(18), stroke(C.dark, 3), new("UIGradient", { Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(150, 150, 150)), Rotation = 90 }) })
		local nameL = label({ Text = "?", Size = UDim2.new(1, -12, 0, 28), Position = UDim2.fromOffset(6, 150), ZIndex = 23, Parent = card })
		local rarL = label({ Text = "", Size = UDim2.new(1, -12, 0, 22), Position = UDim2.fromOffset(6, 178), ZIndex = 23, Parent = card })
		local function setFace(id, tier)
			local rr, cc = rarityOf(id)
			local old = med:FindFirstChild("Portrait")
			if old then old:Destroy() end
			local pf = drawUnit(med, cc, 88)
			pf.AnchorPoint = Vector2.new(0.5, 0.5)
			pf.Position = UDim2.fromScale(0.5, 0.5)
			pf.ZIndex = 24
			for _, d in ipairs(pf:GetDescendants()) do
				if d:IsA("GuiObject") then d.ZIndex = 24 end
			end
			med.BackgroundColor3 = rr.color
			cardStroke.Color = rr.color
			nameL.Text = Config.TierName(tier) .. cc.name
			rarL.Text = cc.rarity
			rarL.TextColor3 = rr.color
		end
		setFace(pool[math.random(#pool)], 0)
		local function celebrate()
			sc.Scale = 1
			TweenService:Create(sc, TweenInfo.new(0.3, Enum.EasingStyle.Back), { Scale = 1 }):Play()
			if rar.order >= 3 and card.Parent then
				card.ClipsDescendants = true
				local shine = new("Frame", {
					BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.78, BorderSizePixel = 0, Rotation = 20,
					Size = UDim2.new(0, 36, 1.6, 0), Position = UDim2.new(-0.4, 0, -0.3, 0), ZIndex = 27, Parent = card,
				})
				task.spawn(function()
					while card.Parent and revealToken == token do
						shine.Position = UDim2.new(-0.4, 0, -0.3, 0)
						TweenService:Create(shine, TweenInfo.new(0.9, Enum.EasingStyle.Quad), { Position = UDim2.new(1.2, 0, -0.3, 0) }):Play()
						task.wait(1.6)
					end
				end)
				TweenService:Create(cardStroke, TweenInfo.new(0.7, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { Thickness = 8 }):Play()
			end
			if rar.order >= 5 and card.Parent then
				local origin = card.AbsolutePosition + card.AbsoluteSize / 2
				for k = 1, 16 do
					local ang = (k / 16) * math.pi * 2
					local dot = new("Frame", {
						BackgroundColor3 = k % 2 == 0 and rar.color or Color3.new(1, 1, 1), BorderSizePixel = 0, Rotation = 45,
						Size = UDim2.fromOffset(12, 12), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(origin.X, origin.Y), ZIndex = 30, Parent = reveal,
					})
					TweenService:Create(dot, TweenInfo.new(0.9, Enum.EasingStyle.Quad), {
						Position = UDim2.fromOffset(origin.X + math.cos(ang) * 190, origin.Y + math.sin(ang) * 190), BackgroundTransparency = 1, Size = UDim2.fromOffset(3, 3),
					}):Play()
					Debris:AddItem(dot, 1)
				end
			end
			if rar.order >= 6 then
				local flash = new("Frame", { BackgroundColor3 = rar.color, BackgroundTransparency = 0.4, BorderSizePixel = 0, Size = UDim2.fromScale(1, 1), ZIndex = 21, Parent = reveal })
				TweenService:Create(flash, TweenInfo.new(0.8), { BackgroundTransparency = 1 }):Play()
				Debris:AddItem(flash, 1)
			end
			if rar.order >= 4 then
				toast("Wow! " .. cfg.rarity .. " " .. cfg.name .. "!", rar.color)
			end
		end
		local function land()
			if revealToken ~= token or not card.Parent then return end
			setFace(r.id, r.tier)
			if r.sold then rarL.Text = cfg.rarity .. " (auto-sold)" end
			pending -= 1
			if pending <= 0 and revealToken == token then revealBusy = false end
			-- rarity on top: "1 of 200"
			tag.BackgroundColor3 = rar.color:Lerp(C.dark, 0.35)
			tagText.TextColor3 = Color3.new(1, 1, 1)
			tagText.Text = oneIn and ("1 of " .. Config.Format(oneIn)) or "Merged!"
			local tst = tag:FindFirstChildOfClass("UIStroke")
			if tst then tst.Color = rar.color end
			tag.Size = UDim2.new(1, -20, 0, 28)
			TweenService:Create(tag, TweenInfo.new(0.3, Enum.EasingStyle.Back), { Size = UDim2.new(1, -20, 0, 34) }):Play()
			for k, row in ipairs(statList(r.id, r.tier)) do
				local y = 208 + (k - 1) * 17
				label({ Text = row[1], TextColor3 = C.muted, TextSize = 14, TextXAlignment = Enum.TextXAlignment.Left, Size = UDim2.new(0.5, -14, 0, 17), Position = UDim2.fromOffset(16, y), ZIndex = 23, Parent = card })
				label({ Text = row[2], TextColor3 = row[3], TextSize = 15, TextXAlignment = Enum.TextXAlignment.Right, Size = UDim2.new(0.5, -14, 0, 17), Position = UDim2.new(0.5, 0, 0, y), ZIndex = 23, Parent = card })
			end
			celebrate()
		end
		task.delay((i - 1) * 0.18, function()
			if revealToken ~= token or not card.Parent then return end
			TweenService:Create(sc, TweenInfo.new(0.35, Enum.EasingStyle.Back), { Scale = 1 }):Play()
			if fast then
				task.wait(0.35)
				land()
				return
			end
			-- slot-machine reel: flip through units, slowing down, then land on the real result
			local steps = 13 + (i - 1) * 3
			local last = nil
			for k = 1, steps do
				if revealToken ~= token or not card.Parent then return end
				local pick = pool[math.random(#pool)]
				if pick == last then pick = pool[math.random(#pool)] end
				last = pick
				setFace(pick, 0)
				tagText.Text = "Rolling..."
				task.wait(0.05 * 1.17 ^ k)
			end
			land()
		end)
	end
	task.delay(fast and 4 or 9, function()
		if revealToken == token then hideReveal() end
	end)
	task.delay(fast and 1 or 8, function()
		if revealToken == token then revealBusy = false end
	end)
end


---------------------------------------------------------------- world travel gate + second roller pedestal
task.spawn(function()
	local PPS = game:GetService("ProximityPromptService")
	PPS.PromptTriggered:Connect(function(prompt)
		if prompt:GetAttribute("OpenWorlds") then showWindow("Zones") end
	end)
	local map = workspace:WaitForChild("FangFlintMap", 30)
	local camp = map and map:WaitForChild("Camp", 30)
	local r2 = camp and camp:WaitForChild("Roller2Shrine", 30)
	if not r2 then return end
	local original = {}
	for _, d in ipairs(r2:GetDescendants()) do
		if d:IsA("BasePart") then original[d] = d.Transparency end
	end
	local lastOwned
	while true do
		local owned = data and data.rollerTwo == true
		if owned ~= lastOwned and data then
			lastOwned = owned
			for part, t in pairs(original) do
				if part.Parent then part.Transparency = owned and t or math.max(t, 0.72) end
			end
			for _, d in ipairs(r2:GetDescendants()) do
				if d:IsA("ParticleEmitter") or d:IsA("Fire") or d:IsA("PointLight") then d.Enabled = owned end
			end
		end
		task.wait(1)
	end
end)


---------------------------------------------------------------- soldiers standing on the roller pedestals
-- pulling the lever rolls a soldier on each pedestal (free). Buy the ones you like, or pull again.
do
	local pg = player:WaitForChild("PlayerGui")
	local slots = {}
	local function pedestalPart(slot)
		local map = workspace:FindFirstChild("FangFlintMap")
		local camp = map and map:FindFirstChild("Camp")
		local folder = camp and camp:FindFirstChild(slot == 1 and (Config.Shrines[1].id .. "Shrine") or "Roller2Shrine")
		return folder and folder:FindFirstChild("Crystal")
	end
	local function clearSlot(slot)
		local s = slots[slot]
		if s then
			s.token = (s.token or 0) + 1
			if s.gui then s.gui:Destroy() end
			slots[slot] = nil
		end
	end
	local function showOffer(slot, offer, fast)
		clearSlot(slot)
		local part = pedestalPart(slot)
		if not part then return end
		local rar, cfg = rarityOf(offer.id)
		local bb = new("BillboardGui", {
			Name = "Offer" .. slot, Adornee = part, Size = UDim2.fromOffset(250, 330), StudsOffset = Vector3.new(0, 15, 0), AlwaysOnTop = true,
			LightInfluence = 0, MaxDistance = 170, ResetOnSpawn = false, Parent = pg,
		})
		local card = new("Frame", { BackgroundColor3 = C.panel, Size = UDim2.fromScale(1, 1), Parent = bb }, { corner(16), stroke(C.edge, 4) })
		local cardStroke = card:FindFirstChildOfClass("UIStroke")
		local tag = new("Frame", { BackgroundColor3 = C.dark, Position = UDim2.fromOffset(12, 10), Size = UDim2.new(1, -24, 0, 32), Parent = card }, { corner(10), stroke(C.edge, 2) })
		local tagText = label({ Text = "Rolling...", TextColor3 = C.muted, Size = UDim2.fromScale(1, 1), Parent = tag })
		local med = new("Frame", { BackgroundColor3 = C.stone, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 52), Size = UDim2.fromOffset(110, 110), Parent = card },
			{ corner(20), stroke(C.dark, 3), new("UIGradient", { Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(150, 150, 150)), Rotation = 90 }) })
		local nameL = label({ Text = "?", Size = UDim2.new(1, -16, 0, 30), Position = UDim2.fromOffset(8, 168), Parent = card })
		local rarL = label({ Text = "", Size = UDim2.new(1, -16, 0, 22), Position = UDim2.fromOffset(8, 198), Parent = card })
		local buy = button({ Text = "...", Color = C.stone, Size = UDim2.new(1, -24, 0, 50), AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -12), Parent = card }, function()
			request("BuyOffer", slot)
		end)
		buy.Visible = false
		local s = { gui = bb, token = 0 }
		slots[slot] = s
		local token = s.token
		local function setFace(id)
			local rr, cc = rarityOf(id)
			local old = med:FindFirstChild("Portrait")
			if old then old:Destroy() end
			local pf = drawUnit(med, cc, 94)
			pf.AnchorPoint = Vector2.new(0.5, 0.5)
			pf.Position = UDim2.fromScale(0.5, 0.5)
			med.BackgroundColor3 = rr.color
			cardStroke.Color = rr.color
			nameL.Text = cc.name
			rarL.Text = cc.rarity
			rarL.TextColor3 = rr.color
		end
		local pool = {}
		for _, e in ipairs(Config.Shrines[1].pool) do table.insert(pool, e[1]) end
		local function land()
			if s.token ~= token or not bb.Parent then return end
			setFace(offer.id)
			local oneIn
			for _, e in ipairs(Config.ShrineOdds(Config.Shrines[1], myMults().luck)) do
				if e.id == offer.id then oneIn = math.max(1, math.floor(1 / e.chance + 0.5)) end
			end
			tag.BackgroundColor3 = rar.color:Lerp(C.dark, 0.35)
			tagText.TextColor3 = Color3.new(1, 1, 1)
			tagText.Text = oneIn and ("1 of " .. Config.Format(oneIn)) or "Rare find!"
			tag:FindFirstChildOfClass("UIStroke").Color = rar.color
			for k, row in ipairs(statList(offer.id, 0)) do
				if k <= 3 then
					local y = 224 + (k - 1) * 16
					label({ Text = row[1], TextColor3 = C.muted, TextSize = 14, TextXAlignment = Enum.TextXAlignment.Left, Size = UDim2.new(0.5, -18, 0, 16), Position = UDim2.fromOffset(18, y), Parent = card })
					label({ Text = row[2], TextColor3 = row[3], TextSize = 15, TextXAlignment = Enum.TextXAlignment.Right, Size = UDim2.new(0.5, -18, 0, 16), Position = UDim2.new(0.5, 0, 0, y), Parent = card })
				end
			end
			buy.Visible = true
			local function paint()
				local can = data and data.cash >= offer.price
				buy.Text = "Buy  " .. Config.Format(offer.price)
				buy.BackgroundColor3 = can and C.moss or C.stone
			end
			paint()
			s.paint = paint
			if rar.order >= 4 then
				TweenService:Create(cardStroke, TweenInfo.new(0.7, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { Thickness = 8 }):Play()
			end
			if rar.order >= 4 then toast("Wow! " .. cfg.rarity .. " " .. cfg.name .. "!", rar.color) end
		end
		setFace(pool[math.random(#pool)])
		if fast then
			land()
		else
			task.spawn(function()
				local last
				for k = 1, 14 do
					if s.token ~= token or not bb.Parent then return end
					local pick = pool[math.random(#pool)]
					if pick == last then pick = pool[math.random(#pool)] end
					last = pick
					setFace(pick)
					tagText.Text = "Rolling..."
					task.wait(0.04 * 1.17 ^ k)
				end
				land()
			end)
		end
	end
	EventRE.OnClientEvent:Connect(function(kind, offers, fast)
		if kind ~= "Offers" then return end
		currentOffers = currentOffers or {}
		for slot = 1, 2 do
			local o = offers[slot]
			if o == false then
				currentOffers[slot] = nil
				clearSlot(slot)
			elseif o then
				currentOffers[slot] = o
				showOffer(slot, o, fast)
			end
		end
	end)
	-- keep the Buy buttons green/grey as your Flint changes
	task.spawn(function()
		while true do
			task.wait(0.5)
			for _, s in pairs(slots) do
				if s.paint then s.paint() end
			end
		end
	end)
end

---------------------------------------------------------------- floating flint pops
local function pop(position, amount, isDmg)
	local anchor = Instance.new("Part")
	anchor.Anchored = true
	anchor.CanCollide = false
	anchor.CanQuery = false
	anchor.CanTouch = false
	anchor.Transparency = 1
	anchor.Size = Vector3.new(0.2, 0.2, 0.2)
	anchor.CFrame = CFrame.new(position + (isDmg and Vector3.new(math.random(-20, 20) / 10, 0, math.random(-20, 20) / 10) or Vector3.zero))
	anchor.Parent = workspace.CurrentCamera
	local bb = new("BillboardGui", { Size = isDmg and UDim2.fromOffset(70, 24) or UDim2.fromOffset(120, 36), AlwaysOnTop = true, Adornee = anchor, Parent = anchor })
	local l = label({ Text = (isDmg and "" or "+") .. Config.Format(amount), TextColor3 = isDmg and Color3.fromRGB(255, 235, 220) or C.title, Size = UDim2.fromScale(1, 1), Parent = bb })
	TweenService:Create(bb, TweenInfo.new(0.9), { StudsOffset = Vector3.new(0, 4, 0) }):Play()
	TweenService:Create(l, TweenInfo.new(0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { TextTransparency = 1 }):Play()
	game:GetService("Debris"):AddItem(anchor, 1)
end

---------------------------------------------------------------- Goals window + tracker
do
	local _, body = makeWindow("Goals", "Goals", Color3.fromRGB(86, 160, 120), UDim2.fromOffset(600, 470))
	local summary = label({ Text = "", TextColor3 = C.title, TextXAlignment = Enum.TextXAlignment.Left, Size = UDim2.new(1, 0, 0, 28), Parent = body })
	local scroll = new("ScrollingFrame", {
		BackgroundTransparency = 1, BorderSizePixel = 0, Position = UDim2.fromOffset(0, 34), Size = UDim2.new(1, 0, 1, -34),
		ScrollBarThickness = 6, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, Parent = body,
	}, { new("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }) })
	refreshers.Goals = function()
		if not data or not data.goals then return end
		local done = 0
		for _, g in ipairs(data.goals) do
			if g.claimed then done += 1 end
		end
		summary.Text = "Completed " .. done .. " / " .. #data.goals
		clearChildren(scroll, "UIListLayout")
		for i, g in ipairs(data.goals) do
			local ready = (not g.claimed) and g.progress >= g.target
			local row = new("Frame", { BackgroundColor3 = C.inner, Size = UDim2.new(1, -8, 0, 72), LayoutOrder = i, Parent = scroll }, { corner(12), stroke(ready and C.good or C.dark, ready and 3 or 2) })
			local ICONS = { summons = "shrine", kills = "power", upgradeLevels = "upgrade", maxWave = "map", maxTier = "tribe", zones = "map", codex = "book", bestRarity = "flint", rebirths = "trophy" }
			local tile = new("Frame", { BackgroundColor3 = g.claimed and C.stone or (ready and C.moss or Color3.fromRGB(70, 110, 150)), Position = UDim2.fromOffset(8, 8), Size = UDim2.fromOffset(56, 56), Parent = row },
				{ corner(12), stroke(C.dark, 2), new("UIGradient", { Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(165, 165, 165)), Rotation = 90 }) })
			local ic = drawIcon(tile, ICONS[g.stat] or "flint", 40)
			if g.claimed then
				for _, d in ipairs(ic:GetDescendants()) do
					if d:IsA("Frame") then d.BackgroundTransparency = 0.55 end
				end
			end
			label({ Text = g.name, TextColor3 = g.claimed and C.muted or C.title, TextXAlignment = Enum.TextXAlignment.Left, Size = UDim2.new(0.5, 0, 0, 24), Position = UDim2.fromOffset(74, 6), Parent = row })
			label({ Text = g.desc, TextColor3 = C.muted, TextXAlignment = Enum.TextXAlignment.Left, Size = UDim2.new(0.5, 0, 0, 18), Position = UDim2.fromOffset(74, 30), Parent = row })
			local frac = math.clamp(g.progress / g.target, 0, 1)
			local back = new("Frame", { BackgroundColor3 = C.dark, Position = UDim2.fromOffset(74, 52), Size = UDim2.new(0.5, 0, 0, 12), Parent = row }, { corner(6) })
			new("Frame", { BackgroundColor3 = (g.claimed or ready) and C.good or C.sky, Size = UDim2.new(frac, 0, 1, 0), Parent = back }, {
				corner(6), new("UIGradient", { Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(170, 170, 170)), Rotation = 90 }) })
			label({ Text = math.floor(g.progress) .. "/" .. g.target, Size = UDim2.fromScale(1, 1), TextSize = 11, TextScaled = false, Parent = back })
			button({
				Text = g.claimed and "Done" or (ready and ("Claim " .. Config.Format(g.reward)) or (Config.Format(g.reward) .. " " .. Config.CurrencyName)),
				Color = g.claimed and C.stone or (ready and C.moss or Color3.fromRGB(110, 96, 82)), Size = UDim2.new(0.3, 0, 0, 46), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0), Parent = row,
			}, function()
				if ready then request("ClaimGoal", g.id) end
			end)
		end
	end

	-- small tracker under the toasts' top-centre: shows the next goal, click to open the window
	goalTracker = button({
		Text = "", Color = Color3.fromRGB(86, 160, 120), Size = UDim2.fromOffset(300, 44),
		AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 62), Parent = gui,
	}, function()
		local w = windows.Goals
		if openWindow == w then
			w.Visible = false
			openWindow = nil
		else
			if openWindow then openWindow.Visible = false end
			w.Visible = true
			openWindow = w
			refreshers.Goals()
		end
	end)
	goalTracker.Name = "GoalTracker"
	goalTracker.Visible = false
	goalTracker.ZIndex = 0 -- windows draw above it
end

local function refreshGoalTracker()
	if not goalTracker or not data or not data.goals then return end
	local pick
	for _, g in ipairs(data.goals) do
		if not g.claimed and g.progress >= g.target then pick = g break end
	end
	if not pick then
		for _, g in ipairs(data.goals) do
			if not g.claimed then pick = g break end
		end
	end
	if not pick then
		goalTracker.Visible = false
		if updateRight then updateRight(nil) end
		return
	end
	goalTracker.Visible = false -- shown on the right-side Goals tile instead
	if updateRight then updateRight(pick) end
	if pick.progress >= pick.target then
		goalTracker.Text = "Goal ready: " .. pick.name .. " - claim!"
		goalTracker.BackgroundColor3 = C.moss
	else
		goalTracker.Text = pick.desc .. " " .. math.floor(pick.progress) .. "/" .. pick.target
		goalTracker.BackgroundColor3 = Color3.fromRGB(70, 110, 150)
	end
end

---------------------------------------------------------------- top bar (Home / Battle) + player attack
do
	local top = new("Frame", {
		Name = "TopBar", ZIndex = 0, BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 8), Size = UDim2.fromOffset(300, 46), Parent = gui,
	}, { new("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, HorizontalAlignment = Enum.HorizontalAlignment.Center, Padding = UDim.new(0, 10) }) })
	local topScale = new("UIScale", { Parent = top })
	button({ Text = "Lobby", Color = C.sky, Size = UDim2.fromOffset(140, 46), LayoutOrder = 1, Parent = top }, function()
		request("Home")
	end)
	button({ Text = "Battle", Color = Color3.fromRGB(214, 70, 50), Size = UDim2.fromOffset(140, 46), LayoutOrder = 2, Parent = top }, function()
		if not data then return end
		local pick
		for _, z in ipairs(Config.Zones) do
			if data.unlocked and data.unlocked[z.id] then pick = z end
		end
		if pick then request("Travel", pick.id) end
	end)

	atkBtn = button({
		Name = "Attack", Text = "ATTACK", Color = Color3.fromRGB(214, 70, 50), Size = UDim2.fromOffset(116, 116),
		AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -28, 1, -160), Parent = gui,
	})
	atkBtn.Visible = false
	atkBtn:FindFirstChildOfClass("UICorner").CornerRadius = UDim.new(0.5, 0)
	label({ Text = game:GetService("UserInputService").TouchEnabled and "" or "or click / F", TextColor3 = C.muted, Size = UDim2.fromOffset(116, 18), AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 1, 2), Parent = atkBtn })
	local function applyScale()
		local s = baseScale()
		topScale.Scale = s
		setBaseScale(atkBtn, s)
	end
	applyScale()
	local cam = workspace.CurrentCamera
	if cam then cam:GetPropertyChangedSignal("ViewportSize"):Connect(applyScale) end
	gui:GetAttributeChangedSignal("TestViewport"):Connect(applyScale)

	local holding = false
	local function startHold()
		if holding then return end
		holding = true
		task.spawn(function()
			while holding do
				if waveState then
					local ok, res = pcall(function() return RequestFn:InvokeServer("Attack") end)
					if ok and res and res.ok then
						local bs = atkBtn:FindFirstChild("ButtonScale")
						if bs then
							bs.Scale = baseScale() * 0.88
							TweenService:Create(bs, TweenInfo.new(0.2, Enum.EasingStyle.Back), { Scale = baseScale() }):Play()
						end
					end
				end
				task.wait(0.4)
			end
		end)
	end
	local function stopHold() holding = false end
	atkBtn.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then startHold() end
	end)
	atkBtn.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then stopHold() end
	end)
	UserInputService.InputBegan:Connect(function(input, processed)
		if processed then return end
		if input.KeyCode == Enum.KeyCode.F or input.UserInputType == Enum.UserInputType.MouseButton1 then startHold() end
	end)
	UserInputService.InputEnded:Connect(function(input)
		if input.KeyCode == Enum.KeyCode.F or input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then stopHold() end
	end)
end

---------------------------------------------------------------- Battle Pass window
local updatePass -- Pass tile refresher (defined in the right-side HUD block)
local function passState()
	local xp = (data and data.passXp) or 0
	local tier = Config.PassTier(xp)
	local into = xp - Config.PassTotalXp(tier)
	local need = tier < Config.PassTiers and Config.PassTierXp(tier + 1) or 1
	return xp, tier, into, need
end
local function passClaimable()
	if not data then return false end
	local _, tier = passState()
	for t = 1, tier do
		if not (data.passFree and data.passFree[tostring(t)]) then return true end
		if data.passPremium and not (data.passPrem and data.passPrem[tostring(t)]) then return true end
	end
	return false
end
do
	local PREM = Color3.fromRGB(150, 90, 220)
	local _, body = makeWindow("Pass", "Battle Pass", Color3.fromRGB(240, 170, 30), UDim2.fromOffset(760, 500))
	local tierLbl = label({ Text = "", TextColor3 = C.title, TextXAlignment = Enum.TextXAlignment.Left, Size = UDim2.fromOffset(150, 30), Parent = body })
	local barBack = new("Frame", { BackgroundColor3 = C.dark, Position = UDim2.fromOffset(150, 6), Size = UDim2.new(1, -420, 0, 20), Parent = body }, { corner(10), stroke(Color3.fromRGB(10, 8, 24), 2) })
	local barFill = new("Frame", { BackgroundColor3 = Color3.fromRGB(255, 200, 60), Size = UDim2.new(0, 0, 1, 0), Parent = barBack }, { corner(10),
		new("UIGradient", { Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(190, 190, 190)), Rotation = 90 }) })
	local barTxt = label({ Text = "", Size = UDim2.fromScale(1, 1), TextSize = 13, TextScaled = false, Parent = barBack })
	local premBtn = button({ Text = "", Color = PREM, Size = UDim2.fromOffset(240, 34), AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 2), Parent = body }, function()
		if data and not data.passPremium then request("BuyPass") end
	end)
	premBtn.TextSize = 17
	local hint = label({ Text = "Earn XP from kills (+1), boss kills (+10) and cleared waves (+5).", TextColor3 = C.muted, TextXAlignment = Enum.TextXAlignment.Left, Position = UDim2.fromOffset(0, 36), Size = UDim2.new(1, 0, 0, 20), TextSize = 14, TextScaled = false, Parent = body })
	local scroll = new("ScrollingFrame", {
		BackgroundTransparency = 1, BorderSizePixel = 0, Position = UDim2.fromOffset(0, 62), Size = UDim2.new(1, 0, 1, -62),
		ScrollBarThickness = 8, ScrollingDirection = Enum.ScrollingDirection.X, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.X, Parent = body,
	}, { new("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }) })

	local function rewardBox(parent, y, h, track, t, reached, zr)
		local prem = track == "prem"
		local flint, mins, unitId = Config.PassReward(t, zr, track)
		local key = prem and "passPrem" or "passFree"
		local claimed = (data[key] and data[key][tostring(t)]) and true or false
		local locked = prem and not data.passPremium
		local canClaim = reached and not claimed and not locked
		local base = prem and PREM or C.moss
		local box = new("Frame", { BackgroundColor3 = claimed and C.stone or (locked and Color3.fromRGB(70, 56, 96) or base), Position = UDim2.fromOffset(6, y), Size = UDim2.new(1, -12, 0, h), Parent = parent },
			{ corner(12), stroke(canClaim and Color3.fromRGB(255, 240, 150) or C.dark, canClaim and 3 or 2),
			  new("UIGradient", { Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(170, 170, 170)), Rotation = 90 }) })
		label({ Text = prem and "PREMIUM" or "FREE", TextColor3 = Color3.new(1, 1, 1), Size = UDim2.new(1, 0, 0, 16), Position = UDim2.fromOffset(0, 2), TextSize = 12, TextScaled = false, Parent = box })
		local yy = 20
		if unitId then
			local ucfg = Config.Units[unitId]
			local pf = new("Frame", { BackgroundTransparency = 1, Size = UDim2.fromOffset(38, 38), AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, yy), Parent = box })
			drawUnit(pf, ucfg, 38)
			label({ Text = ucfg.name, TextColor3 = Config.Rarities[ucfg.rarity].color, Size = UDim2.new(1, -4, 0, 14), Position = UDim2.fromOffset(2, yy + 38), TextSize = 11, TextScaled = false, Parent = box })
			yy += 54
		end
		local fl = new("Frame", { BackgroundTransparency = 1, Size = UDim2.fromOffset(26, 26), Position = UDim2.fromOffset(6, yy), Parent = box })
		drawIcon(fl, "flint", 24)
		label({ Text = "+" .. Config.Format(flint), TextColor3 = Color3.new(1, 1, 1), TextXAlignment = Enum.TextXAlignment.Left, Size = UDim2.new(1, -36, 0, 26), Position = UDim2.fromOffset(34, yy), TextSize = 15, TextScaled = false, Parent = box })
		yy += 28
		if mins > 0 then
			label({ Text = "+" .. mins .. "m 2X Flint", TextColor3 = Color3.fromRGB(255, 220, 110), Size = UDim2.new(1, 0, 0, 16), Position = UDim2.fromOffset(0, yy), TextSize = 12, TextScaled = false, Parent = box })
		end
		local btn = button({
			Text = claimed and "Claimed" or (canClaim and "CLAIM" or (locked and (reached and "Locked" or "Locked") or "Locked")),
			Color = claimed and C.stone or (canClaim and Color3.fromRGB(60, 190, 90) or Color3.fromRGB(96, 90, 110)),
			Size = UDim2.new(1, -12, 0, 24), AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -4), Parent = box,
		}, function()
			if canClaim then request("ClaimPass", t, track) end
		end)
		btn.TextSize = 13
	end

	refreshers.Pass = function()
		if not data then return end
		local xp, tier, into, need = passState()
		local zr = data.passZr or 1
		tierLbl.Text = "Tier " .. tier .. "/" .. Config.PassTiers
		barFill.Size = UDim2.new(tier >= Config.PassTiers and 1 or math.clamp(into / need, 0, 1), 0, 1, 0)
		barTxt.Text = tier >= Config.PassTiers and "MAX" or (into .. " / " .. need .. " XP")
		if data.passPremium then
			premBtn.Text = "PREMIUM ACTIVE"
			premBtn.BackgroundColor3 = C.stone
		else
			premBtn.Text = "Unlock Premium  R$" .. Config.PassPrice
			premBtn.BackgroundColor3 = PREM
		end
		clearChildren(scroll, "UIListLayout")
		for t = 1, Config.PassTiers do
			local reached = tier >= t
			local card = new("Frame", { BackgroundColor3 = reached and Color3.fromRGB(70, 60, 110) or C.inner, Size = UDim2.fromOffset(118, 318), LayoutOrder = t, Parent = scroll }, { corner(12), stroke(reached and Color3.fromRGB(255, 220, 110) or C.dark, 2) })
			label({ Text = "TIER " .. t, TextColor3 = reached and C.title or C.muted, Size = UDim2.new(1, 0, 0, 24), Position = UDim2.fromOffset(0, 2), TextSize = 16, TextScaled = false, Parent = card })
			rewardBox(card, 28, 136, "free", t, reached, zr)
			rewardBox(card, 170, 142, "prem", t, reached, zr)
		end
	end
end

---------------------------------------------------------------- lever upgrade boards (Luck + Army Size)
local boardRefreshers = {}
refreshBoards = function()
	for _, f in ipairs(boardRefreshers) do f() end
end
do
	local done = {}
	local function buildFace(part, face)
		local sg = new("SurfaceGui", {
			Name = "UpgradeBoardGui", Adornee = part, Face = face, SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud,
			PixelsPerStud = 60, LightInfluence = 0, ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, Parent = player:WaitForChild("PlayerGui"),
		})
		pcall(function() sg.MaxDistance = 70 end)
		label({ Text = "UPGRADES", TextColor3 = Color3.fromRGB(255, 226, 120), Size = UDim2.new(1, 0, 0, 62), Position = UDim2.fromOffset(0, 8), TextSize = 46, TextScaled = false, Parent = sg })
		local rows = {
			{ id = "Fortune", y = 76, icon = "shrine", title = "LUCK" },
			{ id = "Slots", y = 248, icon = "tribe", title = "ARMY SIZE" },
		}
		for _, r in ipairs(rows) do
			local up = Config.GetUpgrade(r.id)
			local row = new("Frame", { BackgroundColor3 = Color3.fromRGB(58, 48, 92), Size = UDim2.new(1, -40, 0, 160), Position = UDim2.fromOffset(20, r.y), Parent = sg }, { corner(18), stroke(Color3.fromRGB(10, 8, 24), 4) })
			local ico = new("Frame", { BackgroundTransparency = 1, Size = UDim2.fromOffset(120, 120), Position = UDim2.fromOffset(12, 20), Parent = row })
			drawIcon(ico, r.icon, 112)
			label({ Text = r.title, TextColor3 = Color3.new(1, 1, 1), TextXAlignment = Enum.TextXAlignment.Left, Size = UDim2.fromOffset(300, 44), Position = UDim2.fromOffset(140, 10), TextSize = 38, TextScaled = false, Parent = row })
			local info = label({ Text = "", TextColor3 = Color3.fromRGB(220, 215, 245), TextXAlignment = Enum.TextXAlignment.Left, Size = UDim2.fromOffset(300, 34), Position = UDim2.fromOffset(140, 54), TextSize = 26, TextScaled = false, Parent = row })
			local btn = new("TextButton", {
				Text = "", Font = Enum.Font.FredokaOne, TextSize = 34, TextColor3 = Color3.new(1, 1, 1), AutoButtonColor = false,
				BackgroundColor3 = Color3.fromRGB(60, 190, 90), Size = UDim2.fromOffset(190, 62), Position = UDim2.new(1, -208, 0, 80), Parent = row,
			}, { corner(14), stroke(Color3.fromRGB(20, 100, 40), 4) })
			btn.TextStrokeColor3 = Color3.fromRGB(10, 40, 20)
			btn.TextStrokeTransparency = 0
			btn.Activated:Connect(function() request("Upgrade", r.id) end)
			table.insert(boardRefreshers, function()
				if not data then return end
				local lvl = (data.upgrades and data.upgrades[r.id]) or 0
				local desc
				if r.id == "Fortune" then
					desc = "Lv " .. lvl .. "/" .. up.max .. "   +" .. (lvl * 10) .. "% rare luck"
				else
					desc = "Lv " .. lvl .. "/" .. up.max .. "   team size " .. data.slots
				end
				info.Text = desc
				if lvl >= up.max then
					btn.Text = "MAX"
					btn.BackgroundColor3 = Color3.fromRGB(120, 120, 130)
				else
					local cost = Config.UpgradeCost(up, lvl)
					btn.Text = "+ " .. Config.Format(cost)
					btn.BackgroundColor3 = data.cash >= cost and Color3.fromRGB(60, 190, 90) or Color3.fromRGB(120, 120, 130)
				end
			end)
		end
		return sg
	end
	-- the board shows on BOTH faces so it is never blank from the back; setupBoard is safe to call again
	local function setupBoard(part)
		if done[part] then return end
		done[part] = { buildFace(part, Enum.NormalId.Front), buildFace(part, Enum.NormalId.Back) }
	end
	-- boards may arrive late (map still loading / streamed in), so scan now, on every new part, and once more shortly after
	local function scan(root)
		for _, d in ipairs(root:GetDescendants()) do
			if d:GetAttribute("UpgradeBoard") then setupBoard(d) end
		end
	end
	task.spawn(function()
		local map = workspace:WaitForChild("FangFlintMap", 60)
		if not map then return end
		scan(map)
		map.DescendantAdded:Connect(function(d)
			if d:IsA("BasePart") and d:GetAttribute("UpgradeBoard") then setupBoard(d) end
		end)
		task.wait(3)
		scan(map)
		refreshBoards()
		-- watchdog: if a board's gui ever goes missing (respawn, streaming, reparenting) rebuild it
		while true do
			task.wait(2)
			local rebuilt = false
			for part, guis in pairs(done) do
				local gone = not part.Parent or not guis[1].Parent or guis[1].Adornee ~= part
				if gone then
					for _, g in ipairs(guis) do g:Destroy() end
					done[part] = nil
					if part.Parent then
						setupBoard(part)
						rebuilt = true
					end
				end
			end
			scan(map)
			if rebuilt then refreshBoards() end
		end
	end)
end

---------------------------------------------------------------- right-side HUD (invite / rewards / boost / goals)
do
	local right = new("Frame", { Name = "RightHud", BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -12, 0, 8), Size = UDim2.fromOffset(250, 280), Parent = gui })
	local rs = new("UIScale", { Parent = right })
	local function fit() rs.Scale = baseScale() end
	fit()
	task.spawn(function() -- windows are centred modals: hide the right-hand tiles while one is open so nothing overlaps
		while right.Parent do
			right.Visible = openWindow == nil
			task.wait(0.1)
		end
	end)
	gui:GetAttributeChangedSignal("TestViewport"):Connect(fit)
	do
		local cam = workspace.CurrentCamera
		if cam then cam:GetPropertyChangedSignal("ViewportSize"):Connect(fit) end
	end
	local function openByName(name)
		local w = windows[name]
		if not w then return end
		if openWindow == w then
			w.Visible = false
			openWindow = nil
		else
			if openWindow then openWindow.Visible = false end
			w.Visible = true
			openWindow = w
			if refreshers[name] then refreshers[name]() end
		end
	end
	local function stroked(btn)
		btn.TextStrokeColor3 = Color3.fromRGB(10, 10, 25)
		btn.TextStrokeTransparency = 0
		btn.TextColor3 = Color3.new(1, 1, 1)
	end

	-- Invite a Friend (Roblox's own invite prompt)
	local invite = button({
		Text = "Invite a Friend!", Color = Color3.fromRGB(40, 140, 240), Size = UDim2.fromOffset(118, 62), Position = UDim2.fromOffset(0, 0),
		TextScaled = false, TextSize = 16, TextWrapped = true, Parent = right,
	}, function()
		pcall(function()
			local SocialService = game:GetService("SocialService")
			if SocialService:CanSendGameInviteAsync(player) then SocialService:PromptGameInvite(player) end
		end)
	end)
	stroked(invite)

	-- Rewards (daily reward lives in the Quests window)
	local rewards = button({
		Text = "Rewards", Color = Color3.fromRGB(240, 170, 30), Size = UDim2.fromOffset(88, 62), Position = UDim2.fromOffset(126, 0),
		TextScaled = false, TextSize = 16, TextYAlignment = Enum.TextYAlignment.Bottom, Parent = right,
	}, function() openByName("Quests") end)
	stroked(rewards)
	local gift = new("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 40), Position = UDim2.fromOffset(0, -6), Parent = rewards })
	drawIcon(gift, "gift", 44)
	local rbadge = new("Frame", { Visible = false, BackgroundColor3 = Color3.fromRGB(255, 96, 64), Size = UDim2.fromOffset(13, 13), AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 1, 0, -2), Parent = rewards }, { corner(7), stroke(Color3.new(1, 1, 1), 1.5) })

	-- timed 2X Flint boost
	local boostChip = new("Frame", { Visible = false, BackgroundColor3 = Color3.fromRGB(240, 170, 30), Size = UDim2.fromOffset(214, 30), Position = UDim2.fromOffset(0, 70), Parent = right }, { corner(8), stroke(Color3.fromRGB(120, 70, 10), 2.5) })
	local boostLbl = label({ Text = "", TextColor3 = Color3.new(1, 1, 1), Size = UDim2.new(1, -10, 1, 0), Position = UDim2.fromOffset(5, 0), TextSize = 16, TextScaled = false, Parent = boostChip })
	boostLbl.TextStrokeColor3 = Color3.fromRGB(80, 40, 0)
	boostLbl.TextStrokeTransparency = 0

	-- Goals tile with a Claim state (our version of the reference's Battle Pass)
	local goals = button({
		Text = "", Color = Color3.fromRGB(70, 110, 150), Size = UDim2.fromOffset(214, 76), Position = UDim2.fromOffset(0, 106), Parent = right,
	}, function() openByName("Goals") end)
	local gicon = new("Frame", { BackgroundTransparency = 1, Size = UDim2.fromOffset(60, 60), Position = UDim2.fromOffset(6, 8), Parent = goals })
	drawIcon(gicon, "quest", 56)
	local gTitle = label({ Text = "Goals", TextColor3 = Color3.new(1, 1, 1), TextXAlignment = Enum.TextXAlignment.Left, Size = UDim2.new(1, -76, 0, 22), Position = UDim2.fromOffset(70, 6), TextSize = 19, TextScaled = false, Parent = goals })
	gTitle.TextStrokeColor3 = Color3.fromRGB(10, 10, 25)
	gTitle.TextStrokeTransparency = 0
	local gSub = label({ Text = "", TextColor3 = Color3.fromRGB(235, 240, 255), TextXAlignment = Enum.TextXAlignment.Left, TextWrapped = true, Size = UDim2.new(1, -76, 0, 20), Position = UDim2.fromOffset(70, 28), TextSize = 13, TextScaled = false, Parent = goals })
	local claim = new("TextLabel", {
		Text = "Claim!", Font = Enum.Font.FredokaOne, TextSize = 18, TextColor3 = Color3.new(1, 1, 1), BackgroundColor3 = Color3.fromRGB(60, 190, 90),
		Size = UDim2.new(1, -76, 0, 24), Position = UDim2.fromOffset(70, 46), Visible = false, Active = false, Parent = goals,
	}, { corner(8), stroke(Color3.fromRGB(20, 100, 40), 2) })
	local gbadge = new("Frame", { Visible = false, BackgroundColor3 = Color3.fromRGB(255, 96, 64), Size = UDim2.fromOffset(13, 13), AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 2, 0, -3), Parent = goals }, { corner(7), stroke(Color3.new(1, 1, 1), 1.5) })

	-- Battle Pass tile: tier + XP progress, Claim! when a reward is waiting
	local passBtn = button({
		Text = "", Color = Color3.fromRGB(150, 90, 220), Size = UDim2.fromOffset(214, 76), Position = UDim2.fromOffset(0, 190), Parent = right,
	}, function() openByName("Pass") end)
	local pIcon = new("Frame", { BackgroundTransparency = 1, Size = UDim2.fromOffset(60, 60), Position = UDim2.fromOffset(6, 8), Parent = passBtn })
	drawIcon(pIcon, "shop", 56)
	local pTitle = label({ Text = "Battle Pass", TextColor3 = Color3.new(1, 1, 1), TextXAlignment = Enum.TextXAlignment.Left, Size = UDim2.new(1, -76, 0, 22), Position = UDim2.fromOffset(70, 6), TextSize = 19, TextScaled = false, Parent = passBtn })
	pTitle.TextStrokeColor3 = Color3.fromRGB(10, 10, 25)
	pTitle.TextStrokeTransparency = 0
	local pSub = label({ Text = "", TextColor3 = Color3.fromRGB(240, 235, 255), TextXAlignment = Enum.TextXAlignment.Left, Size = UDim2.new(1, -76, 0, 18), Position = UDim2.fromOffset(70, 28), TextSize = 13, TextScaled = false, Parent = passBtn })
	local pBar = new("Frame", { BackgroundColor3 = C.dark, Size = UDim2.new(1, -80, 0, 10), Position = UDim2.fromOffset(70, 52), Parent = passBtn }, { corner(5) })
	local pFill = new("Frame", { BackgroundColor3 = Color3.fromRGB(255, 200, 60), Size = UDim2.new(0, 0, 1, 0), Parent = pBar }, { corner(5) })
	local pClaim = new("TextLabel", {
		Text = "Claim!", Font = Enum.Font.FredokaOne, TextSize = 16, TextColor3 = Color3.new(1, 1, 1), BackgroundColor3 = Color3.fromRGB(60, 190, 90),
		Size = UDim2.fromOffset(70, 22), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 2, 0, 0), ZIndex = 5, Visible = false, Active = false, Parent = passBtn,
	}, { corner(8), stroke(Color3.fromRGB(20, 100, 40), 2) })
	function updatePass()
		if not data then return end
		local _, tier, into, need = passState()
		pSub.Text = "Tier " .. tier .. "/" .. Config.PassTiers .. (tier < Config.PassTiers and ("   " .. into .. "/" .. need .. " XP") or "   MAX")
		pFill.Size = UDim2.new(tier >= Config.PassTiers and 1 or math.clamp(into / need, 0, 1), 0, 1, 0)
		pClaim.Visible = passClaimable()
		passBtn.BackgroundColor3 = pClaim.Visible and Color3.fromRGB(240, 150, 40) or Color3.fromRGB(150, 90, 220)
	end

	local nextGoal
	function updateRight(pick)
		nextGoal = pick
		if not pick then
			gSub.Text = "All goals done!"
			claim.Visible = false
			gbadge.Visible = false
			goals.BackgroundColor3 = Color3.fromRGB(70, 110, 150)
			return
		end
		if pick.progress >= pick.target then
			gSub.Text = pick.name
			claim.Visible = true
			gbadge.Visible = true
			goals.BackgroundColor3 = Color3.fromRGB(240, 150, 40)
		else
			gSub.Text = pick.desc .. " " .. math.floor(pick.progress) .. "/" .. pick.target
			claim.Visible = false
			gbadge.Visible = false
			goals.BackgroundColor3 = Color3.fromRGB(70, 110, 150)
		end
		gSub.Size = UDim2.new(1, -76, 0, claim.Visible and 20 or 44)
	end

	task.spawn(function()
		while true do
			task.wait(0.5)
			if data then
				updatePass()
				rbadge.Visible = data.daily and data.daily.ready == true
				local left = (data.boostUntil or 0) - os.time()
				if left > 0 then
					boostChip.Visible = true
					boostLbl.Text = string.format("2X FLINT   %d:%02d", math.floor(left / 60), left % 60)
				else
					boostChip.Visible = false
				end
			end
		end
	end)
end

---------------------------------------------------------------- HUD scaling + guide arrow
do
	local hudScale = new("UIScale", { Parent = hud })
	local menuLayout = menuGrid:FindFirstChildOfClass("UIGridLayout")
	local function apply()
		local s = baseScale()
		setBaseScale(goalTracker, s * 0.82)
		-- the left menu stays a vertical 2-column stack under the Roblox top bar; on short screens it just shrinks
		-- so it never runs into the currency rows at the bottom-left
		local vp = viewport()
		menuLayout.FillDirectionMaxCells = 2
		menuGrid.Size = UDim2.fromOffset(190, 4 * 98)
		hud.Size = menuGrid.Size
		local curH = (3 * 46 + 2 * 8) * currencyScale.Scale
		local avail = vp.Y - 64 - curH - 10
		hudScale.Scale = math.clamp(math.min(s * 0.78, avail / 392), 0.36, 0.78)
		hud.Position = UDim2.new(0, 14, 0, 58)
	end
	apply()
	local cam = workspace.CurrentCamera
	if cam then cam:GetPropertyChangedSignal("ViewportSize"):Connect(apply) end
	gui:GetAttributeChangedSignal("TestViewport"):Connect(apply)

	-- guide beam: points new players at the thing their next step needs
	local att0, att1, beam, arrow
	local function clear()
		if beam then beam:Destroy() beam = nil end
		if arrow then arrow:Destroy() arrow = nil end
		if att0 then att0:Destroy() att0 = nil end
		if att1 then att1:Destroy() att1 = nil end
	end
	local function targetPart()
		if not data then return nil end
		local lobby = workspace:FindFirstChild("FangFlintMap")
		if not lobby then return nil end
		local cost = Config.Shrines[1].cost
		if (data.summons or 0) == 0 and data.cash >= cost then
			local s = lobby:FindFirstChild("EmberShrine", true)
			return s and s:FindFirstChild("Crystal")
		end
		local anyKill = false
		for _, v in pairs(data.bestWave or {}) do if v > 0 then anyKill = true end end
		if (data.summons or 0) > 0 and not anyKill and #data.equipped > 0 then
			local g = lobby:FindFirstChild("FernGate", true)
			return g and g:FindFirstChild("Pad")
		end
		return nil
	end
	task.spawn(function()
		while true do
			task.wait(0.4)
			local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
			local part = root and targetPart()
			if part and (part.Position - root.Position).Magnitude < 260 then
				if not beam or att1.Parent ~= part then
					clear()
					att0 = new("Attachment", { Parent = root })
					att1 = new("Attachment", { Parent = part })
					beam = new("Beam", {
						Attachment0 = att0, Attachment1 = att1, Width0 = 0.6, Width1 = 0.6, FaceCamera = true,
						Color = ColorSequence.new(Color3.fromRGB(255, 220, 110)), LightEmission = 1,
						Transparency = NumberSequence.new(0.35), Texture = "rbxasset://textures/particles/sparkles_main.dds",
						TextureMode = Enum.TextureMode.Stretch, Parent = root,
					})
					arrow = new("BillboardGui", {
						Size = UDim2.fromOffset(120, 50), StudsOffset = Vector3.new(0, 7, 0), AlwaysOnTop = true, Adornee = part, Parent = part,
					}, { label({ Text = "v  Go here!  v", TextColor3 = Color3.fromRGB(255, 226, 120), Size = UDim2.fromScale(1, 1) }) })
				end
				if arrow then
					arrow.StudsOffset = Vector3.new(0, 7 + math.sin(os.clock() * 5) * 0.8, 0)
				end
			else
				clear()
			end
		end
	end)
end

---------------------------------------------------------------- welcome card (first join only)
do
	local shown = false
	local card = new("Frame", {
		Name = "Welcome", Visible = false, BackgroundColor3 = C.panel, AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(440, 290), ZIndex = 12, Parent = gui,
	}, { corner(18), stroke(C.title, 3), new("UIScale", { Scale = baseScale() * 0.9 }) })
	local title = label({ Text = "Welcome to Fang & Flint!", TextColor3 = C.title, Size = UDim2.new(1, -20, 0, 38), Position = UDim2.fromOffset(10, 8), Parent = card })
	local steps = {
		{ "1. Get soldiers", "Walk to the Roller (north of the campfire) and pull the red lever. A soldier appears on each pedestal - buy the one you like, or pull again! Rarer soldiers cost more but fight better." },
		{ "2. Go fight", "Walk through the big gate in the south wall into the Battle Hallway. Your team fights for you - tap ATTACK to help!" },
		{ "3. Get stronger", "Fights give you Flint. Spend it on Upgrades, a second Roller, and better soldiers. Check Goals for free rewards!" },
	}
	local step = 1
	local body = label({ Text = "", TextColor3 = C.text, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, TextWrapped = true, TextScaled = false, TextSize = 19,
		Size = UDim2.new(1, -36, 0, 120), Position = UDim2.fromOffset(18, 56), Parent = card })
	local dots = label({ Text = "", TextColor3 = C.muted, Size = UDim2.new(1, 0, 0, 20), Position = UDim2.new(0, 0, 1, -88), Parent = card })
	local nextBtn
	local function finish()
		card.Visible = false
		request("SeenIntro")
	end
	local function render()
		title.Text = steps[step][1]
		body.Text = steps[step][2]
		dots.Text = string.rep("o ", step - 1) .. "O" .. string.rep(" o", #steps - step)
		nextBtn.Text = step == #steps and "Let's go!" or "Next"
	end
	nextBtn = button({ Text = "Next", Color = C.moss, Size = UDim2.fromOffset(170, 40), AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -14, 1, -10), Parent = card }, function()
		if step >= #steps then finish() else step += 1 render() end
	end)
	button({ Text = "Skip tutorial", Color = C.stone, Size = UDim2.fromOffset(150, 40), AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 14, 1, -10), Parent = card }, finish)
	render()
	task.spawn(function()
		while not shown do
			task.wait(0.5)
			if data and data.introSeen == false then
				shown = true
				task.wait(3)
				card.Visible = true
			elseif data then
				shown = true
			end
		end
	end)
end

---------------------------------------------------------------- events
local function refreshOpen()
	refreshHUD()
	refreshGoalTracker()
	if openWindow and refreshers[openWindow.Name] then
		refreshers[openWindow.Name]()
	end
end

EventRE.OnClientEvent:Connect(function(kind, a, b)
	if kind == "Data" then
		data = a
		refreshOpen()
	elseif kind == "Cash" then
		if data then
			data.cash = a
			refreshHUD()
			if openWindow and (openWindow.Name == "Upgrades" or openWindow.Name == "Zones") then
				refreshers[openWindow.Name]()
			end
		end
	elseif kind == "Toast" then
		toast(a, b)
	elseif kind == "Summoned" then
		showSummon(a, b)
	elseif kind == "Wave" then
		local first = waveState == nil and a ~= nil
		waveState = a
		refreshWave()
		if first and not hintedAttack then
			hintedAttack = true
			toast("Help your team: tap ATTACK, click, or hold F to throw spears!", C.title)
		end
	elseif kind == "Banner" then
		showBanner(a, b)
	elseif kind == "Pop" then
		pop(a, b)
	elseif kind == "Dmg" then
		pop(a, b, true)
	elseif kind == "Goals" then
		if data then
			data.goals = a
			refreshGoalTracker()
			if openWindow and openWindow.Name == "Goals" then refreshers.Goals() end
		end
	elseif kind == "Pass" then
		if data then
			data.passXp = a
			if updatePass then updatePass() end
			if openWindow and openWindow.Name == "Pass" then refreshers.Pass() end
		end
	elseif kind == "Boost" then
		if data then data.boostUntil = a end
	elseif kind == "Quests" then
		if data then
			data.quests = a
			data.daily = b
			refreshHUD()
			if openWindow and openWindow.Name == "Quests" then refreshers.Quests() end
		end
	elseif kind == "Teleported" then
		task.wait(0.15)
		local char = player.Character
		local root = char and char:FindFirstChild("HumanoidRootPart")
		local cam = workspace.CurrentCamera
		if root and cam then
			local target = a or (root.Position + root.CFrame.LookVector)
			local dir = Vector3.new(target.X - root.Position.X, 0, target.Z - root.Position.Z)
			if dir.Magnitude > 0.01 then
				dir = dir.Unit
				root.CFrame = CFrame.lookAt(root.Position, root.Position + dir)
				cam.CFrame = CFrame.lookAt(root.Position - dir * 16 + Vector3.new(0, 7, 0), root.Position + dir * 10)
			end
		end
	end
end)

-- keyboard shortcuts: T tribe, G shrines, U upgrades, Z zones
local keyMap = { [Enum.KeyCode.T] = "Tribe", [Enum.KeyCode.G] = "Shrines", [Enum.KeyCode.U] = "Upgrades", [Enum.KeyCode.Z] = "Zones", [Enum.KeyCode.Q] = "Quests", [Enum.KeyCode.C] = "Codex", [Enum.KeyCode.L] = "Ranks", [Enum.KeyCode.O] = "Goals" }
UserInputService.InputBegan:Connect(function(input, processed)
	if processed then return end
	local name = keyMap[input.KeyCode]
	if name and windows[name] then
		local w = windows[name]
		if openWindow == w then
			w.Visible = false
			openWindow = nil
		else
			if openWindow then openWindow.Visible = false end
			w.Visible = true
			openWindow = w
			refreshers[name]()
		end
	end
end)

-- initial data fetch (in case the first push arrived early)
task.spawn(function()
	for _ = 1, 30 do
		if data then break end
		local ok, res = pcall(function()
			return RequestFn:InvokeServer("GetData")
		end)
		if ok and res and res.ok and res.data and not data then
			data = res.data
			refreshOpen()
			break
		end
		task.wait(1)
	end
end)

-- title splash
task.spawn(function()
	showBanner(Config.GameName, false)
end)


---------------------------------------------------------------- hallway gates: solid until the stage before is cleared, see-through and walkable after
task.spawn(function()
	local barriers = {}
	local nextScan = 0
	while true do
		task.wait(0.4)
		if os.clock() > nextScan then
			nextScan = os.clock() + 3
			barriers = {}
			local map = workspace:FindFirstChild("FangFlintMap")
			if map then
				for _, d in ipairs(map:GetDescendants()) do
					if d.Name == "GateBarrier" and d:IsA("BasePart") then table.insert(barriers, d) end
				end
			end
		end
		if data then
			for _, b in ipairs(barriers) do
				local idx = b:GetAttribute("StageIndex")
				if idx then
					local open = Config.GateOpen(data.bestWave, data.unlocked, idx)
					b.CanCollide = not open
					b.Transparency = open and 0.92 or 0.5
					local lintel = b.Parent and b.Parent:FindFirstChild("GateLintel")
					local gs = lintel and lintel:FindFirstChild("GateSign")
					if gs then
						local t, sub = gs:FindFirstChild("Title"), gs:FindFirstChild("Sub")
						if open then
							if t then t.Text = "GATE OPEN" t.TextColor3 = Color3.fromRGB(150, 255, 170) end
							if sub then sub.Text = "Next: " .. tostring(b:GetAttribute("NextName")) .. "  (recommended power " .. Config.Format(b:GetAttribute("NextPower") or 0) .. ")" end
						else
							if t then t.Text = "GATE LOCKED" t.TextColor3 = Color3.fromRGB(255, 120, 100) end
							if sub then sub.Text = "Defeat everything in " .. tostring(b:GetAttribute("StageName")) .. " to pass" end
						end
					end
				end
			end
		end
	end
end)

---------------------------------------------------------------- zone moods (lighting per zone)
task.spawn(function()
	local Lighting = game:GetService("Lighting")
	local RunService = game:GetService("RunService")
	local atmo = Lighting:WaitForChild("FF_Atmo", 20)
	local bloom = Lighting:WaitForChild("FF_Bloom", 20)
	local grade = Lighting:WaitForChild("FF_Grade", 20)
	if not (atmo and bloom and grade) then return end
	local function rgb(r, g, b) return Color3.fromRGB(r, g, b) end
	-- clock, brightness, ambient, outdoor, fog colour, decay, density, haze, tint, saturation, bloom
	local MOODS = {
		Camp    = { 15.2, 2.6, rgb(78, 82, 98),   rgb(128, 132, 148), rgb(198, 214, 236), rgb(255, 214, 168), 0.32, 1.4, rgb(255, 247, 238), 0.18, 0.15 },
		Fern    = { 13.0, 2.8, rgb(70, 96, 74),   rgb(120, 150, 120), rgb(190, 228, 190), rgb(255, 240, 170), 0.34, 1.6, rgb(238, 255, 232), 0.26, 0.23 },
		Ash     = { 17.2, 2.4, rgb(110, 82, 60),  rgb(160, 120, 90),  rgb(232, 190, 150), rgb(255, 160, 90),  0.42, 2.0, rgb(255, 226, 190), 0.12, 0.32 },
		Tar     = { 18.4, 2.0, rgb(66, 88, 60),   rgb(100, 128, 92),  rgb(92, 120, 84),   rgb(150, 190, 90),  0.52, 2.6, rgb(205, 232, 200), 0.05, 0.27 },
		Frost   = { 11.0, 3.0, rgb(92, 108, 140), rgb(150, 170, 205), rgb(204, 228, 255), rgb(200, 225, 255), 0.30, 1.2, rgb(224, 240, 255), 0.10, 0.27 },
		Magma   = { 18.6, 2.0, rgb(140, 70, 50),  rgb(180, 95, 65),   rgb(160, 70, 40),   rgb(255, 110, 40),  0.46, 2.4, rgb(255, 200, 170), 0.22, 0.38 },
		Crystal = { 21.6, 1.8, rgb(96, 76, 150),  rgb(132, 106, 192),  rgb(130, 96, 190),  rgb(190, 140, 255), 0.40, 1.8, rgb(236, 222, 255), 0.30, 0.38 },
		Peaks   = { 10.0, 3.2, rgb(110, 112, 120), rgb(170, 172, 180), rgb(240, 236, 222), rgb(255, 240, 200), 0.22, 1.0, rgb(255, 250, 240), 0.08, 0.23 },
		Heart   = { 18.2, 1.9, rgb(135, 52, 84),  rgb(175, 75, 105),   rgb(172, 40, 72),   rgb(255, 80, 100),  0.48, 2.6, rgb(255, 190, 200), 0.28, 0.38 },
	}
	local current
	local function apply(name)
		local m = MOODS[name] or MOODS.Camp
		local info = TweenInfo.new(2.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
		TweenService:Create(Lighting, info, { ClockTime = m[1], Brightness = m[2], Ambient = m[3], OutdoorAmbient = m[4] }):Play()
		TweenService:Create(atmo, info, { Color = m[5], Decay = m[6], Density = m[7], Haze = m[8] }):Play()
		TweenService:Create(grade, info, { TintColor = m[9], Saturation = m[10] }):Play()
		TweenService:Create(bloom, info, { Intensity = m[11] }):Play()
	end
	local acc = 0
	RunService.Heartbeat:Connect(function(dt)
		acc += dt
		if acc < 0.5 then return end
		acc = 0
		local char = player.Character
		local root = char and char:FindFirstChild("HumanoidRootPart")
		if not root then return end
		local name = "Camp"
		if root.Position.Z > 200 then
			local zone = Config.Zones[Config.ZoneIndexAtZ(root.Position.Z) or 0]
			if zone then name = zone.id end
		end
		if name ~= current then
			current = name
			apply(name)
		end
	end)
end)
]=]

local ChangeHistoryService = game:GetService("ChangeHistoryService")
local RunService = game:GetService("RunService")

local function make(className, name, parent, source)
	local old = parent:FindFirstChild(name)
	if old then old:Destroy() end
	local inst = Instance.new(className)
	inst.Name = name
	if source then inst.Source = source end
	inst.Parent = parent
	return inst
end

local function install()
	if RunService:IsRunning() then
		warn("[Fang & Flint] Stop the playtest before installing.")
		return
	end
	local recording = ChangeHistoryService:TryBeginRecording("Install Fang & Flint")
	local ok, err = pcall(function()
		local RS = game:GetService("ReplicatedStorage")
		local shared = RS:FindFirstChild("FangFlint")
		if not shared then
			shared = Instance.new("Folder")
			shared.Name = "FangFlint"
			shared.Parent = RS
		end
		make("ModuleScript", "Config", shared, SOURCES.Config)
		local oldRemotes = shared:FindFirstChild("Remotes")
		if oldRemotes then oldRemotes:Destroy() end

		local server = make("Script", "FangFlintServer", game:GetService("ServerScriptService"), SOURCES.Server)
		make("ModuleScript", "Models", server, SOURCES.Models)
		local world = make("ModuleScript", "World", server, SOURCES.World)

		local sps = game:GetService("StarterPlayer"):FindFirstChildOfClass("StarterPlayerScripts")
		make("LocalScript", "FangFlintClient", sps, SOURCES.Client)
		-- phones play in landscape (the wide windows do not fit a portrait screen)
		pcall(function() game:GetService("StarterGui").ScreenOrientation = Enum.ScreenOrientation.LandscapeSensor end)

		local oldMap = workspace:FindFirstChild("FangFlintMap")
		if oldMap then oldMap:Destroy() end
		local World = require(world)
		World.Build()
	end)
	if recording then
		ChangeHistoryService:FinishRecording(recording, ok and Enum.FinishRecordingOperation.Commit or Enum.FinishRecordingOperation.Cancel)
	end
	if ok then
		print("[Fang & Flint] Installed! Press Play to test. (Map: Workspace.FangFlintMap)")
	else
		warn("[Fang & Flint] Install failed:", err)
	end
end

local toolbar = plugin:CreateToolbar("Fang & Flint")
local button = toolbar:CreateButton("FangFlintInstall", "Install or update Fang & Flint in this place", "rbxassetid://4458901886", "Install Fang & Flint")
button.ClickableWhenViewportHidden = true
button.Click:Connect(function()
	install()
	button:SetActive(false)
end)
