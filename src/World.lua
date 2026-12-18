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
