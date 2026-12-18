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
