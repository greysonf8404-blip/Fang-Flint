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
