-- Asterion
-- Fully clientside Roblox script: Asterion UI with a Fly toggle.
-- Usage: put this file in a LocalScript under StarterPlayerScripts,
-- or execute it from your executor:
--   loadstring(game:HttpGet("https://raw.githubusercontent.com/AsterionScripts/AsterionHub/main/Asterion.lua"))()

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer

local flyEnabled = false
local touchUp = false
local touchDown = false

-- Remove any previous Asterion UI (safe to re-execute).
local previousGui = player:FindFirstChild("Asterion") or player.PlayerGui:FindFirstChild("Asterion")
if previousGui then
	previousGui:Destroy()
end

local ACCENT = Color3.fromRGB(124, 92, 255)
local ACCENT_DARK = Color3.fromRGB(88, 60, 220)
local BG = Color3.fromRGB(19, 19, 27)
local PANEL = Color3.fromRGB(30, 30, 43)
local PANEL_HOVER = Color3.fromRGB(38, 38, 54)
local TEXT = Color3.fromRGB(245, 245, 250)
local MUTED = Color3.fromRGB(148, 148, 168)
local GREEN = Color3.fromRGB(74, 222, 128)
local RED = Color3.fromRGB(248, 113, 113)

local function corner(parent, radius)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, radius)
	c.Parent = parent
	return c
end

local function stroke(parent, color, transparency, thickness)
	local s = Instance.new("UIStroke")
	s.Color = color
	s.Transparency = transparency
	s.Thickness = thickness or 1
	s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	s.Parent = parent
	return s
end

local function gradient(parent, color1, color2)
	local g = Instance.new("UIGradient")
	g.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, color1),
		ColorSequenceKeypoint.new(1, color2),
	})
	g.Rotation = 35
	g.Parent = parent
	return g
end

local function label(parent, text, size, pos, font, textSize, color, alignX)
	local l = Instance.new("TextLabel")
	l.BackgroundTransparency = 1
	l.Position = pos
	l.Size = size
	l.Font = font or Enum.Font.GothamMedium
	l.Text = text
	l.TextSize = textSize or 14
	l.TextColor3 = color or TEXT
	l.TextXAlignment = alignX or Enum.TextXAlignment.Left
	l.Parent = parent
	return l
end

--// ScreenGui ---------------------------------------------------------------
local gui = Instance.new("ScreenGui")
gui.Name = "Asterion"
gui.ResetOnSpawn = false
gui.DisplayOrder = 10
gui.Parent = player:WaitForChild("PlayerGui")

--// Main frame --------------------------------------------------------------
local main = Instance.new("Frame")
main.Name = "Main"
main.AnchorPoint = Vector2.new(0.5, 0.5)
main.Position = UDim2.new(0.5, 0, 0.5, 0)
main.Size = UDim2.fromOffset(310, 264)
main.BackgroundColor3 = BG
main.BorderSizePixel = 0
main.Active = true
main.Parent = gui
corner(main, 14)
stroke(main, ACCENT, 0.35, 1.5)
gradient(main, Color3.fromRGB(28, 26, 40), Color3.fromRGB(16, 16, 24))

-- Title bar (drag handle)
local titleBar = Instance.new("Frame")
titleBar.Name = "TitleBar"
titleBar.Size = UDim2.new(1, 0, 0, 46)
titleBar.BackgroundTransparency = 1
titleBar.Active = true
titleBar.Parent = main

local icon = Instance.new("Frame")
icon.Position = UDim2.fromOffset(14, 7)
icon.Size = UDim2.fromOffset(32, 32)
icon.BackgroundColor3 = ACCENT
icon.BorderSizePixel = 0
icon.Parent = titleBar
corner(icon, 9)
label(icon, "A", UDim2.fromScale(1, 1), UDim2.fromScale(0, 0), Enum.Font.GothamBold, 18, Color3.new(1, 1, 1), Enum.TextXAlignment.Center).TextYAlignment = Enum.TextYAlignment.Center

label(titleBar, "Asterion", UDim2.fromOffset(180, 18), UDim2.fromOffset(54, 5), Enum.Font.GothamBold, 18)
label(titleBar, "client hub", UDim2.fromOffset(180, 12), UDim2.fromOffset(54, 24), Enum.Font.GothamMedium, 11, MUTED)

local closeBtn = Instance.new("TextButton")
closeBtn.Position = UDim2.fromOffset(266, 8)
closeBtn.Size = UDim2.fromOffset(30, 30)
closeBtn.BackgroundColor3 = PANEL
closeBtn.BorderSizePixel = 0
closeBtn.Font = Enum.Font.GothamBold
closeBtn.Text = "X"
closeBtn.TextSize = 13
closeBtn.TextColor3 = MUTED
closeBtn.AutoButtonColor = false
closeBtn.Parent = titleBar
corner(closeBtn, 9)
stroke(closeBtn, Color3.fromRGB(255, 255, 255), 0.9, 1)

closeBtn.MouseButton1Click:Connect(function()
	gui.Enabled = false
end)

-- Divider
local divider = Instance.new("Frame")
divider.Position = UDim2.fromOffset(14, 48)
divider.Size = UDim2.fromOffset(282, 1)
divider.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
divider.BackgroundTransparency = 0.88
divider.BorderSizePixel = 0
divider.Parent = main

-- Status row
local statusDot = Instance.new("Frame")
statusDot.Position = UDim2.fromOffset(14, 60)
statusDot.Size = UDim2.fromOffset(10, 10)
statusDot.BackgroundColor3 = RED
statusDot.BorderSizePixel = 0
statusDot.Parent = main
corner(statusDot, 5)

local statusLabel = label(main, "Fly is off", UDim2.fromOffset(160, 14), UDim2.fromOffset(32, 58), Enum.Font.GothamMedium, 13, MUTED)
local stateLabel = label(main, "OFF", UDim2.fromOffset(282, 14), UDim2.fromOffset(14, 58), Enum.Font.GothamBold, 11, MUTED, Enum.TextXAlignment.Right)

-- Fly button
local flyButton = Instance.new("TextButton")
flyButton.Name = "FlyButton"
flyButton.Position = UDim2.fromOffset(14, 80)
flyButton.Size = UDim2.fromOffset(282, 52)
flyButton.BackgroundColor3 = PANEL
flyButton.BorderSizePixel = 0
flyButton.Text = ""
flyButton.AutoButtonColor = false
flyButton.Parent = main
corner(flyButton, 12)
local flyStroke = stroke(flyButton, Color3.fromRGB(255, 255, 255), 0.85, 1)

local flyBtnGradient = Instance.new("UIGradient")
flyBtnGradient.Enabled = false
flyBtnGradient.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, ACCENT),
	ColorSequenceKeypoint.new(1, ACCENT_DARK),
})
flyBtnGradient.Rotation = 20
flyBtnGradient.Parent = flyButton

label(flyButton, "Fly", UDim2.fromOffset(140, 22), UDim2.fromOffset(16, 8), Enum.Font.GothamBold, 18)
local flyBtnSub = label(flyButton, "Toggle flight", UDim2.fromOffset(140, 14), UDim2.fromOffset(16, 30), Enum.Font.GothamMedium, 11, MUTED)
local flyBtnState = label(flyButton, "OFF", UDim2.fromOffset(70, 20), UDim2.fromOffset(196, 16), Enum.Font.GothamBold, 14, MUTED, Enum.TextXAlignment.Right)

flyButton.MouseEnter:Connect(function()
	if not flyEnabled then
		flyButton.BackgroundColor3 = PANEL_HOVER
	end
end)
flyButton.MouseLeave:Connect(function()
	if not flyEnabled then
		flyButton.BackgroundColor3 = PANEL
	end
end)

-- Speed slider
label(main, "Speed", UDim2.fromOffset(120, 14), UDim2.fromOffset(14, 144), Enum.Font.GothamMedium, 12, MUTED)
local speedValue = label(main, "60", UDim2.fromOffset(282, 14), UDim2.fromOffset(14, 144), Enum.Font.GothamBold, 12, TEXT, Enum.TextXAlignment.Right)

local sliderTrack = Instance.new("Frame")
sliderTrack.Position = UDim2.fromOffset(14, 162)
sliderTrack.Size = UDim2.fromOffset(282, 10)
sliderTrack.BackgroundColor3 = Color3.fromRGB(40, 40, 56)
sliderTrack.BorderSizePixel = 0
sliderTrack.Parent = main
corner(sliderTrack, 5)

local sliderFill = Instance.new("Frame")
sliderFill.Size = UDim2.fromScale(0.26, 1)
sliderFill.BackgroundColor3 = ACCENT
sliderFill.BorderSizePixel = 0
sliderFill.Parent = sliderTrack
corner(sliderFill, 5)

local sliderKnob = Instance.new("Frame")
sliderKnob.AnchorPoint = Vector2.new(0.5, 0.5)
sliderKnob.Position = UDim2.fromScale(0.26, 0.5)
sliderKnob.Size = UDim2.fromOffset(18, 18)
sliderKnob.BackgroundColor3 = Color3.new(1, 1, 1)
sliderKnob.BorderSizePixel = 0
sliderKnob.ZIndex = 2
sliderKnob.Parent = sliderTrack
corner(sliderKnob, 9)
stroke(sliderKnob, ACCENT, 0.2, 2)

-- Touch Up / Down hold buttons
local function holdButton(text, x)
	local b = Instance.new("TextButton")
	b.Position = UDim2.fromOffset(x, 184)
	b.Size = UDim2.fromOffset(137, 34)
	b.BackgroundColor3 = PANEL
	b.BorderSizePixel = 0
	b.Font = Enum.Font.GothamBold
	b.Text = text
	b.TextSize = 13
	b.TextColor3 = TEXT
	b.AutoButtonColor = false
	b.Parent = main
	corner(b, 10)
	stroke(b, Color3.fromRGB(255, 255, 255), 0.88, 1)
	return b
end

local upButton = holdButton("Up", 14)
local downButton = holdButton("Down", 159)

label(main, "WASD to move  |  Space up  |  Ctrl down  |  RightShift hides UI", UDim2.fromOffset(282, 12), UDim2.fromOffset(14, 228), Enum.Font.GothamMedium, 10, MUTED, Enum.TextXAlignment.Center)

--// Fly logic ---------------------------------------------------------------
local flySpeed = 60

local flyGyro = nil
local flyVelocity = nil
local flyConnection = nil

local function getCharacterParts()
	local character = player.Character
	if not character then
		return nil, nil
	end
	return character:FindFirstChild("HumanoidRootPart"), character:FindFirstChildOfClass("Humanoid")
end

local function refreshUI()
	if flyEnabled then
		statusLabel.Text = "Fly is on"
		statusLabel.TextColor3 = TEXT
		statusDot.BackgroundColor3 = GREEN
		stateLabel.Text = "ON"
		stateLabel.TextColor3 = GREEN
		flyButton.BackgroundColor3 = ACCENT
		flyBtnGradient.Enabled = true
		flyStroke.Color = ACCENT
		flyStroke.Transparency = 0.45
		flyBtnSub.TextColor3 = Color3.fromRGB(226, 222, 255)
		flyBtnState.Text = "ON"
		flyBtnState.TextColor3 = Color3.new(1, 1, 1)
	else
		statusLabel.Text = "Fly is off"
		statusLabel.TextColor3 = MUTED
		statusDot.BackgroundColor3 = RED
		stateLabel.Text = "OFF"
		stateLabel.TextColor3 = MUTED
		flyButton.BackgroundColor3 = PANEL
		flyBtnGradient.Enabled = false
		flyStroke.Color = Color3.fromRGB(255, 255, 255)
		flyStroke.Transparency = 0.85
		flyBtnSub.TextColor3 = MUTED
		flyBtnState.Text = "OFF"
		flyBtnState.TextColor3 = MUTED
	end
end

local function cleanupFlyObjects()
	if flyGyro then
		flyGyro:Destroy()
		flyGyro = nil
	end
	if flyVelocity then
		flyVelocity:Destroy()
		flyVelocity = nil
	end
	if flyConnection then
		flyConnection:Disconnect()
		flyConnection = nil
	end
end

local function stopFly()
	flyEnabled = false
	touchUp = false
	touchDown = false
	cleanupFlyObjects()
	local _, humanoid = getCharacterParts()
	if humanoid then
		humanoid.PlatformStand = false
	end
	refreshUI()
end

local function startFly()
	local root, humanoid = getCharacterParts()
	if not root or not humanoid or humanoid.Health <= 0 then
		flyEnabled = false
		refreshUI()
		return
	end

	cleanupFlyObjects()
	flyEnabled = true

	flyGyro = Instance.new("BodyGyro")
	flyGyro.Name = "AsterionGyro"
	flyGyro.MaxForce = Vector3.new(9e9, 9e9, 9e9)
	flyGyro.P = 9e4
	flyGyro.D = 800
	flyGyro.CFrame = root.CFrame
	flyGyro.Parent = root

	flyVelocity = Instance.new("BodyVelocity")
	flyVelocity.Name = "AsterionVelocity"
	flyVelocity.MaxForce = Vector3.new(9e9, 9e9, 9e9)
	flyVelocity.Velocity = Vector3.zero
	flyVelocity.Parent = root

	humanoid.PlatformStand = true

	flyConnection = RunService.RenderStepped:Connect(function()
		if not flyEnabled or not flyGyro or not flyVelocity then
			return
		end
		local currentRoot, _ = getCharacterParts()
		if not currentRoot or flyVelocity.Parent ~= currentRoot then
			return
		end

		local camera = workspace.CurrentCamera
		if not camera then
			return
		end

		local move = Vector3.zero
		local cam = camera.CFrame

		if UserInputService:IsKeyDown(Enum.KeyCode.W) or UserInputService:IsKeyDown(Enum.KeyCode.Up) then
			move += cam.LookVector
		end
		if UserInputService:IsKeyDown(Enum.KeyCode.S) or UserInputService:IsKeyDown(Enum.KeyCode.Down) then
			move -= cam.LookVector
		end
		if UserInputService:IsKeyDown(Enum.KeyCode.A) or UserInputService:IsKeyDown(Enum.KeyCode.Left) then
			move -= cam.RightVector
		end
		if UserInputService:IsKeyDown(Enum.KeyCode.D) or UserInputService:IsKeyDown(Enum.KeyCode.Right) then
			move += cam.RightVector
		end
		if UserInputService:IsKeyDown(Enum.KeyCode.Space) or UserInputService:IsKeyDown(Enum.KeyCode.E) or touchUp then
			move += Vector3.yAxis
		end
		if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.LeftAlt) or UserInputService:IsKeyDown(Enum.KeyCode.Q) or touchDown then
			move -= Vector3.yAxis
		end

		if move.Magnitude > 0 then
			move = move.Unit * flySpeed
		end

		flyVelocity.Velocity = move
		flyGyro.CFrame = cam
	end)

	refreshUI()
end

local function toggleFly()
	if flyEnabled then
		stopFly()
	else
		startFly()
	end
end

flyButton.MouseButton1Click:Connect(toggleFly)

upButton.MouseButton1Down:Connect(function()
	touchUp = true
	upButton.BackgroundColor3 = PANEL_HOVER
end)
upButton.MouseButton1Up:Connect(function()
	touchUp = false
	upButton.BackgroundColor3 = PANEL
end)
upButton.MouseLeave:Connect(function()
	touchUp = false
	upButton.BackgroundColor3 = PANEL
end)

downButton.MouseButton1Down:Connect(function()
	touchDown = true
	downButton.BackgroundColor3 = PANEL_HOVER
end)
downButton.MouseButton1Up:Connect(function()
	touchDown = false
	downButton.BackgroundColor3 = PANEL
end)
downButton.MouseLeave:Connect(function()
	touchDown = false
	downButton.BackgroundColor3 = PANEL
end)

--// Slider ------------------------------------------------------------------
local MIN_SPEED = 10
local MAX_SPEED = 200
local sliderDragging = false

local function setSpeedFromScale(scale)
	scale = math.clamp(scale, 0, 1)
	flySpeed = math.floor(MIN_SPEED + scale * (MAX_SPEED - MIN_SPEED) + 0.5)
	sliderFill.Size = UDim2.fromScale(scale, 1)
	sliderKnob.Position = UDim2.fromScale(scale, 0.5)
	speedValue.Text = tostring(flySpeed)
end

local function updateSliderFromInput(input)
	local relX = (input.Position.X - sliderTrack.AbsolutePosition.X) / math.max(sliderTrack.AbsoluteSize.X, 1)
	setSpeedFromScale(relX)
end

sliderTrack.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		sliderDragging = true
		updateSliderFromInput(input)
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if sliderDragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
		updateSliderFromInput(input)
	end
end)

UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		sliderDragging = false
	end
end)

setSpeedFromScale((flySpeed - MIN_SPEED) / (MAX_SPEED - MIN_SPEED))

--// Dragging the window -----------------------------------------------------
local dragging = false
local dragStart = nil
local frameStart = nil

titleBar.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = input.Position
		frameStart = main.Position
		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				dragging = false
			end
		end)
	end
end)

titleBar.InputChanged:Connect(function(input)
	if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
		local delta = input.Position - dragStart
		main.Position = UDim2.new(frameStart.X.Scale, frameStart.X.Offset + delta.X, frameStart.Y.Scale, frameStart.Y.Offset + delta.Y)
	end
end)

--// Visibility, respawn, death ----------------------------------------------
UserInputService.InputBegan:Connect(function(input, processed)
	if processed then
		return
	end
	if input.KeyCode == Enum.KeyCode.RightShift then
		gui.Enabled = not gui.Enabled
	end
end)

player.CharacterAdded:Connect(function(character)
	character:WaitForChild("HumanoidRootPart")
	character:WaitForChild("Humanoid")
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	if humanoid then
		humanoid.Died:Connect(function()
			stopFly()
		end)
	end
	if flyEnabled then
		task.wait(0.15)
		startFly()
	end
end)

local _, initialHumanoid = getCharacterParts()
if initialHumanoid then
	initialHumanoid.Died:Connect(stopFly)
end

refreshUI()
