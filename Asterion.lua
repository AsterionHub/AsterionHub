-- Asterion
-- Fully clientside Roblox script: Asterion UI with a Fly toggle.
-- Usage: put this file in a LocalScript under StarterPlayerScripts,
-- or execute it from your executor:
--   loadstring(game:HttpGet("https://raw.githubusercontent.com/AsterionHub/AsterionHub/main/Asterion.lua"))()
--
-- Controls: Fly toggle (or F key) toggles flight. WASD/arrows move
-- (camera-relative), Space/E up, Ctrl/Alt/Q down, RightShift shows/hides
-- the UI. Drag the title to move it.
-- UI pass adapted with the Unslop method by Damir Sokolovsky (@heydamir), CC BY 4.0.

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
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
local PANEL = Color3.fromRGB(18, 18, 18)
local TRACK_OFF = Color3.fromRGB(34, 34, 34)
local TRACK_ON = Color3.fromRGB(235, 235, 235)
local KNOB_OFF = Color3.fromRGB(130, 130, 130)
local KNOB_ON = Color3.fromRGB(20, 20, 20)
local TITLE_TEXT = Color3.fromRGB(245, 245, 245)
local LABEL_TEXT = Color3.fromRGB(215, 215, 215)

local FONT = Enum.Font.Gotham
local FONT_MEDIUM = Enum.Font.GothamMedium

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
	l.TextColor3 = color or TITLE_TEXT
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
-- 380 x 112, 14px corner radius, 20px side inset.
local main = Instance.new("Frame")
main.Name = "Main"
main.AnchorPoint = Vector2.new(0.5, 0.5)
main.Position = UDim2.new(0.5, 0, 0.5, 0)
main.Size = UDim2.fromOffset(380, 112)
main.BackgroundColor3 = PANEL
main.BorderSizePixel = 0
main.Active = true
main.Parent = gui
corner(main, 14)
hairline(main, 0.92)

-- Header (drag handle)
local titleBar = Instance.new("Frame")
titleBar.Name = "TitleBar"
titleBar.Size = UDim2.new(1, 0, 0, 56)
titleBar.BackgroundTransparency = 1
titleBar.Active = true
titleBar.Parent = main

label(titleBar, "Asterion", UDim2.fromOffset(240, 56), UDim2.fromOffset(20, 0), FONT_MEDIUM, 18, TITLE_TEXT)

-- Header divider
local divider = Instance.new("Frame")
divider.Position = UDim2.fromOffset(0, 56)
divider.Size = UDim2.new(1, 0, 0, 1)
divider.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
divider.BackgroundTransparency = 0.92
divider.BorderSizePixel = 0
divider.Parent = main

-- Fly row: label on the left, toggle switch on the right.
label(main, "Fly", UDim2.fromOffset(160, 56), UDim2.fromOffset(20, 56), FONT_MEDIUM, 15, LABEL_TEXT)

local flyToggle = Instance.new("TextButton")
flyToggle.Name = "FlyToggle"
flyToggle.AnchorPoint = Vector2.new(1, 0.5)
flyToggle.Position = UDim2.new(1, -20, 0, 84)
flyToggle.Size = UDim2.fromOffset(44, 24)
flyToggle.BackgroundColor3 = TRACK_OFF
flyToggle.BorderSizePixel = 0
flyToggle.Text = ""
flyToggle.AutoButtonColor = false
flyToggle.Parent = main
corner(flyToggle, 12)
hairline(flyToggle, 0.86)

local flyKnob = Instance.new("Frame")
flyKnob.Name = "Knob"
flyKnob.AnchorPoint = Vector2.new(1, 0.5)
flyKnob.Position = UDim2.new(0, 21, 0.5, 0)
flyKnob.Size = UDim2.fromOffset(18, 18)
flyKnob.BackgroundColor3 = KNOB_OFF
flyKnob.BorderSizePixel = 0
flyKnob.Active = false
flyKnob.Parent = flyToggle
corner(flyKnob, 9)

--// Fly logic ---------------------------------------------------------------
local flySpeed = 60

local flyGyro = nil
local flyVelocity = nil
local flyConnection = nil
local knobTween = nil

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
	local on = flyEnabled
	flyToggle.BackgroundColor3 = on and TRACK_ON or TRACK_OFF
	flyKnob.BackgroundColor3 = on and KNOB_ON or KNOB_OFF
	if knobTween then
		knobTween:Cancel()
	end
	knobTween = TweenService:Create(flyKnob, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
		Position = on and UDim2.new(1, -3, 0.5, 0) or UDim2.new(0, 21, 0.5, 0),
	})
	knobTween:Play()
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

-- Single press event only: MouseButton1Click.
flyToggle.MouseButton1Click:Connect(toggleFly)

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
