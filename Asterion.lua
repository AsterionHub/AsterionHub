-- Asterion
-- Fully clientside Roblox script: Asterion UI with a Fly toggle.
-- Usage: put this file in a LocalScript under StarterPlayerScripts,
-- or execute it from your executor:
--   loadstring(game:HttpGet("https://raw.githubusercontent.com/AsterionHub/AsterionHub/main/Asterion.lua"))()
--
-- Controls: Fly button (or F key) toggles flight. WASD/arrows move
-- (camera-relative), Space/E up, Ctrl/Alt/Q down, RightShift shows/hides
-- the UI. Drag the title to move it.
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

-- Black, white and grey only.
local PANEL = Color3.fromRGB(24, 24, 24)
local CHIP = Color3.fromRGB(38, 38, 38)
local CHIP_ON = Color3.fromRGB(48, 48, 48)
local CHIP_HOVER = Color3.fromRGB(54, 54, 54)
local PRIMARY = Color3.fromRGB(255, 255, 255)
local SECONDARY = Color3.fromRGB(165, 165, 165)
local RING_OFF = Color3.fromRGB(120, 120, 120)
local ACTIVE = Color3.fromRGB(255, 255, 255)
local ACTIVE_HOVER = Color3.fromRGB(215, 215, 215)
local ON_TEXT = Color3.fromRGB(0, 0, 0)

local FONT = Enum.Font.GothamMedium
local FONT_BOLD = Enum.Font.GothamBold

local function corner(parent, radius)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, radius)
	c.Parent = parent
	return c
end

local function hairline(parent, transparency)
	local s = Instance.new("UIStroke")
	s.Color = Color3.fromRGB(255, 255, 255)
	s.Transparency = transparency or 0.9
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
-- 400 x 368, 24px corner radius, 24px side inset.
local main = Instance.new("Frame")
main.Name = "Main"
main.AnchorPoint = Vector2.new(0.5, 0.5)
main.Position = UDim2.new(0.5, 0, 0.5, 0)
main.Size = UDim2.fromOffset(400, 368)
main.BackgroundColor3 = PANEL
main.BorderSizePixel = 0
main.Active = true
main.Parent = gui
corner(main, 24)
hairline(main, 0.88)

-- Header (drag handle)
local titleBar = Instance.new("Frame")
titleBar.Name = "TitleBar"
titleBar.Size = UDim2.new(1, 0, 0, 72)
titleBar.BackgroundTransparency = 1
titleBar.Active = true
titleBar.Parent = main

local title = label(titleBar, "Asterion", UDim2.fromOffset(260, 44), UDim2.fromOffset(24, 15), FONT_BOLD, 32, PRIMARY)
title.TextYAlignment = Enum.TextYAlignment.Center

local closeBtn = Instance.new("TextButton")
closeBtn.AnchorPoint = Vector2.new(1, 0)
closeBtn.Position = UDim2.new(1, -20, 0, 16)
closeBtn.Size = UDim2.fromOffset(44, 44)
closeBtn.BackgroundColor3 = CHIP
closeBtn.BorderSizePixel = 0
closeBtn.Font = FONT
closeBtn.Text = "×"
closeBtn.TextSize = 26
closeBtn.TextColor3 = PRIMARY
closeBtn.AutoButtonColor = false
closeBtn.ZIndex = 2
closeBtn.Parent = main
corner(closeBtn, 22)

closeBtn.MouseEnter:Connect(function()
	closeBtn.BackgroundColor3 = CHIP_HOVER
end)
closeBtn.MouseLeave:Connect(function()
	closeBtn.BackgroundColor3 = CHIP
end)
closeBtn.MouseButton1Click:Connect(function()
	gui.Enabled = false
end)

-- Header divider
local divider = Instance.new("Frame")
divider.Position = UDim2.fromOffset(0, 72)
divider.Size = UDim2.new(1, 0, 0, 1)
divider.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
divider.BackgroundTransparency = 0.86
divider.BorderSizePixel = 0
divider.Parent = main

-- Status chip (dot ring + label)
local statusChip = Instance.new("Frame")
statusChip.Name = "StatusChip"
statusChip.Position = UDim2.fromOffset(24, 96)
statusChip.Size = UDim2.fromOffset(176, 44)
statusChip.BackgroundColor3 = CHIP
statusChip.BorderSizePixel = 0
statusChip.Active = false
statusChip.Parent = main
corner(statusChip, 22)

local statusDot = Instance.new("Frame")
statusDot.Position = UDim2.fromOffset(18, 14)
statusDot.Size = UDim2.fromOffset(16, 16)
statusDot.BackgroundTransparency = 1
statusDot.BorderSizePixel = 0
statusDot.Active = false
statusDot.Parent = statusChip
corner(statusDot, 8)
local ringStroke = Instance.new("UIStroke")
ringStroke.Color = RING_OFF
ringStroke.Thickness = 2
ringStroke.Parent = statusDot

local statusLabel = label(statusChip, "Flight off", UDim2.fromOffset(120, 44), UDim2.fromOffset(44, 0), FONT, 16, SECONDARY)

-- Fly button
local flyButton = Instance.new("TextButton")
flyButton.Name = "FlyButton"
flyButton.Position = UDim2.fromOffset(212, 96)
flyButton.Size = UDim2.fromOffset(164, 44)
flyButton.BackgroundColor3 = ACTIVE
flyButton.BorderSizePixel = 0
flyButton.Text = ""
flyButton.AutoButtonColor = false
flyButton.Parent = main
corner(flyButton, 22)

local flyLabel = label(flyButton, "Fly", UDim2.fromScale(1, 1), UDim2.fromScale(0, 0), FONT_BOLD, 17, ON_TEXT, Enum.TextXAlignment.Center)

flyButton.MouseEnter:Connect(function()
	if flyEnabled then
		flyButton.BackgroundColor3 = CHIP_HOVER
	else
		flyButton.BackgroundColor3 = ACTIVE_HOVER
	end
end)
flyButton.MouseLeave:Connect(function()
	if flyEnabled then
		flyButton.BackgroundColor3 = CHIP_ON
	else
		flyButton.BackgroundColor3 = ACTIVE
	end
end)

-- Empty body sits here. Bottom divider and footer strip.
local footerDivider = Instance.new("Frame")
footerDivider.AnchorPoint = Vector2.new(0, 1)
footerDivider.Position = UDim2.new(0, 0, 1, -56)
footerDivider.Size = UDim2.new(1, 0, 0, 1)
footerDivider.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
footerDivider.BackgroundTransparency = 0.9
footerDivider.BorderSizePixel = 0
footerDivider.Parent = main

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
		ringStroke.Color = ACTIVE
		statusChip.BackgroundColor3 = CHIP_ON
		flyButton.BackgroundColor3 = CHIP_ON
		flyLabel.TextColor3 = PRIMARY
	else
		statusLabel.Text = "Flight off"
		statusLabel.TextColor3 = SECONDARY
		ringStroke.Color = RING_OFF
		statusChip.BackgroundColor3 = CHIP
		flyButton.BackgroundColor3 = ACTIVE
		flyLabel.TextColor3 = ON_TEXT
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
