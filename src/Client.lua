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
