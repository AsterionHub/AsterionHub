-- Asterion
-- Fully clientside Roblox script: Asterion UI with a Fly toggle.
-- Usage: put this file in a LocalScript under StarterPlayerScripts,
-- or execute it from your executor:
--   loadstring(game:HttpGet("https://raw.githubusercontent.com/AsterionHub/AsterionHub/main/Asterion.lua"))()
--
-- Controls: Fly button (or F key) toggles flight. WASD/arrows move
-- (camera-relative), Space/E up, Ctrl/Alt/Q down, speed slider sets
-- flight speed, RightShift shows/hides the UI. Drag title to move.
-- UI pass adapted with the Unslop method by Damir Sokolovsky (@heydamir), CC BY 4.0.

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

-- Black, white and grey only. The Fly-on state is the one inverted
-- element: a white button with black text.
local BG = Color3.fromRGB(0, 0, 0)
local RAISED = Color3.fromRGB(38, 38, 38)
local RAISED_HOVER = Color3.fromRGB(52, 52, 52)
local TRACK = Color3.fromRGB(64, 64, 64)
local PRIMARY = Color3.fromRGB(255, 255, 255)
local SECONDARY = Color3.fromRGB(170, 170, 170)
local MUTED = Color3.fromRGB(128, 128, 128)
local DOT_OFF = Color3.fromRGB(110, 110, 110)
local ACTIVE = Color3.fromRGB(255, 255, 255)
local ACTIVE_HOVER = Color3.fromRGB(210, 210, 210)
local ON_TEXT = Color3.fromRGB(0, 0, 0)

local FONT = Enum.Font.GothamMedium
local FONT_CODE = Enum.Font.Code

local function corner(parent, radius)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, radius)
	c.Parent = parent
	return c
end

local function hairline(parent)
	local s = Instance.new("UIStroke")
	s.Color = Color3.fromRGB(255, 255, 255)
	s.Transparency = 0.9
	s.Thickness = 1
	s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	s.Parent = parent
	return s
end

local function label(parent, text, size, pos, font, textSize, color, alignX)
	local l = Instance.new("TextLabel")
	l.BackgroundTransparency = 1
	l.Active = false
	l.Position = pos
	l.Size = size
	l.Font = font or FONT
	l.Text = text
	l.TextSize = textSize or 13
	l.TextColor3 = color or PRIMARY
	l.TextXAlignment = alignX or Enum.TextXAlignment.Left
	l.TextYAlignment = Enum.TextYAlignment.Center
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
-- 312 wide, 16px edges, content on a 4px grid.
local main = Instance.new("Frame")
main.Name = "Main"
main.AnchorPoint = Vector2.new(0.5, 0.5)
main.Position = UDim2.new(0.5, 0, 0.5, 0)
main.Size = UDim2.fromOffset(312, 276)
main.BackgroundColor3 = BG
main.BorderSizePixel = 0
main.Active = true
main.Parent = gui
corner(main, 16)
hairline(main)

-- Title bar (drag handle)
local titleBar = Instance.new("Frame")
titleBar.Name = "TitleBar"
titleBar.Size = UDim2.new(1, 0, 0, 48)
titleBar.BackgroundTransparency = 1
titleBar.Active = true
titleBar.Parent = main

label(titleBar, "Asterion", UDim2.fromOffset(180, 20), UDim2.fromOffset(16, 8), FONT, 16, PRIMARY)
label(titleBar, "Flight controls", UDim2.fromOffset(180, 16), UDim2.fromOffset(16, 28), FONT, 11, MUTED)

local closeBtn = Instance.new("TextButton")
closeBtn.Position = UDim2.fromOffset(264, 8)
closeBtn.Size = UDim2.fromOffset(32, 32)
closeBtn.BackgroundColor3 = RAISED
closeBtn.BorderSizePixel = 0
closeBtn.Font = FONT
closeBtn.Text = "X"
closeBtn.TextSize = 13
closeBtn.TextColor3 = SECONDARY
closeBtn.AutoButtonColor = false
closeBtn.Parent = titleBar
corner(closeBtn, 8)
hairline(closeBtn)

closeBtn.MouseEnter:Connect(function()
	closeBtn.BackgroundColor3 = RAISED_HOVER
	closeBtn.TextColor3 = PRIMARY
end)
closeBtn.MouseLeave:Connect(function()
	closeBtn.BackgroundColor3 = RAISED
	closeBtn.TextColor3 = SECONDARY
end)
closeBtn.MouseButton1Click:Connect(function()
	gui.Enabled = false
end)

-- Divider
local divider = Instance.new("Frame")
divider.Position = UDim2.fromOffset(16, 48)
divider.Size = UDim2.fromOffset(280, 1)
divider.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
divider.BackgroundTransparency = 0.9
divider.BorderSizePixel = 0
divider.Parent = main

-- Status row
local statusDot = Instance.new("Frame")
statusDot.Position = UDim2.fromOffset(16, 62)
statusDot.Size = UDim2.fromOffset(12, 12)
statusDot.BackgroundColor3 = DOT_OFF
statusDot.BorderSizePixel = 0
statusDot.Parent = main
corner(statusDot, 6)

local statusLabel = label(main, "Flight off", UDim2.fromOffset(160, 16), UDim2.fromOffset(36, 60), FONT, 13, SECONDARY)

-- Fly button
local flyButton = Instance.new("TextButton")
flyButton.Name = "FlyButton"
flyButton.Position = UDim2.fromOffset(16, 84)
flyButton.Size = UDim2.fromOffset(280, 52)
flyButton.BackgroundColor3 = RAISED
flyButton.BorderSizePixel = 0
flyButton.Text = ""
flyButton.AutoButtonColor = false
flyButton.Parent = main
corner(flyButton, 8)
hairline(flyButton)

local flyLabel = label(flyButton, "Fly", UDim2.fromOffset(120, 20), UDim2.fromOffset(16, 16), FONT, 16, PRIMARY)

local flyLamp = Instance.new("Frame")
flyLamp.Position = UDim2.fromOffset(252, 20)
flyLamp.Size = UDim2.fromOffset(12, 12)
flyLamp.BackgroundColor3 = DOT_OFF
flyLamp.BorderSizePixel = 0
flyLamp.Active = false
flyLamp.Parent = flyButton
corner(flyLamp, 6)

flyButton.MouseEnter:Connect(function()
	if flyEnabled then
		flyButton.BackgroundColor3 = ACTIVE_HOVER
	else
		flyButton.BackgroundColor3 = RAISED_HOVER
	end
end)
flyButton.MouseLeave:Connect(function()
	if flyEnabled then
		flyButton.BackgroundColor3 = ACTIVE
	else
		flyButton.BackgroundColor3 = RAISED
	end
end)

-- Speed slider
label(main, "Speed", UDim2.fromOffset(120, 16), UDim2.fromOffset(16, 148), FONT, 13, SECONDARY)
local speedValue = label(main, "60", UDim2.fromOffset(280, 16), UDim2.fromOffset(16, 148), FONT_CODE, 13, PRIMARY, Enum.TextXAlignment.Right)

local sliderTrack = Instance.new("Frame")
sliderTrack.Position = UDim2.fromOffset(16, 172)
sliderTrack.Size = UDim2.fromOffset(280, 8)
sliderTrack.BackgroundColor3 = TRACK
sliderTrack.BorderSizePixel = 0
sliderTrack.Parent = main
corner(sliderTrack, 4)

local sliderFill = Instance.new("Frame")
sliderFill.Size = UDim2.fromScale(0.26, 1)
sliderFill.BackgroundColor3 = ACTIVE
sliderFill.BorderSizePixel = 0
sliderFill.Parent = sliderTrack
corner(sliderFill, 4)

local sliderKnob = Instance.new("Frame")
sliderKnob.AnchorPoint = Vector2.new(0.5, 0.5)
sliderKnob.Position = UDim2.fromScale(0.26, 0.5)
sliderKnob.Size = UDim2.fromOffset(16, 16)
sliderKnob.BackgroundColor3 = ON_TEXT
sliderKnob.BorderSizePixel = 0
sliderKnob.ZIndex = 2
sliderKnob.Parent = sliderTrack
corner(sliderKnob, 8)

-- Touch Up / Down hold buttons
local function holdButton(text, x)
	local b = Instance.new("TextButton")
	b.Position = UDim2.fromOffset(x, 192)
	b.Size = UDim2.fromOffset(136, 36)
	b.BackgroundColor3 = RAISED
	b.BorderSizePixel = 0
	b.Font = FONT
	b.Text = text
	b.TextSize = 13
	b.TextColor3 = PRIMARY
	b.AutoButtonColor = false
	b.Parent = main
	corner(b, 8)
	hairline(b)
	b.MouseEnter:Connect(function()
		b.BackgroundColor3 = RAISED_HOVER
	end)
	b.MouseLeave:Connect(function()
		b.BackgroundColor3 = RAISED
	end)
	return b
end

local upButton = holdButton("Up", 16)
local downButton = holdButton("Down", 160)

-- Controls hint as keycaps
local function keycap(text, width, x)
	local k = Instance.new("Frame")
	k.Position = UDim2.fromOffset(x, 240)
	k.Size = UDim2.fromOffset(width, 20)
	k.BackgroundColor3 = RAISED
	k.BorderSizePixel = 0
	k.Parent = main
	corner(k, 4)
	hairline(k)
	local l = label(k, text, UDim2.fromScale(1, 1), UDim2.fromScale(0, 0), FONT_CODE, 11, PRIMARY, Enum.TextXAlignment.Center)
	l.TextYAlignment = Enum.TextYAlignment.Center
	return k
end

keycap("WASD", 52, 16)
keycap("Space", 60, 76)
keycap("Ctrl", 52, 144)
keycap("RightShift", 92, 204)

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
	local root = character:FindFirstChild("HumanoidRootPart") or character:WaitForChild("HumanoidRootPart", 2)
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	return root, humanoid
end

local function refreshUI()
	if flyEnabled then
		statusLabel.Text = "Flight on"
		statusLabel.TextColor3 = PRIMARY
		statusDot.BackgroundColor3 = ACTIVE
		flyButton.BackgroundColor3 = ACTIVE
		flyLabel.TextColor3 = ON_TEXT
		flyLamp.BackgroundColor3 = ON_TEXT
	else
		statusLabel.Text = "Flight off"
		statusLabel.TextColor3 = SECONDARY
		statusDot.BackgroundColor3 = DOT_OFF
		flyButton.BackgroundColor3 = RAISED
		flyLabel.TextColor3 = PRIMARY
		flyLamp.BackgroundColor3 = DOT_OFF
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
		humanoid.AutoRotate = true
	end
	refreshUI()
end

local function startFly()
	local root, humanoid = getCharacterParts()
	if not root or not humanoid or humanoid.Health <= 0 then
		-- Turn the UI on now and apply physics as soon as parts exist.
		flyEnabled = true
		refreshUI()
		task.spawn(function()
			for _ = 1, 50 do
				if not flyEnabled then
					return
				end
				local r, h = getCharacterParts()
				if r and h and h.Health > 0 then
					startFly()
					return
				end
				task.wait(0.1)
			end
		end)
		return
	end

	cleanupFlyObjects()
	flyEnabled = true

	flyGyro = Instance.new("BodyGyro")
	flyGyro.Name = "AsterionGyro"
	flyGyro.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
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
	humanoid.AutoRotate = false

	flyConnection = RunService.Stepped:Connect(function()
		if not flyEnabled or not flyGyro or not flyVelocity then
			return
		end
		local character = player.Character
		local currentRoot = character and character:FindFirstChild("HumanoidRootPart")
		local currentHumanoid = character and character:FindFirstChildOfClass("Humanoid")
		if not currentRoot or flyVelocity.Parent ~= currentRoot then
			return
		end
		if currentHumanoid then
			if not currentHumanoid.PlatformStand then
				currentHumanoid.PlatformStand = true
			end
			if currentHumanoid.AutoRotate then
				currentHumanoid.AutoRotate = false
			end
		end
		if currentRoot.Anchored then
			currentRoot.Anchored = false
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
		-- Fallback if the game strips BodyVelocity/BodyGyro instances.
		currentRoot.AssemblyLinearVelocity = move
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

-- Single press event only: MouseButton1Down. (Click + InputBegan
-- together could toggle twice and cancel out.)
flyButton.MouseButton1Down:Connect(toggleFly)

upButton.MouseButton1Down:Connect(function()
	touchUp = true
	upButton.BackgroundColor3 = RAISED_HOVER
end)
upButton.MouseButton1Up:Connect(function()
	touchUp = false
	upButton.BackgroundColor3 = RAISED
end)
upButton.MouseLeave:Connect(function()
	touchUp = false
	upButton.BackgroundColor3 = RAISED
end)

downButton.MouseButton1Down:Connect(function()
	touchDown = true
	downButton.BackgroundColor3 = RAISED_HOVER
end)
downButton.MouseButton1Up:Connect(function()
	touchDown = false
	downButton.BackgroundColor3 = RAISED
end)
downButton.MouseLeave:Connect(function()
	touchDown = false
	downButton.BackgroundColor3 = RAISED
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
	if input.KeyCode == Enum.KeyCode.F then
		toggleFly()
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
