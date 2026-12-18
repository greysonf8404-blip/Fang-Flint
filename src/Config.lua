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
