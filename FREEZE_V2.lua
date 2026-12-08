-- FREEZE V1 | Light Sky Blue Theme | ZEN HUB • ASSIST V4 Layout
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

if playerGui:FindFirstChild("FREEZE_V1_GUI") then
	playerGui.FREEZE_V1_GUI:Destroy()
end

-- Light Sky Blue Palette
local SKY_LIGHT = Color3.fromRGB(115, 205, 255)
local SKY_BRIGHT = Color3.fromRGB(160, 226, 255)
local SKY_DARK_BTN = Color3.fromRGB(28, 46, 68)
local DARK_TEXT = Color3.fromRGB(10, 18, 28)

local PANEL_BG = Color3.fromRGB(14, 13, 22)
local CARD_BG = Color3.fromRGB(22, 20, 32)
local CARD_BORDER = Color3.fromRGB(54, 66, 86)
local TRACK_BG = Color3.fromRGB(40, 44, 62)
local OFF_CIRCLE = Color3.fromRGB(130, 136, 152)
local TEXT_MAIN = Color3.fromRGB(242, 246, 255)

local state = {
	lang = "VI",
	minimized = false,
	macroFlingFast = false,
	enableGrabAssist = false,
	antiGrabPassive = true,
	showTargetIndicator = true,
	fpsBoostGreySky = false,
	maxScreenStretch = false,
	stretchResolution = 0.65,
	targetScanRadius = 120,
	cameraStretchFov = 70,
	grabDistanceStuds = 30,
}

local langOrder = { "VI", "EN", "AR" }
local langBtnText = {
	VI = "VIE",
	EN = "ENG",
	AR = "AR",
}

local texts = {
	VI = {
		title = "FREEZE V1",
		langLabel = "Ngôn ngữ / Language",
		macroFlingFast = "Macro Fling Fast",
		enableGrabAssist = "Enable Grab Assist",
		antiGrabPassive = "Anti-Grab Passive",
		showTargetIndicator = "Show Target Indicator",
		fpsBoostGreySky = "FPS Boost & ID Grey Sky",
		maxScreenStretch = "Kéo giãn tối đa màn hình",
		stretchResolution = "Độ giãn Resolution",
		targetScanRadius = "Target Scan Radius",
		cameraStretchFov = "Camera Stretch FOV",
		grabDistanceStuds = "Grab Distance (Studs)",
	},
	EN = {
		title = "FREEZE V1",
		langLabel = "Language / Ngôn ngữ",
		macroFlingFast = "Macro Fling Fast",
		enableGrabAssist = "Enable Grab Assist",
		antiGrabPassive = "Anti-Grab Passive",
		showTargetIndicator = "Show Target Indicator",
		fpsBoostGreySky = "FPS Boost & ID Grey Sky",
		maxScreenStretch = "Max Screen Stretch",
		stretchResolution = "Stretch Resolution",
		targetScanRadius = "Target Scan Radius",
		cameraStretchFov = "Camera Stretch FOV",
		grabDistanceStuds = "Grab Distance (Studs)",
	},
	AR = {
		title = "FREEZE V1",
		langLabel = "اللغة / Language",
		macroFlingFast = "Macro Fling Fast",
		enableGrabAssist = "Enable Grab Assist",
		antiGrabPassive = "Anti-Grab Passive",
		showTargetIndicator = "Show Target Indicator",
		fpsBoostGreySky = "FPS Boost & ID Grey Sky",
		maxScreenStretch = "Kéo giãn tối đa màn hình",
		stretchResolution = "Độ giãn Resolution",
		targetScanRadius = "Target Scan Radius",
		cameraStretchFov = "Camera Stretch FOV",
		grabDistanceStuds = "Grab Distance (Studs)",
	},
}

local gui = Instance.new("ScreenGui")
gui.Name = "FREEZE_V1_GUI"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.Parent = playerGui

local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.fromOffset(356, 540)
mainFrame.Position = UDim2.new(0.5, -178, 0.5, -270)
mainFrame.BackgroundColor3 = PANEL_BG
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Parent = gui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 14)
mainCorner.Parent = mainFrame

local mainStroke = Instance.new("UIStroke")
mainStroke.Color = SKY_LIGHT
mainStroke.Thickness = 1.2
mainStroke.Transparency = 0.5
mainStroke.Parent = mainFrame

local topBar = Instance.new("Frame")
topBar.Name = "TopBar"
topBar.Size = UDim2.new(1, 0, 0, 44)
topBar.BackgroundColor3 = PANEL_BG
topBar.BorderSizePixel = 0
topBar.Parent = mainFrame

local minBtn = Instance.new("TextButton")
minBtn.Name = "MinimizeBtn"
minBtn.Size = UDim2.fromOffset(30, 22)
minBtn.Position = UDim2.new(0, 12, 0.5, -11)
minBtn.BackgroundColor3 = SKY_DARK_BTN
minBtn.Text = "-"
minBtn.TextColor3 = SKY_BRIGHT
minBtn.TextSize = 18
minBtn.Font = Enum.Font.GothamBold
minBtn.Parent = topBar

local minCorner = Instance.new("UICorner")
minCorner.CornerRadius = UDim.new(0, 6)
minCorner.Parent = minBtn

local titleLabel = Instance.new("TextLabel")
titleLabel.Name = "TitleLabel"
titleLabel.Size = UDim2.new(1, -90, 1, 0)
titleLabel.Position = UDim2.fromOffset(45, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = texts[state.lang].title
titleLabel.TextColor3 = TEXT_MAIN
titleLabel.TextSize = 15
titleLabel.Font = Enum.Font.GothamBold
titleLabel.Parent = topBar

local scroll = Instance.new("ScrollingFrame")
scroll.Name = "CardsList"
scroll.Size = UDim2.new(1, -16, 1, -50)
scroll.Position = UDim2.fromOffset(8, 46)
scroll.BackgroundTransparency = 1
scroll.BorderSizePixel = 0
scroll.ScrollBarThickness = 4
scroll.ScrollBarImageColor3 = SKY_LIGHT
scroll.CanvasSize = UDim2.fromOffset(0, 760)
scroll.Parent = mainFrame

local listLayout = Instance.new("UIListLayout")
listLayout.Padding = UDim.new(0, 8)
listLayout.SortOrder = Enum.SortOrder.LayoutOrder
listLayout.Parent = scroll

local function createCard(order, height)
	local card = Instance.new("Frame")
	card.LayoutOrder = order
	card.Size = UDim2.new(1, 0, 0, height)
	card.BackgroundColor3 = CARD_BG
	card.BorderSizePixel = 0
	card.Parent = scroll

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 10)
	corner.Parent = card

	local stroke = Instance.new("UIStroke")
	stroke.Color = CARD_BORDER
	stroke.Thickness = 1
	stroke.Transparency = 0.65
	stroke.Parent = card

	return card
end

local refreshUI

-- Language Card
local langCard = createCard(1, 52)
local langTitle = Instance.new("TextLabel")
langTitle.Size = UDim2.new(0.66, -14, 1, 0)
langTitle.Position = UDim2.fromOffset(14, 0)
langTitle.BackgroundTransparency = 1
langTitle.TextXAlignment = Enum.TextXAlignment.Left
langTitle.TextColor3 = TEXT_MAIN
langTitle.TextSize = 14
langTitle.Font = Enum.Font.GothamMedium
langTitle.Parent = langCard

local langBtn = Instance.new("TextButton")
langBtn.Size = UDim2.fromOffset(72, 30)
langBtn.Position = UDim2.new(1, -86, 0.5, -15)
langBtn.BackgroundColor3 = SKY_LIGHT
langBtn.TextColor3 = DARK_TEXT
langBtn.TextSize = 13
langBtn.Font = Enum.Font.GothamBold
langBtn.Parent = langCard

local langBtnCorner = Instance.new("UICorner")
langBtnCorner.CornerRadius = UDim.new(0, 7)
langBtnCorner.Parent = langBtn

langBtn.MouseButton1Click:Connect(function()
	local idx = table.find(langOrder, state.lang) or 1
	local nextIdx = (idx % #langOrder) + 1
	state.lang = langOrder[nextIdx]
	refreshUI()
end)

local toggleCallbacks = {}

local function addToggle(order, stateKey, textKey, onToggle)
	local card = createCard(order, 52)

	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(0.78, -14, 1, 0)
	label.Position = UDim2.fromOffset(14, 0)
	label.BackgroundTransparency = 1
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.TextColor3 = TEXT_MAIN
	label.TextSize = 14
	label.Font = Enum.Font.GothamMedium
	label.Parent = card

	local circle = Instance.new("TextButton")
	circle.Size = UDim2.fromOffset(22, 22)
	circle.Position = UDim2.new(1, -36, 0.5, -11)
	circle.Text = ""
	circle.AutoButtonColor = false
	circle.Parent = card

	local circleCorner = Instance.new("UICorner")
	circleCorner.CornerRadius = UDim.new(1, 0)
	circleCorner.Parent = circle

	local function update()
		local active = state[stateKey]
		label.Text = texts[state.lang][textKey]
		circle.BackgroundColor3 = active and SKY_LIGHT or OFF_CIRCLE
	end

	circle.MouseButton1Click:Connect(function()
		state[stateKey] = not state[stateKey]
		update()
		if onToggle then
			onToggle(state[stateKey])
		end
	end)

	table.insert(toggleCallbacks, update)
	update()
end

local sliderCallbacks = {}

local function addSlider(order, stateKey, textKey, minVal, maxVal, decimals, onChange)
	local card = createCard(order, 66)

	local title = Instance.new("TextLabel")
	title.Size = UDim2.new(1, -28, 0, 24)
	title.Position = UDim2.fromOffset(14, 8)
	title.BackgroundTransparency = 1
	title.TextXAlignment = Enum.TextXAlignment.Left
	title.TextColor3 = TEXT_MAIN
	title.TextSize = 14
	title.Font = Enum.Font.GothamMedium
	title.Parent = card

	local bar = Instance.new("Frame")
	bar.Size = UDim2.new(1, -28, 0, 8)
	bar.Position = UDim2.fromOffset(14, 42)
	bar.BackgroundColor3 = TRACK_BG
	bar.BorderSizePixel = 0
	bar.Parent = card

	local barCorner = Instance.new("UICorner")
	barCorner.CornerRadius = UDim.new(1, 0)
	barCorner.Parent = bar

	local fill = Instance.new("Frame")
	fill.Size = UDim2.new(0, 0, 1, 0)
	fill.BackgroundColor3 = SKY_LIGHT
	fill.BorderSizePixel = 0
	fill.Parent = bar

	local fillCorner = Instance.new("UICorner")
	fillCorner.CornerRadius = UDim.new(1, 0)
	fillCorner.Parent = fill

	local dragging = false

	local function fmt(v)
		if decimals and decimals > 0 then
			return string.format("%." .. tostring(decimals) .. "f", v)
		end
		return tostring(math.floor(v + 0.5))
	end

	local function update()
		local val = state[stateKey]
		local alpha = math.clamp((val - minVal) / (maxVal - minVal), 0, 1)
		fill.Size = UDim2.new(alpha, 0, 1, 0)
		title.Text = string.format("%s: %s", texts[state.lang][textKey], fmt(val))
	end

	local function setByX(x)
		local absX = bar.AbsolutePosition.X
		local absW = math.max(bar.AbsoluteSize.X, 1)
		local alpha = math.clamp((x - absX) / absW, 0, 1)
		local val = minVal + (maxVal - minVal) * alpha
		if decimals and decimals > 0 then
			local factor = 10 ^ decimals
			val = math.floor(val * factor + 0.5) / factor
		else
			val = math.floor(val + 0.5)
		end
		state[stateKey] = val
		update()
		if onChange then
			onChange(val)
		end
	end

	bar.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			setByX(input.Position.X)
		end
	end)

	bar.InputEn
