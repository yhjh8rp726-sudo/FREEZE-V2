-- // FREEZE V2 - Light Sky Blue Translucent + Slightly Translucent Background + Pill Boxes
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")

local plr = Players.LocalPlayer
local pg = plr:FindFirstChildOfClass("PlayerGui") or plr:WaitForChild("PlayerGui")

if pg:FindFirstChild("FREEZE_V2_SEMI_BG") then
	pg.FREEZE_V2_SEMI_BG:Destroy()
end

local sg = Instance.new("ScreenGui")
sg.Name = "FREEZE_V2_SEMI_BG"
sg.ResetOnSpawn = false
sg.IgnoreGuiInset = true
sg.Parent = pg

local lang = "AR"
local State = {
	Fly = false,
	FlySpeed = 58,
	Speed = false,
	SpeedVal = 48,
	Jump = false,
	JumpVal = 95,
	Noclip = false,
	InfJump = false,
	Aimbot = false,
	SilentAim = false,
	Triggerbot = false,
	Hitbox = false,
	ESP = false,
	Fullbright = false,
	AntiAFK = true,
}

local function pill(obj, radius)
	pcall(function()
		local c = Instance.new("UICorner")
		c.CornerRadius = UDim.new(0, radius or 18)
		c.Parent = obj
	end)
end

-- // خلفية شوي شفافة (واضحة وخفيفة بنفس الوقت)
local bgOverlay = Instance.new("Frame")
bgOverlay.Name = "SlightlyTranslucentBG"
bgOverlay.Size = UDim2.fromScale(1, 1)
bgOverlay.BackgroundColor3 = Color3.fromRGB(130, 210, 255)
bgOverlay.BackgroundTransparency = 0.72
bgOverlay.BorderSizePixel = 0
bgOverlay.ZIndex = 1
bgOverlay.Parent = sg

-- // كشف اللاعبين ESP
local espFolder = Instance.new("Folder")
espFolder.Name = "FREEZE_V2_ESP"
espFolder.Parent = sg

local function updateESP()
	espFolder:ClearAllChildren()
	if not State.ESP then return end
	for _, o in ipairs(Players:GetPlayers()) do
		if o ~= plr and o.Character and o.Character:FindFirstChild("Head") then
			local bill = Instance.new("BillboardGui")
			bill.Adornee = o.Character.Head
			bill.Size = UDim2.fromOffset(115, 22)
			bill.StudsOffset = Vector3.new(0, 2.2, 0)
			bill.AlwaysOnTop = true
			bill.Parent = espFolder

			local lbl = Instance.new("TextLabel")
			lbl.Size = UDim2.fromScale(1, 1)
			lbl.BackgroundTransparency = 1
			lbl.Text = o.DisplayName
			lbl.TextColor3 = Color3.fromRGB(235, 252, 255)
			lbl.TextStrokeTransparency = 0.35
			lbl.Font = Enum.Font.GothamBold
			lbl.TextSize = 13
			lbl.Parent = bill
		end
	end
end

-- // انتقال لأقرب لاعب
local function tpNearest()
	local hrp = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
	if not hrp then return end
	local best, dist = nil, math.huge
	for _, o in ipairs(Players:GetPlayers()) do
		if o ~= plr and o.Character then
			local oHRP = o.Character:FindFirstChild("HumanoidRootPart")
			local oHum = o.Character:FindFirstChildOfClass("Humanoid")
			if oHRP and oHum and oHum.Health > 0 then
				local d = (oHRP.Position - hrp.Position).Magnitude
				if d < dist then dist = d best = oHRP end
			end
		end
	end
	if best then
		hrp.CFrame = best.CFrame * CFrame.new(0, 0, 3.5)
	end
end

-- // الواجهة الرئيسية مع خلفية شوي شفافة وبوكسات دائرية
local function openHub()
	local hub = Instance.new("Frame")
	hub.Name = "FreezeV2CornerHub"
	hub.Size = UDim2.fromOffset(470, 305)
	hub.Position = UDim2.new(0, 16, 1, -321)
	hub.BackgroundColor3 = Color3.fromRGB(135, 212, 255)
	hub.BackgroundTransparency = 0.32
	hub.BorderSizePixel = 0
	hub.ZIndex = 5
	hub.Active = true
	hub.Draggable = true
	hub.Parent = sg
	pill(hub, 22)

	-- خلفية اللوحة شوي شفافة
	local innerBg = Instance.new("Frame")
	innerBg.Size = UDim2.new(1, -12, 1, -12)
	innerBg.Position = UDim2.fromOffset(6, 6)
	innerBg.BackgroundColor3 = Color3.fromRGB(170, 226, 255)
	innerBg.BackgroundTransparency = 0.45
	innerBg.BorderSizePixel = 0
	innerBg.ZIndex = 6
	innerBg.Parent = hub
	pill(innerBg, 18)

	local top = Instance.new("Frame")
	top.Size = UDim2.new(1, -16, 0, 40)
	top.Position = UDim2.fromOffset(8, 8)
	top.BackgroundColor3 = Color3.fromRGB(185, 234, 255)
	top.BackgroundTransparency = 0.25
	top.BorderSizePixel = 0
	top.ZIndex = 7
	top.Parent = innerBg
	pill(top, 20)

	local title = Instance.new("TextLabel")
	title.Size = UDim2.new(1, -130, 1, 0)
	title.Position = UDim2.fromOffset(14, 0)
	title.BackgroundTransparency = 1
	title.TextXAlignment = Enum.TextXAlignment.Left
	title.Font = Enum.Font.GothamBlack
	title.TextSize = 15
	title.TextColor3 = Color3.fromRGB(10, 34, 56)
	title.Text = "FREEZE V2"
	title.ZIndex = 8
	title.Parent = top

	local langBtn = Instance.new("TextButton")
	langBtn.Size = UDim2.fromOffset(80, 26)
	langBtn.Position = UDim2.new(1, -120, 0.5, 0)
	langBtn.AnchorPoint = Vector2.new(0, 0.5)
	langBtn.BackgroundColor3 = Color3.fromRGB(95, 188, 245)
	langBtn.BackgroundTransparency = 0.15
	langBtn.BorderSizePixel = 0
	langBtn.TextColor3 = Color3.fromRGB(10, 30, 50)
	langBtn.Font = Enum.Font.GothamBold
	langBtn.TextSize = 12
	langBtn.ZIndex = 8
	langBtn.Parent = top
	pill(langBtn, 13)

	local minBtn = Instance.new("TextButton")
	minBtn.Size = UDim2.fromOffset(28, 26)
	minBtn.Position = UDim2.new(1, -34, 0.5, 0)
	minBtn.AnchorPoint = Vector2.new(0, 0.5)
	minBtn.BackgroundColor3 = Color3.fromRGB(95, 188, 245)
	minBtn.BackgroundTransparency = 0.15
	minBtn.BorderSizePixel = 0
	minBtn.Text = "-"
	minBtn.TextColor3 = Color3.fromRGB(10, 30, 50)
	minBtn.Font = Enum.Font.GothamBlack
	minBtn.TextSize = 14
	minBtn.ZIndex = 8
	minBtn.Parent = top
	pill(minBtn, 14)

	local body = Instance.new("Frame")
	body.Size = UDim2.new(1, 0, 1, -56)
	body.Position = UDim2.fromOffset(0, 54)
	body.BackgroundTransparency = 1
	body.ZIndex = 7
	body.Parent = innerBg

	local boxes = Instance.new("Frame")
	boxes.Size = UDim2.new(0, 136, 1, -8)
	boxes.Position = UDim2.fromOffset(10, 0)
	boxes.BackgroundTransparency = 1
	boxes.ZIndex = 8
	boxes.Parent = body

	local bList = Instance.new("UIListLayout")
	bList.Padding = UDim.new(0, 7)
	bList.Parent = boxes

	local panel = Instance.new("ScrollingFrame")
	panel.Size = UDim2.new(1, -160, 1, -8)
	panel.Position = UDim2.fromOffset(152, 0)
	panel.BackgroundColor3 = Color3.fromRGB(165, 224, 255)
	panel.BackgroundTransparency = 0.36
	panel.BorderSizePixel = 0
	panel.ScrollBarThickness = 3
	panel.CanvasSize = UDim2.new(0, 0, 0, 240)
	panel.ZIndex = 8
	panel.Parent = body
	pill(panel, 18)

	local pList = Instance.new("UIListLayout")
	pList.Padding = UDim.new(0, 7)
	pList.Parent = panel

	local pPad = Instance.new("UIPadding")
	pPad.PaddingTop = UDim.new(0, 8)
	pPad.PaddingLeft = UDim.new(0, 8)
	pPad.PaddingRight = UDim.new(0, 8)
	pPad.PaddingBottom = UDim.new(0, 8)
	pPad.Parent = panel

	pList:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
		panel.CanvasSize = UDim2.new(0, 0, 0, pList.AbsoluteContentSize.Y + 16)
	end)

	local function clearPanel()
		for _, v in ipairs(panel:GetChildren()) do
			if v:IsA("GuiObject") then v:Destroy() end
		end
	end

	local function addToggle(ar, en, getFn, setFn)
		local row = Instance.new("TextButton")
		row.Size = UDim2.new(1, 0, 0, 36)
		row.BorderSizePixel = 0
		row.Text = ""
		row.AutoButtonColor = false
		row.ZIndex = 9
		row.Parent = panel
		pill(row, 18)

		local lbl = Instance.new("TextLabel")
		lbl.Size = UDim2.new(0.74, -10, 1, 0)
		lbl.Position = UDim2.fromOffset(12, 0)
		lbl.BackgroundTransparency = 1
		lbl.TextXAlignment = Enum.TextXAlignment.Left
		lbl.TextColor3 = Color3.fromRGB(12, 34, 54)
		lbl.Font = Enum.Font.GothamBold
		lbl.TextSize = 13
		lbl.ZIndex = 10
		lbl.Parent = row

		local tag = Instance.new("TextLabel")
		tag.Size = UDim2.fromOffset(50, 22)
		tag.Position = UDim2.new(1, -58, 0.5, 0)
		tag.AnchorPoint = Vector2.new(0, 0.5)
		tag.Font = Enum.Font.GothamBlack
		tag.TextSize = 11
		tag.ZIndex = 10
		tag.Parent = row
		pill(tag, 11)

		local function upd()
			local on = getFn()
			lbl.Text = (lang == "AR") and ar or en
			row.BackgroundColor3 = on and Color3.fromRGB(110, 198, 250) or Color3.fromRGB(205, 238, 255)
			row.BackgroundTransparency = on and 0.12 or 0.25
			tag.Text = on and "ON" or "OFF"
			tag.BackgroundColor3 = on and Color3.fromRGB(25, 118, 175) or Color3.fromRGB(150, 195, 222)
			tag.TextColor3 = Color3.fromRGB(255, 255, 255)
		end
		upd()

		row.MouseButton1Click:Connect(function()
			setFn(not getFn())
			upd()
		end)
	end

	local function addAction(ar, en, fn)
		local b = Instance.new("TextButton")
		b.Size = UDim2.new(1, 0, 0, 36)
		b.BackgroundColor3 = Color3.fromRGB(120, 200, 248)
		b.BackgroundTransparency = 0.18
		b.BorderSizePixel = 0
		b.Text = (lang == "AR") and ar or en
		b.TextColor3 = Color3.fromRGB(12, 34, 54)
		b.Font = Enum.Font.GothamBold
		b.TextSize = 13
		b.ZIndex = 9
		b.Parent = panel
		pill(b, 18)
		b.MouseButton1Click:Connect(function()
			pcall(fn)
		end)
	end

	local cur = "move"
	local boxBtns = {}
	local cats = {
		{ id = "move", ar = "الحركة", en = "Movement" },
		{ id = "weapons", ar = "الأسلحة", en = "Weapons" },
		{ id = "player", ar = "اللاعب", en = "Player" },
		{ id = "visuals", ar = "البصريات", en = "Visuals" },
		{ id = "misc", ar = "إضافات", en = "Misc" },
	}

	local function openCat(id)
		cur = id
		clearPanel()
		for k, b in pairs(boxBtns) do
			local active = (k == id)
			b.BackgroundColor3 = active and Color3.fromRGB(105, 195, 250) or Color3.fromRGB(198, 236, 255)
			b.BackgroundTransparency = active and 0.1 or 0.28
		end

		if id == "move" then
			addToggle("طيران", "Fly", function() return State.Fly end, function(v) State.Fly = v end)
			addToggle("سرعة", "Speed", function() return State.Speed end, function(v) State.Speed = v end)
			addToggle("اختراق الجدران", "Noclip", function() return State.Noclip end, function(v) State.Noclip = v end)
			addToggle("نقزة لا نهاية", "Inf Jump", function() return State.InfJump end, function(v) State.InfJump = v end)
		elseif id == "weapons" then
			addToggle("أيم بوت", "Aimbot", function() return State.Aimbot end, function(v) State.Aimbot = v end)
			addToggle("أيم سايلنت", "Silent Aim", function() return State.SilentAim end, function(v) State.SilentAim = v end)
			addToggle("إطلاق تلقائي", "Triggerbot", function() return State.Triggerbot
