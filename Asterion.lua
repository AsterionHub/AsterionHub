if false then print("unused") end
local Players=game:GetService("Players")
local RunService=game:GetService("RunService")
local TweenService=game:GetService("TweenService")
local UserInputService=game:GetService("UserInputService")
local Debris=game:GetService("Debris")
local TeleportService=game:GetService("TeleportService")
local U={}
local player=Players.LocalPlayer
U.TARGET_PLACE_ID=6961824067
U.inFlingGame=game.PlaceId==U.TARGET_PLACE_ID
U.CHICKEN_PLACE_ID=137233438285284
U.inChickenGame=game.PlaceId==U.CHICKEN_PLACE_ID
U.PILGRAMMED_PLACE_ID=6735572261
U.inPilgrammedGame=game.PlaceId==U.PILGRAMMED_PLACE_ID
U.CAC_PLACE_ID=7041939546
U.inCacGame=game.PlaceId==U.CAC_PLACE_ID
U.PRISON_PLACE_ID=155615604
U.inPrisonGame=game.PlaceId==U.PRISON_PLACE_ID
U.forcePrisonCommands=false
if type(getgenv)=="function" then
pcall(function()
local env=getgenv()
if type(env)=="table" then
env.AsterionInFlingGame=U.inFlingGame
end
end)
end
U.flyEnabled=false
U.antiPullEnabled=false
U.antiPullLastCFrame=nil
U.antiPullLastRoot=nil
U.antiPullLastTime=0
U.flySpeed=60
U.uiKey=Enum.KeyCode.RightShift
U.toggleKey=Enum.KeyCode.F
U.upKey=Enum.KeyCode.Space
U.downKey=Enum.KeyCode.LeftControl
U.unlockKey=Enum.KeyCode.P
U.clickTpKey=Enum.KeyCode.T
U.clickTpEnabled=false
U.clickTargetEnabled=false
U.trollerSearchQuery=""
U.selfFlingEnabled=false
U.selfFlingKey=Enum.KeyCode.G
U.selfFlingActive=false
U.selfFlingStartedAt=0
U.speedBoostEnabled=false
U.speedBoostKey=Enum.KeyCode.V
U.speedBoostValue=60
U.mouseFree=false
U.uiScaleValue=1
U.touchUp=false
U.touchDown=false
U.superThrowEnabled=false
U.throwStrength=200
U.antiGrabEnabled=false
U.antiFlingEnabled=false
U.antiFlingGlobalEnabled=false
U.antiFlingLastPos=nil
U.antiFlingLastVel=nil
U.antiFlingLastTime=0
U.antiFlingSaved=setmetatable({}, { __mode="k" })
U.antiRagdollEnabled=false
U.noclipEnabled=false
U.noclipKey=Enum.KeyCode.N
U.thirdPersonEnabled=false
U.trollerViewTarget=nil
U.stopTrollerView=function() end
U.autoEggsEnabled=false
U.autoParryEnabled=false
U.autoAttackEnabled=false
U.autoHeavyEnabled=false
U.autoRollEnabled=false
U.gunAutoFireEnabled=false
U.autoLootEnabled=false
U.autoHealEnabled=false
U.pilgGodModeEnabled=false
U.autoDepositEnabled=false
U.overtickEnabled=false
U.pilgGemIndex=1
U.pilgTpIndex=1
U.chamsEnabled=false
U.aimlockEnabled=false
U.aimlockKey=Enum.KeyCode.Q
U.aimlockFov=160
U.aimlockSmooth=35
U.aimlockCircle=true
U.chamsTransparency=35
U.chamsOutline=true
U.nametagsEnabled=false
U.nametagsSize=18
U.nametagsRange=500
U.aimlockSticky=false
U.aimlockPart="mostvisible"
U.forceJumpEnabled=false
U.forceJumpWasDown=false
U.forceJumpCooldown=0
U.bindsHudEnabled=false
U.updateBindsHud=function() end
U.korbloxEnabled=false
U.headlessEnabled=false
U.noFogEnabled=false
U.fullbrightEnabled=false
U.lightingOriginals=nil
U.lightingNoFogActive=false
U.lightingFullbrightActive=false
U.lightingScanAt=nil
U.appearanceChar=nil
U.appearanceSaved={}
U.korbloxPart=nil
U.fpsCounterEnabled=false
U.fpsValue=60
U.fpsAccum=0
U.fpsFrames=0
U.fpsSpoofEnabled=false
U.fpsSpoofValue=2000
U.fpsSpoofFrameTime=1 / 2000
U.fpsSpoofHookInstalled=false
U.fpsSpoofRemote=nil
U.fpsSpoofRemoteCheckAt=0
U.fpsSpoofPayload={
Ping=103.97157100305776,
Platform="MacOS",
Device="Desktop",
ResolutionX=1920,
ResolutionY=950,
FPS=2000,
DataReceive=5.8188347816467285,
RAM=3314.234375,
DataSend=1.74579894542941,
Quality=10,
}
U.fpsSpoofAmount=0
U.deviceSpoofProfile="desktop_mac"
U.deviceSpoofOptions={
{
value="desktop_mac",
label="Desktop (MacOS)",
platform="MacOS",
platformNames={ "MacOS", "OSX" },
device="Desktop",
touch=false,
keyboard=true,
mouse=true,
gamepad=false,
vr=false,
tenFoot=false,
lastInput="MouseMovement",
resolutionX=1920,
resolutionY=950,
},
{
value="desktop_windows",
label="Desktop (Windows)",
platform="Windows",
platformNames={ "Windows" },
device="Desktop",
touch=false,
keyboard=true,
mouse=true,
gamepad=false,
vr=false,
tenFoot=false,
lastInput="MouseMovement",
resolutionX=1920,
resolutionY=950,
},
{
value="mobile_ios",
label="Mobile (iOS)",
platform="iOS",
platformNames={ "IOS", "iOS" },
device="Mobile",
touch=true,
keyboard=false,
mouse=false,
gamepad=false,
vr=false,
tenFoot=false,
lastInput="Touch",
resolutionX=1170,
resolutionY=2532,
},
{
value="mobile_android",
label="Mobile (Android)",
platform="Android",
platformNames={ "Android" },
device="Mobile",
touch=true,
keyboard=false,
mouse=false,
gamepad=false,
vr=false,
tenFoot=false,
lastInput="Touch",
resolutionX=1080,
resolutionY=2400,
},
{
value="tablet",
label="Tablet (Android)",
platform="Android",
platformNames={ "Android" },
device="Tablet",
touch=true,
keyboard=false,
mouse=false,
gamepad=false,
vr=false,
tenFoot=false,
lastInput="Touch",
resolutionX=2560,
resolutionY=1600,
},
{
value="console_xbox",
label="Console (Xbox)",
platform="XboxOne",
platformNames={ "XboxOne" },
device="Console",
touch=false,
keyboard=false,
mouse=false,
gamepad=true,
vr=false,
tenFoot=true,
lastInput="Gamepad1",
resolutionX=1920,
resolutionY=1080,
},
{
value="console_playstation",
label="Console (PlayStation)",
platform="PS4",
platformNames={ "PS4" },
device="Console",
touch=false,
keyboard=false,
mouse=false,
gamepad=true,
vr=false,
tenFoot=true,
lastInput="Gamepad1",
resolutionX=1920,
resolutionY=1080,
},
{
value="vr",
label="VR",
platform="Windows",
platformNames={ "Windows" },
device="VR",
touch=false,
keyboard=false,
mouse=false,
gamepad=true,
vr=true,
tenFoot=false,
lastInput="Gamepad1",
resolutionX=2064,
resolutionY=2208,
},
}
U.deviceSpoofGetProfile=function()
for _, option in ipairs(U.deviceSpoofOptions) do
if option.value==U.deviceSpoofProfile then
return option
end
end
return U.deviceSpoofOptions[1]
end
U.deviceSpoofGetLabel=function(value)
for _, option in ipairs(U.deviceSpoofOptions) do
if option.value==value then
return option.label
end
end
return U.deviceSpoofOptions[1].label
end
U.deviceSpoofIsValid=function(value)
for _, option in ipairs(U.deviceSpoofOptions) do
if option.value==value then
return true
end
end
return false
end
U.nametagsUseUsername=false
U.notify=function() end
U.notifyActive={}
U.notifyCounter=0
U.bindHeld={}
U.suppressBindUntil={}
U.aimlockLockedPart=nil
U.triggerbotEnabled=false
U.triggerbotDelay=50
U.triggerbotTeamCheck=true
U.triggerbotVisible=true
U.triggerbotNextFire=0
U.triggerbotPanelHeight=140
U.ftapToggles={}
U.ftapStrengthBox=nil
U.cacToggles={}
U.cacScaleBox=nil
U.cacStatus=nil
U.cacStealBusy=false
U.cacSaveCounter=0
U.cacRainbowEnabled=false
U.cacRainbowColors=nil
U.cacRainbowSaved={}
U.cacAccessoryScaleEnabled=false
U.cacAccessoryScaleFactor=1.5
U.cacAccessoryChar=nil
U.cacAccessorySaved={}
U.cacAutoSaveOutfit=false
local saveSettings
U.previousGui=player:FindFirstChild("Asterion") or player.PlayerGui:FindFirstChild("Asterion")
if U.previousGui then
U.previousGui:Destroy()
end
U.previousAimlockGui=player.PlayerGui:FindFirstChild("AsterionAimlock")
if U.previousAimlockGui then
U.previousAimlockGui:Destroy()
end
U.previousFpsGui=player.PlayerGui:FindFirstChild("AsterionFps")
if U.previousFpsGui then
U.previousFpsGui:Destroy()
end
U.previousNotifyGui=player.PlayerGui:FindFirstChild("AsterionNotifications")
if U.previousNotifyGui then
U.previousNotifyGui:Destroy()
end
pcall(function()
RunService:UnbindFromRenderStep("AsterionTrollerView")
RunService:UnbindFromRenderStep("AsterionThirdPerson")
RunService:UnbindFromRenderStep("AsterionMouseUnlock")
RunService:UnbindFromRenderStep("AsterionAimlock")
end)
pcall(function()
for _, other in ipairs(Players:GetPlayers()) do
local otherCharacter=other.Character
if otherCharacter then
local oldChams=otherCharacter:FindFirstChild("AsterionChams")
if oldChams then
oldChams:Destroy()
end
local oldTag=otherCharacter:FindFirstChild("AsterionNametag", true)
if oldTag then
oldTag:Destroy()
end
local oldLeg=otherCharacter:FindFirstChild("AsterionKorbloxLeg")
if oldLeg then
oldLeg:Destroy()
end
end
end
end)
U.PANEL=Color3.fromRGB(18, 18, 18)
U.TRACK_OFF=Color3.fromRGB(34, 34, 34)
U.TRACK_ON=Color3.fromRGB(235, 235, 235)
U.KNOB_OFF=Color3.fromRGB(130, 130, 130)
U.KNOB_ON=Color3.fromRGB(20, 20, 20)
U.TITLE_TEXT=Color3.fromRGB(245, 245, 245)
U.LABEL_TEXT=Color3.fromRGB(215, 215, 215)
U.CHIP=Color3.fromRGB(28, 28, 28)
U.CHIP_ON=Color3.fromRGB(40, 40, 40)
U.CHIP_HOVER=Color3.fromRGB(46, 46, 46)
U.MODULE_BG=Color3.fromRGB(36, 36, 36)
U.MODULE_BORDER=Color3.fromRGB(85, 85, 85)
U.FONT=Enum.Font.Gotham
U.FONT_MEDIUM=Enum.Font.GothamMedium
U.FONT_BOLD=Enum.Font.GothamBold
local function corner(parent, radius)
local c=Instance.new("UICorner")
c.CornerRadius=UDim.new(0, radius)
c.Parent=parent
return c
end
local function hairline(parent, transparency)
local s=Instance.new("UIStroke")
s.Color=Color3.fromRGB(255, 255, 255)
s.Transparency=transparency or 0.9
s.Thickness=1
s.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
s.Parent=parent
return s
end
local function drawModuleBox(parent, position, size)
local box=Instance.new("Frame")
box.Name="ModuleBox"
box.Position=position
box.Size=size
box.BackgroundColor3=U.MODULE_BG
box.BorderSizePixel=0
box.Active=false
box.ZIndex=0
box.Parent=parent
corner(box, 10)
local border=Instance.new("UIStroke")
border.Name="Border"
border.Color=U.MODULE_BORDER
border.Transparency=0.1
border.Thickness=1
border.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
border.Parent=box
return box
end
local function label(parent, text, size, pos, font, textSize, color, alignX)
local l=Instance.new("TextLabel")
l.BackgroundTransparency=1
l.Active=false
l.Position=pos
l.Size=size
l.Font=font or U.FONT
l.Text=text
l.TextSize=textSize or 13
l.TextColor3=color or U.TITLE_TEXT
l.TextXAlignment=alignX or Enum.TextXAlignment.Left
l.TextYAlignment=Enum.TextYAlignment.Center
l.Parent=parent
return l
end
local function tween(object, duration, props, style, direction)
return TweenService:Create(
object,
TweenInfo.new(duration, style or Enum.EasingStyle.Quad, direction or Enum.EasingDirection.Out),
props
)
end
U.gui=Instance.new("ScreenGui")
U.gui.Name="Asterion"
U.gui.ResetOnSpawn=false
U.gui.DisplayOrder=10
U.gui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
U.gui.Parent=player:WaitForChild("PlayerGui")
U.MAIN_WIDTH=560
U.MAIN_HEIGHT=U.inFlingGame and 580 or 540
U.uiVisible=false
U.main=Instance.new("CanvasGroup")
U.main.Name="Main"
U.main.AnchorPoint=Vector2.new(0.5, 0.5)
U.main.Position=UDim2.new(0.5, 0, 0.5, 0)
U.main.Size=UDim2.fromOffset(U.MAIN_WIDTH, U.MAIN_HEIGHT)
U.main.BackgroundColor3=U.PANEL
U.main.BorderSizePixel=0
U.main.Active=true
U.main.ClipsDescendants=false
U.main.GroupTransparency=1
U.main.Parent=U.gui
corner(U.main, 14)
hairline(U.main, 0.92)
U.mainScale=Instance.new("UIScale")
U.mainScale.Scale=0.96
U.mainScale.Parent=U.main
U.SIDEBAR_WIDTH=190
U.SIDEBAR_TAB_HEIGHT=40
U.sidebar=Instance.new("CanvasGroup")
U.sidebar.Name="TabSidebar"
U.sidebar.Position=UDim2.new(0.5, -U.MAIN_WIDTH * 0.96 / 2 - 10 - U.SIDEBAR_WIDTH * 0.96, 0.5, -U.MAIN_HEIGHT * 0.96 / 2)
U.sidebar.Size=UDim2.fromOffset(U.SIDEBAR_WIDTH, U.MAIN_HEIGHT)
U.sidebar.BackgroundColor3=U.PANEL
U.sidebar.BorderSizePixel=0
U.sidebar.Active=false
U.sidebar.GroupTransparency=1
U.sidebar.Parent=U.gui
corner(U.sidebar, 14)
hairline(U.sidebar, 0.92)
U.sidebarScale=Instance.new("UIScale")
U.sidebarScale.Scale=0.96
U.sidebarScale.Parent=U.sidebar
local function placeSidebar(offset)
local mainScale=U.mainScale.Scale
local sidebarScale=U.sidebarScale.Scale
U.sidebar.Position=UDim2.new(
0.5,
offset.X - (U.MAIN_WIDTH * mainScale) / 2 - 10 - U.SIDEBAR_WIDTH * sidebarScale,
0.5,
offset.Y - (U.MAIN_HEIGHT * mainScale) / 2
)
end
U.applyUIScale=function(value)
value=math.clamp(tonumber(value) or 1, 0.5, 1)
value=math.floor(value * 20 + 0.5) / 20
U.uiScaleValue=value
local scale=U.uiVisible and value or value * 0.96
U.mainScale.Scale=scale
U.sidebarScale.Scale=scale
placeSidebar(U.currentOffset or Vector2.new(0, 0))
end
U.sidebarTabLabels={}
local function makeSidebarTab(text, index)
local b=Instance.new("TextButton")
b.Name=text .. "TabButton"
b.Position=UDim2.fromOffset(12, 14 + index * (U.SIDEBAR_TAB_HEIGHT + 10))
b.Size=UDim2.fromOffset(U.SIDEBAR_WIDTH - 24, U.SIDEBAR_TAB_HEIGHT)
b.BackgroundColor3=U.CHIP
b.BorderSizePixel=0
b.AutoButtonColor=false
b.Text=""
b.Parent=U.sidebar
corner(b, 10)
hairline(b, 0.88)
local l=label(b, text, UDim2.new(1, -26, 1, 0), UDim2.fromOffset(14, 0), U.FONT_BOLD, 13, U.LABEL_TEXT, Enum.TextXAlignment.Left)
U.sidebarTabLabels[b]=l
return b
end
U.nextSidebarTab=0
local function sidebarTabIndex()
local index=U.nextSidebarTab
U.nextSidebarTab +=1
return index
end
U.globalTabButton=makeSidebarTab("Global", sidebarTabIndex())
U.standTabButton=makeSidebarTab("Stand", sidebarTabIndex())
U.visualsTabButton=makeSidebarTab("Visuals", sidebarTabIndex())
U.gunsTabButton=makeSidebarTab("Guns", sidebarTabIndex())
U.ftapTabButton=nil
if U.inFlingGame then
U.ftapTabButton=makeSidebarTab("FTAP", sidebarTabIndex())
end
U.pilgrammedTabButton=nil
if U.inPilgrammedGame then
U.pilgrammedTabButton=makeSidebarTab("Pilgrammed", sidebarTabIndex())
end
U.cacTabButton=nil
if U.inCacGame then
U.cacTabButton=makeSidebarTab("CAC", sidebarTabIndex())
end
U.trollerTabButton=makeSidebarTab("Troller", sidebarTabIndex())
U.chickenTabButton=nil
if U.inChickenGame then
U.chickenTabButton=makeSidebarTab("Chicken Farm", sidebarTabIndex())
end
U.titleBar=Instance.new("Frame")
U.titleBar.Name="TitleBar"
U.titleBar.Size=UDim2.new(1, 0, 0, 56)
U.titleBar.BackgroundTransparency=1
U.titleBar.Active=true
U.titleBar.Parent=U.main
U.titleLabel=label(U.titleBar, "ASTERION", UDim2.fromOffset(180, 56), UDim2.fromOffset(190, 0), Enum.Font.GothamBlack, 40, U.TITLE_TEXT)
U.titleLabel.TextScaled=true
U.titleLabel.TextWrapped=false
U.titleStroke=Instance.new("UIStroke")
U.titleStroke.Color=Color3.fromRGB(0, 0, 0)
U.titleStroke.Thickness=1.5
U.titleStroke.Transparency=0.15
U.titleStroke.Parent=U.titleLabel
U.titleUnderline=Instance.new("Frame")
U.titleUnderline.Name="TitleUnderline"
U.titleUnderline.Position=UDim2.fromOffset(190, 43)
U.titleUnderline.Size=UDim2.fromOffset(180, 2)
U.titleUnderline.BackgroundColor3=U.TITLE_TEXT
U.titleUnderline.BackgroundTransparency=0.1
U.titleUnderline.BorderSizePixel=0
U.titleUnderline.Parent=U.titleBar
corner(U.titleUnderline, 1)
U.avatarBase64="iVBORw0KGgoAAAANSUhEUgAAAD8AAABICAYAAABBeC2mAAAjKklEQVR42tV7eZheZXn373mes73LvLPvyUx2sodkSCCIBAQttgiCTNVKVSqKoLb6qVc/Fwxje11tqYptgYqtaGk/+ZpBQGj1K2sSwaAQISEJk30mmX1517Of8zz398d5ZxwpICCt9L2uc83kzDl5z++57+defvfvAG+iT29vryAiNv/c6tWrjcsuu6wGgPbia7cD/Df5PvYmwc22b9/O+vr6FAD0vvPyde0dbe9MZ9LncyEWcaGlgsh3wjAcAuO7PSd88Nv/9O0BANi+fTufve9/IngGgACg93ffdUlTc/NnTdO6sKmhXjBwxHEMAoEJDgJAjMH13LBi299/7pnnv/zUvqdGent7RX9/v/yfBp4BoAULFqTO33ru1xvrG67PptLwfB+kVMzAGIFYGIQgIliWSVIq0k1DMywL0zNTQ0cOHend/cyep1+PB4jftqsHxwPrzK3r7m1qbHq/6zjKdV2lpGRSKRHGMY/jmIVxxMZGR5mh6TyOIq5iSa7rxKZlNaQyqctVHD244wc/mN4O8F1VL3o1H/5bDG68r69P1SxL/a1lmpeUCsXId1zuua7wfZ/ZFRue48H3ApBUqFQqGBsfx3Q+D9fzmOt5+ujoaCy4aFm8eNn/AWC9Vm8WvyXgor+/X65fs+bStpbWrxFR7HmuHkcxGGMIggBhFIGBIwgC2HYFYRiBM4bA88CFQCwluOB8emYmNkxzQcpK5f/v5MSe3t5ecejQIXqz7nlGRGCMGW/Zcs7Pm5ua1iki5TqOyNXkoEihXCqjNpcDB0PFrkCRQr4wAykJumFAcIH29jY4rgsCVBRHzLbtsb37nltLREXGGPAq3F/770a+bds2wRiLN27Y0JtKp9e7vifjKBKapiOMI5RKJehCwPVcgAiVShFM4+jobMdVve9FJpPFd75zJyanp5GyLARhyIlIEtDR2tR0BWPsziqu+M2251lLSwsBABPihljGCPwAvh+AAygVi4jjGACDUgq+70PTNDiOg3Xr1uFD116Lq97/PqxdtxaFYgGxUohljCAMAIBqanJ/WM396s0W8BgA1t/fL5cvX36xjKKtge/HYRQKIQSiKEIcRWAsye1B4CObTaOjsxO6riGUEQpT4wCAVWtWIlYxwjiEJAUFEgRAaNr5dXV1b62mPPFmAc+T+oSpdDrdo8LoT4ul0g4/DIqxUpCkyA0DhHEMpWIoisCg8M5LfgdCEDo6W9Hc3IgDBw/iZ3ueRBTHEEIgDCPIWIKIIKUky7J4fW3tZVXr05sh2nMAqr29vUnTtHf7vj8RK6VpnBdy2dq3K1IcjLE4qgKPQ0SRj89/9n9hanoSLS3NACds3nIWtl14IRZ2deO5557Dvn37wTlDGIUAGBjA/CCgiYmpx7ngxx999NHi7KL/Niw/m0lUY2PjWeVy+R2e5/0kiqJ9xWJxrFguM2Kkx3FMkhQkKYABXBCu+fAH0dm1ACcHB7Hl7LMxM5NHKpXBgw/+ELt3PY721nact/UtyKaz1RgBSKWkpglmWIbt+/7iatCj30a05wBUT0+PPjIycpnjOIHjODtmI7BlWUe7u7o/qaQkqRRjUkKRglMpo6WxHrph4Yc/fACf/ONPYceOHbj66g9i+NQIbr3tdoyMjeH887YhV1NbxZYER6UUccZAkjRN06JUKrW4Uqkcnd87/He4PQegVqxY0VQoFN4fOs7hYqWyE4ACgNba1kXE6PL6utoM43wlKQXOOYtlhNbWVkipMDkxgWv+6BqkUmlMTU3j/R+4Gou7l2DVyjUYGR1DLleLyclJVCoVSCUBxsA5J845B8OJfKHwA03T1kdRdOSVXJ+/kZF827ZtGgC1dOnSZZ7nXTUyMrJjplx+GgCam5uXplKpd1WiSq/jOQeE4DnTMBjjTBm6jsD38cUvfhF/8iefxky+AGICzW1tuPoPP4g4JtQ3NuKSy96FGz5+Ax5/9DGctWkT2traEAUhdF1DOp0GYwwgWgpgAkDD7PO80XueVe+dvZ8A0K5du+IlS5Ysj6LowlQq9R9bt25ds3r16k8sXbr0S3EcX8jj+ITruk+2NLY0NzQ0vs20TKUJIUgpREGAyfFxbN68BUePHcfExBQam9uhGSYkCLECRk6dxl/dfDM6OzuxbNkyCCHAOYdlWuCMMVIKUSybAICISvv27et8pUpWez0pa94BImIdHR2NDQ0NtR0dHZts2/5wpVJ5TNO095VKJeW67rPT09PP2rY9lU6n2xBFm5YuXfJZsGSvci4gRHIcP34cCxYswDnnbsXyFcsRBj6kUtBEsjvNdApfv+Ub4KQQhgG0/5fcp+s64jiGVAqZdLoOgIiiaFTX9RUAhqrPLV8veF51HwUAbW1tza7rLlZKtdfX19dKKfMNDQ3n5vP5lZZlXR9FUeHAgQOV+f8BETHG2LlnrtvwB9l0+oxCsag0jfP62lrYtgPDsHB44Ci+/OWv4IILLgIXwLGjR5GrrUVdQz2UUqitrcPmLVsARjh+eAClcgm6aSQphRTjjIFAGQA1cRyfDoJg3TzPfM2WnwPd2tqa8TxvDWNsYalUCgFMAdhr2/bEJZdcwo8cOXLOwYMHrwFQmnW13t5e3t/fz3p7e4kxltu0fsP2lpaW9XbFVrqm8Vl/9DwP6XQaTz31FP7pn+7CtR/7KALPQ2NDIzRDh5ISoVRgUJBSQjCFB++/F+ViEZrQACJEUQzOOZRSJoAaACMAMtVFV68VPAeg1q9fnxkcHDzPtu0GpdRRz/MeAvArVh0YGPiLUqn0QBW4qLoY9ff3y56eHr2/vz9esmjRR1taWtb7rhcDpClFSKfTiKIYSklAMWSzWdx8882oVCr4o49cg/qmZoAkHM8DlEImm4Xv2Ljrzn/AzoceBsUxdNMCEUBKAYwBBL3a26soijhjLAPAfi2pjgNQXV1dm2ZmZi4Nw/Co67oPx3E8CiAEwHp6evSxsTG1fv366x3HKU9OTt43D/hsB6ft2bMnPmPpGRcu7Oz4FhQJ13UF45wJwaHrOlzPRRiGUEQAY9B1Hbt378ZD//EfKBRmYFkW2tvbkU5lcPLIAP7htm9iYP8+eF4IxwtAmgYpEx7AdRwGgOUL+e8AmMhkMhu7urpO5fP58ksFPfEKwHsdx1k+MzPzvSiKTr0o4PGxsTF51llnbQ7D8MPHjx//3729vezQoUNqPmHxox/9SJ533nlv6Wxve4AxlisVi0zXNAYCNF0HFxzlUhmKEqtJGYNzhkwmjcLMDH54//0IowhCaNi/fx92fO9OePkZZDIZnBgdRwQGRYQwDFFTU8Mam5owMzPDhCbudl33VC6XO7epqWlkfHx86qXA85dYDNXY2Hidbds1MzMz3wLgzbtu/t4RcRz/ZbFY/BsAcX9//1xgmWVq3nHhhT2LFnQ9wBirLRQKSmga03UDmiZgGAbiKEYUJeQkqz6brhtQSkFGEb7213+NW2+7Hbbt4MThw9i6eR0uvvhtgJ6BE0SQIEgpUVtXB8Y5/uqv/lJtOHMDpqenmwAgk8lEjuMYL5fu+IuAy+bm5k9JKUU+n7+zeo7NB93b2yuqpesNROSOjIzsrJ6T84FffP75yxd2LfohKdXge77MZrK8rq4OUsbQuIDgVVo66e6T7UrJl9m2g2s/9nFc98lPQRFDe1Mj2hrrsGBhBzwV4/CxY+BMQxTGyGayaGluRnNTEzZs3Kg+99nPIZfLnQEAQRCQlFL+uiJHAJCLFi36QwBNxWLx9mowlC9KE6y/v18tWbKkNoqiT+fz+b7qOczGgf7+fnn22rWt3YuWPMCBzuHhYWlapmhsbEQQBOCMwTJNEBFcz4Wma9B0DTIpc+EHARYsWIirP/RhlCoOwjBCS1MddKEQE8eep/fCD0IwBlTKBWzbdj5qcjms37ABUim+9S3n4pZbbrm66plFznnh5dLdbJUmu7q6NgVBcNHU1NRXq+fiqtXT8ykoAJTLZD5BREOnT59+pre3l/f29gIA7d27NzrvvPOaOxYv+dcwCFaeOH5ccs5FJp1GGIXwfR9hFEHTdbiumwDWtaRiIgLnHGEYoHtRN9rampCfnoKUCopr2Lj5bBw+eRqnR6cQSUKhMIOOzja856orMTw8jIsvugiCc14sFFRPT8+aO+644x2FQsEBUH458FoVlHXixInrPc/bXrU2r4J+C4Cnq/seO3fulIwxHZx/0CkWv1itnWdTWm19Lne9aVmfKJfKCwLXl80tLQKMgTGGQqGAWMZEUoFrgjmuC8554vZVd1dEsFIW/FIB37zxi2hqa8eVH/oIUuksSFp44qm9kNBgOy4c18UtX/ombNtBS0sL1m1Yj+//87/g0cceI3BGra2t26SUP//ABz7g9vX1vWxLq06fPv1u3/efLRaLQwB0AFEqlfpdz/OeA1CcreUZY3L5ouVbpZQiHJI/3jW0KwaAt23b9ukojN7nul6baVgLfM+L21pbtYpjozaXw8mhIcQyRiQls3QDYRwhjEJwTQNnDEQKjDFIkkjrFmqlj+kn9+Co78Mu5PH29/w+/vb2b6NS8RH7AcZHR3DpFZfhknf+Hj7/uc+hqbERN375Rhw+fBi5XA6GZbJHHnlkI4BdX/3qV+N5xdp/dvsgCHocx7m3CjLq7u5uMwyjDsCx6mLwZcuWaQBYJpu6NI7kA8MY9jb39PzB1rPPedbzggtPjY58PGOlB0PPj5saG7XR0VGYhoE4liiXy5SyUpBRNFGqlB9xgwBgjGZ9UbLkIAIyuoGU4ghVDFdFOLh/P3bcfTcOHxpAOpPB6MgIuru6cVNfH06dOoWf/OQneGFgACMjw2htbQHnnEspoev6WwGMEb08n8G3bNnSLYSIXNcd7+3t5QAgpWzWNK22ek0EQB47dixgjBEXYqOh611bN2/ZyYX42kwh//U9P3/q8u6OjouMlLnNTFna+MT4TBTHsWlaGB0dha7rinGOfLHw8HQhv8Or8u1EapZ/AxggJCGtm6A4Rj7wUFQRpkpFPLH7CaRTFjzHRrEwgyuvuBwtra34xi3fAGMMnR0dEFyD57iIZUyccxiGMQrghVfi8LWBgYFmpdRwNWozACyKohOmaZ7R1NR0bUNDw4jjOJk4DFuFrjfoura5vq6udnpm+sF9B55fD2C6vr6+KybcaBgGThw//uPQD55evqL9S/l8Xnmexw3dIM914fr+47ZtP1mqL8EwDK4UEWPEGABNMQhiIEXIV8oIOFAMFNRkHpphQTNSqNg+DF3HsmVL8eSu3di9cxdWrVoF13NBimbDGoVhCE3T9gMIvvKVr7zsAJN7nufZtl2e36ZOTEw4juP8aRiGThRFqznnTRNTU0/U5erymq5lT4+c/tN9B56/jDE2DQAtzc0fb21trT05NPjYvoMHPtjS1trr+Z4olUsQQhADCbtih0T0szAMj9gVezcIjAGKEcCJgRGDkbIgVQxbxZgqOyBoCCOJKI5gezbCwAfnAp0Lu7B3715woUEpSooilTQ9cRxTGIYYGhoarAbpl+UstIaGhhOFQuGMMAxnKzgCwEqlUgHA3eVykinO2rjxPelM9tbp6elnjhw7dvOOHTvEwYMH6bu3fbd1YWfnDaOjoyee27fv8rM2buwlxlb5QSCjMBK6YRAHmBf4yrZtCwC1t7dNqVjB8zwIwwApQHIg3VAPUISK4yFX34xVa9bj53ufRsV1YKbT8GwbZ27ciFDGuOfee2EIHaQUpFRVIpOgaToYZwiCwP+1ffrExIRDRMcBrJi3NwgAW716tQEAZ65b9yHdMO+ZnJz4jG7oTnt7e9PBgwepr6+POpd2/H0UxdnnDx54z/bt213GxRfCMFRSSkYggIikVCBJp9pb2ledvWlTT1NT85qFCxeCMcakSnh3xjgsy0RdYws0I4NC4GP15o0w0ikYuoGwVIEldFQqFdzx7W/Dtm1ks9m5wSYpBc4SI5dKJVQqlfDVkBQsiqJ9hmHwFFIdtbW1ddUUyA4dOhStWLFipWYYd85MT71v4MiRb5IiPfTDa/v6+tSKFSsuz6TTl58cPPkF13Wfu/tf7r7KrlQqhXzhx4xzzjhXioGIEfzAfaizveVgTU3dZs/1GoUQqK2tY0omzsYEAzeTNFjT2AAJYGF3F3rO3gLPdWEaBnJ1OZwYGsTw6CgaGhoghIDneeAJgTkXPH3fB8DFq6WlVBiGAx68IhFxAGr79u0AQJlM5u+KpdKXjhw//q+9vb2iUik/wTlK3Z0L+xZ0dNycLxQOnxoevqW7u7vOMLXr8/nibam0FZIixFIS5xxhHMO27ef2PPPMswePvHCX5zojuqZB1wQZRtLoaJoGQzehwKGZKdTW1iOXq8XSZcsQK4LkHBXXRXNrCyrlMjjjYIxDSglN15B4GSClhOM4MAyNvxrw80lJt1wu57dv346+vj61cuXKKx3HKR87duwvly1bZvb390ul1GAQRcdytTXPg7HlQ0ODPwawOXCDi6VS9RPTEw8QYyuJEZRSCaGqFIhzDwAbGxtzwZitpIRI6GYwzlCTzUBwIAxDzBSL4LqB/c8fxM+efgZLV52Bho42pHM55HK1UEpianoKhqlD0zREYYQqdvi+D8/zoJRSrwX87H5nfX191NvbK5RS75+amvoKAHbs2LEYAIuVetA0zd9L19RcOj0zc3SmUPgSgJ8bKaNYKBZ3A5gOwzDDGE/4bCS/Mab82e8Iw6BCRNCESK5hDJZlQkYxUikTlXIJMzMzeOjhhzE1PQ3b8zFdLMBIpaDpOurqG5CyUmBstkZgiGXSgxVLxVlCNHg983kGQO3Zs2eVpmnThULh4Dz2k4+MjAyvWLHiQSHEI5VK5VMAXAAoFApdpmnuAQCllE1EpIjAhQA4QxjKuXm54/rDcRiBgUFoGpiS0DQNVW9AY1MThk+fxqFDh2CaFqIwBDGGSsWBZZnIpDPIZjNQikBE1YDJ4DgOfM9nLGGGpwBg165dr35K29vbywCgpqZmdRRFh2cHEvMXx7btI47jVCYnJ3UAS5ctW5bTNK2rWCwOA4Druj8DA1MgpaqtqhBibqF9zxv1w5CErhHXBAzTBGcMSkrEUoIBifW4QBSFYJxBE0lAcx0HU1NTicVBSKpEBVIKfjXqV/e9/UrM7UuCr/bmcF234nle6cX9PAAyTfOMIAimHcf5Z13Xs0EQrGhsbKxnjNkAMDMz83fFYjEUQmhESjLOwRir/aXl7Rccz2VcCK4LgZRpJtEalJCZDDAtE4oUZCwhYwmlFBhD4kkMs/M5kKLkIILveVBQs+Vt66+T3rxURFQAMDQ0tCefzxdmmdBfuYnPpZFiHMf7Tp8+/cyxY8eeiqIISKjoZycmJj7r+76SUsEyTaRT6dWo7u/pQuGnxXLJ5pwzTQjSNA1hFELKBGihUITreoiiGEITyGQykDIpZmbdXEoJKeXcv2OZVIKccRiGAc75omq7/prECbOWLgJ4+EWjXqp6xTQRWQD0ampk6XS6DMAiIkZE+MIXvvDd9ra2nxWLRV0phZRlvQMA/9a3vqUzxk5PF/L9rusyTdNjzhgCP4BjOyiVS5BxjEw6DSFEYlUAUsZQSiGOZVLSUmJ5RQRVXQClCKlUhum6jlQq1QUAF1xwgXo9aqyXGu3OKqm0JUuW7HQc5+6JiYlbASCVSnValnVmoVD49/vvv/+Mnp6eBzKZTPcP77tf//vbb0cYhezQwMBlYRj+W3VMvXDposW7uxcsXCSVIi/wme04ME0T6XQKmtBmKzUITYNpGAjDEIxzkFKoqalBtiYLKRMuQCmFqclJ1NXXK9t1+NTU1NOnTp3awhjDy7W1r1QI0EssDlVbxGhsbKzX87w60zSXVF195IILLpjs6elpX7169ScWLFiwIpVK6e9973v5wq6FLI5iLO5e9A93fe97n3n88cezvu+fPjjwwvl79z334zCOVDqdpvr6OmSzGXCePBZjrNptEerq6lBbWwvBOcIoSrh+lQQ8IGluLMuCEKI6A+TNADKvZORfVwXRy53zPG+0XC7/+dq1a08TkSAice+99+5dsmQJHThwwJ2amoQQglKZND7z6c8wApiUcdtP9+z5xpIli584ffrE2ScPHIi+9o2v35mtydqxjJkQgmb3sKLqaIoLyFjC831YloW6ujo0NjRA07Q5iyb1DMFKpUBELAxDmKZZD6COZunhN1KEuH37dq2jo4Ndd9110Uv9va/vpgc3btp06aKuLrVu/Qb+5JM/wU19N9HRw0fkR/7oI9qFF17oLV22VLZ3LMj+oH8Hvv61b6CmpiZRVjIGRQqlYgm+78MwDAhNwDQtBL6fpEbOYOgGGGdzJmGMIYpjyhcLLAzD4PDhw+sAHH05Gut1gSciPjv8u+uuu1o2b958sZkyLq3JZlbYpYqj6frJgRdeUCMjYx+KopC5rsM0zcDTz/wc+XweIFKWleKtrS348DXX0Jo1a9nHPnodBgcHYRrJ0IKIUCwW4Qc+GhsaQSAYugHXdVGulGEYJhobGquRaZbIIIBzKpZLrFwuy8HBwQ1RFB18w8BXp570xBNPnNXd3f3xTCZzWX19ffOLd8ahA89jdHQUO3fuxsDAC6hUyshm00mxywQYY+S6DoQQ7NZbb8Pevc/ixhtvREtLy9xD2bYN23FQm8shnUknbA1jcGwbsZQwdB2e74NzhlxNDoJzKBAVy2Vm23Y8ODi4IQzDQy8H/jWJE7ZXLX748OEvd3Z2bs9kMpqUEkEQSME5pian2PjYKB09eoR27nycj49P8DAMkUqlUZvLQcooCVCcgYixTCaLUqmEe+65B1dcfiU4Y4iiEKZhQkqJTDaDOI7h+d5s7gZRor9lcYyEFgdM0wLjHOAclVIJURQhiiI/DMPyG6LGmnX1p5566q0rVqz4MwAIozCWUgoZS3H81BB+sfcXcMpl7Nz1OFzXgSY0pCwrKUWrURks4ekYI4RhMlM/dvwYGpobsXjpEkyOj8M0TDDBk4YnnUK5XIHn+8jV1FRzfQzOGEzLmssMSikEfoAwDBmISHCRMU1zeRAEw7+xLKXKhSld1xcNDw/j5NDJIIpDs1AoolQsY/++53BqcBC+50HXBXRDr3Jqv1odk1JgLJGjMMah6xoKhWlMTY+hvb0Vk2OjoOTFEpBiMK00rEjCrQoYDF2HZVmIowikFMIgAOccmXQaQeCjqu6SpmFoNZnM7wRB8PhvHO1n33ravXt327GjRx/VTH2V5zkYH5vAkcNHkS/MgDHA0LSEmay206TY7P3gnM9ZKopCRFEEp+IAFOCTn/gonvvF83hiz8+QytSBiEGrRv0oilCxbSgiZLNZRHEEIqCmJosq1V5VYgG2Y8PzPAUCdzz38ImTJzcACF6qaHvVlmfJkIEBGLvkkku2vfOdl/zxycETn3/hhQFDxjGzdB1gDFGYdGFsrg/Q5oAnguIAvu/B9TyACHEk0VhrIaUxyCiArmmAEOAyQBQ44MKAgIKKQ8SxgrRS0DQNYRhBVas7zvhcW1uTrUEUxTwMApVJZ85orKt7x0yx+OBLiZLE68nv3/nOd+xDh55f5rne72lCCEPXwQiMQOBzkr/kYYgSdsa2HVQqZVQqNsIwTKSmSCybq63B+NQ0Dhw8CqGZCKIQcVRBT896XPHuK/DuK6/C9PQMjhw9DtOyoOkafN9HOpUCY3PGmfsphEAQBJIAHkbRsG3bD2/btk0MDQ2p1x3te3t7RV9fX3zmmWd+pa2tuU9JRSIRAbHZdJtYIOnH41jCcSrwk0AExpKHY4zBMAyYpgHTNME1jqGRSZjpLPL5IvL5KWxYfwY++vHrsWjxcljpRkQx4aGHH4PjOrAdG5quYX7dzlii0gARNE2AABaGIQLfP/VypIb2GizO+/r65OrVKz/R0trUJ+MoBkhIlZRYibqCVwMZQ7lsw3WdpC0VCUEpBIdlWdB1kchSOJvbhaaeCChq62oQxz7Wrd+IlWs2oeI60GIPXV3daG1vRb5QhOBiTnM7a/Hk+xMOz3VdMIAppRDG8elXHFG/Gh1eX1+fWrx4wZb2jrZbOGcyDKUQPNncVA1uXCQvBHmeiyAIk3rbsmAYBgxDh161lpQxlJRIuuHEarNNhqZrqKuvR1trazK9BYcioLGpEV0LF8L1fAAJVQ1WBV3N/57nJYQGKRBAuq7D1PU2+1XIUl7J6gAgWlsXfNO0DD2KAgghEotXJWCMMfi+j3K5DM/zk/STySKXq0EqlYIQojpZkXPBaa6Jqebu2fytpESxWARjSe0exyGyuRqsWLECmqahpjqsSOhrNsffeZ6XqKW4qKY8hlQ6fenLvXryasCLvr4+tXz58t9JpVJbHceRjHPB5tXUSkoUSyUUiyUopZBOp5DL5WBZ1lwcmN2b8wHT/GOWiCQASiKVslCp5KFUjHx+GiMjg1i9ZhXKxVJS4Og6JYYnBL6PKIowO5AlUlCkOBFB17RzANRXh5XsNYGvSk6QTqevDEOfQj+kZCLKEUuC6/ool23EkYQQDKmUiWw2AyEYlIpBJKtHUrr8kiZgIPrlMev+MgxhGQa2nX8B7r3nHsgoApOSjvxiP506flxFYaiiMCLBBSOVsEZBGCKOkldOkgkQIITGGBBaVqqpobbhwpfC+6pV17ZdSQVhQGEYqkrFVuVyhcrlCrmep5LVJhiGgVTKnGNU51uCSIKUnK9Q/0/1FmMMvufhfe/9fRSnp+jQ/udIQFFxaoIVJsfY4UNHuKbpHERMyXiyVC6NCC6QzWSooaEBNTU1sFIp1NbWwjJN6IZpgEiaaZPmG/JV5/lDhw5xJMGDcrU17xNCE0RgMo4ZGJgmtCp5YCGbTeOVlBBVeeivcO1z+ZlzxHGkWuob1YplS/E3t/w1P+fszQxxxI4ODJSGx8eKJ4aGJwcHTw0aum7lC/lHSNGj9Y0N2xSREoJzXdNhmibpusGiMCxPTU7dMzw+en2xWHy4Ont8zXleAmCTk5P3pVLmDel06mqpVBspsgDGpIz9TCrVlk6nUq7nQdc0aJr2Erir1DQpsCqFH0cxKamIAKVIcVIxdwwfd/3L95EvOwXDTIuTx4aMMAz77vrBffedc845GJ4cPzU8Od4GwF67du0fKFKUeNcvK1HBOfP8oDQ0cvpDQgh5xx136B/72Mfi2YX+TZmcVHXhBAB/w/p1D2QzmYtsp0w1NVlhmal5aZXPi+iSpIwplNVuR5EAEYgYIikRRcEp33Ef9Tzn3+pr6p5/29veelE6lXEcid2333770LxSG0SENWvW3LCws/O2WMZSY0xQVahQqTgyCAJx6vTQn82USl95KRLmdVV4O3bsUDwZOs59Jian/lm0a283dDOyKy4HcVYlElUUxUSkSCniSknOuWAEBikllJRxFEUHwzB8zHHdh8bHx386q5sbn8rjhRMnjv4y3YL39SUrev7554tdu3ZJx3EOep4bKiLhhiEZQrC6+gacsXIlP3vL2bRq9arramoy5XyhdOjoiRO7GGMOEQnGmPxNLM/mLQjv7++XCxcu/MeOttaPJCOnWAohOGOczY6RE6kp2VLKwVipX8Rx/OT4+PhPHcc59GJ5a3VqpIgIN910E+vr66MXV2izMtdNm8684bxzz71tYUdHvHH9OrZh40be1LEw6eCkz5xKGRXbgV0p7x88dvzat1/2nqdn2ag35OWiarsrFnS2//na1auKZ/VspE0b19PyZUuGli9Zes+SRUs+39LScrFlWd0vDrKMsVk9r3itLfb27ds5EaWGTw3+O1U/5ekxOvbCfho6/gKV8iPk21M0OjRATmGExoYGvD0/efim2Wf+r3iFvLO7u/PsIJAz4+PjzwBwXgz2qquuEpOTk2zXrl1qvhDqdXogAeCP/OjBK+ubGq6O47jHce0FR48e+65pmI+tWbt2a3t72xVOpdJupVIA49h/4Pkz3/Wu9+x7Q9+grFrwP1m1KlMVszKY/6I3NwEAmzdvbrz1m18777777qubPff97/9jx6MP/fjK22//27ftfXbvNbt27VoIAP8fZQP6r6TyS8YAAAAASUVORK5CYII="
U.avatarLabel=Instance.new("ImageLabel")
U.avatarLabel.Name="Avatar"
U.avatarLabel.AnchorPoint=Vector2.new(0, 1)
U.avatarLabel.Position=UDim2.new(0, 20, 1, -12)
U.avatarLabel.Size=UDim2.fromOffset(150, 170)
U.avatarLabel.BackgroundTransparency=1
U.avatarLabel.BorderSizePixel=0
U.avatarLabel.ScaleType=Enum.ScaleType.Fit
U.avatarLabel.Parent=U.sidebar
corner(U.avatarLabel, 10)
U.avatarLabel.ZIndex=5
U.avatarLabel.ImageTransparency=0
U.avatarLabel.Visible=true
U.loadAvatar=function()
local fn=getcustomasset or getsynasset or getasset
if type(fn) ~="function" and type(getgenv)=="function" then
local ok, env=pcall(getgenv)
if ok and type(env)=="table" then
fn=env.getcustomasset or env.getsynasset or env.getasset
end
end
if type(fn) ~="function" then
return false
end
local data=nil
if type(base64decode)=="function" then
local ok, result=pcall(base64decode, U.avatarBase64)
if ok and type(result)=="string" then
data=result
end
end
local paths={ "asterion_avatar_84.png", "asterion_avatar.png", "assets/asterion_avatar_84.png" }
if type(getworkspace)=="function" then
local ok, ws=pcall(getworkspace)
if ok and type(ws)=="string" and ws ~="" then
table.insert(paths, ws .. "/asterion_avatar_84.png")
end
end
for _, path in ipairs(paths) do
if type(writefile)=="function" and type(data)=="string" then
pcall(writefile, path, data)
end
local ok, url=pcall(fn, path)
if ok and type(url)=="string" and #url > 5 then
U.avatarLabel.Image=url
U.avatarLabel.ImageTransparency=0
U.avatarLabel.Visible=true
return true
end
end
return false
end
pcall(U.loadAvatar)
U.divider=Instance.new("Frame")
U.divider.Position=UDim2.fromOffset(0, 56)
U.divider.Size=UDim2.new(1, 0, 0, 1)
U.divider.BackgroundColor3=Color3.fromRGB(255, 255, 255)
U.divider.BackgroundTransparency=0.92
U.divider.BorderSizePixel=0
U.divider.Parent=U.main
U.tabButton=Instance.new("TextButton")
U.tabButton.Name="SettingsTabButton"
U.tabButton.AnchorPoint=Vector2.new(1, 0.5)
U.tabButton.Position=UDim2.new(1, -20, 0, 28)
U.tabButton.Size=UDim2.fromOffset(28, 28)
U.tabButton.BackgroundColor3=U.CHIP
U.tabButton.BorderSizePixel=0
U.tabButton.Text=""
U.tabButton.AutoButtonColor=false
U.tabButton.Parent=U.main
corner(U.tabButton, 8)
hairline(U.tabButton, 0.88)
U.tabDots={}
for i=-1, 1 do
local dot=Instance.new("Frame")
dot.Name="Dot"
dot.AnchorPoint=Vector2.new(0.5, 0.5)
dot.Position=UDim2.new(0.5, i * 6, 0.5, 0)
dot.Size=UDim2.fromOffset(3, 3)
dot.BackgroundColor3=U.LABEL_TEXT
dot.BorderSizePixel=0
dot.Active=false
dot.Parent=U.tabButton
corner(dot, 2)
table.insert(U.tabDots, dot)
end
U.activeTab="global"
U.pendingBind=nil
U.pendingPrefix=false
U.chatPrefix=";"
U.standUsername=""
U.standPrefix="."
U.promotedPlayers={}
U.standBaseMode="summon"
U.standModeWanted=false
U.standTarget=nil
U.spinEnabled=false
U.spinSpeed=1
U.spinAngle=0
U.danceEnabled=false
U.danceNextAt=0
U.standConnections={}
U.standRecentMessages={}
U.globalTab=Instance.new("CanvasGroup")
U.globalTab.Name="GlobalTab"
U.globalTab.Position=UDim2.fromOffset(0, 56)
U.globalTab.Size=UDim2.new(1, 0, 1, -56)
U.globalTab.BackgroundTransparency=1
U.globalTab.Active=false
U.globalTab.Parent=U.main
U.globalTabScale=Instance.new("UIScale")
U.globalTabScale.Scale=1
U.globalTabScale.Parent=U.globalTab
U.globalScroll=Instance.new("ScrollingFrame")
U.globalScroll.Name="GlobalScroll"
U.globalScroll.Position=UDim2.fromOffset(0, 0)
U.globalScroll.Size=UDim2.new(1, 0, 1, 0)
U.globalScroll.BackgroundTransparency=1
U.globalScroll.BorderSizePixel=0
U.globalScroll.Active=false
U.globalScroll.CanvasSize=UDim2.new(0, 0, 0, 0)
U.globalScroll.AutomaticCanvasSize=Enum.AutomaticSize.Y
U.globalScroll.ScrollingDirection=Enum.ScrollingDirection.Y
U.globalScroll.ScrollBarThickness=3
U.globalScroll.ScrollBarImageColor3=Color3.fromRGB(70, 70, 70)
U.globalScroll.Parent=U.globalTab
U.standTab=Instance.new("CanvasGroup")
U.standTab.Name="StandTab"
U.standTab.Position=UDim2.fromOffset(0, 56)
U.standTab.Size=UDim2.new(1, 0, 1, -56)
U.standTab.BackgroundTransparency=1
U.standTab.Active=false
U.standTab.Visible=false
U.standTab.Parent=U.main
U.standTabScale=Instance.new("UIScale")
U.standTabScale.Scale=1
U.standTabScale.Parent=U.standTab
label(U.standTab, "Stand", UDim2.fromOffset(160, 46), UDim2.fromOffset(20, 0), U.FONT_MEDIUM, 15, U.LABEL_TEXT)
U.standBox=drawModuleBox(U.standTab, UDim2.fromOffset(12, 46), UDim2.new(1, -24, 0, 436))
label(U.standBox, "Username", UDim2.fromOffset(150, 20), UDim2.fromOffset(18, 18), U.FONT_MEDIUM, 13, U.LABEL_TEXT)
U.standUserBox=Instance.new("TextBox")
U.standUserBox.Name="StandUserBox"
U.standUserBox.Position=UDim2.fromOffset(18, 42)
U.standUserBox.Size=UDim2.fromOffset(160, 28)
U.standUserBox.BackgroundColor3=U.CHIP
U.standUserBox.BorderSizePixel=0
U.standUserBox.Font=U.FONT
U.standUserBox.TextSize=13
U.standUserBox.TextColor3=U.TITLE_TEXT
U.standUserBox.PlaceholderText="Player username"
U.standUserBox.PlaceholderColor3=U.KNOB_OFF
U.standUserBox.Text=U.standUsername
U.standUserBox.ClearTextOnFocus=false
U.standUserBox.TextXAlignment=Enum.TextXAlignment.Center
U.standUserBox.Parent=U.standBox
corner(U.standUserBox, 7)
hairline(U.standUserBox, 0.88)
U.standUserStatus=label(U.standBox, "No user set", UDim2.fromOffset(160, 18), UDim2.fromOffset(18, 78), U.FONT, 11, U.KNOB_OFF)
U.standUserStatus.TextTruncate=Enum.TextTruncate.AtEnd
U.standSideLine=Instance.new("Frame")
U.standSideLine.Name="SideLine"
U.standSideLine.Position=UDim2.fromOffset(18, 104)
U.standSideLine.Size=UDim2.fromOffset(160, 1)
U.standSideLine.BackgroundColor3=Color3.fromRGB(255, 255, 255)
U.standSideLine.BackgroundTransparency=0.9
U.standSideLine.BorderSizePixel=0
U.standSideLine.Parent=U.standBox
label(U.standBox, "Command prefix", UDim2.fromOffset(150, 18), UDim2.fromOffset(18, 118), U.FONT, 12, U.LABEL_TEXT)
U.standPrefixBadge=Instance.new("Frame")
U.standPrefixBadge.Name="StandPrefixBadge"
U.standPrefixBadge.Position=UDim2.fromOffset(18, 140)
U.standPrefixBadge.Size=UDim2.fromOffset(160, 30)
U.standPrefixBadge.BackgroundColor3=U.CHIP
U.standPrefixBadge.BorderSizePixel=0
U.standPrefixBadge.Parent=U.standBox
corner(U.standPrefixBadge, 8)
hairline(U.standPrefixBadge, 0.88)
U.standPrefixValue=label(U.standPrefixBadge, U.standPrefix, UDim2.fromScale(1, 1), UDim2.fromOffset(0, 0), U.FONT_BOLD, 14, U.TITLE_TEXT, Enum.TextXAlignment.Center)
U.standHint=label(U.standBox, "Type a username on the left. That player can run these commands in chat on your character.", UDim2.fromOffset(160, 95), UDim2.fromOffset(18, 186), U.FONT, 11, U.KNOB_OFF)
U.standHint.TextWrapped=true
U.standHint.TextYAlignment=Enum.TextYAlignment.Top
U.standDivider=Instance.new("Frame")
U.standDivider.Name="Divider"
U.standDivider.Position=UDim2.fromOffset(196, 10)
U.standDivider.Size=UDim2.fromOffset(1, 416)
U.standDivider.BackgroundColor3=Color3.fromRGB(255, 255, 255)
U.standDivider.BackgroundTransparency=0.9
U.standDivider.BorderSizePixel=0
U.standDivider.Parent=U.standBox
label(U.standBox, "Commands", UDim2.fromOffset(180, 20), UDim2.fromOffset(214, 10), U.FONT_MEDIUM, 13, U.LABEL_TEXT)
U.standBaseCommandDefs={
{ "goto <player>", "Teleport to a nearby player" },
{ "wgoto <player> [speed]", "Walk to a player at any walk speed" },
{ "fling <player>", "Fling a player" },
{ "gkill <player>", "Get behind target and shoot/click with your equipped item" },
{ "sgkill <player>", "Stay in place and shoot/click the target with your equipped item" },
{ "shoot <player>", "Shoot a player once with the currently equipped weapon" },
{ "carry <player>", "Walk to the target, press G on them, and resume your previous state" },
{ "drop", "Press G to drop whoever the stand is carrying" },
{ "unkill", "Stop any active kill, gkill, or sgkill" },
{ "summon/fsummon", "Follow behind user / same but on the floor" },
{ "follow", "Walk behind the stand user at 50 walk speed" },
{ "vanish/fvanish", "Stay 20 below / 2000 above the stand user" },
{ "fix", "Stop all tasks and restore the previous stand mode" },
{ "float [speed] [player]", "Float under the command user or a named player; lifts you if no target" },
{ "say <message>", "Make the stand say a message in chat" },
{ "promote <player>", "Let a player run stand commands (not summon/vanish)" },
{ "revoke <player|everyone>", "Remove stand access; everyone keeps yours" },
{ "annoy / fannoy <player>", "Front stare or exact overlap; rerun stops" },
{ "protect/unprotect", "Fling players near user / turn protect off" },
{ "spin [speed]", "Spin the stand while idle; number sets turns/sec" },
{ "dance", "Run /e dance every 2 seconds" },
{ "rejoin", "Rejoin the server" },
{ "reset", "Force reset your character" },
}
U.standPrisonCommandDefs={
{ "kill <player>", "Use inventory guns, or punch underground" },
{ "sentry", "Auto-kill stand user attackers / rerun stops" },
{ "armory", "Gather the free guns from the prison armory" },
{ "arrest <player>", "Handcuff a criminal or hostile inmate (Guards)" },
{ "taze <player>", "Shoot a target with the stand's Taser (Guards)" },
{ "team <name>", "Switch team, then re-summon or re-vanish" },
{ "heal", "Grab food from the cafeteria and eat it" },
}
U.standFlingCommandDefs={
{ "bring <player>", "Pull a player to the stand user" },
{ "sky <player>", "Hold a player 20,000 studs up for 5s" },
{ "slam [player]", "Slam a held or named player into the ground" },
{ "toss [player] [power]", "Launch a held or named player forward" },
}
U.standTailCommandDefs={
{ "equip <number>", "Equip the tool in hotbar slot 1-10" },
{ "prefix", "Show the current prefix" },
{ "prefix set <new>", "Change the command prefix" },
{ "help", "Show command help" },
}
U.standCommandDefs={}
U.standCommandLabels={}
U.standCommandDescLabels={}
U.buildStandCommandDefs=function()
local defs={}
local function add(entries)
for _, entry in ipairs(entries) do
defs[#defs+1]=entry
end
end
add(U.standBaseCommandDefs)
if U.inPrisonGame or U.forcePrisonCommands==true then
add(U.standPrisonCommandDefs)
end
if U.inFlingGame then
add(U.standFlingCommandDefs)
end
add(U.standTailCommandDefs)
return defs
end
U.rebuildStandCommandList=function()
for _, old in ipairs(U.standCommandLabels) do
if old and old.Destroy then
old:Destroy()
end
end
for _, old in ipairs(U.standCommandDescLabels) do
if old and old.Destroy then
old:Destroy()
end
end
U.standCommandDefs=U.buildStandCommandDefs()
U.standCommandLabels={}
U.standCommandDescLabels={}
local standCommandCount=#U.standCommandDefs
local compactStandList=standCommandCount>20
local denseStandList=standCommandCount>22
local ultraDenseStandList=standCommandCount>23
local tightStandList=standCommandCount>26
local packedStandList=standCommandCount>29
local ultraPackedStandList=standCommandCount>32
local standRowStep=ultraPackedStandList and 11 or (packedStandList and 12 or (tightStandList and 14 or (ultraDenseStandList and 16 or (denseStandList and 17 or (compactStandList and 18 or 20)))))
local standDescOffset=ultraPackedStandList and 6 or (packedStandList and 6 or (tightStandList and 7 or (ultraDenseStandList and 8 or (denseStandList and 9 or (compactStandList and 10 or 12)))))
local standDescHeight=ultraPackedStandList and 5 or (tightStandList and 6 or (denseStandList and 7 or (compactStandList and 8 or 9)))
local standCommandHeight=denseStandList and 10 or (compactStandList and 11 or 12)
local standCommandTextSize=compactStandList and 10 or 11
local standDescTextSize=packedStandList and 6 or (tightStandList and 7 or (compactStandList and 8 or 9))
for index, entry in ipairs(U.standCommandDefs) do
local rowY=34 + (index - 1) * standRowStep
local commandLabel=label(U.standBox, "", UDim2.fromOffset(300, standCommandHeight), UDim2.fromOffset(214, rowY), U.FONT_MEDIUM, standCommandTextSize, U.TITLE_TEXT)
commandLabel.TextTruncate=Enum.TextTruncate.AtEnd
U.standCommandLabels[index]=commandLabel
local descriptionLabel=label(U.standBox, entry[2], UDim2.fromOffset(300, standDescHeight), UDim2.fromOffset(214, rowY + standDescOffset), U.FONT, standDescTextSize, U.KNOB_OFF)
descriptionLabel.TextTruncate=Enum.TextTruncate.AtEnd
U.standCommandDescLabels[index]=descriptionLabel
end
end
U.rebuildStandCommandList()
U.refreshStandUI=function()
U.standUserBox.Text=U.standUsername
U.standUserStatus.Text=U.standUsername ~="" and ("Active: " .. U.standUsername) or "No user set"
U.standUserStatus.TextColor3=U.standUsername ~="" and U.TITLE_TEXT or U.KNOB_OFF
U.standPrefixValue.Text=U.standPrefix
for index, entry in ipairs(U.standCommandDefs) do
U.standCommandLabels[index].Text=U.standPrefix .. entry[1]
end
end
U.refreshStandUI()
U.standUserBox.FocusLost:Connect(function()
local name=U.standUserBox.Text:match("^%s*(.-)%s*$") or ""
if name:sub(1, 1)=="@" then
name=name:sub(2)
end
name=name:sub(1, 32)
U.standUsername=name
U.standUserBox.Text=name
saveSettings()
U.refreshStandUI()
U.notify("Stand user", name ~="" and name or "None")
end)
U.ftapTab=nil
U.ftapTabScale=nil
if U.inFlingGame then
U.ftapTab=Instance.new("CanvasGroup")
U.ftapTab.Name="FTAPTab"
U.ftapTab.Position=UDim2.fromOffset(0, 56)
U.ftapTab.Size=UDim2.new(1, 0, 1, -56)
U.ftapTab.BackgroundTransparency=1
U.ftapTab.Active=false
U.ftapTab.Visible=false
U.ftapTab.Parent=U.main
U.ftapTabScale=Instance.new("UIScale")
U.ftapTabScale.Scale=1
U.ftapTabScale.Parent=U.ftapTab
label(U.ftapTab, "FTAP", UDim2.fromOffset(160, 56), UDim2.fromOffset(20, 0), U.FONT_MEDIUM, 15, U.LABEL_TEXT)
end
U.trollerTab=Instance.new("CanvasGroup")
U.trollerTab.Name="FTAPTrollerTab"
U.trollerTab.Position=UDim2.fromOffset(0, 56)
U.trollerTab.Size=UDim2.new(1, 0, 1, -56)
U.trollerTab.BackgroundTransparency=1
U.trollerTab.Active=false
U.trollerTab.Visible=false
U.trollerTab.Parent=U.main
U.trollerTabScale=Instance.new("UIScale")
U.trollerTabScale.Scale=1
U.trollerTabScale.Parent=U.trollerTab
U.visualsTab=Instance.new("CanvasGroup")
U.visualsTab.Name="VisualsTab"
U.visualsTab.Position=UDim2.fromOffset(0, 56)
U.visualsTab.Size=UDim2.new(1, 0, 1, -56)
U.visualsTab.BackgroundTransparency=1
U.visualsTab.Active=false
U.visualsTab.Visible=false
U.visualsTab.Parent=U.main
U.visualsTabScale=Instance.new("UIScale")
U.visualsTabScale.Scale=1
U.visualsTabScale.Parent=U.visualsTab
U.gunsTab=Instance.new("CanvasGroup")
U.gunsTab.Name="GunsTab"
U.gunsTab.Position=UDim2.fromOffset(0, 56)
U.gunsTab.Size=UDim2.new(1, 0, 1, -56)
U.gunsTab.BackgroundTransparency=1
U.gunsTab.Active=false
U.gunsTab.Visible=false
U.gunsTab.Parent=U.main
U.gunsTabScale=Instance.new("UIScale")
U.gunsTabScale.Scale=1
U.gunsTabScale.Parent=U.gunsTab
U.chickenTab=nil
U.chickenTabScale=nil
if U.inChickenGame then
U.chickenTab=Instance.new("CanvasGroup")
U.chickenTab.Name="ChickenFarmTab"
U.chickenTab.Position=UDim2.fromOffset(0, 56)
U.chickenTab.Size=UDim2.new(1, 0, 1, -56)
U.chickenTab.BackgroundTransparency=1
U.chickenTab.Active=false
U.chickenTab.Visible=false
U.chickenTab.Parent=U.main
U.chickenTabScale=Instance.new("UIScale")
U.chickenTabScale.Scale=1
U.chickenTabScale.Parent=U.chickenTab
label(U.chickenTab, "Chicken Farm", UDim2.fromOffset(220, 56), UDim2.fromOffset(20, 0), U.FONT_MEDIUM, 15, U.LABEL_TEXT)
end
U.pilgrammedTab=nil
U.pilgrammedTabScale=nil
if U.inPilgrammedGame then
U.pilgrammedTab=Instance.new("CanvasGroup")
U.pilgrammedTab.Name="PilgrammedTab"
U.pilgrammedTab.Position=UDim2.fromOffset(0, 56)
U.pilgrammedTab.Size=UDim2.new(1, 0, 1, -56)
U.pilgrammedTab.BackgroundTransparency=1
U.pilgrammedTab.Active=false
U.pilgrammedTab.Visible=false
U.pilgrammedTab.Parent=U.main
U.pilgrammedTabScale=Instance.new("UIScale")
U.pilgrammedTabScale.Scale=1
U.pilgrammedTabScale.Parent=U.pilgrammedTab
U.pilgrammedScroll=Instance.new("ScrollingFrame")
U.pilgrammedScroll.Name="PilgrammedScroll"
U.pilgrammedScroll.Position=UDim2.fromOffset(0, 0)
U.pilgrammedScroll.Size=UDim2.new(1, 0, 1, 0)
U.pilgrammedScroll.BackgroundTransparency=1
U.pilgrammedScroll.BorderSizePixel=0
U.pilgrammedScroll.Active=false
U.pilgrammedScroll.CanvasSize=UDim2.new(0, 0, 0, 0)
U.pilgrammedScroll.AutomaticCanvasSize=Enum.AutomaticSize.Y
U.pilgrammedScroll.ScrollingDirection=Enum.ScrollingDirection.Y
U.pilgrammedScroll.ScrollBarThickness=3
U.pilgrammedScroll.ScrollBarImageColor3=Color3.fromRGB(70, 70, 70)
U.pilgrammedScroll.Parent=U.pilgrammedTab
end
U.cacTab=nil
U.cacTabScale=nil
U.cacScroll=nil
if U.inCacGame then
U.cacTab=Instance.new("CanvasGroup")
U.cacTab.Name="CacTab"
U.cacTab.Position=UDim2.fromOffset(0, 56)
U.cacTab.Size=UDim2.new(1, 0, 1, -56)
U.cacTab.BackgroundTransparency=1
U.cacTab.Active=false
U.cacTab.Visible=false
U.cacTab.Parent=U.main
U.cacTabScale=Instance.new("UIScale")
U.cacTabScale.Scale=1
U.cacTabScale.Parent=U.cacTab
label(U.cacTab, "Catalog Avatar Creator", UDim2.fromOffset(260, 56), UDim2.fromOffset(20, 0), U.FONT_MEDIUM, 15, U.LABEL_TEXT)
U.cacScroll=Instance.new("ScrollingFrame")
U.cacScroll.Name="CacScroll"
U.cacScroll.Position=UDim2.fromOffset(0, 56)
U.cacScroll.Size=UDim2.new(1, 0, 1, -56)
U.cacScroll.BackgroundTransparency=1
U.cacScroll.BorderSizePixel=0
U.cacScroll.Active=false
U.cacScroll.CanvasSize=UDim2.new(0, 0, 0, 0)
U.cacScroll.AutomaticCanvasSize=Enum.AutomaticSize.Y
U.cacScroll.ScrollingDirection=Enum.ScrollingDirection.Y
U.cacScroll.ScrollBarThickness=3
U.cacScroll.ScrollBarImageColor3=Color3.fromRGB(70, 70, 70)
U.cacScroll.Parent=U.cacTab
end
drawModuleBox(U.globalScroll, UDim2.fromOffset(12, 4), UDim2.new(1, -24, 0, 48))
label(U.globalScroll, "Fly", UDim2.fromOffset(160, 56), UDim2.fromOffset(20, 0), U.FONT_MEDIUM, 15, U.LABEL_TEXT)
U.COG_ASSET="rbxassetid://104919049969988"
U.cogButton=Instance.new("TextButton")
U.cogButton.Name="SettingsCog"
U.cogButton.AnchorPoint=Vector2.new(1, 0.5)
U.cogButton.Position=UDim2.new(1, -76, 0, 28)
U.cogButton.Size=UDim2.fromOffset(24, 24)
U.cogButton.BackgroundColor3=U.CHIP
U.cogButton.BorderSizePixel=0
U.cogButton.Text=""
U.cogButton.AutoButtonColor=false
U.cogButton.Parent=U.globalScroll
corner(U.cogButton, 8)
hairline(U.cogButton, 0.88)
U.cog=Instance.new("ImageLabel")
U.cog.Name="CogIcon"
U.cog.AnchorPoint=Vector2.new(0.5, 0.5)
U.cog.Position=UDim2.fromScale(0.5, 0.5)
U.cog.Size=UDim2.fromOffset(16, 16)
U.cog.BackgroundTransparency=1
U.cog.BorderSizePixel=0
U.cog.Image=U.COG_ASSET
U.cog.ImageColor3=U.LABEL_TEXT
U.cog.ScaleType=Enum.ScaleType.Fit
U.cog.Active=false
U.cog.Parent=U.cogButton
U.flyToggle=Instance.new("TextButton")
U.flyToggle.Name="FlyToggle"
U.flyToggle.AnchorPoint=Vector2.new(1, 0.5)
U.flyToggle.Position=UDim2.new(1, -20, 0, 28)
U.flyToggle.Size=UDim2.fromOffset(44, 24)
U.flyToggle.BackgroundColor3=U.TRACK_OFF
U.flyToggle.BorderSizePixel=0
U.flyToggle.Text=""
U.flyToggle.AutoButtonColor=false
U.flyToggle.Parent=U.globalScroll
corner(U.flyToggle, 12)
hairline(U.flyToggle, 0.86)
U.flyKnob=Instance.new("Frame")
U.flyKnob.Name="Knob"
U.flyKnob.AnchorPoint=Vector2.new(1, 0.5)
U.flyKnob.Position=UDim2.new(0, 21, 0.5, 0)
U.flyKnob.Size=UDim2.fromOffset(18, 18)
U.flyKnob.BackgroundColor3=U.KNOB_OFF
U.flyKnob.BorderSizePixel=0
U.flyKnob.Active=false
U.flyKnob.Parent=U.flyToggle
corner(U.flyKnob, 9)
U.ROW_HEIGHT=44
U.CONTROL_HEIGHT=24
U.PANEL_HEIGHT=224
U.flySettingsClip=Instance.new("Frame")
U.flySettingsClip.Name="FlySettingsClip"
U.flySettingsClip.Position=UDim2.fromOffset(0, 56)
U.flySettingsClip.Size=UDim2.new(1, 0, 0, 0)
U.flySettingsClip.BackgroundTransparency=1
U.flySettingsClip.ClipsDescendants=true
U.flySettingsClip.Parent=U.globalScroll
U.flySettingsPanel=Instance.new("Frame")
U.flySettingsPanel.Name="FlySettingsPanel"
U.flySettingsPanel.Position=UDim2.fromOffset(0, 0)
U.flySettingsPanel.Size=UDim2.fromOffset(U.MAIN_WIDTH, U.PANEL_HEIGHT)
U.flySettingsPanel.BackgroundTransparency=1
U.flySettingsPanel.Parent=U.flySettingsClip
local function rowTop(index, topPad)
return topPad + index * U.ROW_HEIGHT + 5
end
local function control(parent, width, y)
local b=Instance.new("TextButton")
b.AnchorPoint=Vector2.new(1, 0)
b.Position=UDim2.new(1, -20, 0, y)
b.Size=UDim2.fromOffset(width, U.CONTROL_HEIGHT)
b.BackgroundColor3=U.CHIP
b.BorderSizePixel=0
b.AutoButtonColor=false
b.Font=U.FONT
b.TextSize=13
b.TextColor3=U.TITLE_TEXT
b.Text=""
b.Parent=parent
corner(b, 7)
hairline(b, 0.88)
local hoverTween=nil
b.MouseEnter:Connect(function()
if hoverTween then
hoverTween:Cancel()
end
hoverTween=tween(b, 0.1, { BackgroundColor3=U.CHIP_HOVER })
hoverTween:Play()
end)
b.MouseLeave:Connect(function()
if hoverTween then
hoverTween:Cancel()
end
hoverTween=tween(b, 0.1, { BackgroundColor3=U.CHIP })
hoverTween:Play()
end)
return b
end
local function makeToggle(parent, y, onChange)
local box=nil
if string.sub(parent.Name, -3)=="Row" then
box=drawModuleBox(parent, UDim2.fromOffset(12, 4), UDim2.new(1, -24, 0, 48))
elseif string.sub(parent.Name, -13) ~="SettingsPanel" and parent ~=U.trollerTab then
box=drawModuleBox(parent, UDim2.fromOffset(12, y - 20), UDim2.new(1, -24, 0, 40))
end
local track=Instance.new("TextButton")
track.Name="Toggle"
track.AnchorPoint=Vector2.new(1, 0.5)
track.Position=UDim2.new(1, -20, 0, y)
track.Size=UDim2.fromOffset(44, U.CONTROL_HEIGHT)
track.BackgroundColor3=U.TRACK_OFF
track.BorderSizePixel=0
track.Text=""
track.AutoButtonColor=false
track.Parent=parent
corner(track, 12)
hairline(track, 0.86)
local knob=Instance.new("Frame")
knob.Name="Knob"
knob.AnchorPoint=Vector2.new(1, 0.5)
knob.Position=UDim2.new(0, 21, 0.5, 0)
knob.Size=UDim2.fromOffset(18, 18)
knob.BackgroundColor3=U.KNOB_OFF
knob.BorderSizePixel=0
knob.Active=false
knob.Parent=track
corner(knob, 9)
local state=false
local knobTweenLocal=nil
local trackTweenLocal=nil
local function set(on, silent)
state=on
if knobTweenLocal then
knobTweenLocal:Cancel()
end
if trackTweenLocal then
trackTweenLocal:Cancel()
end
knobTweenLocal=tween(knob, 0.16, {
Position=on and UDim2.new(1, -3, 0.5, 0) or UDim2.new(0, 21, 0.5, 0),
BackgroundColor3=on and U.KNOB_ON or U.KNOB_OFF,
})
knobTweenLocal:Play()
trackTweenLocal=tween(track, 0.16, {
BackgroundColor3=on and U.TRACK_ON or U.TRACK_OFF,
})
trackTweenLocal:Play()
if not silent and onChange then
onChange(on)
end
end
track.MouseButton1Click:Connect(function()
set(not state)
end)
return {
set=set,
isOn=function()
return state
end,
track=track,
knob=knob,
box=box,
}
end
local function makeCog(parent, name)
local cogButton=Instance.new("TextButton")
cogButton.Name=name
cogButton.AnchorPoint=Vector2.new(1, 0.5)
cogButton.Position=UDim2.new(1, -76, 0, 28)
cogButton.Size=UDim2.fromOffset(24, 24)
cogButton.BackgroundColor3=U.CHIP
cogButton.BorderSizePixel=0
cogButton.Text=""
cogButton.AutoButtonColor=false
cogButton.Parent=parent
corner(cogButton, 8)
hairline(cogButton, 0.88)
local icon=Instance.new("ImageLabel")
icon.Name="CogIcon"
icon.AnchorPoint=Vector2.new(0.5, 0.5)
icon.Position=UDim2.fromScale(0.5, 0.5)
icon.Size=UDim2.fromOffset(16, 16)
icon.BackgroundTransparency=1
icon.BorderSizePixel=0
icon.Image=U.COG_ASSET
icon.ImageColor3=U.LABEL_TEXT
icon.ScaleType=Enum.ScaleType.Fit
icon.Active=false
icon.Parent=cogButton
return cogButton, icon
end
label(U.flySettingsPanel, "Toggle key", UDim2.fromOffset(150, U.CONTROL_HEIGHT), UDim2.fromOffset(20, rowTop(0, 8)), U.FONT, 14, U.LABEL_TEXT)
label(U.flySettingsPanel, "Speed", UDim2.fromOffset(150, U.CONTROL_HEIGHT), UDim2.fromOffset(20, rowTop(1, 8)), U.FONT, 14, U.LABEL_TEXT)
label(U.flySettingsPanel, "Up key", UDim2.fromOffset(150, U.CONTROL_HEIGHT), UDim2.fromOffset(20, rowTop(2, 8)), U.FONT, 14, U.LABEL_TEXT)
label(U.flySettingsPanel, "Down key", UDim2.fromOffset(150, U.CONTROL_HEIGHT), UDim2.fromOffset(20, rowTop(3, 8)), U.FONT, 14, U.LABEL_TEXT)
U.toggleBindButton=control(U.flySettingsPanel, 110, rowTop(0, 8))
U.upBindButton=control(U.flySettingsPanel, 110, rowTop(2, 8))
U.downBindButton=control(U.flySettingsPanel, 110, rowTop(3, 8))
U.speedBox=Instance.new("TextBox")
U.speedBox.Name="SpeedBox"
U.speedBox.AnchorPoint=Vector2.new(1, 0)
U.speedBox.Position=UDim2.new(1, -20, 0, rowTop(1, 8))
U.speedBox.Size=UDim2.fromOffset(64, U.CONTROL_HEIGHT)
U.speedBox.BackgroundColor3=U.CHIP
U.speedBox.BorderSizePixel=0
U.speedBox.Font=U.FONT
U.speedBox.TextSize=13
U.speedBox.TextColor3=U.TITLE_TEXT
U.speedBox.Text=tostring(U.flySpeed)
U.speedBox.PlaceholderText=tostring(U.flySpeed)
U.speedBox.ClearTextOnFocus=false
U.speedBox.TextXAlignment=Enum.TextXAlignment.Center
U.speedBox.Parent=U.flySettingsPanel
corner(U.speedBox, 7)
hairline(U.speedBox, 0.88)
label(U.flySettingsPanel, "Anti-Pull Back", UDim2.fromOffset(170, U.CONTROL_HEIGHT), UDim2.fromOffset(20, rowTop(4, 8)), U.FONT, 14, U.LABEL_TEXT)
U.antiPullToggle=makeToggle(U.flySettingsPanel, rowTop(4, 8) + U.CONTROL_HEIGHT / 2, function(on)
U.antiPullEnabled=on
U.antiPullLastCFrame=nil
U.antiPullLastRoot=nil
saveSettings()
U.notify("Anti-Pull Back", on)
end)
U.speedHoverTween=nil
U.speedBox.MouseEnter:Connect(function()
if U.speedHoverTween then
U.speedHoverTween:Cancel()
end
U.speedHoverTween=tween(U.speedBox, 0.1, { BackgroundColor3=U.CHIP_HOVER })
U.speedHoverTween:Play()
end)
U.speedBox.MouseLeave:Connect(function()
if U.speedHoverTween then
U.speedHoverTween:Cancel()
end
U.speedHoverTween=tween(U.speedBox, 0.1, { BackgroundColor3=U.CHIP })
U.speedHoverTween:Play()
end)
U.clickTpPanelHeight=48
U.noclipPanelHeight=48
U.selfFlingPanelHeight=48
U.speedBoostPanelHeight=96
U.spooferPanelHeight=96
U.spooferDeviceListHeight=8 + #U.deviceSpoofOptions * 24
U.spooferDeviceDropdownWidth=170
U.aimlockPanelHeight=276
U.chamsPanelHeight=96
U.nametagsPanelHeight=144
U.clickTpSection=Instance.new("Frame")
U.clickTpSection.Name="ClickTpSection"
U.clickTpSection.Position=UDim2.fromOffset(0, 56)
U.clickTpSection.Size=UDim2.new(1, 0, 0, 112 + U.clickTpPanelHeight + 56 + U.noclipPanelHeight + 56 + U.selfFlingPanelHeight + 56 + U.speedBoostPanelHeight + 56 + 56 + 56 - 2)
U.clickTpSection.BackgroundTransparency=1
U.clickTpSection.Active=false
U.clickTpSection.Parent=U.globalScroll
U.antiFlingRow=Instance.new("Frame")
U.antiFlingRow.Name="AntiFlingRow"
U.antiFlingRow.Position=UDim2.fromOffset(0, 0)
U.antiFlingRow.Size=UDim2.new(1, 0, 0, 56)
U.antiFlingRow.BackgroundTransparency=1
U.antiFlingRow.Active=false
U.antiFlingRow.Parent=U.clickTpSection
label(U.antiFlingRow, "Anti Fling", UDim2.fromOffset(170, 56), UDim2.fromOffset(20, 0), U.FONT, 14, U.LABEL_TEXT)
U.antiFlingGlobalToggle=makeToggle(U.antiFlingRow, 28, function(on)
U.antiFlingGlobalEnabled=on
saveSettings()
U.notify("Anti Fling", on)
end)
U.clickTpRow=Instance.new("Frame")
U.clickTpRow.Name="ClickTpRow"
U.clickTpRow.Position=UDim2.fromOffset(0, 56)
U.clickTpRow.Size=UDim2.new(1, 0, 0, 56)
U.clickTpRow.BackgroundTransparency=1
U.clickTpRow.Active=false
U.clickTpRow.Parent=U.clickTpSection
label(U.clickTpRow, "Click TP", UDim2.fromOffset(170, 56), UDim2.fromOffset(20, 0), U.FONT, 14, U.LABEL_TEXT)
U.clickTpToggle=makeToggle(U.clickTpRow, 28, function(on)
U.clickTpEnabled=on
saveSettings()
U.notify("Click TP", on)
end)
U.clickTpCog=Instance.new("TextButton")
U.clickTpCog.Name="ClickTpCog"
U.clickTpCog.AnchorPoint=Vector2.new(1, 0.5)
U.clickTpCog.Position=UDim2.new(1, -76, 0, 28)
U.clickTpCog.Size=UDim2.fromOffset(24, 24)
U.clickTpCog.BackgroundColor3=U.CHIP
U.clickTpCog.BorderSizePixel=0
U.clickTpCog.Text=""
U.clickTpCog.AutoButtonColor=false
U.clickTpCog.Parent=U.clickTpRow
corner(U.clickTpCog, 8)
hairline(U.clickTpCog, 0.88)
U.clickTpCogIcon=Instance.new("ImageLabel")
U.clickTpCogIcon.Name="CogIcon"
U.clickTpCogIcon.AnchorPoint=Vector2.new(0.5, 0.5)
U.clickTpCogIcon.Position=UDim2.fromScale(0.5, 0.5)
U.clickTpCogIcon.Size=UDim2.fromOffset(16, 16)
U.clickTpCogIcon.BackgroundTransparency=1
U.clickTpCogIcon.BorderSizePixel=0
U.clickTpCogIcon.Image=U.COG_ASSET
U.clickTpCogIcon.ImageColor3=U.LABEL_TEXT
U.clickTpCogIcon.ScaleType=Enum.ScaleType.Fit
U.clickTpCogIcon.Active=false
U.clickTpCogIcon.Parent=U.clickTpCog
U.clickTpSettingsClip=Instance.new("Frame")
U.clickTpSettingsClip.Name="ClickTpSettingsClip"
U.clickTpSettingsClip.Position=UDim2.fromOffset(0, 112)
U.clickTpSettingsClip.Size=UDim2.new(1, 0, 0, 0)
U.clickTpSettingsClip.BackgroundTransparency=1
U.clickTpSettingsClip.ClipsDescendants=true
U.clickTpSettingsClip.Parent=U.clickTpSection
U.clickTpSettingsPanel=Instance.new("Frame")
U.clickTpSettingsPanel.Name="ClickTpSettingsPanel"
U.clickTpSettingsPanel.Position=UDim2.fromOffset(0, 0)
U.clickTpSettingsPanel.Size=UDim2.fromOffset(U.MAIN_WIDTH, U.clickTpPanelHeight)
U.clickTpSettingsPanel.BackgroundTransparency=1
U.clickTpSettingsPanel.Parent=U.clickTpSettingsClip
label(U.clickTpSettingsPanel, "Bind", UDim2.fromOffset(150, U.CONTROL_HEIGHT), UDim2.fromOffset(20, rowTop(0, 8)), U.FONT, 14, U.LABEL_TEXT)
U.clickTpBindButton=control(U.clickTpSettingsPanel, 110, rowTop(0, 8))
U.noclipRow=Instance.new("Frame")
U.noclipRow.Name="NoclipRow"
U.noclipRow.Position=UDim2.fromOffset(0, 112 + U.clickTpPanelHeight)
U.noclipRow.Size=UDim2.new(1, 0, 0, 56)
U.noclipRow.BackgroundTransparency=1
U.noclipRow.Active=false
U.noclipRow.Parent=U.clickTpSection
label(U.noclipRow, "Noclip", UDim2.fromOffset(170, 56), UDim2.fromOffset(20, 0), U.FONT, 14, U.LABEL_TEXT)
U.noclipGlobalToggle=makeToggle(U.noclipRow, 28, function(on)
U.noclipEnabled=on
saveSettings()
U.notify("Noclip", on)
end)
U.noclipCog=Instance.new("TextButton")
U.noclipCog.Name="NoclipCog"
U.noclipCog.AnchorPoint=Vector2.new(1, 0.5)
U.noclipCog.Position=UDim2.new(1, -76, 0, 28)
U.noclipCog.Size=UDim2.fromOffset(24, 24)
U.noclipCog.BackgroundColor3=U.CHIP
U.noclipCog.BorderSizePixel=0
U.noclipCog.Text=""
U.noclipCog.AutoButtonColor=false
U.noclipCog.Parent=U.noclipRow
corner(U.noclipCog, 8)
hairline(U.noclipCog, 0.88)
U.noclipCogIcon=Instance.new("ImageLabel")
U.noclipCogIcon.Name="CogIcon"
U.noclipCogIcon.AnchorPoint=Vector2.new(0.5, 0.5)
U.noclipCogIcon.Position=UDim2.fromScale(0.5, 0.5)
U.noclipCogIcon.Size=UDim2.fromOffset(16, 16)
U.noclipCogIcon.BackgroundTransparency=1
U.noclipCogIcon.BorderSizePixel=0
U.noclipCogIcon.Image=U.COG_ASSET
U.noclipCogIcon.ImageColor3=U.LABEL_TEXT
U.noclipCogIcon.ScaleType=Enum.ScaleType.Fit
U.noclipCogIcon.Active=false
U.noclipCogIcon.Parent=U.noclipCog
U.noclipSettingsClip=Instance.new("Frame")
U.noclipSettingsClip.Name="NoclipSettingsClip"
U.noclipSettingsClip.Position=UDim2.fromOffset(0, 168 + U.clickTpPanelHeight)
U.noclipSettingsClip.Size=UDim2.new(1, 0, 0, 0)
U.noclipSettingsClip.BackgroundTransparency=1
U.noclipSettingsClip.ClipsDescendants=true
U.noclipSettingsClip.Parent=U.clickTpSection
U.noclipSettingsPanel=Instance.new("Frame")
U.noclipSettingsPanel.Name="NoclipSettingsPanel"
U.noclipSettingsPanel.Position=UDim2.fromOffset(0, 0)
U.noclipSettingsPanel.Size=UDim2.fromOffset(U.MAIN_WIDTH, U.noclipPanelHeight)
U.noclipSettingsPanel.BackgroundTransparency=1
U.noclipSettingsPanel.Parent=U.noclipSettingsClip
label(U.noclipSettingsPanel, "Bind", UDim2.fromOffset(150, U.CONTROL_HEIGHT), UDim2.fromOffset(20, rowTop(0, 8)), U.FONT, 14, U.LABEL_TEXT)
U.noclipBindButton=control(U.noclipSettingsPanel, 110, rowTop(0, 8))
U.selfFlingRow=Instance.new("Frame")
U.selfFlingRow.Name="SelfFlingRow"
U.selfFlingRow.Position=UDim2.fromOffset(0, 168 + U.clickTpPanelHeight + U.noclipPanelHeight)
U.selfFlingRow.Size=UDim2.new(1, 0, 0, 56)
U.selfFlingRow.BackgroundTransparency=1
U.selfFlingRow.Active=false
U.selfFlingRow.Parent=U.clickTpSection
label(U.selfFlingRow, "Self-Fling", UDim2.fromOffset(170, 56), UDim2.fromOffset(20, 0), U.FONT, 14, U.LABEL_TEXT)
U.selfFlingToggle=makeToggle(U.selfFlingRow, 28, function(on)
U.selfFlingEnabled=on
saveSettings()
U.notify("Self-Fling", on)
end)
U.selfFlingCog=Instance.new("TextButton")
U.selfFlingCog.Name="SelfFlingCog"
U.selfFlingCog.AnchorPoint=Vector2.new(1, 0.5)
U.selfFlingCog.Position=UDim2.new(1, -76, 0, 28)
U.selfFlingCog.Size=UDim2.fromOffset(24, 24)
U.selfFlingCog.BackgroundColor3=U.CHIP
U.selfFlingCog.BorderSizePixel=0
U.selfFlingCog.Text=""
U.selfFlingCog.AutoButtonColor=false
U.selfFlingCog.Parent=U.selfFlingRow
corner(U.selfFlingCog, 8)
hairline(U.selfFlingCog, 0.88)
U.selfFlingCogIcon=Instance.new("ImageLabel")
U.selfFlingCogIcon.Name="CogIcon"
U.selfFlingCogIcon.AnchorPoint=Vector2.new(0.5, 0.5)
U.selfFlingCogIcon.Position=UDim2.fromScale(0.5, 0.5)
U.selfFlingCogIcon.Size=UDim2.fromOffset(16, 16)
U.selfFlingCogIcon.BackgroundTransparency=1
U.selfFlingCogIcon.BorderSizePixel=0
U.selfFlingCogIcon.Image=U.COG_ASSET
U.selfFlingCogIcon.ImageColor3=U.LABEL_TEXT
U.selfFlingCogIcon.ScaleType=Enum.ScaleType.Fit
U.selfFlingCogIcon.Active=false
U.selfFlingCogIcon.Parent=U.selfFlingCog
U.selfFlingSettingsClip=Instance.new("Frame")
U.selfFlingSettingsClip.Name="SelfFlingSettingsClip"
U.selfFlingSettingsClip.Position=UDim2.fromOffset(0, 224 + U.clickTpPanelHeight + U.noclipPanelHeight)
U.selfFlingSettingsClip.Size=UDim2.new(1, 0, 0, 0)
U.selfFlingSettingsClip.BackgroundTransparency=1
U.selfFlingSettingsClip.ClipsDescendants=true
U.selfFlingSettingsClip.Parent=U.clickTpSection
U.selfFlingSettingsPanel=Instance.new("Frame")
U.selfFlingSettingsPanel.Name="SelfFlingSettingsPanel"
U.selfFlingSettingsPanel.Position=UDim2.fromOffset(0, 0)
U.selfFlingSettingsPanel.Size=UDim2.fromOffset(U.MAIN_WIDTH, U.selfFlingPanelHeight)
U.selfFlingSettingsPanel.BackgroundTransparency=1
U.selfFlingSettingsPanel.Parent=U.selfFlingSettingsClip
label(U.selfFlingSettingsPanel, "Bind", UDim2.fromOffset(150, U.CONTROL_HEIGHT), UDim2.fromOffset(20, rowTop(0, 8)), U.FONT, 14, U.LABEL_TEXT)
U.selfFlingBindButton=control(U.selfFlingSettingsPanel, 110, rowTop(0, 8))
U.speedBoostRow=Instance.new("Frame")
U.speedBoostRow.Name="SpeedBoostRow"
U.speedBoostRow.Position=UDim2.fromOffset(0, 224 + U.clickTpPanelHeight + U.noclipPanelHeight + U.selfFlingPanelHeight)
U.speedBoostRow.Size=UDim2.new(1, 0, 0, 56)
U.speedBoostRow.BackgroundTransparency=1
U.speedBoostRow.Active=false
U.speedBoostRow.Parent=U.clickTpSection
label(U.speedBoostRow, "Speed", UDim2.fromOffset(170, 56), UDim2.fromOffset(20, 0), U.FONT, 14, U.LABEL_TEXT)
U.speedBoostToggle=makeToggle(U.speedBoostRow, 28, function(on)
U.speedBoostEnabled=on
saveSettings()
U.notify("Speed", on)
end)
U.speedBoostCog=Instance.new("TextButton")
U.speedBoostCog.Name="SpeedBoostCog"
U.speedBoostCog.AnchorPoint=Vector2.new(1, 0.5)
U.speedBoostCog.Position=UDim2.new(1, -76, 0, 28)
U.speedBoostCog.Size=UDim2.fromOffset(24, 24)
U.speedBoostCog.BackgroundColor3=U.CHIP
U.speedBoostCog.BorderSizePixel=0
U.speedBoostCog.Text=""
U.speedBoostCog.AutoButtonColor=false
U.speedBoostCog.Parent=U.speedBoostRow
corner(U.speedBoostCog, 8)
hairline(U.speedBoostCog, 0.88)
U.speedBoostCogIcon=Instance.new("ImageLabel")
U.speedBoostCogIcon.Name="CogIcon"
U.speedBoostCogIcon.AnchorPoint=Vector2.new(0.5, 0.5)
U.speedBoostCogIcon.Position=UDim2.fromScale(0.5, 0.5)
U.speedBoostCogIcon.Size=UDim2.fromOffset(16, 16)
U.speedBoostCogIcon.BackgroundTransparency=1
U.speedBoostCogIcon.BorderSizePixel=0
U.speedBoostCogIcon.Image=U.COG_ASSET
U.speedBoostCogIcon.ImageColor3=U.LABEL_TEXT
U.speedBoostCogIcon.ScaleType=Enum.ScaleType.Fit
U.speedBoostCogIcon.Active=false
U.speedBoostCogIcon.Parent=U.speedBoostCog
U.speedBoostSettingsClip=Instance.new("Frame")
U.speedBoostSettingsClip.Name="SpeedBoostSettingsClip"
U.speedBoostSettingsClip.Position=UDim2.fromOffset(0, 280 + U.clickTpPanelHeight + U.noclipPanelHeight + U.selfFlingPanelHeight)
U.speedBoostSettingsClip.Size=UDim2.new(1, 0, 0, 0)
U.speedBoostSettingsClip.BackgroundTransparency=1
U.speedBoostSettingsClip.ClipsDescendants=true
U.speedBoostSettingsClip.Parent=U.clickTpSection
U.speedBoostSettingsPanel=Instance.new("Frame")
U.speedBoostSettingsPanel.Name="SpeedBoostSettingsPanel"
U.speedBoostSettingsPanel.Position=UDim2.fromOffset(0, 0)
U.speedBoostSettingsPanel.Size=UDim2.fromOffset(U.MAIN_WIDTH, U.speedBoostPanelHeight)
U.speedBoostSettingsPanel.BackgroundTransparency=1
U.speedBoostSettingsPanel.Parent=U.speedBoostSettingsClip
label(U.speedBoostSettingsPanel, "Bind", UDim2.fromOffset(150, U.CONTROL_HEIGHT), UDim2.fromOffset(20, rowTop(0, 8)), U.FONT, 14, U.LABEL_TEXT)
U.speedBoostBindButton=control(U.speedBoostSettingsPanel, 110, rowTop(0, 8))
label(U.speedBoostSettingsPanel, "Speed", UDim2.fromOffset(150, U.CONTROL_HEIGHT), UDim2.fromOffset(20, rowTop(1, 8)), U.FONT, 14, U.LABEL_TEXT)
U.speedBoostBox=Instance.new("TextBox")
U.speedBoostBox.Name="SpeedBoostBox"
U.speedBoostBox.AnchorPoint=Vector2.new(1, 0)
U.speedBoostBox.Position=UDim2.new(1, -20, 0, rowTop(1, 8))
U.speedBoostBox.Size=UDim2.fromOffset(64, U.CONTROL_HEIGHT)
U.speedBoostBox.BackgroundColor3=U.CHIP
U.speedBoostBox.BorderSizePixel=0
U.speedBoostBox.Font=U.FONT
U.speedBoostBox.TextSize=13
U.speedBoostBox.TextColor3=U.TITLE_TEXT
U.speedBoostBox.Text=tostring(U.speedBoostValue)
U.speedBoostBox.PlaceholderText=tostring(U.speedBoostValue)
U.speedBoostBox.ClearTextOnFocus=false
U.speedBoostBox.TextXAlignment=Enum.TextXAlignment.Center
U.speedBoostBox.Parent=U.speedBoostSettingsPanel
corner(U.speedBoostBox, 7)
hairline(U.speedBoostBox, 0.88)
U.forceJumpRow=Instance.new("Frame")
U.forceJumpRow.Name="ForceJumpRow"
U.forceJumpRow.Position=UDim2.fromOffset(0, 376)
U.forceJumpRow.Size=UDim2.new(1, 0, 0, 56)
U.forceJumpRow.BackgroundTransparency=1
U.forceJumpRow.Active=false
U.forceJumpRow.Parent=U.clickTpSection
label(U.forceJumpRow, "Force Jump", UDim2.fromOffset(170, 56), UDim2.fromOffset(20, 0), U.FONT, 14, U.LABEL_TEXT)
U.forceJumpToggle=makeToggle(U.forceJumpRow, 28, function(on)
U.forceJumpEnabled=on
saveSettings()
U.notify("Force Jump", on)
end)
U.antiRagdollRow=Instance.new("Frame")
U.antiRagdollRow.Name="AntiRagdollRow"
U.antiRagdollRow.Position=UDim2.fromOffset(0, 432)
U.antiRagdollRow.Size=UDim2.new(1, 0, 0, 56)
U.antiRagdollRow.BackgroundTransparency=1
U.antiRagdollRow.Active=false
U.antiRagdollRow.Parent=U.clickTpSection
label(U.antiRagdollRow, "Anti Ragdoll", UDim2.fromOffset(170, 56), UDim2.fromOffset(20, 0), U.FONT, 14, U.LABEL_TEXT)
U.antiRagdollGlobalToggle=makeToggle(U.antiRagdollRow, 28, function(on)
U.antiRagdollEnabled=on
if U.ftapToggles.antiRagdoll then
U.ftapToggles.antiRagdoll.set(on, true)
end
saveSettings()
U.notify("Anti Ragdoll", on)
end)
U.fpsSpoofRow=Instance.new("Frame")
U.fpsSpoofRow.Name="FpsSpoofRow"
U.fpsSpoofRow.Position=UDim2.fromOffset(0, 488)
U.fpsSpoofRow.Size=UDim2.new(1, 0, 0, 56)
U.fpsSpoofRow.BackgroundTransparency=1
U.fpsSpoofRow.Active=false
U.fpsSpoofRow.Parent=U.clickTpSection
label(U.fpsSpoofRow, "Spoofer", UDim2.fromOffset(170, 56), UDim2.fromOffset(20, 0), U.FONT, 14, U.LABEL_TEXT)
U.fpsSpoofToggle=makeToggle(U.fpsSpoofRow, 28, function(on)
U.fpsSpoofEnabled=on
if U.fpsSpoofHookState then
U.fpsSpoofHookState.enabled=on
end
if U.fpsSpoofNamecallState then
U.fpsSpoofNamecallState.enabled=on
end
if on then
if U.fpsSpoofAmount > 0 then
U.fpsSpoofValue=U.fpsSpoofAmount
else
U.fpsSpoofValue=math.random(2000, 2500)
end
U.fpsSpoofFrameTime=1 / U.fpsSpoofValue
U.installFpsSpoofHook()
end
saveSettings()
U.notify("Spoofer", on)
end)
U.fpsSpoofCog, U.fpsSpoofCogIcon=makeCog(U.fpsSpoofRow, "SpooferCog")
U.spooferSettingsClip=Instance.new("Frame")
U.spooferSettingsClip.Name="SpooferSettingsClip"
U.spooferSettingsClip.Position=UDim2.fromOffset(0, 544)
U.spooferSettingsClip.Size=UDim2.new(1, 0, 0, 0)
U.spooferSettingsClip.BackgroundTransparency=1
U.spooferSettingsClip.ClipsDescendants=true
U.spooferSettingsClip.Parent=U.clickTpSection
U.spooferSettingsPanel=Instance.new("Frame")
U.spooferSettingsPanel.Name="SpooferSettingsPanel"
U.spooferSettingsPanel.Position=UDim2.fromOffset(0, 0)
U.spooferSettingsPanel.Size=UDim2.fromOffset(U.MAIN_WIDTH, U.spooferPanelHeight)
U.spooferSettingsPanel.BackgroundTransparency=1
U.spooferSettingsPanel.Parent=U.spooferSettingsClip
label(U.spooferSettingsPanel, "FPS Amount (0 = random)", UDim2.fromOffset(260, U.CONTROL_HEIGHT), UDim2.fromOffset(20, rowTop(0, 8)), U.FONT, 14, U.LABEL_TEXT)
U.fpsSpoofAmountBox=Instance.new("TextBox")
U.fpsSpoofAmountBox.Name="FpsSpoofAmountBox"
U.fpsSpoofAmountBox.AnchorPoint=Vector2.new(1, 0)
U.fpsSpoofAmountBox.Position=UDim2.new(1, -20, 0, rowTop(0, 8))
U.fpsSpoofAmountBox.Size=UDim2.fromOffset(90, U.CONTROL_HEIGHT)
U.fpsSpoofAmountBox.BackgroundColor3=U.CHIP
U.fpsSpoofAmountBox.BorderSizePixel=0
U.fpsSpoofAmountBox.Font=U.FONT
U.fpsSpoofAmountBox.TextSize=13
U.fpsSpoofAmountBox.TextColor3=U.TITLE_TEXT
U.fpsSpoofAmountBox.Text=tostring(U.fpsSpoofAmount)
U.fpsSpoofAmountBox.PlaceholderText="0"
U.fpsSpoofAmountBox.ClearTextOnFocus=false
U.fpsSpoofAmountBox.TextXAlignment=Enum.TextXAlignment.Center
U.fpsSpoofAmountBox.Parent=U.spooferSettingsPanel
corner(U.fpsSpoofAmountBox, 7)
hairline(U.fpsSpoofAmountBox, 0.88)
label(U.spooferSettingsPanel, "Device Spoofer", UDim2.fromOffset(220, U.CONTROL_HEIGHT), UDim2.fromOffset(20, rowTop(1, 8)), U.FONT, 14, U.LABEL_TEXT)
U.deviceSpoofButton=control(U.spooferSettingsPanel, U.spooferDeviceDropdownWidth, rowTop(1, 8))
U.deviceSpoofButton.Text=U.deviceSpoofGetLabel(U.deviceSpoofProfile)
U.fpsSpoofDeviceList=Instance.new("Frame")
U.fpsSpoofDeviceList.Name="DeviceSpoofDropdown"
U.fpsSpoofDeviceList.Position=UDim2.new(1, -190, 0, 0)
U.fpsSpoofDeviceList.Size=UDim2.fromOffset(U.spooferDeviceDropdownWidth, U.spooferDeviceListHeight)
U.fpsSpoofDeviceList.BackgroundColor3=U.PANEL
U.fpsSpoofDeviceList.BorderSizePixel=0
U.fpsSpoofDeviceList.Visible=false
U.fpsSpoofDeviceList.ZIndex=70
U.fpsSpoofDeviceList.Parent=U.clickTpSection
corner(U.fpsSpoofDeviceList, 8)
hairline(U.fpsSpoofDeviceList, 0.85)
for index, option in ipairs(U.deviceSpoofOptions) do
local optionButton=Instance.new("TextButton")
optionButton.Name="Option" .. index
optionButton.Position=UDim2.fromOffset(4, 4 + (index - 1) * 24)
optionButton.Size=UDim2.new(1, -8, 0, 24)
optionButton.BackgroundColor3=U.CHIP
optionButton.BorderSizePixel=0
optionButton.AutoButtonColor=false
optionButton.Font=U.FONT
optionButton.TextSize=13
optionButton.TextColor3=U.TITLE_TEXT
optionButton.Text=option.label
optionButton.ZIndex=71
optionButton.Parent=U.fpsSpoofDeviceList
corner(optionButton, 6)
optionButton.MouseButton1Click:Connect(function()
U.deviceSpoofProfile=option.value
U.deviceSpoofButton.Text=option.label
if U.setSpooferDropdownOpen then
U.setSpooferDropdownOpen(false)
end
saveSettings()
end)
end
U.deviceSpoofButton.MouseButton1Click:Connect(function()
if not U.spooferSettingsOpen then
return
end
if U.setSpooferDropdownOpen then
U.setSpooferDropdownOpen(not U.spooferDropdownOpen)
else
U.spooferDropdownOpen=not U.spooferDropdownOpen
U.fpsSpoofDeviceList.Visible=U.spooferDropdownOpen
end
end)
U.fpsSpoofAmountBox.FocusLost:Connect(function()
local value=tonumber(U.fpsSpoofAmountBox.Text)
if value then
U.fpsSpoofAmount=math.clamp(math.floor(value + 0.5), 0, 1000000)
else
U.fpsSpoofAmount=0
end
U.fpsSpoofAmountBox.Text=tostring(U.fpsSpoofAmount)
if U.fpsSpoofEnabled then
if U.fpsSpoofAmount > 0 then
U.fpsSpoofValue=U.fpsSpoofAmount
else
U.fpsSpoofValue=math.random(2000, 2500)
end
U.fpsSpoofFrameTime=1 / U.fpsSpoofValue
end
saveSettings()
end)
U.visualsSection=Instance.new("Frame")
U.visualsSection.Name="VisualsSection"
U.visualsSection.Position=UDim2.fromOffset(0, 0)
U.visualsSection.Size=UDim2.new(1, 0, 0, 110)
U.visualsSection.BackgroundTransparency=1
U.visualsSection.Active=false
U.visualsSection.Parent=U.visualsTab
U.chamsRow=Instance.new("Frame")
U.chamsRow.Name="ChamsRow"
U.chamsRow.Position=UDim2.fromOffset(0, 0)
U.chamsRow.Size=UDim2.new(1, 0, 0, 56)
U.chamsRow.BackgroundTransparency=1
U.chamsRow.Active=false
U.chamsRow.Parent=U.visualsSection
label(U.chamsRow, "Chams", UDim2.fromOffset(170, 56), UDim2.fromOffset(20, 0), U.FONT, 14, U.LABEL_TEXT)
U.chamsToggle=makeToggle(U.chamsRow, 28, function(on)
U.chamsEnabled=on
saveSettings()
U.notify("Chams", on)
end)
U.chamsCog, U.chamsCogIcon=makeCog(U.chamsRow, "ChamsCog")
U.chamsSettingsClip=Instance.new("Frame")
U.chamsSettingsClip.Name="ChamsSettingsClip"
U.chamsSettingsClip.Position=UDim2.fromOffset(0, 56)
U.chamsSettingsClip.Size=UDim2.new(1, 0, 0, 0)
U.chamsSettingsClip.BackgroundTransparency=1
U.chamsSettingsClip.ClipsDescendants=true
U.chamsSettingsClip.Parent=U.visualsSection
U.chamsSettingsPanel=Instance.new("Frame")
U.chamsSettingsPanel.Name="ChamsSettingsPanel"
U.chamsSettingsPanel.Position=UDim2.fromOffset(0, 0)
U.chamsSettingsPanel.Size=UDim2.fromOffset(U.MAIN_WIDTH, U.chamsPanelHeight)
U.chamsSettingsPanel.BackgroundTransparency=1
U.chamsSettingsPanel.Parent=U.chamsSettingsClip
label(U.chamsSettingsPanel, "Transparency", UDim2.fromOffset(150, U.CONTROL_HEIGHT), UDim2.fromOffset(20, rowTop(0, 8)), U.FONT, 14, U.LABEL_TEXT)
label(U.chamsSettingsPanel, "Outline", UDim2.fromOffset(150, U.CONTROL_HEIGHT), UDim2.fromOffset(20, rowTop(1, 8)), U.FONT, 14, U.LABEL_TEXT)
U.chamsTransparencyBox=Instance.new("TextBox")
U.chamsTransparencyBox.Name="ChamsTransparencyBox"
U.chamsTransparencyBox.AnchorPoint=Vector2.new(1, 0)
U.chamsTransparencyBox.Position=UDim2.new(1, -20, 0, rowTop(0, 8))
U.chamsTransparencyBox.Size=UDim2.fromOffset(64, U.CONTROL_HEIGHT)
U.chamsTransparencyBox.BackgroundColor3=U.CHIP
U.chamsTransparencyBox.BorderSizePixel=0
U.chamsTransparencyBox.Font=U.FONT
U.chamsTransparencyBox.TextSize=13
U.chamsTransparencyBox.TextColor3=U.TITLE_TEXT
U.chamsTransparencyBox.Text=tostring(U.chamsTransparency)
U.chamsTransparencyBox.PlaceholderText=tostring(U.chamsTransparency)
U.chamsTransparencyBox.ClearTextOnFocus=false
U.chamsTransparencyBox.TextXAlignment=Enum.TextXAlignment.Center
U.chamsTransparencyBox.Parent=U.chamsSettingsPanel
corner(U.chamsTransparencyBox, 7)
hairline(U.chamsTransparencyBox, 0.88)
U.chamsOutlineToggle=makeToggle(U.chamsSettingsPanel, rowTop(1, 8) + 12, function(on)
U.chamsOutline=on
saveSettings()
end)
U.nametagsRow=Instance.new("Frame")
U.nametagsRow.Name="NametagsRow"
U.nametagsRow.Position=UDim2.fromOffset(0, 56)
U.nametagsRow.Size=UDim2.new(1, 0, 0, 56)
U.nametagsRow.BackgroundTransparency=1
U.nametagsRow.Active=false
U.nametagsRow.Parent=U.visualsSection
label(U.nametagsRow, "Nametags", UDim2.fromOffset(170, 56), UDim2.fromOffset(20, 0), U.FONT, 14, U.LABEL_TEXT)
U.nametagsToggle=makeToggle(U.nametagsRow, 28, function(on)
U.nametagsEnabled=on
saveSettings()
U.notify("Nametags", on)
end)
U.nametagsCog, U.nametagsCogIcon=makeCog(U.nametagsRow, "NametagsCog")
U.nametagsSettingsClip=Instance.new("Frame")
U.nametagsSettingsClip.Name="NametagsSettingsClip"
U.nametagsSettingsClip.Position=UDim2.fromOffset(0, 112)
U.nametagsSettingsClip.Size=UDim2.new(1, 0, 0, 0)
U.nametagsSettingsClip.BackgroundTransparency=1
U.nametagsSettingsClip.ClipsDescendants=true
U.nametagsSettingsClip.Parent=U.visualsSection
U.nametagsSettingsPanel=Instance.new("Frame")
U.nametagsSettingsPanel.Name="NametagsSettingsPanel"
U.nametagsSettingsPanel.Position=UDim2.fromOffset(0, 0)
U.nametagsSettingsPanel.Size=UDim2.fromOffset(U.MAIN_WIDTH, U.nametagsPanelHeight)
U.nametagsSettingsPanel.BackgroundTransparency=1
U.nametagsSettingsPanel.Parent=U.nametagsSettingsClip
label(U.nametagsSettingsPanel, "Size", UDim2.fromOffset(150, U.CONTROL_HEIGHT), UDim2.fromOffset(20, rowTop(0, 8)), U.FONT, 14, U.LABEL_TEXT)
label(U.nametagsSettingsPanel, "Range", UDim2.fromOffset(150, U.CONTROL_HEIGHT), UDim2.fromOffset(20, rowTop(1, 8)), U.FONT, 14, U.LABEL_TEXT)
U.nametagsSizeBox=Instance.new("TextBox")
U.nametagsSizeBox.Name="NametagsSizeBox"
U.nametagsSizeBox.AnchorPoint=Vector2.new(1, 0)
U.nametagsSizeBox.Position=UDim2.new(1, -20, 0, rowTop(0, 8))
U.nametagsSizeBox.Size=UDim2.fromOffset(64, U.CONTROL_HEIGHT)
U.nametagsSizeBox.BackgroundColor3=U.CHIP
U.nametagsSizeBox.BorderSizePixel=0
U.nametagsSizeBox.Font=U.FONT
U.nametagsSizeBox.TextSize=13
U.nametagsSizeBox.TextColor3=U.TITLE_TEXT
U.nametagsSizeBox.Text=tostring(U.nametagsSize)
U.nametagsSizeBox.PlaceholderText=tostring(U.nametagsSize)
U.nametagsSizeBox.ClearTextOnFocus=false
U.nametagsSizeBox.TextXAlignment=Enum.TextXAlignment.Center
U.nametagsSizeBox.Parent=U.nametagsSettingsPanel
corner(U.nametagsSizeBox, 7)
hairline(U.nametagsSizeBox, 0.88)
U.nametagsRangeBox=Instance.new("TextBox")
U.nametagsRangeBox.Name="NametagsRangeBox"
U.nametagsRangeBox.AnchorPoint=Vector2.new(1, 0)
U.nametagsRangeBox.Position=UDim2.new(1, -20, 0, rowTop(1, 8))
U.nametagsRangeBox.Size=UDim2.fromOffset(64, U.CONTROL_HEIGHT)
U.nametagsRangeBox.BackgroundColor3=U.CHIP
U.nametagsRangeBox.BorderSizePixel=0
U.nametagsRangeBox.Font=U.FONT
U.nametagsRangeBox.TextSize=13
U.nametagsRangeBox.TextColor3=U.TITLE_TEXT
U.nametagsRangeBox.Text=tostring(U.nametagsRange)
U.nametagsRangeBox.PlaceholderText=tostring(U.nametagsRange)
U.nametagsRangeBox.ClearTextOnFocus=false
U.nametagsRangeBox.TextXAlignment=Enum.TextXAlignment.Center
U.nametagsRangeBox.Parent=U.nametagsSettingsPanel
corner(U.nametagsRangeBox, 7)
hairline(U.nametagsRangeBox, 0.88)
label(U.nametagsSettingsPanel, "Use Username", UDim2.fromOffset(170, U.CONTROL_HEIGHT), UDim2.fromOffset(20, rowTop(2, 8)), U.FONT, 14, U.LABEL_TEXT)
U.nametagsUsernameToggle=makeToggle(U.nametagsSettingsPanel, rowTop(2, 8) + 12, function(on)
U.nametagsUseUsername=on
saveSettings()
end)
U.bindsRow=Instance.new("Frame")
U.bindsRow.Name="BindsRow"
U.bindsRow.Position=UDim2.fromOffset(0, 112)
U.bindsRow.Size=UDim2.new(1, 0, 0, 56)
U.bindsRow.BackgroundTransparency=1
U.bindsRow.Active=false
U.bindsRow.Parent=U.visualsSection
label(U.bindsRow, "Binds", UDim2.fromOffset(170, 56), UDim2.fromOffset(20, 0), U.FONT, 14, U.LABEL_TEXT)
U.bindsHudToggle=makeToggle(U.bindsRow, 28, function(on)
U.bindsHudEnabled=on
saveSettings()
if U.updateBindsHud then
U.updateBindsHud()
end
U.notify("Binds HUD", on)
end)
U.fpsRow=Instance.new("Frame")
U.fpsRow.Name="FpsRow"
U.fpsRow.Position=UDim2.fromOffset(0, 168)
U.fpsRow.Size=UDim2.new(1, 0, 0, 56)
U.fpsRow.BackgroundTransparency=1
U.fpsRow.Active=false
U.fpsRow.Parent=U.visualsSection
label(U.fpsRow, "FPS Counter", UDim2.fromOffset(170, 56), UDim2.fromOffset(20, 0), U.FONT, 14, U.LABEL_TEXT)
U.fpsToggle=makeToggle(U.fpsRow, 28, function(on)
U.fpsCounterEnabled=on
U.fpsGui.Enabled=on
saveSettings()
U.notify("FPS Counter", on)
end)
U.korbloxRow=Instance.new("Frame")
U.korbloxRow.Name="KorbloxRow"
U.korbloxRow.Position=UDim2.fromOffset(0, 224)
U.korbloxRow.Size=UDim2.new(1, 0, 0, 56)
U.korbloxRow.BackgroundTransparency=1
U.korbloxRow.Active=false
U.korbloxRow.Parent=U.visualsSection
label(U.korbloxRow, "Korblox", UDim2.fromOffset(170, 56), UDim2.fromOffset(20, 0), U.FONT, 14, U.LABEL_TEXT)
U.korbloxToggle=makeToggle(U.korbloxRow, 28, function(on)
U.korbloxEnabled=on
U.applyAppearance()
saveSettings()
U.notify("Korblox", on)
end)
U.headlessRow=Instance.new("Frame")
U.headlessRow.Name="HeadlessRow"
U.headlessRow.Position=UDim2.fromOffset(0, 280)
U.headlessRow.Size=UDim2.new(1, 0, 0, 56)
U.headlessRow.BackgroundTransparency=1
U.headlessRow.Active=false
U.headlessRow.Parent=U.visualsSection
label(U.headlessRow, "Headless", UDim2.fromOffset(170, 56), UDim2.fromOffset(20, 0), U.FONT, 14, U.LABEL_TEXT)
U.headlessToggle=makeToggle(U.headlessRow, 28, function(on)
U.headlessEnabled=on
U.applyAppearance()
saveSettings()
U.notify("Headless", on)
end)
U.noFogRow=Instance.new("Frame")
U.noFogRow.Name="NoFogRow"
U.noFogRow.Position=UDim2.fromOffset(0, 336)
U.noFogRow.Size=UDim2.new(1, 0, 0, 56)
U.noFogRow.BackgroundTransparency=1
U.noFogRow.Active=false
U.noFogRow.Parent=U.visualsSection
label(U.noFogRow, "No Fog", UDim2.fromOffset(170, 56), UDim2.fromOffset(20, 0), U.FONT, 14, U.LABEL_TEXT)
U.noFogToggle=makeToggle(U.noFogRow, 28, function(on)
U.noFogEnabled=on
U.applyLightingOverrides()
saveSettings()
U.notify("No Fog", on)
end)
U.fullbrightRow=Instance.new("Frame")
U.fullbrightRow.Name="FullbrightRow"
U.fullbrightRow.Position=UDim2.fromOffset(0, 392)
U.fullbrightRow.Size=UDim2.new(1, 0, 0, 56)
U.fullbrightRow.BackgroundTransparency=1
U.fullbrightRow.Active=false
U.fullbrightRow.Parent=U.visualsSection
label(U.fullbrightRow, "Fullbright", UDim2.fromOffset(170, 56), UDim2.fromOffset(20, 0), U.FONT, 14, U.LABEL_TEXT)
U.fullbrightToggle=makeToggle(U.fullbrightRow, 28, function(on)
U.fullbrightEnabled=on
U.applyLightingOverrides()
saveSettings()
U.notify("Fullbright", on)
end)
local FULLBRIGHT_WHITE=Color3.fromRGB(255, 255, 255)
U.applyLightingOverrides=function()
local noFog=U.noFogEnabled==true
local fullbright=U.fullbrightEnabled==true
if not noFog and not U.lightingNoFogActive and not fullbright and not U.lightingFullbrightActive then
return
end
local lighting=game:GetService("Lighting")
if not U.lightingOriginals then
U.lightingOriginals={
fogStart=lighting.FogStart,
fogEnd=lighting.FogEnd,
ambient=lighting.Ambient,
outdoorAmbient=lighting.OutdoorAmbient,
brightness=lighting.Brightness,
globalShadows=lighting.GlobalShadows,
clockTime=lighting.ClockTime,
atmospheres={},
}
end
local originals=U.lightingOriginals
if noFog then
if lighting.FogStart ~=100000 then
lighting.FogStart=100000
end
if lighting.FogEnd ~=1000000 then
lighting.FogEnd=1000000
end
local now=os.clock()
if U.lightingScanAt==nil or now - U.lightingScanAt >=0.5 then
U.lightingScanAt=now
for _, child in ipairs(lighting:GetChildren()) do
if child:IsA("Atmosphere") then
local saved=nil
for _, item in ipairs(originals.atmospheres) do
if item.instance==child then
saved=item
break
end
end
if not saved then
saved={ instance=child, density=child.Density }
table.insert(originals.atmospheres, saved)
end
end
end
end
for _, item in ipairs(originals.atmospheres) do
local instance=item.instance
if instance and instance.Parent and instance.Density ~=0 then
instance.Density=0
end
end
U.lightingNoFogActive=true
elseif U.lightingNoFogActive then
if lighting.FogStart ~=originals.fogStart then
lighting.FogStart=originals.fogStart
end
if lighting.FogEnd ~=originals.fogEnd then
lighting.FogEnd=originals.fogEnd
end
for _, item in ipairs(originals.atmospheres) do
local instance=item.instance
if instance and instance.Parent and instance.Density ~=item.density then
instance.Density=item.density
end
end
U.lightingNoFogActive=false
U.lightingScanAt=nil
end
if fullbright then
if lighting.Ambient ~=FULLBRIGHT_WHITE then
lighting.Ambient=FULLBRIGHT_WHITE
end
if lighting.OutdoorAmbient ~=FULLBRIGHT_WHITE then
lighting.OutdoorAmbient=FULLBRIGHT_WHITE
end
if lighting.Brightness ~=2 then
lighting.Brightness=2
end
if lighting.GlobalShadows then
lighting.GlobalShadows=false
end
if lighting.ClockTime ~=14 then
lighting.ClockTime=14
end
U.lightingFullbrightActive=true
elseif U.lightingFullbrightActive then
if lighting.Ambient ~=originals.ambient then
lighting.Ambient=originals.ambient
end
if lighting.OutdoorAmbient ~=originals.outdoorAmbient then
lighting.OutdoorAmbient=originals.outdoorAmbient
end
if lighting.Brightness ~=originals.brightness then
lighting.Brightness=originals.brightness
end
if lighting.GlobalShadows ~=originals.globalShadows then
lighting.GlobalShadows=originals.globalShadows
end
if lighting.ClockTime ~=originals.clockTime then
lighting.ClockTime=originals.clockTime
end
U.lightingFullbrightActive=false
end
end
U.gunsScroll=Instance.new("ScrollingFrame")
U.gunsScroll.Name="GunsScroll"
U.gunsScroll.Position=UDim2.fromOffset(0, 0)
U.gunsScroll.Size=UDim2.new(1, 0, 1, 0)
U.gunsScroll.BackgroundTransparency=1
U.gunsScroll.BorderSizePixel=0
U.gunsScroll.Active=false
U.gunsScroll.CanvasSize=UDim2.new(0, 0, 0, 0)
U.gunsScroll.AutomaticCanvasSize=Enum.AutomaticSize.Y
U.gunsScroll.ScrollingDirection=Enum.ScrollingDirection.Y
U.gunsScroll.ScrollBarThickness=3
U.gunsScroll.ScrollBarImageColor3=Color3.fromRGB(70, 70, 70)
U.gunsScroll.Parent=U.gunsTab
U.gunsScrollSpacer=Instance.new("Frame")
U.gunsScrollSpacer.Name="Spacer"
U.gunsScrollSpacer.Position=UDim2.fromOffset(0, 0)
U.gunsScrollSpacer.Size=UDim2.new(1, 0, 0, 8)
U.gunsScrollSpacer.BackgroundTransparency=1
U.gunsScrollSpacer.BorderSizePixel=0
U.gunsScrollSpacer.Parent=U.gunsScroll
U.aimlockRow=Instance.new("Frame")
U.aimlockRow.Name="AimlockRow"
U.aimlockRow.Position=UDim2.fromOffset(0, 0)
U.aimlockRow.Size=UDim2.new(1, 0, 0, 56)
U.aimlockRow.BackgroundTransparency=1
U.aimlockRow.Active=false
U.aimlockRow.Parent=U.gunsScroll
label(U.aimlockRow, "Aimlock", UDim2.fromOffset(170, 56), UDim2.fromOffset(20, 0), U.FONT, 14, U.LABEL_TEXT)
U.aimlockToggle=makeToggle(U.aimlockRow, 28, function(on)
U.aimlockEnabled=on
saveSettings()
U.notify("Aimlock", on)
end)
U.aimlockCog, U.aimlockCogIcon=makeCog(U.aimlockRow, "AimlockCog")
U.aimlockSettingsClip=Instance.new("Frame")
U.aimlockSettingsClip.Name="AimlockSettingsClip"
U.aimlockSettingsClip.Position=UDim2.fromOffset(0, 56)
U.aimlockSettingsClip.Size=UDim2.new(1, 0, 0, 0)
U.aimlockSettingsClip.BackgroundTransparency=1
U.aimlockSettingsClip.ClipsDescendants=true
U.aimlockSettingsClip.Parent=U.gunsScroll
U.aimlockSettingsPanel=Instance.new("Frame")
U.aimlockSettingsPanel.Name="AimlockSettingsPanel"
U.aimlockSettingsPanel.Position=UDim2.fromOffset(0, 0)
U.aimlockSettingsPanel.Size=UDim2.fromOffset(U.MAIN_WIDTH, U.aimlockPanelHeight)
U.aimlockSettingsPanel.BackgroundTransparency=1
U.aimlockSettingsPanel.Parent=U.aimlockSettingsClip
label(U.aimlockSettingsPanel, "Bind", UDim2.fromOffset(150, U.CONTROL_HEIGHT), UDim2.fromOffset(20, rowTop(0, 8)), U.FONT, 14, U.LABEL_TEXT)
U.aimlockBindButton=control(U.aimlockSettingsPanel, 110, rowTop(0, 8))
label(U.aimlockSettingsPanel, "FOV", UDim2.fromOffset(150, U.CONTROL_HEIGHT), UDim2.fromOffset(20, rowTop(1, 8)), U.FONT, 14, U.LABEL_TEXT)
label(U.aimlockSettingsPanel, "Smoothness", UDim2.fromOffset(150, U.CONTROL_HEIGHT), UDim2.fromOffset(20, rowTop(2, 8)), U.FONT, 14, U.LABEL_TEXT)
local function gunsNumberBox(parent, y, value)
local box=Instance.new("TextBox")
box.Name="ValueBox"
box.AnchorPoint=Vector2.new(1, 0)
box.Position=UDim2.new(1, -20, 0, y)
box.Size=UDim2.fromOffset(64, U.CONTROL_HEIGHT)
box.BackgroundColor3=U.CHIP
box.BorderSizePixel=0
box.Font=U.FONT
box.TextSize=13
box.TextColor3=U.TITLE_TEXT
box.Text=tostring(value)
box.PlaceholderText=tostring(value)
box.ClearTextOnFocus=false
box.TextXAlignment=Enum.TextXAlignment.Center
box.Parent=parent
corner(box, 7)
hairline(box, 0.88)
return box
end
U.aimlockFovBox=gunsNumberBox(U.aimlockSettingsPanel, rowTop(1, 8), U.aimlockFov)
U.aimlockSmoothBox=gunsNumberBox(U.aimlockSettingsPanel, rowTop(2, 8), U.aimlockSmooth)
label(U.aimlockSettingsPanel, "FOV Circle", UDim2.fromOffset(170, U.CONTROL_HEIGHT), UDim2.fromOffset(20, rowTop(3, 8)), U.FONT, 14, U.LABEL_TEXT)
U.aimlockCircleToggle=makeToggle(U.aimlockSettingsPanel, rowTop(3, 8) + 12, function(on)
U.aimlockCircle=on
saveSettings()
end)
label(U.aimlockSettingsPanel, "Sticky Aim", UDim2.fromOffset(170, U.CONTROL_HEIGHT), UDim2.fromOffset(20, rowTop(4, 8)), U.FONT, 14, U.LABEL_TEXT)
U.aimlockStickyToggle=makeToggle(U.aimlockSettingsPanel, rowTop(4, 8) + 12, function(on)
U.aimlockSticky=on
saveSettings()
end)
U.aimlockPartOptions={
{ value="mostvisible", label="Most Visible" },
{ value="torso", label="Torso" },
{ value="head", label="Head" },
}
U.aimlockPartLabel=function(value)
for _, option in ipairs(U.aimlockPartOptions) do
if option.value==value then
return option.label
end
end
return "Most Visible"
end
label(U.aimlockSettingsPanel, "Part", UDim2.fromOffset(150, U.CONTROL_HEIGHT), UDim2.fromOffset(20, rowTop(5, 8)), U.FONT, 14, U.LABEL_TEXT)
U.aimlockPartButton=control(U.aimlockSettingsPanel, 110, rowTop(5, 8))
U.aimlockPartButton.Text=U.aimlockPartLabel(U.aimlockPart)
U.aimlockPartList=Instance.new("Frame")
U.aimlockPartList.Name="PartDropdown"
U.aimlockPartList.Position=UDim2.new(1, -130, 0, rowTop(5, 8) - 76)
U.aimlockPartList.Size=UDim2.fromOffset(110, 72)
U.aimlockPartList.BackgroundColor3=U.PANEL
U.aimlockPartList.BorderSizePixel=0
U.aimlockPartList.Visible=false
U.aimlockPartList.Parent=U.aimlockSettingsPanel
corner(U.aimlockPartList, 8)
hairline(U.aimlockPartList, 0.85)
for index, option in ipairs(U.aimlockPartOptions) do
local optionButton=Instance.new("TextButton")
optionButton.Name="Option" .. index
optionButton.Position=UDim2.fromOffset(0, (index - 1) * 24)
optionButton.Size=UDim2.new(1, 0, 0, 24)
optionButton.BackgroundColor3=U.CHIP
optionButton.BorderSizePixel=0
optionButton.AutoButtonColor=false
optionButton.Font=U.FONT
optionButton.TextSize=13
optionButton.TextColor3=U.TITLE_TEXT
optionButton.Text=option.label
optionButton.Parent=U.aimlockPartList
corner(optionButton, 6)
optionButton.MouseButton1Click:Connect(function()
U.aimlockPart=option.value
U.aimlockPartButton.Text=option.label
U.aimlockPartList.Visible=false
U.aimlockLockedPart=nil
saveSettings()
end)
end
U.aimlockPartButton.MouseButton1Click:Connect(function()
U.aimlockPartList.Visible=not U.aimlockPartList.Visible
end)
U.triggerbotRow=Instance.new("Frame")
U.triggerbotRow.Name="TriggerbotRow"
U.triggerbotRow.Position=UDim2.fromOffset(0, 56)
U.triggerbotRow.Size=UDim2.new(1, 0, 0, 56)
U.triggerbotRow.BackgroundTransparency=1
U.triggerbotRow.Active=false
U.triggerbotRow.Parent=U.gunsScroll
label(U.triggerbotRow, "Triggerbot", UDim2.fromOffset(170, 56), UDim2.fromOffset(20, 0), U.FONT, 14, U.LABEL_TEXT)
U.triggerbotToggle=makeToggle(U.triggerbotRow, 28, function(on)
U.triggerbotEnabled=on
if not on then
U.triggerbotNextFire=0
end
saveSettings()
U.notify("Triggerbot", on)
end)
U.triggerbotCog, U.triggerbotCogIcon=makeCog(U.triggerbotRow, "TriggerbotCog")
U.triggerbotSettingsClip=Instance.new("Frame")
U.triggerbotSettingsClip.Name="TriggerbotSettingsClip"
U.triggerbotSettingsClip.Position=UDim2.fromOffset(0, 112)
U.triggerbotSettingsClip.Size=UDim2.new(1, 0, 0, 0)
U.triggerbotSettingsClip.BackgroundTransparency=1
U.triggerbotSettingsClip.ClipsDescendants=true
U.triggerbotSettingsClip.Parent=U.gunsScroll
U.triggerbotSettingsPanel=Instance.new("Frame")
U.triggerbotSettingsPanel.Name="TriggerbotSettingsPanel"
U.triggerbotSettingsPanel.Position=UDim2.fromOffset(0, 0)
U.triggerbotSettingsPanel.Size=UDim2.fromOffset(U.MAIN_WIDTH, U.triggerbotPanelHeight)
U.triggerbotSettingsPanel.BackgroundTransparency=1
U.triggerbotSettingsPanel.Parent=U.triggerbotSettingsClip
label(U.triggerbotSettingsPanel, "Delay (ms)", UDim2.fromOffset(150, U.CONTROL_HEIGHT), UDim2.fromOffset(20, rowTop(0, 8)), U.FONT, 14, U.LABEL_TEXT)
U.triggerbotDelayBox=gunsNumberBox(U.triggerbotSettingsPanel, rowTop(0, 8), U.triggerbotDelay)
U.triggerbotDelayBox.FocusLost:Connect(function()
local n=tonumber(U.triggerbotDelayBox.Text)
if n then
U.triggerbotDelay=math.clamp(math.floor(n + 0.5), 0, 5000)
end
U.triggerbotDelayBox.Text=tostring(U.triggerbotDelay)
saveSettings()
end)
label(U.triggerbotSettingsPanel, "Team Check", UDim2.fromOffset(170, U.CONTROL_HEIGHT), UDim2.fromOffset(20, rowTop(1, 8)), U.FONT, 14, U.LABEL_TEXT)
U.triggerbotTeamToggle=makeToggle(U.triggerbotSettingsPanel, rowTop(1, 8) + 12, function(on)
U.triggerbotTeamCheck=on
saveSettings()
end)
label(U.triggerbotSettingsPanel, "Visible", UDim2.fromOffset(170, U.CONTROL_HEIGHT), UDim2.fromOffset(20, rowTop(2, 8)), U.FONT, 14, U.LABEL_TEXT)
U.triggerbotVisibleToggle=makeToggle(U.triggerbotSettingsPanel, rowTop(2, 8) + 12, function(on)
U.triggerbotVisible=on
saveSettings()
end)
U.gunsLayoutTweens={}
U.refreshGunsLayout=function(instant)
local aimlockOpen=(U.aimlockSettingsOpen and U.aimlockPanelHeight) or 0
local triggerRowY=56 + aimlockOpen
local triggerClipY=triggerRowY + 56
local triggerOpen=(U.triggerbotSettingsOpen and U.triggerbotPanelHeight) or 0
local total=triggerClipY + triggerOpen
local moves={
{ U.triggerbotRow, UDim2.fromOffset(0, triggerRowY) },
{ U.triggerbotSettingsClip, UDim2.fromOffset(0, triggerClipY) },
{ U.gunsScrollSpacer, UDim2.fromOffset(0, total) },
}
for _, move in ipairs(moves) do
local object=move[1]
if instant then
object.Position=move[2]
else
if U.gunsLayoutTweens[object] then
U.gunsLayoutTweens[object]:Cancel()
end
local t=tween(object, 0.16, { Position=move[2] })
U.gunsLayoutTweens[object]=t
t:Play()
end
end
end
U.refreshGunsLayout(true)
U.aimlockGui=Instance.new("ScreenGui")
U.aimlockGui.Name="AsterionAimlock"
U.aimlockGui.ResetOnSpawn=false
U.aimlockGui.DisplayOrder=5
U.aimlockGui.IgnoreGuiInset=true
U.aimlockGui.Parent=player:WaitForChild("PlayerGui")
U.aimlockCircleFrame=Instance.new("Frame")
U.aimlockCircleFrame.Name="FovCircle"
U.aimlockCircleFrame.AnchorPoint=Vector2.new(0.5, 0.5)
U.aimlockCircleFrame.Position=UDim2.fromOffset(640, 360)
U.aimlockCircleFrame.Size=UDim2.fromOffset(U.aimlockFov * 2, U.aimlockFov * 2)
U.aimlockCircleFrame.BackgroundTransparency=1
U.aimlockCircleFrame.BorderSizePixel=0
U.aimlockCircleFrame.Visible=false
U.aimlockCircleFrame.Active=false
U.aimlockCircleFrame.Parent=U.aimlockGui
U.aimlockCircleCorner=corner(U.aimlockCircleFrame, U.aimlockFov)
U.aimlockCircleStroke=Instance.new("UIStroke")
U.aimlockCircleStroke.Color=Color3.fromRGB(255, 255, 255)
U.aimlockCircleStroke.Transparency=0.65
U.aimlockCircleStroke.Thickness=1
U.aimlockCircleStroke.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
U.aimlockCircleStroke.Parent=U.aimlockCircleFrame
U.fpsGui=Instance.new("ScreenGui")
U.fpsGui.Name="AsterionFps"
U.fpsGui.ResetOnSpawn=false
U.fpsGui.DisplayOrder=4
U.fpsGui.IgnoreGuiInset=true
U.fpsGui.Enabled=false
U.fpsGui.Parent=player.PlayerGui
U.fpsLabel=Instance.new("TextLabel")
U.fpsLabel.Name="FpsLabel"
U.fpsLabel.AnchorPoint=Vector2.new(0, 1)
U.fpsLabel.Position=UDim2.new(0, 12, 1, -12)
U.fpsLabel.AutomaticSize=Enum.AutomaticSize.X
U.fpsLabel.Size=UDim2.fromOffset(0, 26)
U.fpsLabel.BackgroundTransparency=1
U.fpsLabel.Font=U.FONT_BOLD
U.fpsLabel.TextSize=14
U.fpsLabel.TextColor3=Color3.fromRGB(245, 245, 245)
U.fpsLabel.TextStrokeColor3=Color3.fromRGB(0, 0, 0)
U.fpsLabel.TextStrokeTransparency=0.35
U.fpsLabel.Text="FPS: 60"
U.fpsLabel.Parent=U.fpsGui
U.notifyGui=Instance.new("ScreenGui")
U.notifyGui.Name="AsterionNotifications"
U.notifyGui.ResetOnSpawn=false
U.notifyGui.DisplayOrder=7
U.notifyGui.IgnoreGuiInset=true
U.notifyGui.Parent=player.PlayerGui
U.notifyContainer=Instance.new("Frame")
U.notifyContainer.Name="Container"
U.notifyContainer.AnchorPoint=Vector2.new(1, 1)
U.notifyContainer.Position=UDim2.new(1, -16, 1, -16)
U.notifyContainer.Size=UDim2.fromOffset(230, 0)
U.notifyContainer.AutomaticSize=Enum.AutomaticSize.Y
U.notifyContainer.BackgroundTransparency=1
U.notifyContainer.Parent=U.notifyGui
U.notifyLayout=Instance.new("UIListLayout")
U.notifyLayout.Padding=UDim.new(0, 6)
U.notifyLayout.SortOrder=Enum.SortOrder.LayoutOrder
U.notifyLayout.VerticalAlignment=Enum.VerticalAlignment.Bottom
U.notifyLayout.HorizontalAlignment=Enum.HorizontalAlignment.Right
U.notifyLayout.Parent=U.notifyContainer
U.notifyRaw=function(message, active)
local card=Instance.new("CanvasGroup")
card.Name="Notification"
card.Size=UDim2.new(1, 0, 0, 34)
card.BackgroundColor3=U.PANEL
card.BackgroundTransparency=0.08
card.BorderSizePixel=0
U.notifyCounter=U.notifyCounter + 1
card.LayoutOrder=U.notifyCounter
card.GroupTransparency=1
card.Parent=U.notifyContainer
corner(card, 8)
hairline(card, 0.85)
local bar=Instance.new("Frame")
bar.Name="Bar"
bar.AnchorPoint=Vector2.new(0, 0.5)
bar.Position=UDim2.new(0, 10, 0.5, 0)
bar.Size=UDim2.fromOffset(3, 16)
bar.BackgroundColor3=active and U.TITLE_TEXT or Color3.fromRGB(110, 110, 110)
bar.BorderSizePixel=0
bar.Parent=card
corner(bar, 2)
local text=Instance.new("TextLabel")
text.Name="Text"
text.BackgroundTransparency=1
text.Position=UDim2.fromOffset(22, 0)
text.Size=UDim2.new(1, -32, 1, 0)
text.Font=U.FONT_MEDIUM
text.TextSize=13
text.TextColor3=active and U.TITLE_TEXT or U.LABEL_TEXT
text.TextXAlignment=Enum.TextXAlignment.Left
text.Text=tostring(message)
text.Parent=card
local scale=Instance.new("UIScale")
scale.Scale=0.9
scale.Parent=card
table.insert(U.notifyActive, card)
while #U.notifyActive > 5 do
local oldest=table.remove(U.notifyActive, 1)
if oldest and oldest.Parent then
oldest:Destroy()
end
end
local fadeIn=tween(card, 0.18, { GroupTransparency=0 })
local popIn=tween(scale, 0.2, { Scale=1 }, Enum.EasingStyle.Back)
fadeIn:Play()
popIn:Play()
task.delay(1.8, function()
if not card.Parent then
return
end
local fadeOut=tween(card, 0.25, { GroupTransparency=1 })
local popOut=tween(scale, 0.25, { Scale=0.92 })
fadeOut:Play()
popOut:Play()
fadeOut.Completed:Connect(function()
for i, item in ipairs(U.notifyActive) do
if item==card then
table.remove(U.notifyActive, i)
break
end
end
card:Destroy()
end)
end)
end
U.notify=function(title, on)
U.notifyRaw(tostring(title) .. (on and " enabled" or " disabled"), on)
end
U.notifyAction=function(title, message, ok)
U.notifyRaw(tostring(title) .. ": " .. tostring(message), ok)
end
U.settingsTab=Instance.new("CanvasGroup")
U.settingsTab.Name="SettingsTab"
U.settingsTab.Position=UDim2.fromOffset(0, 56)
U.settingsTab.Size=UDim2.new(1, 0, 1, -56)
U.settingsTab.BackgroundTransparency=1
U.settingsTab.Active=false
U.settingsTab.Visible=false
U.settingsTab.Parent=U.main
U.settingsTabScale=Instance.new("UIScale")
U.settingsTabScale.Scale=1
U.settingsTabScale.Parent=U.settingsTab
label(U.settingsTab, "UI key", UDim2.fromOffset(150, U.CONTROL_HEIGHT), UDim2.fromOffset(20, rowTop(0, 12)), U.FONT, 14, U.LABEL_TEXT)
U.uiBindButton=control(U.settingsTab, 110, rowTop(0, 12))
label(U.settingsTab, "Mouse unlock key", UDim2.fromOffset(180, U.CONTROL_HEIGHT), UDim2.fromOffset(20, rowTop(1, 12)), U.FONT, 14, U.LABEL_TEXT)
U.unlockBindButton=control(U.settingsTab, 110, rowTop(1, 12))
label(U.settingsTab, "Chat prefix", UDim2.fromOffset(150, U.CONTROL_HEIGHT), UDim2.fromOffset(20, rowTop(2, 12)), U.FONT, 14, U.LABEL_TEXT)
U.prefixButton=control(U.settingsTab, 110, rowTop(2, 12))
U.prefixButton.Text=U.chatPrefix
U.uiScaleSliderDrag=nil
local function makeUiScaleSlider(initial)
local rowY=rowTop(3, 12)
label(U.settingsTab, "UI scale", UDim2.fromOffset(150, U.CONTROL_HEIGHT), UDim2.fromOffset(20, rowY), U.FONT, 14, U.LABEL_TEXT)
local valueLabel=label(U.settingsTab, "", UDim2.fromOffset(170, U.CONTROL_HEIGHT), UDim2.fromOffset(370, rowY), U.FONT, 13, U.LABEL_TEXT, Enum.TextXAlignment.Right)
local track=Instance.new("Frame")
track.Name="UIScaleTrack"
track.Position=UDim2.fromOffset(150, rowY + 9)
track.Size=UDim2.fromOffset(200, 6)
track.BackgroundColor3=U.TRACK_OFF
track.BorderSizePixel=0
track.Active=true
track.Parent=U.settingsTab
corner(track, 3)
local fill=Instance.new("Frame")
fill.Name="Fill"
fill.Size=UDim2.fromScale(0, 1)
fill.BackgroundColor3=U.TITLE_TEXT
fill.BorderSizePixel=0
fill.Parent=track
corner(fill, 3)
local knob=Instance.new("Frame")
knob.Name="Knob"
knob.AnchorPoint=Vector2.new(0.5, 0.5)
knob.Size=UDim2.fromOffset(12, 12)
knob.BackgroundColor3=U.TITLE_TEXT
knob.BorderSizePixel=0
knob.Parent=track
corner(knob, 6)
local function setValue(v)
v=math.clamp(tonumber(v) or 1, 0.5, 1)
v=math.floor(v * 20 + 0.5) / 20
local t=(v - 0.5) / 0.5
fill.Size=UDim2.fromScale(t, 1)
knob.Position=UDim2.fromScale(t, 0.5)
valueLabel.Text=tostring(math.floor(v * 100 + 0.5)) .. "%"
U.applyUIScale(v)
end
track.InputBegan:Connect(function(input)
if input.UserInputType ~=Enum.UserInputType.MouseButton1 and input.UserInputType ~=Enum.UserInputType.Touch then
return
end
U.uiScaleSliderDrag=track
local function update(posX)
local t=math.clamp((posX - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), 0, 1)
setValue(0.5 + 0.5 * t)
end
update(input.Position.X)
local moveConn
moveConn=UserInputService.InputChanged:Connect(function(moveInput)
if U.uiScaleSliderDrag ~=track then
if moveConn then
moveConn:Disconnect()
end
return
end
if moveInput.UserInputType==Enum.UserInputType.MouseMovement or moveInput.UserInputType==Enum.UserInputType.Touch then
update(moveInput.Position.X)
end
end)
end)
UserInputService.InputEnded:Connect(function(input)
if input.UserInputType ~=Enum.UserInputType.MouseButton1 and input.UserInputType ~=Enum.UserInputType.Touch then
return
end
if U.uiScaleSliderDrag==track then
U.uiScaleSliderDrag=nil
saveSettings()
end
end)
setValue(initial)
return setValue
end
U.setUIScaleSlider=makeUiScaleSlider(U.uiScaleValue)
U.bindButtons={
ui=U.uiBindButton,
toggle=U.toggleBindButton,
up=U.upBindButton,
down=U.downBindButton,
unlock=U.unlockBindButton,
clicktp=U.clickTpBindButton,
noclip=U.noclipBindButton,
selffling=U.selfFlingBindButton,
speedboost=U.speedBoostBindButton,
aimlock=U.aimlockBindButton,
}
local function keyLabel(key)
if key then
return key.Name
end
return "None"
end
local function bindDisplayLabel(key)
if key then
local name=key.Name
local mouse=name:match("^MouseButton(%d+)$")
if mouse then
return "Mouse " .. mouse
end
return name
end
return "None"
end
local function isBindBlocked(key)
return key==Enum.UserInputType.MouseButton1 or key==Enum.KeyCode.MouseLeftButton
end
local function matchesBind(input, bind)
return bind ~=nil and (input.KeyCode==bind or input.UserInputType==bind)
end
local function prefixCharFor(input)
local key=input and input.KeyCode
if not key or key==Enum.KeyCode.Unknown then
return nil
end
local shifted=UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or UserInputService:IsKeyDown(Enum.KeyCode.RightShift)
local special={
[Enum.KeyCode.Semicolon]=";",
[Enum.KeyCode.Slash]="/",
[Enum.KeyCode.Period]=".",
[Enum.KeyCode.Comma]=",",
[Enum.KeyCode.Quote]="'",
[Enum.KeyCode.LeftBracket]="[",
[Enum.KeyCode.RightBracket]="]",
[Enum.KeyCode.BackSlash]="\\",
[Enum.KeyCode.Minus]="-",
[Enum.KeyCode.Equals]="=",
[Enum.KeyCode.BackQuote]="`",
}
local base=special[key]
if base then
if shifted then
local shiftedMap={
[";"]=":",
["/"]="?",
["."]=">",
[","]="<",
["'"]="\"",
["["]="{",
["]"]="}",
["\\"]="|",
["-"]="_",
["="]="+",
["`"]="~",
}
return shiftedMap[base] or base
end
return base
end
local name=key.Name
if #name==1 then
if shifted then
local shiftedDigits={
["1"]="!", ["2"]="@", ["3"]="#", ["4"]="$", ["5"]="%",
["6"]="^", ["7"]="&", ["8"]="*", ["9"]="(", ["0"]=")",
}
return shiftedDigits[name] or name:upper()
end
return name:lower()
end
return nil
end
local function isBindHeld(bind)
if not bind then
return false
end
if UserInputService:GetFocusedTextBox() ~=nil then
return false
end
if typeof(bind)=="EnumItem" and bind.EnumType==Enum.KeyCode then
local suppressUntil=U.suppressBindUntil[bind]
if suppressUntil and os.clock() < suppressUntil then
return false
end
return UserInputService:IsKeyDown(bind) or U.bindHeld[bind]==true
end
return U.bindHeld[bind]==true
end
U.SETTINGS_FILE="asterion_settings.cfg"
local function settingsPath()
if type(getworkspace)=="function" then
local ok, ws=pcall(getworkspace)
if ok and type(ws)=="string" and ws ~="" then
local sep=ws:find("\\") and "\\" or "/"
if not ws:sub(-1):match("[\\/]") then
return ws .. sep .. U.SETTINGS_FILE
end
return ws .. U.SETTINGS_FILE
end
end
return U.SETTINGS_FILE
end
local function lookupKey(name)
if type(name) ~="string" or name=="" or name=="None" then
return nil
end
local ok, key=pcall(function()
return Enum.KeyCode[name]
end)
if ok and key then
return key
end
if name:match("^MouseButton%d+$") then
local okMouse, mouseButton=pcall(function()
return Enum.UserInputType[name]
end)
if okMouse and mouseButton then
if isBindBlocked(mouseButton) then
return nil
end
return mouseButton
end
end
return nil
end
local function encodePromotedPlayers()
local entries={}
for userId, name in pairs(U.promotedPlayers) do
if type(userId)=="number" and type(name)=="string" and name:match("^[%w_]+$") then
entries[#entries+1]=tostring(userId) .. ":" .. name
end
end
table.sort(entries)
return table.concat(entries, ",")
end
saveSettings=function()
if type(writefile) ~="function" then
return
end
local lines={
"speed=" .. tostring(U.flySpeed),
"ui=" .. keyLabel(U.uiKey),
"toggle=" .. keyLabel(U.toggleKey),
"up=" .. keyLabel(U.upKey),
"down=" .. keyLabel(U.downKey),
"unlock=" .. keyLabel(U.unlockKey),
"clicktp=" .. (U.clickTpEnabled and "1" or "0"),
"clicktpbind=" .. keyLabel(U.clickTpKey),
"clicktarget=" .. (U.clickTargetEnabled and "1" or "0"),
"noclipbind=" .. keyLabel(U.noclipKey),
"selffling=" .. (U.selfFlingEnabled and "1" or "0"),
"selfflingbind=" .. keyLabel(U.selfFlingKey),
"speedboost=" .. (U.speedBoostEnabled and "1" or "0"),
"speedboostbind=" .. keyLabel(U.speedBoostKey),
"speedboostval=" .. tostring(U.speedBoostValue),
"aimlock=" .. (U.aimlockEnabled and "1" or "0"),
"aimlockbind=" .. keyLabel(U.aimlockKey),
"aimlockfov=" .. tostring(U.aimlockFov),
"aimlocksmooth=" .. tostring(U.aimlockSmooth),
"aimlockcircle=" .. (U.aimlockCircle and "1" or "0"),
"antiflingglobal=" .. (U.antiFlingGlobalEnabled and "1" or "0"),
"superthrow=" .. (U.superThrowEnabled and "1" or "0"),
"thirdperson=" .. (U.thirdPersonEnabled and "1" or "0"),
"strength=" .. tostring(U.throwStrength),
"antigrab=" .. (U.antiGrabEnabled and "1" or "0"),
"antifling=" .. (U.antiFlingEnabled and "1" or "0"),
"antiraggdoll=" .. (U.antiRagdollEnabled and "1" or "0"),
"noclip=" .. (U.noclipEnabled and "1" or "0"),
"chams=" .. (U.chamsEnabled and "1" or "0"),
"chamstransparency=" .. tostring(U.chamsTransparency),
"chamsoutline=" .. (U.chamsOutline and "1" or "0"),
"nametags=" .. (U.nametagsEnabled and "1" or "0"),
"nametagssize=" .. tostring(U.nametagsSize),
"nametagsrange=" .. tostring(U.nametagsRange),
"nametagsusername=" .. (U.nametagsUseUsername and "1" or "0"),
"fpscounter=" .. (U.fpsCounterEnabled and "1" or "0"),
"fpsspoof=" .. (U.fpsSpoofEnabled and "1" or "0"),
"fpsspoofamount=" .. tostring(U.fpsSpoofAmount),
"devicespoof=" .. tostring(U.deviceSpoofProfile),
"korblox=" .. (U.korbloxEnabled and "1" or "0"),
"headless=" .. (U.headlessEnabled and "1" or "0"),
"nofog=" .. (U.noFogEnabled and "1" or "0"),
"fullbright=" .. (U.fullbrightEnabled and "1" or "0"),
"bindshud=" .. (U.bindsHudEnabled and "1" or "0"),
"forcejump=" .. (U.forceJumpEnabled and "1" or "0"),
"aimlocksticky=" .. (U.aimlockSticky and "1" or "0"),
"aimlockpart=" .. tostring(U.aimlockPart),
"uiscale=" .. tostring(U.uiScaleValue),
"prefix=" .. tostring(U.chatPrefix),
"prisoncommands=" .. (U.forcePrisonCommands and "1" or "0"),
"standuser=" .. tostring(U.standUsername),
"standprefix=" .. tostring(U.standPrefix),
"promoted=" .. encodePromotedPlayers(),
"triggerbot=" .. (U.triggerbotEnabled and "1" or "0"),
"triggerbotdelay=" .. tostring(U.triggerbotDelay),
"triggerbotteam=" .. (U.triggerbotTeamCheck and "1" or "0"),
"triggerbotvisible=" .. (U.triggerbotVisible and "1" or "0"),
"autoeggs=" .. (U.autoEggsEnabled and "1" or "0"),
"autoparry=" .. (U.autoParryEnabled and "1" or "0"),
"autoattack=" .. (U.autoAttackEnabled and "1" or "0"),
"autoheavy=" .. (U.autoHeavyEnabled and "1" or "0"),
"autoroll=" .. (U.autoRollEnabled and "1" or "0"),
"gunautofire=" .. (U.gunAutoFireEnabled and "1" or "0"),
"autoloot=" .. (U.autoLootEnabled and "1" or "0"),
"autoheal=" .. (U.autoHealEnabled and "1" or "0"),
"pilggodmode=" .. (U.pilgGodModeEnabled and "1" or "0"),
"autodeposit=" .. (U.autoDepositEnabled and "1" or "0"),
"overtick=" .. (U.overtickEnabled and "1" or "0"),
"antipull=" .. (U.antiPullEnabled and "1" or "0"),
"cacrainbow=" .. (U.cacRainbowEnabled and "1" or "0"),
"cacaccscaleon=" .. (U.cacAccessoryScaleEnabled and "1" or "0"),
"cacaccscale=" .. tostring(U.cacAccessoryScaleFactor),
"cacsaveoutfit=" .. (U.cacAutoSaveOutfit and "1" or "0"),
}
pcall(writefile, settingsPath(), table.concat(lines, "\n"))
end
local function loadSettings()
if type(readfile) ~="function" then
return
end
local path=settingsPath()
local content=nil
if type(isfile)=="function" then
local ok, exists=pcall(isfile, path)
if not ok or not exists then
return
end
local okRead, data=pcall(readfile, path)
if okRead and type(data)=="string" then
content=data
end
else
local okRead, data=pcall(readfile, path)
if okRead and type(data)=="string" then
content=data
end
end
if not content then
return
end
for line in content:gmatch("[^\r\n]+") do
local key, value=line:match("^%s*([%w_]+)%s*=%s*(.-)%s*$")
if key and value and value ~="" then
if key=="speed" then
local n=tonumber(value)
if n then
U.flySpeed=math.clamp(math.floor(n + 0.5), 10, 500)
end
elseif key=="ui" then
U.uiKey=lookupKey(value)
elseif key=="toggle" then
U.toggleKey=lookupKey(value)
elseif key=="up" then
U.upKey=lookupKey(value)
elseif key=="down" then
U.downKey=lookupKey(value)
elseif key=="unlock" then
U.unlockKey=lookupKey(value)
elseif key=="clicktp" then
U.clickTpEnabled=value=="1"
elseif key=="clicktpbind" then
U.clickTpKey=lookupKey(value)
elseif key=="clicktarget" then
U.clickTargetEnabled=value=="1"
elseif key=="selffling" then
U.selfFlingEnabled=value=="1"
elseif key=="selfflingbind" then
U.selfFlingKey=lookupKey(value)
elseif key=="speedboost" then
U.speedBoostEnabled=value=="1"
elseif key=="speedboostbind" then
U.speedBoostKey=lookupKey(value)
elseif key=="speedboostval" then
local n=tonumber(value)
if n then
U.speedBoostValue=math.clamp(math.floor(n + 0.5), 16, 500)
end
elseif key=="aimlock" then
U.aimlockEnabled=value=="1"
elseif key=="aimlockbind" then
U.aimlockKey=lookupKey(value)
elseif key=="aimlockfov" then
local n=tonumber(value)
if n then
U.aimlockFov=math.clamp(math.floor(n + 0.5), 20, 600)
end
elseif key=="aimlocksmooth" then
local n=tonumber(value)
if n then
U.aimlockSmooth=math.clamp(math.floor(n + 0.5), 1, 100)
end
elseif key=="aimlockcircle" then
U.aimlockCircle=value=="1"
elseif key=="aimlocksticky" then
U.aimlockSticky=value=="1"
elseif key=="aimlockpart" then
if value=="head" or value=="torso" or value=="mostvisible" then
U.aimlockPart=value
end
elseif key=="uiscale" then
local n=tonumber(value)
if n then
U.uiScaleValue=math.clamp(math.floor(n * 20 + 0.5) / 20, 0.5, 1)
end
elseif key=="prefix" then
if #value >=1 and #value <=2 then
U.chatPrefix=value
end
elseif key=="standuser" then
if #value <=32 then
U.standUsername=value
end
elseif key=="standprefix" then
if #value >=1 and #value <=2 and not value:match("%s") then
U.standPrefix=value
end
elseif key=="promoted" then
U.promotedPlayers={}
for entry in value:gmatch("[^,]+") do
local id, name=entry:match("^(%d+):([%w_]+)$")
if id and name and #name <=32 then
local userId=tonumber(id)
if userId then
U.promotedPlayers[userId]=name
end
end
end
elseif key=="prisoncommands" then
U.forcePrisonCommands=value=="1"
elseif key=="triggerbot" then
U.triggerbotEnabled=value=="1"
elseif key=="triggerbotdelay" then
local n=tonumber(value)
if n then
U.triggerbotDelay=math.clamp(math.floor(n + 0.5), 0, 5000)
end
elseif key=="triggerbotteam" then
U.triggerbotTeamCheck=value=="1"
elseif key=="triggerbotvisible" then
U.triggerbotVisible=value=="1"
elseif key=="bindshud" then
U.bindsHudEnabled=value=="1"
elseif key=="forcejump" then
U.forceJumpEnabled=value=="1"
elseif key=="antiflingglobal" then
U.antiFlingGlobalEnabled=value=="1"
elseif key=="superthrow" then
U.superThrowEnabled=value=="1"
elseif key=="thirdperson" then
U.thirdPersonEnabled=value=="1"
elseif key=="strength" then
local n=tonumber(value)
if n then
U.throwStrength=math.clamp(math.floor(n + 0.5), 50, 2000)
end
elseif key=="antigrab" then
U.antiGrabEnabled=value=="1"
elseif key=="antifling" then
U.antiFlingEnabled=value=="1"
elseif key=="antiraggdoll" then
U.antiRagdollEnabled=value=="1"
elseif key=="noclip" then
U.noclipEnabled=value=="1"
elseif key=="noclipbind" then
U.noclipKey=lookupKey(value)
elseif key=="chams" then
U.chamsEnabled=value=="1"
elseif key=="chamstransparency" then
local n=tonumber(value)
if n then
U.chamsTransparency=math.clamp(math.floor(n + 0.5), 0, 100)
end
elseif key=="chamsoutline" then
U.chamsOutline=value=="1"
elseif key=="nametags" then
U.nametagsEnabled=value=="1"
elseif key=="nametagssize" then
local n=tonumber(value)
if n then
U.nametagsSize=math.clamp(math.floor(n + 0.5), 8, 40)
end
elseif key=="nametagsrange" then
local n=tonumber(value)
if n then
U.nametagsRange=math.clamp(math.floor(n + 0.5), 0, 5000)
end
elseif key=="nametagsusername" then
U.nametagsUseUsername=value=="1"
elseif key=="fpscounter" then
U.fpsCounterEnabled=value=="1"
elseif key=="fpsspoof" then
U.fpsSpoofEnabled=value=="1"
elseif key=="fpsspoofamount" then
local n=tonumber(value)
if n then
U.fpsSpoofAmount=math.clamp(math.floor(n + 0.5), 0, 1000000)
end
elseif key=="devicespoof" then
if U.deviceSpoofIsValid(value) then
U.deviceSpoofProfile=value
end
elseif key=="korblox" then
U.korbloxEnabled=value=="1"
elseif key=="headless" then
U.headlessEnabled=value=="1"
elseif key=="nofog" then
U.noFogEnabled=value=="1"
elseif key=="fullbright" then
U.fullbrightEnabled=value=="1"
elseif key=="appearance" then
if value=="1" then
U.korbloxEnabled=true
U.headlessEnabled=true
end
elseif key=="autoeggs" then
U.autoEggsEnabled=value=="1"
elseif key=="autoparry" then
U.autoParryEnabled=value=="1"
elseif key=="autoattack" then
U.autoAttackEnabled=value=="1"
elseif key=="autoheavy" then
U.autoHeavyEnabled=value=="1"
elseif key=="autoroll" then
U.autoRollEnabled=value=="1"
elseif key=="gunautofire" then
U.gunAutoFireEnabled=value=="1"
elseif key=="autoloot" then
U.autoLootEnabled=value=="1"
elseif key=="autoheal" then
U.autoHealEnabled=value=="1"
elseif key=="pilggodmode" then
U.pilgGodModeEnabled=value=="1"
elseif key=="autodeposit" then
U.autoDepositEnabled=value=="1"
elseif key=="overtick" then
U.overtickEnabled=value=="1"
elseif key=="antipull" then
U.antiPullEnabled=value=="1"
elseif key=="cacrainbow" then
U.cacRainbowEnabled=value=="1"
elseif key=="cacaccscaleon" then
U.cacAccessoryScaleEnabled=value=="1"
elseif key=="cacaccscale" then
local n=tonumber(value)
if n then
U.cacAccessoryScaleFactor=math.clamp(n, 0.5, 3)
end
elseif key=="cacsaveoutfit" then
U.cacAutoSaveOutfit=value=="1"
end
end
end
end
local function refreshBindButtons()
U.uiBindButton.Text=keyLabel(U.uiKey)
U.toggleBindButton.Text=keyLabel(U.toggleKey)
U.upBindButton.Text=keyLabel(U.upKey)
U.downBindButton.Text=keyLabel(U.downKey)
U.unlockBindButton.Text=keyLabel(U.unlockKey)
U.clickTpBindButton.Text=keyLabel(U.clickTpKey)
U.noclipBindButton.Text=keyLabel(U.noclipKey)
U.selfFlingBindButton.Text=keyLabel(U.selfFlingKey)
U.speedBoostBindButton.Text=keyLabel(U.speedBoostKey)
U.aimlockBindButton.Text=keyLabel(U.aimlockKey)
end
U.thirdPersonRender="AsterionThirdPerson"
U.thirdPersonDistance=12
local function setThirdPerson(on)
if on then
RunService:BindToRenderStep(U.thirdPersonRender, Enum.RenderPriority.Camera.Value + 1, function()
if U.trollerViewTarget then
return
end
local character=player.Character
local root=character and character:FindFirstChild("HumanoidRootPart")
local camera=workspace.CurrentCamera
if not root or not camera then
return
end
local rot=camera.CFrame.Rotation
local target=root.Position + Vector3.new(0, 1.5, 0)
local offset=-rot.LookVector * U.thirdPersonDistance
local pos=target + offset
local params=RaycastParams.new()
params.FilterType=Enum.RaycastFilterType.Exclude
params.FilterDescendantsInstances={character}
local hit=workspace:Raycast(target, offset, params)
if hit then
pos=target + offset.Unit * math.max(hit.Distance - 0.4, 0.5)
end
camera.CFrame=CFrame.new(pos) * rot
for _, part in ipairs(character:GetDescendants()) do
if part:IsA("BasePart") then
part.LocalTransparencyModifier=0
end
end
end)
else
pcall(function()
RunService:UnbindFromRenderStep(U.thirdPersonRender)
end)
end
end
if U.inFlingGame then
local rowNames={
"Super Throw",
"Anti Grab",
"Anti Fling",
"Anti Ragdoll",
"Third Person",
}
local shiftRows={}
for i, name in ipairs(rowNames) do
local rowLabel=label(U.ftapTab, name, UDim2.fromOffset(170, U.CONTROL_HEIGHT), UDim2.fromOffset(20, rowTop(i - 1, 68)), U.FONT, 14, U.LABEL_TEXT)
if i > 1 then
table.insert(shiftRows, {
object=rowLabel,
base=UDim2.fromOffset(20, rowTop(i - 1, 68)),
open=UDim2.fromOffset(20, rowTop(i, 68)),
})
end
end
local function rowCenter(index)
return rowTop(index, 68) + U.CONTROL_HEIGHT / 2
end
local function shiftToggle(toggleModule, index)
local y=rowCenter(index)
table.insert(shiftRows, {
object=toggleModule.track,
base=UDim2.new(1, -20, 0, y),
open=UDim2.new(1, -20, 0, y + U.ROW_HEIGHT),
})
table.insert(shiftRows, {
object=toggleModule.box,
base=UDim2.fromOffset(12, rowTop(index, 68) - 8),
open=UDim2.fromOffset(12, rowTop(index + 1, 68) - 8),
})
end
U.ftapToggles.superThrow=makeToggle(U.ftapTab, rowCenter(0), function(on)
U.superThrowEnabled=on
saveSettings()
end)
U.ftapToggles.antiGrab=makeToggle(U.ftapTab, rowCenter(1), function(on)
U.antiGrabEnabled=on
saveSettings()
end)
shiftToggle(U.ftapToggles.antiGrab, 1)
U.ftapToggles.antiFling=makeToggle(U.ftapTab, rowCenter(2), function(on)
U.antiFlingEnabled=on
saveSettings()
end)
shiftToggle(U.ftapToggles.antiFling, 2)
U.ftapToggles.antiRagdoll=makeToggle(U.ftapTab, rowCenter(3), function(on)
U.antiRagdollEnabled=on
if U.antiRagdollGlobalToggle then
U.antiRagdollGlobalToggle.set(on, true)
end
saveSettings()
end)
shiftToggle(U.ftapToggles.antiRagdoll, 3)
U.ftapToggles.thirdPerson=makeToggle(U.ftapTab, rowCenter(4), function(on)
U.thirdPersonEnabled=on
setThirdPerson(on)
saveSettings()
end)
shiftToggle(U.ftapToggles.thirdPerson, 4)
local strengthClip=Instance.new("Frame")
strengthClip.Name="ThrowStrengthClip"
strengthClip.Position=UDim2.fromOffset(0, rowTop(1, 68))
strengthClip.Size=UDim2.new(1, 0, 0, 0)
strengthClip.BackgroundTransparency=1
strengthClip.ClipsDescendants=true
strengthClip.Parent=U.ftapTab
label(strengthClip, "Throw Strength", UDim2.fromOffset(170, U.CONTROL_HEIGHT), UDim2.fromOffset(20, 0), U.FONT, 14, U.LABEL_TEXT)
U.ftapStrengthBox=Instance.new("TextBox")
U.ftapStrengthBox.Name="ThrowStrengthBox"
U.ftapStrengthBox.AnchorPoint=Vector2.new(1, 0.5)
U.ftapStrengthBox.Position=UDim2.new(1, -20, 0, U.CONTROL_HEIGHT / 2)
U.ftapStrengthBox.Size=UDim2.fromOffset(64, U.CONTROL_HEIGHT)
U.ftapStrengthBox.BackgroundColor3=U.CHIP
U.ftapStrengthBox.BorderSizePixel=0
U.ftapStrengthBox.Font=U.FONT
U.ftapStrengthBox.TextSize=13
U.ftapStrengthBox.TextColor3=U.TITLE_TEXT
U.ftapStrengthBox.Text=tostring(U.throwStrength)
U.ftapStrengthBox.PlaceholderText=tostring(U.throwStrength)
U.ftapStrengthBox.ClearTextOnFocus=false
U.ftapStrengthBox.TextXAlignment=Enum.TextXAlignment.Center
U.ftapStrengthBox.Parent=strengthClip
corner(U.ftapStrengthBox, 7)
hairline(U.ftapStrengthBox, 0.88)
local strengthHoverTween=nil
U.ftapStrengthBox.MouseEnter:Connect(function()
if strengthHoverTween then
strengthHoverTween:Cancel()
end
strengthHoverTween=tween(U.ftapStrengthBox, 0.1, { BackgroundColor3=U.CHIP_HOVER })
strengthHoverTween:Play()
end)
U.ftapStrengthBox.MouseLeave:Connect(function()
if strengthHoverTween then
strengthHoverTween:Cancel()
end
strengthHoverTween=tween(U.ftapStrengthBox, 0.1, { BackgroundColor3=U.CHIP })
strengthHoverTween:Play()
end)
U.ftapStrengthBox.FocusLost:Connect(function()
local value=tonumber(U.ftapStrengthBox.Text)
if value then
U.throwStrength=math.clamp(math.floor(value + 0.5), 50, 2000)
end
U.ftapStrengthBox.Text=tostring(U.throwStrength)
saveSettings()
end)
local throwCog=Instance.new("TextButton")
throwCog.Name="SuperThrowCog"
throwCog.AnchorPoint=Vector2.new(1, 0.5)
throwCog.Position=UDim2.new(1, -76, 0, rowCenter(0))
throwCog.Size=UDim2.fromOffset(24, 24)
throwCog.BackgroundColor3=U.CHIP
throwCog.BorderSizePixel=0
throwCog.Text=""
throwCog.AutoButtonColor=false
throwCog.Parent=U.ftapTab
corner(throwCog, 8)
hairline(throwCog, 0.88)
local throwCogIcon=Instance.new("ImageLabel")
throwCogIcon.Name="CogIcon"
throwCogIcon.AnchorPoint=Vector2.new(0.5, 0.5)
throwCogIcon.Position=UDim2.fromScale(0.5, 0.5)
throwCogIcon.Size=UDim2.fromOffset(16, 16)
throwCogIcon.BackgroundTransparency=1
throwCogIcon.BorderSizePixel=0
throwCogIcon.Image=U.COG_ASSET
throwCogIcon.ImageColor3=U.LABEL_TEXT
throwCogIcon.ScaleType=Enum.ScaleType.Fit
throwCogIcon.Active=false
throwCogIcon.Parent=throwCog
local strengthOpen=false
local strengthClipTween=nil
local throwCogTween=nil
local function setStrengthOpen(open)
strengthOpen=open
if strengthClipTween then
strengthClipTween:Cancel()
end
strengthClipTween=tween(strengthClip, 0.16, { Size=UDim2.new(1, 0, 0, open and U.ROW_HEIGHT or 0) })
strengthClipTween:Play()
for _, entry in ipairs(shiftRows) do
if entry.tween then
entry.tween:Cancel()
end
entry.tween=tween(entry.object, 0.16, { Position=open and entry.open or entry.base })
entry.tween:Play()
end
if throwCogTween then
throwCogTween:Cancel()
end
throwCogTween=tween(throwCogIcon, 0.24, { Rotation=open and 60 or 0 }, Enum.EasingStyle.Back)
throwCogTween:Play()
throwCog.BackgroundColor3=open and U.CHIP_ON or U.CHIP
throwCogIcon.ImageColor3=open and U.TITLE_TEXT or U.LABEL_TEXT
end
throwCog.MouseEnter:Connect(function()
throwCog.BackgroundColor3=U.CHIP_HOVER
end)
throwCog.MouseLeave:Connect(function()
throwCog.BackgroundColor3=strengthOpen and U.CHIP_ON or U.CHIP
end)
throwCog.MouseButton1Click:Connect(function()
setStrengthOpen(not strengthOpen)
end)
end
U.chickenToggles={}
if U.inChickenGame then
local autoEggsY=rowTop(0, 68)
label(U.chickenTab, "Auto Collect Eggs", UDim2.fromOffset(200, U.CONTROL_HEIGHT), UDim2.fromOffset(20, autoEggsY), U.FONT, 14, U.LABEL_TEXT)
U.chickenToggles.autoEggs=makeToggle(U.chickenTab, autoEggsY + U.CONTROL_HEIGHT / 2, function(on)
U.autoEggsEnabled=on
saveSettings()
end)
end
U.pilgrammedToggles={}
U.pilgGemTypes={"Charm", "Blood", "Light", "Frost", "Fire", "Magic", "Insignia", "Explosive"}
U.pilgTpTargets={
{ name="Big Iron", x=2379, y=-22, z=-3320 },
{ name="Blackened Island", x=-52, y=-11, z=-4458 },
{ name="Bear Island", x=-1463, y=69, z=-130 },
{ name="Dark Tower Island", x=889, y=-5, z=-5835 },
{ name="Patchland Grove", x=-2312, y=1, z=1044 },
{ name="LOFI Island", x=3398, y=-293, z=-1502 },
{ name="Vampire Island", x=2795, y=-22, z=-2106 },
{ name="Mountain Basin", x=1404, y=-22, z=988 },
{ name="Field", x=7487, y=-460, z=1006 },
{ name="Labyrinth", x=-147, y=-17, z=2671 },
{ name="Polar Bear Island", x=550, y=-21, z=1617 },
{ name="Backdoor Island", x=-1973, y=-21, z=-5007 },
{ name="Patris Island", x=-3251, y=-22, z=-4615 },
{ name="Enchanted Island", x=-824, y=-2, z=1735 },
{ name="Eggroost Island", x=-2070, y=57, z=-3242 },
{ name="Vermeil Village", x=880, y=8, z=-389 },
{ name="King Den", x=873, y=4, z=-235 },
{ name="Forest", x=-189, y=132, z=-777 },
{ name="Desert", x=903, y=0, z=-1843 },
{ name="Deep Desert", x=105, y=-23, z=-2605 },
{ name="Volcano", x=1121, y=152, z=-3833 },
{ name="Big Bay", x=2037, y=-21, z=-888 },
{ name="Savannah", x=1760, y=23, z=-1347 },
{ name="Swamp", x=530, y=32, z=-1692 },
{ name="Cold Mountain", x=1228, y=262, z=100 },
{ name="Forgotten Village", x=5608, y=-197, z=2082 },
{ name="Cloud City", x=701, y=552, z=2351 },
{ name="Sky Arena", x=4148, y=401, z=-2516 },
{ name="Observatory", x=-2529, y=56, z=-2851 },
{ name="Old Fart Gate", x=4780, y=-386, z=1102 },
{ name="Thief King", x=739, y=-15, z=204 },
{ name="Yalgaroth", x=441, y=-52, z=-176 },
{ name="Viperhead", x=529, y=79, z=-2286 },
{ name="King Sandpod", x=137, y=-17, z=-2113 },
{ name="Pop Off Pirate", x=1871, y=-18, z=-218 },
{ name="Shock Merauder", x=1410, y=-2, z=-1448 },
{ name="Mondo Squid", x=1976, y=96, z=1006 },
{ name="Magma Turtle", x=577, y=51, z=-3557 },
{ name="Ice King", x=1355, y=464, z=191 },
{ name="Abdominal Snowman", x=1639, y=402, z=496 },
{ name="Highway Son", x=2231, y=561, z=3451 },
{ name="Archmage", x=-1031, y=72, z=1772 },
{ name="Creepy Crab", x=-226, y=39, z=-2810 },
{ name="Granny", x=1359, y=31, z=-3455 },
{ name="Executioner", x=1008, y=548, z=635 },
{ name="Sailord", x=1905, y=-11, z=-1384 },
{ name="Kai Guy", x=1716, y=186, z=219 },
{ name="Big Fish", x=-761, y=43, z=-3350 },
{ name="The Skeleton", x=-190, y=-27, z=-4362 },
{ name="The Patris", x=-3286, y=-19, z=-4534 },
{ name="Prism Troll", x=746, y=-256, z=17 },
{ name="Old Fart", x=7487, y=-460, z=1006 },
{ name="N", x=94, y=42, z=-3741 },
}
U.pilgRemotes={}
U.pilgRemote=function(name)
local now=os.clock()
local cached=U.pilgRemotes[name]
if cached and cached.object and cached.object.Parent then
return cached.object
end
if cached and not cached.object and now - cached.checkedAt < 5 then
return nil
end
local remote=nil
pcall(function()
local function isRemote(object)
return object:IsA("RemoteEvent") or object:IsA("RemoteFunction") or object:IsA("UnreliableRemoteEvent")
end
local storage=game:GetService("ReplicatedStorage")
local remotes=storage:FindFirstChild("Remotes")
local candidate=remotes and remotes:FindFirstChild(name)
if candidate and isRemote(candidate) then
remote=candidate
return
end
for _, item in ipairs({}) do
if item.Name==name and isRemote(item) then
remote=item
return
end
end
for _, item in ipairs({}) do
if item.Name==name and isRemote(item) then
remote=item
return
end
end
end)
U.pilgRemotes[name]={ object=remote, checkedAt=now }
return remote
end
U.pilgFindTool=function(ability)
local char=player.Character
if not char then
return nil
end
for _, tool in ipairs(char:GetChildren()) do
if tool:IsA("Tool") and tool:FindFirstChild(ability) then
return tool
end
end
local backpack=player:FindFirstChildOfClass("Backpack")
local humanoid=char:FindFirstChildOfClass("Humanoid")
if backpack and humanoid then
for _, tool in ipairs(backpack:GetChildren()) do
if tool:IsA("Tool") and tool:FindFirstChild(ability) then
pcall(function()
humanoid:EquipTool(tool)
end)
task.wait(0.15)
if tool.Parent==char then
return tool
end
end
end
end
return nil
end
U.pilgClick=function()
if type(mouse1press)=="function" and type(mouse1release)=="function" then
if pcall(mouse1press) then
task.wait(0.04)
pcall(mouse1release)
return true
end
end
if type(mouse1down)=="function" and type(mouse1up)=="function" then
if pcall(mouse1down) then
task.wait(0.04)
pcall(mouse1up)
return true
end
end
if type(mouse1click)=="function" and pcall(mouse1click) then
return true
end
return pcall(function()
local location=UserInputService:GetMouseLocation()
local virtualInput=game:GetService("VirtualInputManager")
virtualInput:SendMouseButtonEvent(location.X, location.Y, 0, true, game, 1)
task.wait(0.04)
virtualInput:SendMouseButtonEvent(location.X, location.Y, 0, false, game, 1)
end)
end
U.pilgHealPatterns={
{"sinister potion", 100},
{"healing potion", 95},
{"health potion", 90},
{"red juice", 90},
{"appley juice", 90},
{"apple juice", 90},
{"coconut milk", 85},
{"plum juice", 80},
{"regeneration", 80},
{"regen", 75},
{"potion", 70},
{"elixir", 70},
{"juice", 60},
{"milk", 60},
{"cocoa", 55},
{"soup", 50},
{"stew", 50},
{"salmon", 45},
{"meat", 45},
{"fish", 40},
{"bread", 35},
{"berry", 30},
{"tea", 30},
{"lemonade", 30},
{"limeade", 30},
{"squash", 30},
}
U.pilgHealSkipPatterns={"mana", "blue juice", "blue potion", "bitter juice", "poison", "stamina", "energy", "speed", "attack", "defense", "luck"}
U.pilgHealScore=function(tool)
local name=string.lower(tool.Name)
for _, pattern in ipairs(U.pilgHealSkipPatterns) do
if string.find(name, pattern, 1, true) then
return 0
end
end
local best=0
for _, entry in ipairs(U.pilgHealPatterns) do
if string.find(name, entry[1], 1, true) then
best=entry[2]
break
end
end
local ok, attributes=pcall(function()
return tool:GetAttributes()
end)
if ok and type(attributes)=="table" then
for attribute, value in pairs(attributes) do
local lower=string.lower(tostring(attribute))
if type(value)=="number" and value > 0 and (lower=="heal" or lower=="healing" or lower=="healamount" or lower=="heal_amount" or lower=="healthrestore" or lower=="health_restore") then
best=math.max(best, 95)
end
end
end
return best
end
U.pilgBestHealTool=function()
local char=player.Character
if not char then
return nil
end
local backpack=player:FindFirstChildOfClass("Backpack")
local bestTool=nil
local bestScore=0
local checked=0
local function consider(tool, equipped)
if checked >=160 then
return
end
checked +=1
if not tool:IsA("Tool") then
return
end
local score=U.pilgHealScore(tool)
if score <=0 then
return
end
if equipped then
score +=1
end
if score > bestScore then
bestTool=tool
bestScore=score
end
end
for _, tool in ipairs(char:GetChildren()) do
consider(tool, true)
end
if backpack then
for _, tool in ipairs(backpack:GetChildren()) do
consider(tool, false)
end
end
return bestTool
end
U.pilgUseHealTool=function(tool, hum)
local char=player.Character
if not char or not tool or not tool.Parent or not hum or hum.Health <=0 then
return false
end
if tool.Parent ~=char then
local equipped=pcall(function()
hum:EquipTool(tool)
end)
if not equipped then
return false
end
for _=1, 12 do
if tool.Parent==char then
break
end
task.wait(0.05)
end
end
if tool.Parent ~=char then
return false
end
pcall(function()
tool:Activate()
end)
task.wait(0.45)
if tool.Parent and hum.Parent and hum.Health > 0 and hum.Health < hum.MaxHealth then
U.pilgClick()
task.wait(0.25)
end
return true
end
U.pilgExecFunction=function(name)
local ok, fn=pcall(function()
local env=type(getfenv)=="function" and getfenv() or nil
if env and type(env[name])=="function" then
return env[name]
end
if type(_G)=="table" and type(_G[name])=="function" then
return _G[name]
end
return nil
end)
if ok and type(fn)=="function" then
return fn
end
return nil
end
U.pilgSuppressKey=function(key, duration)
if key then
U.suppressBindUntil[key]=os.clock() + (duration or 0.12)
end
end
U.pilgControlKeyCache=nil
U.pilgControlKey=function(name, fallback)
if U.pilgControlKeyCache==nil then
U.pilgControlKeyCache=false
pcall(function()
local storage=game:GetService("ReplicatedStorage")
local data=require(storage:WaitForChild("ClientGameData", 5))
local controls=data and data.Settings and data.Settings.Controls
if type(controls)=="table" then
U.pilgControlKeyCache=controls
end
end)
end
if type(U.pilgControlKeyCache)=="table" then
return U.pilgControlKeyCache[name] or fallback
end
return fallback
end
U.pilgLastRollAt=0
U.pilgRollKeyDown=false
U.pilgRollNow=function()
local now=os.clock()
if now - U.pilgLastRollAt < 0.18 then
return false
end
local char=player.Character
if not char then
return false
end
if char:FindFirstChild("ClientCooldown") or char:FindFirstChild("InDialog") then
return false
end
if UserInputService:GetFocusedTextBox() ~=nil then
return false
end
local cooldown=char:FindFirstChild("Cooldown")
if cooldown then
local rollCD=cooldown:GetAttribute("Roll")
if type(rollCD)=="number" and rollCD > 0 then
return false
end
end
local key=U.pilgControlKey("Roll", Enum.KeyCode.Q)
local pressFn=U.pilgExecFunction("keypress")
local releaseFn=U.pilgExecFunction("keyrelease")
if pressFn and releaseFn then
if U.pilgRollKeyDown then
U.pilgSuppressKey(key)
pcall(releaseFn, key)
U.pilgRollKeyDown=false
end
U.pilgSuppressKey(key)
local ok=pcall(pressFn, key)
if ok then
U.pilgRollKeyDown=true
U.pilgLastRollAt=now
task.delay(0.06, function()
if U.pilgRollKeyDown then
U.pilgRollKeyDown=false
local fn=U.pilgExecFunction("keyrelease")
if fn then
U.pilgSuppressKey(key)
pcall(fn, key)
end
end
end)
return true
end
end
local roll=U.pilgRemote("Roll")
if not roll then
return false
end
U.pilgLastRollAt=now
return pcall(function()
if roll:IsA("RemoteFunction") then
roll:InvokeServer()
else
roll:FireServer()
end
end)
end
U.pilgGodDefense={
char=nil,
lastRollAt=0,
lastBlockReqAt=0,
lastRefreshAt=0,
refreshPending=false,
held=false,
}
U.pilgGodFireRemote=function(name, value)
local remote=U.pilgRemote(name)
if not remote then
return false
end
return pcall(function()
if remote:IsA("RemoteFunction") then
if value==nil then
remote:InvokeServer()
else
remote:InvokeServer(value)
end
elseif value==nil then
remote:FireServer()
else
remote:FireServer(value)
end
end)
end
U.pilgGodReleaseDefense=function()
local st=U.pilgGodDefense
st.refreshPending=false
st.lastRefreshAt=0
if st.held then
st.held=false
U.pilgGodFireRemote("Block", false)
end
st.lastBlockReqAt=os.clock()
end
U.pilgGodTickDefense=function(now, char)
local st=U.pilgGodDefense
if st.char ~=char then
st.char=char
st.lastRollAt=0
st.lastBlockReqAt=0
st.lastRefreshAt=0
st.refreshPending=false
st.held=false
end
if char:FindFirstChild("InDialog") then
U.pilgGodReleaseDefense()
return
end
if UserInputService:GetFocusedTextBox() ~=nil then
return
end
if now - st.lastRollAt >=0.43 then
st.lastRollAt=now
U.pilgGodFireRemote("Roll")
end
if U.autoParryEnabled then
U.pilgGodReleaseDefense()
return
end
local blocking=char:FindFirstChild("Blocking")
local perfect=char:FindFirstChild("PerfectBlock")
local iframe=char:FindFirstChild("IFrame")
if not blocking then
if st.refreshPending then
st.refreshPending=false
st.lastRefreshAt=now
end
if now - st.lastBlockReqAt >=0.22 then
st.lastBlockReqAt=now
st.held=true
U.pilgGodFireRemote("Block", true)
end
elseif not perfect and iframe and now - st.lastRefreshAt >=0.5 then
st.lastRefreshAt=now
st.refreshPending=true
U.pilgGodFireRemote("Block", false)
end
end
U.pilgGodModeTick=function()
local char=player.Character
if not char then
return
end
U.pilgGodTickDefense(os.clock(), char)
end
U.pilgGemApply=function(gem)
local remote=U.pilgRemote("Gem")
if not remote then
U.notifyAction("Gem", "remote unavailable", false)
return false
end
local ok=false
if gem then
ok=pcall(function()
remote:FireServer(gem .. " Gem")
end)
else
ok=pcall(function()
remote:FireServer()
end)
end
if ok then
U.notifyAction("Gem", gem and (gem .. " applied") or "removed", true)
else
U.notifyAction("Gem", "failed", false)
end
return ok
end
U.pilgBank=function(deposit, amount)
local bank=U.pilgRemote("Bank")
if not bank then
U.notifyAction("Bank", "remote unavailable", false)
return false
end
local ok=pcall(function()
bank:InvokeServer(deposit, amount)
end)
local label=deposit and "deposited all" or (amount==1 and "withdrew all" or "withdrew half")
if ok then
U.notifyAction("Bank", label, true)
else
U.notifyAction("Bank", "failed", false)
end
return ok
end
U.pilgTeleport=function()
local target=U.pilgTpTargets[U.pilgTpIndex]
local char=player.Character
local hrp=char and char:FindFirstChild("HumanoidRootPart")
if target and hrp then
local ok=pcall(function()
hrp.CFrame=CFrame.new(target.x, target.y, target.z)
end)
if ok then
U.notifyAction("Teleport", target.name, true)
else
U.notifyAction("Teleport", "failed", false)
end
return ok
end
U.notifyAction("Teleport", "no character", false)
return false
end
U.pilgToggleRow=function(index, title, toggleKey, stateKey)
label(U.pilgrammedScroll, title, UDim2.fromOffset(220, U.CONTROL_HEIGHT), UDim2.fromOffset(20, rowTop(index, 8)), U.FONT, 14, U.LABEL_TEXT)
U.pilgrammedToggles[toggleKey]=makeToggle(U.pilgrammedScroll, rowTop(index, 8) + U.CONTROL_HEIGHT / 2, function(on)
U[stateKey]=on
saveSettings()
U.notify(title, on)
end)
end
if U.inPilgrammedGame then
U.pilgToggleRow(0, "Auto Parry", "autoParry", "autoParryEnabled")
U.pilgToggleRow(1, "God Mode", "godMode", "pilgGodModeEnabled")
U.pilgToggleRow(2, "Auto Attack", "autoAttack", "autoAttackEnabled")
U.pilgToggleRow(3, "Auto Heavy", "autoHeavy", "autoHeavyEnabled")
U.pilgToggleRow(4, "Auto Roll", "autoRoll", "autoRollEnabled")
U.pilgToggleRow(5, "Gun Auto-Fire", "gunAutoFire", "gunAutoFireEnabled")
U.pilgToggleRow(6, "Auto Loot", "autoLoot", "autoLootEnabled")
U.pilgToggleRow(7, "Auto Heal", "autoHeal", "autoHealEnabled")
U.pilgToggleRow(8, "Auto Deposit", "autoDeposit", "autoDepositEnabled")
U.pilgToggleRow(9, "Overtick", "overtick", "overtickEnabled")
label(U.pilgrammedScroll, "Withdraw Half", UDim2.fromOffset(220, U.CONTROL_HEIGHT), UDim2.fromOffset(20, rowTop(10, 8)), U.FONT, 14, U.LABEL_TEXT)
U.pilgWithdrawButton=control(U.pilgrammedScroll, 140, rowTop(10, 8))
U.pilgWithdrawButton.Text="Withdraw"
U.pilgWithdrawButton.MouseButton1Click:Connect(function()
U.pilgBank(false, 0.5)
end)
label(U.pilgrammedScroll, "Withdraw All", UDim2.fromOffset(220, U.CONTROL_HEIGHT), UDim2.fromOffset(20, rowTop(11, 8)), U.FONT, 14, U.LABEL_TEXT)
U.pilgWithdrawAllButton=control(U.pilgrammedScroll, 140, rowTop(11, 8))
U.pilgWithdrawAllButton.Text="Withdraw All"
U.pilgWithdrawAllButton.MouseButton1Click:Connect(function()
U.pilgBank(false, 1)
end)
label(U.pilgrammedScroll, "Deposit All", UDim2.fromOffset(220, U.CONTROL_HEIGHT), UDim2.fromOffset(20, rowTop(12, 8)), U.FONT, 14, U.LABEL_TEXT)
U.pilgDepositAllButton=control(U.pilgrammedScroll, 140, rowTop(12, 8))
U.pilgDepositAllButton.Text="Deposit All"
U.pilgDepositAllButton.MouseButton1Click:Connect(function()
U.pilgBank(true, 9000000000)
end)
label(U.pilgrammedScroll, "Spawn Boat", UDim2.fromOffset(220, U.CONTROL_HEIGHT), UDim2.fromOffset(20, rowTop(13, 8)), U.FONT, 14, U.LABEL_TEXT)
U.pilgBoatButton=control(U.pilgrammedScroll, 140, rowTop(13, 8))
U.pilgBoatButton.Text="Spawn"
U.pilgBoatButton.MouseButton1Click:Connect(function()
local boat=U.pilgRemote("Boat")
if boat then
local isFunction=boat:IsA("RemoteFunction")
local ok, result=pcall(function()
if isFunction then
return boat:InvokeServer()
end
return boat:FireServer()
end)
if ok then
if isFunction and result==false then
U.notifyAction("Boat", "rejected", false)
else
U.notifyAction("Boat", "spawned", true)
end
else
U.notifyAction("Boat", "failed", false)
end
else
U.notifyAction("Boat", "remote unavailable", false)
end
end)
label(U.pilgrammedScroll, "Gem", UDim2.fromOffset(140, U.CONTROL_HEIGHT), UDim2.fromOffset(20, rowTop(14, 8)), U.FONT, 14, U.LABEL_TEXT)
U.pilgGemButton=control(U.pilgrammedScroll, 120, rowTop(14, 8))
U.pilgGemButton.Position=UDim2.new(1, -152, 0, rowTop(14, 8))
U.pilgGemButton.Text=U.pilgGemTypes[U.pilgGemIndex] .. " Gem"
U.pilgGemButton.MouseButton1Click:Connect(function()
U.pilgGemIndex=U.pilgGemIndex % #U.pilgGemTypes + 1
U.pilgGemButton.Text=U.pilgGemTypes[U.pilgGemIndex] .. " Gem"
end)
U.pilgGemApplyButton=control(U.pilgrammedScroll, 60, rowTop(14, 8))
U.pilgGemApplyButton.Position=UDim2.new(1, -86, 0, rowTop(14, 8))
U.pilgGemApplyButton.Text="Apply"
U.pilgGemApplyButton.MouseButton1Click:Connect(function()
U.pilgGemApply(U.pilgGemTypes[U.pilgGemIndex])
end)
U.pilgGemRemoveButton=control(U.pilgrammedScroll, 60, rowTop(14, 8))
U.pilgGemRemoveButton.Text="Remove"
U.pilgGemRemoveButton.MouseButton1Click:Connect(function()
U.pilgGemApply(nil)
end)
label(U.pilgrammedScroll, "Teleport", UDim2.fromOffset(180, U.CONTROL_HEIGHT), UDim2.fromOffset(20, rowTop(15, 8)), U.FONT, 14, U.LABEL_TEXT)
U.pilgTpButton=control(U.pilgrammedScroll, 180, rowTop(15, 8))
U.pilgTpButton.Position=UDim2.new(1, -88, 0, rowTop(15, 8))
U.pilgTpButton.Text=U.pilgTpTargets[U.pilgTpIndex].name
U.pilgTpGoButton=control(U.pilgrammedScroll, 60, rowTop(15, 8))
U.pilgTpGoButton.Text="Go"
U.pilgTpGoButton.MouseButton1Click:Connect(function()
U.pilgTeleport()
end)
U.pilgTpPanel=Instance.new("Frame")
U.pilgTpPanel.Name="TeleportPanel"
U.pilgTpPanel.Position=UDim2.fromOffset(20, 72)
U.pilgTpPanel.Size=UDim2.fromOffset(420, 250)
U.pilgTpPanel.BackgroundColor3=U.PANEL
U.pilgTpPanel.BorderSizePixel=0
U.pilgTpPanel.Visible=false
U.pilgTpPanel.ZIndex=20
U.pilgTpPanel.Parent=U.pilgrammedTab
corner(U.pilgTpPanel, 10)
hairline(U.pilgTpPanel, 0.82)
label(U.pilgTpPanel, "Teleport", UDim2.fromOffset(200, 28), UDim2.fromOffset(12, 4), U.FONT_MEDIUM, 14, U.LABEL_TEXT).ZIndex=22
U.pilgTpClose=Instance.new("TextButton")
U.pilgTpClose.Name="Close"
U.pilgTpClose.AnchorPoint=Vector2.new(1, 0)
U.pilgTpClose.Position=UDim2.new(1, -8, 0, 6)
U.pilgTpClose.Size=UDim2.fromOffset(24, 22)
U.pilgTpClose.BackgroundColor3=U.CHIP
U.pilgTpClose.BorderSizePixel=0
U.pilgTpClose.AutoButtonColor=false
U.pilgTpClose.Font=U.FONT
U.pilgTpClose.TextSize=12
U.pilgTpClose.TextColor3=U.TITLE_TEXT
U.pilgTpClose.Text="X"
U.pilgTpClose.ZIndex=22
U.pilgTpClose.Parent=U.pilgTpPanel
corner(U.pilgTpClose, 6)
hairline(U.pilgTpClose, 0.86)
U.pilgTpClose.MouseButton1Click:Connect(function()
U.pilgTpPanel.Visible=false
end)
U.pilgTpList=Instance.new("ScrollingFrame")
U.pilgTpList.Name="Targets"
U.pilgTpList.Position=UDim2.fromOffset(8, 34)
U.pilgTpList.Size=UDim2.new(1, -16, 1, -42)
U.pilgTpList.BackgroundTransparency=1
U.pilgTpList.BorderSizePixel=0
U.pilgTpList.CanvasSize=UDim2.new(0, 0, 0, 0)
U.pilgTpList.AutomaticCanvasSize=Enum.AutomaticSize.Y
U.pilgTpList.ScrollingDirection=Enum.ScrollingDirection.Y
U.pilgTpList.ScrollBarThickness=3
U.pilgTpList.ScrollBarImageColor3=Color3.fromRGB(70, 70, 70)
U.pilgTpList.ZIndex=21
U.pilgTpList.Parent=U.pilgTpPanel
U.pilgTpLayout=Instance.new("UIListLayout")
U.pilgTpLayout.SortOrder=Enum.SortOrder.LayoutOrder
U.pilgTpLayout.Padding=UDim.new(0, 3)
U.pilgTpLayout.Parent=U.pilgTpList
U.pilgAddTpEntry=function(index, target)
local entry=Instance.new("TextButton")
entry.Name="Target" .. index
entry.LayoutOrder=index
entry.Size=UDim2.new(1, -6, 0, 24)
entry.BackgroundColor3=U.CHIP
entry.BorderSizePixel=0
entry.AutoButtonColor=false
entry.Font=U.FONT
entry.TextSize=13
entry.TextColor3=U.TITLE_TEXT
entry.TextXAlignment=Enum.TextXAlignment.Left
entry.Text="  " .. target.name
entry.ZIndex=22
entry.Parent=U.pilgTpList
corner(entry, 6)
entry.MouseEnter:Connect(function()
entry.BackgroundColor3=U.CHIP_HOVER
end)
entry.MouseLeave:Connect(function()
entry.BackgroundColor3=U.CHIP
end)
entry.MouseButton1Click:Connect(function()
U.pilgTpIndex=index
U.pilgTpButton.Text=target.name
U.pilgTpPanel.Visible=false
end)
end
for index, target in ipairs(U.pilgTpTargets) do
U.pilgAddTpEntry(index, target)
end
U.pilgTpButton.MouseButton1Click:Connect(function()
U.pilgTpPanel.Visible=not U.pilgTpPanel.Visible
end)
end
if U.inCacGame then
local CATALOG_REMOTES={ "CatalogGuiRemote", "CatalogGuiRemoteEvent" }
local OUTFIT_REMOTES={ "SavedOutfitsRemote" }
local WEAR_FIELDS={
"WalkAnimation",
"MoodAnimation",
"Face",
"ProportionScale",
"ClimbAnimation",
"Shirt",
"FaceAccessory",
"HairAccessory",
"RightArm",
"Head",
"FallAnimation",
"DepthScale",
"LeftArm",
"HeightScale",
"LeftLeg",
"WidthScale",
"BodyTypeScale",
"RunAnimation",
"Pants",
"WaistAccessory",
"ShouldersAccessory",
"NeckAccessory",
"HatAccessory",
"FrontAccessory",
"BackAccessory",
"SwimAnimation",
"IdleAnimation",
"Torso",
"HeadScale",
"JumpAnimation",
"GraphicTShirt",
"RightLeg",
}
local WEAR_COLORS={
"RightArmColor",
"TorsoColor",
"RightLegColor",
"LeftLegColor",
"LeftArmColor",
"HeadColor",
}
local BODY_COLOR_PROPS={
"HeadColor3",
"TorsoColor3",
"LeftArmColor3",
"RightArmColor3",
"LeftLegColor3",
"RightLegColor3",
}
local function humanoidFor(target)
local character=target and target.Character
return character and character:FindFirstChildOfClass("Humanoid") or nil
end
local function readDescField(desc, key)
local ok, value=pcall(function()
return desc[key]
end)
if ok then
return value
end
return nil
end
local function rgbTable(color)
if not color then
return nil
end
local ok, r, g, b=pcall(function()
return color.R, color.G, color.B
end)
if not ok or type(r) ~="number" or type(g) ~="number" or type(b) ~="number" then
return nil
end
return {
r=math.floor(r * 255),
g=math.floor(g * 255),
b=math.floor(b * 255),
IsRGBTable=true,
}
end
local function vectorTable(vector)
if not vector then
return nil
end
local ok, x, y, z=pcall(function()
return vector.X, vector.Y, vector.Z
end)
if not ok or type(x) ~="number" or type(y) ~="number" or type(z) ~="number" then
return nil
end
return {
X=x,
Y=y,
Z=z,
Vector3=true,
}
end
local function layeredAccessories(desc)
local result={}
local ok, accessories=pcall(function()
return desc:GetAccessories(true)
end)
if not ok or type(accessories) ~="table" then
return result
end
for _, accessory in ipairs(accessories) do
if accessory.IsLayered then
local okEntry, entry=pcall(function()
return {
Rotation=vectorTable(accessory.Rotation),
AssetId=accessory.AssetId,
AccessoryType=accessory.AccessoryType.Name,
Position=vectorTable(accessory.Position),
Order=accessory.Order,
IsLayered=true,
Puffiness=accessory.Puffiness,
Scale=vectorTable(accessory.Scale),
}
end)
if okEntry and entry then
table.insert(result, entry)
end
end
end
return result
end
local function isRemote(object)
return object:IsA("RemoteFunction") or object:IsA("RemoteEvent") or object:IsA("UnreliableRemoteEvent")
end
local function findRemote(names)
local storage=game:GetService("ReplicatedStorage")
local events=storage:FindFirstChild("Events")
if events then
for _, name in ipairs(names) do
local child=events:FindFirstChild(name)
if child and isRemote(child) then
return child
end
end
end
for _, name in ipairs(names) do
local child=storage:FindFirstChild(name)
if child and isRemote(child) then
return child
end
end
for _, item in ipairs(storage:GetDescendants()) do
if isRemote(item) and table.find(names, item.Name) then
return item
end
end
return nil
end
local function sendRemote(remote, args)
if remote:IsA("RemoteFunction") then
return remote:InvokeServer(table.unpack(args))
end
return remote:FireServer(table.unpack(args))
end
local function descriptionFor(target, userId)
local humanoid=humanoidFor(target)
if humanoid then
local ok, desc=pcall(function()
return humanoid:GetAppliedDescription()
end)
if ok and desc then
return desc, humanoid.RigType
end
end
if userId then
local ok, desc=pcall(function()
return Players:GetHumanoidDescriptionFromUserId(userId)
end)
if ok and desc then
local rigType=humanoid and humanoid.RigType or nil
if not rigType then
local myHumanoid=humanoidFor(player)
rigType=myHumanoid and myHumanoid.RigType or Enum.HumanoidRigType.R15
end
return desc, rigType
end
end
return nil, nil
end
local function buildWearPayload(desc, rigType)
local properties={}
for _, name in ipairs(WEAR_FIELDS) do
properties[name]=readDescField(desc, name)
end
for _, name in ipairs(WEAR_COLORS) do
properties[name]=rgbTable(readDescField(desc, name))
end
properties.LayeredAccessories=layeredAccessories(desc)
properties.AccessoryRefinements={}
return {
Properties=properties,
Action="CreateAndWearHumanoidDescription",
RigType=rigType or Enum.HumanoidRigType.R15,
}
end
local function saveOutfit(target, userId)
local remote=findRemote(OUTFIT_REMOTES)
if not remote then
return false
end
U.cacSaveCounter +=1
local base=target and target.Name or ("User" .. tostring(userId or "0"))
if #base > 20 then
base=string.sub(base, 1, 20)
end
local payload={
OutfitName="Stolen-" .. base .. "-" .. tostring(U.cacSaveCounter),
Configs={},
Action="CreateNewOutfit",
}
local ok=pcall(function()
sendRemote(remote, { payload })
end)
return ok
end
local function restoreRainbow()
local bodyColors=U.cacRainbowColors
if bodyColors and bodyColors.Parent then
for prop, original in pairs(U.cacRainbowSaved) do
pcall(function()
bodyColors[prop]=original
end)
end
end
U.cacRainbowColors=nil
U.cacRainbowSaved={}
end
local function applyRainbow(character)
local bodyColors=character:FindFirstChildOfClass("BodyColors")
if not bodyColors then
return
end
if U.cacRainbowColors ~=bodyColors then
U.cacRainbowColors=bodyColors
U.cacRainbowSaved={}
for _, prop in ipairs(BODY_COLOR_PROPS) do
local ok, value=pcall(function()
return bodyColors[prop]
end)
if ok and value then
U.cacRainbowSaved[prop]=value
end
end
end
local baseHue=(os.clock() * 0.22) % 1
for i, prop in ipairs(BODY_COLOR_PROPS) do
local hue=(baseHue + (i - 1) * 0.11) % 1
local color=Color3.fromHSV(hue, 0.82, 1)
pcall(function()
bodyColors[prop]=color
end)
end
end
local function restoreAccessories()
for _, saved in pairs(U.cacAccessorySaved) do
if saved.part and saved.part.Parent then
if saved.mesh and saved.meshScale and saved.mesh.Parent then
pcall(function()
saved.mesh.Scale=saved.meshScale
end)
else
pcall(function()
saved.part.Size=saved.partSize
end)
end
end
end
U.cacAccessorySaved={}
U.cacAccessoryChar=nil
end
local function applyAccessories(character)
if U.cacAccessoryChar ~=character then
U.cacAccessoryChar=character
U.cacAccessorySaved={}
end
local factor=U.cacAccessoryScaleFactor
for _, child in ipairs(character:GetChildren()) do
if child:IsA("Accessory") then
local handle=child:FindFirstChild("Handle")
if handle and handle:IsA("BasePart") then
local saved=U.cacAccessorySaved[handle]
if not saved then
local mesh=handle:FindFirstChildOfClass("SpecialMesh")
saved={
part=handle,
partSize=handle.Size,
mesh=mesh,
meshScale=mesh and mesh.Scale or nil,
}
U.cacAccessorySaved[handle]=saved
end
if saved.mesh and saved.meshScale and saved.mesh.Parent then
local targetScale=saved.meshScale * factor
if (saved.mesh.Scale - targetScale).Magnitude > 0.0001 then
pcall(function()
saved.mesh.Scale=targetScale
end)
end
else
local targetSize=saved.partSize * factor
if (saved.part.Size - targetSize).Magnitude > 0.0001 then
pcall(function()
saved.part.Size=targetSize
end)
end
end
end
end
end
end
local function resolvePlayer(query)
query=(query or ""):match("^%s*(.-)%s*$")
if query=="" then
return nil, nil
end
local lower=query:lower()
for _, p in ipairs(Players:GetPlayers()) do
if p.Name:lower()==lower or p.DisplayName:lower()==lower then
return p, p.UserId
end
end
for _, p in ipairs(Players:GetPlayers()) do
if p.Name:lower():find(lower, 1, true) or p.DisplayName:lower():find(lower, 1, true) then
return p, p.UserId
end
end
local id=tonumber(query)
if id and id > 0 and id % 1==0 then
return nil, id
end
local ok, result=pcall(function()
return Players:GetUserIdFromNameAsync(query)
end)
if ok and type(result)=="number" then
return nil, result
end
return nil, nil
end
local function nearestPlayer()
local character=player.Character
local root=character and character:FindFirstChild("HumanoidRootPart")
if not root then
return nil
end
local best, bestDistance=nil, math.huge
for _, p in ipairs(Players:GetPlayers()) do
if p ~=player and p.Character then
local otherRoot=p.Character:FindFirstChild("HumanoidRootPart")
if otherRoot then
local distance=(otherRoot.Position - root.Position).Magnitude
if distance < bestDistance then
best=p
bestDistance=distance
end
end
end
end
return best
end
local function stealAvatar(target, userId)
if U.cacStealBusy then
U.notifyAction("CAC", "busy", false)
return
end
target=target or (userId and Players:GetPlayerByUserId(userId)) or nil
if target==player then
U.notifyAction("CAC", "pick another player", false)
return
end
if not target and not userId then
U.notifyAction("CAC", "player not found", false)
return
end
local resolvedId=userId or (target and target.UserId) or nil
local targetName=target and target.DisplayName or ("User " .. tostring(resolvedId))
U.cacStealBusy=true
if U.cacStatus then
U.cacStatus.Text="Stealing " .. targetName .. "..."
end
task.spawn(function()
local ok=pcall(function()
local desc, rigType=descriptionFor(target, resolvedId)
if not desc then
if U.cacStatus then
U.cacStatus.Text="Couldn't load " .. targetName
end
U.notifyAction("CAC", "couldn't load avatar", false)
return
end
local payload=buildWearPayload(desc, rigType)
local copied=false
local remote=findRemote(CATALOG_REMOTES)
if remote then
copied=pcall(function()
sendRemote(remote, { payload })
end)
end
if not copied then
local myHumanoid=humanoidFor(player)
if myHumanoid then
copied=pcall(function()
myHumanoid:ApplyDescription(desc)
end)
end
end
if copied then
local saveFailed=false
if U.cacAutoSaveOutfit then
saveFailed=not saveOutfit(target, resolvedId)
end
if U.cacAutoSaveOutfit and not saveFailed then
if U.cacStatus then
U.cacStatus.Text="Stole " .. targetName .. " + saved outfit"
end
else
if U.cacStatus then
U.cacStatus.Text="Stole " .. targetName
end
end
U.notifyAction("CAC", "stole " .. targetName, true)
if saveFailed then
U.notifyAction("Outfit", "save unavailable", false)
end
else
if U.cacStatus then
U.cacStatus.Text="Steal failed for " .. targetName
end
U.notifyAction("CAC", "steal failed", false)
end
end)
U.cacStealBusy=false
if not ok then
if U.cacStatus then
U.cacStatus.Text="Steal error"
end
U.notifyAction("CAC", "steal error", false)
end
end)
end
drawModuleBox(U.cacScroll, UDim2.fromOffset(12, 8), UDim2.new(1, -24, 0, 238))
label(U.cacScroll, "Steal Avatar", UDim2.fromOffset(220, 24), UDim2.fromOffset(24, 14), U.FONT_MEDIUM, 14, U.TITLE_TEXT)
label(U.cacScroll, "Server players", UDim2.fromOffset(210, 16), UDim2.fromOffset(24, 42), U.FONT, 11, U.LABEL_TEXT)
U.cacPlayerList=Instance.new("ScrollingFrame")
U.cacPlayerList.Name="CacPlayerList"
U.cacPlayerList.Position=UDim2.fromOffset(24, 60)
U.cacPlayerList.Size=UDim2.fromOffset(216, 174)
U.cacPlayerList.BackgroundColor3=U.PANEL
U.cacPlayerList.BackgroundTransparency=0
U.cacPlayerList.BorderSizePixel=0
U.cacPlayerList.CanvasSize=UDim2.new(0, 0, 0, 0)
U.cacPlayerList.AutomaticCanvasSize=Enum.AutomaticSize.Y
U.cacPlayerList.ScrollingDirection=Enum.ScrollingDirection.Y
U.cacPlayerList.ScrollBarThickness=2
U.cacPlayerList.ScrollBarImageColor3=Color3.fromRGB(70, 70, 70)
U.cacPlayerList.Parent=U.cacScroll
corner(U.cacPlayerList, 8)
hairline(U.cacPlayerList, 0.9)
local cacListPadding=Instance.new("UIPadding")
cacListPadding.PaddingTop=UDim.new(0, 4)
cacListPadding.PaddingBottom=UDim.new(0, 4)
cacListPadding.PaddingLeft=UDim.new(0, 4)
cacListPadding.PaddingRight=UDim.new(0, 4)
cacListPadding.Parent=U.cacPlayerList
local cacListLayout=Instance.new("UIListLayout")
cacListLayout.SortOrder=Enum.SortOrder.LayoutOrder
cacListLayout.Padding=UDim.new(0, 4)
cacListLayout.Parent=U.cacPlayerList
U.cacEmptyLabel=label(U.cacScroll, "No other players", UDim2.fromOffset(216, 174), UDim2.fromOffset(24, 60), U.FONT, 12, U.LABEL_TEXT, Enum.TextXAlignment.Center)
U.cacEmptyLabel.ZIndex=2
U.cacEmptyLabel.Visible=false
local rightX=252
local rightW=294
U.cacTargetBox=Instance.new("TextBox")
U.cacTargetBox.Name="CacTarget"
U.cacTargetBox.Position=UDim2.fromOffset(rightX, 60)
U.cacTargetBox.Size=UDim2.fromOffset(rightW, 34)
U.cacTargetBox.BackgroundColor3=U.CHIP
U.cacTargetBox.BorderSizePixel=0
U.cacTargetBox.Font=U.FONT
U.cacTargetBox.TextSize=13
U.cacTargetBox.TextColor3=U.TITLE_TEXT
U.cacTargetBox.PlaceholderText="Username or User ID"
U.cacTargetBox.PlaceholderColor3=Color3.fromRGB(120, 120, 120)
U.cacTargetBox.Text=""
U.cacTargetBox.ClearTextOnFocus=false
U.cacTargetBox.TextXAlignment=Enum.TextXAlignment.Left
U.cacTargetBox.TextYAlignment=Enum.TextYAlignment.Center
U.cacTargetBox.Parent=U.cacScroll
corner(U.cacTargetBox, 8)
hairline(U.cacTargetBox, 0.88)
local cacTargetPadding=Instance.new("UIPadding")
cacTargetPadding.PaddingLeft=UDim.new(0, 10)
cacTargetPadding.PaddingRight=UDim.new(0, 10)
cacTargetPadding.Parent=U.cacTargetBox
local function cacButton(text, x, y, width)
local button=control(U.cacScroll, width, y)
button.AnchorPoint=Vector2.new(0, 0)
button.Position=UDim2.fromOffset(x, y)
button.Size=UDim2.fromOffset(width, 30)
button.Text=text
return button
end
U.cacStealQueryButton=cacButton("Steal by Name / ID", rightX, 102, rightW)
U.cacStealSelectedButton=cacButton("Steal Selected", rightX, 138, 143)
U.cacStealNearestButton=cacButton("Steal Nearest", rightX + 151, 138, 143)
U.cacStatus=label(U.cacScroll, "Click a player or enter a name / ID.", UDim2.fromOffset(rightW, 52), UDim2.fromOffset(rightX, 174), U.FONT, 11, U.LABEL_TEXT)
U.cacStatus.TextWrapped=true
U.cacStatus.TextYAlignment=Enum.TextYAlignment.Top
local function stealByQuery()
local query=(U.cacTargetBox.Text or ""):match("^%s*(.-)%s*$")
if query=="" then
U.notifyAction("CAC", "enter a player", false)
return
end
local target, userId=resolvePlayer(query)
if not target and not userId then
U.cacStatus.Text="No match for \"" .. query .. "\""
U.notifyAction("CAC", "player not found", false)
return
end
stealAvatar(target, userId)
end
U.cacTargetBox.FocusLost:Connect(function(enterPressed)
if enterPressed then
stealByQuery()
end
end)
U.cacStealQueryButton.MouseButton1Click:Connect(stealByQuery)
U.cacStealSelectedButton.MouseButton1Click:Connect(function()
local target=U.selectedPlayer
if target and target.Parent then
stealAvatar(target, target.UserId)
else
U.notifyAction("CAC", "no troller target", false)
end
end)
U.cacStealNearestButton.MouseButton1Click:Connect(function()
local target=nearestPlayer()
if target then
stealAvatar(target, target.UserId)
else
U.notifyAction("CAC", "no nearby player", false)
end
end)
label(U.cacScroll, "Modules", UDim2.fromOffset(220, 20), UDim2.fromOffset(24, 252), U.FONT_MEDIUM, 13, U.LABEL_TEXT)
local function cacCenter(index)
return 300 + index * U.ROW_HEIGHT
end
local function cacToggle(index, title, onChange)
local center=cacCenter(index)
label(U.cacScroll, title, UDim2.fromOffset(300, U.CONTROL_HEIGHT), UDim2.fromOffset(20, center - U.CONTROL_HEIGHT / 2), U.FONT, 14, U.LABEL_TEXT)
return makeToggle(U.cacScroll, center, function(on)
onChange(on)
saveSettings()
U.notify(title, on)
end)
end
U.cacToggles.rainbow=cacToggle(0, "Rainbow Skin", function(on)
U.cacRainbowEnabled=on
if on then
local character=player.Character
if character then
applyRainbow(character)
end
else
restoreRainbow()
end
end)
U.cacToggles.accessory=cacToggle(1, "Accessory Scale", function(on)
U.cacAccessoryScaleEnabled=on
if on then
local character=player.Character
if character then
applyAccessories(character)
end
else
restoreAccessories()
end
end)
U.cacToggles.saveOutfit=cacToggle(2, "Save Stolen Outfit", function(on)
U.cacAutoSaveOutfit=on
end)
U.cacScaleBox=Instance.new("TextBox")
U.cacScaleBox.Name="AccessoryScaleBox"
U.cacScaleBox.AnchorPoint=Vector2.new(1, 0.5)
U.cacScaleBox.Position=UDim2.new(1, -72, 0, cacCenter(1))
U.cacScaleBox.Size=UDim2.fromOffset(48, 26)
U.cacScaleBox.BackgroundColor3=U.CHIP
U.cacScaleBox.BorderSizePixel=0
U.cacScaleBox.Font=U.FONT
U.cacScaleBox.TextSize=13
U.cacScaleBox.TextColor3=U.TITLE_TEXT
U.cacScaleBox.Text=tostring(U.cacAccessoryScaleFactor)
U.cacScaleBox.PlaceholderText="1.5"
U.cacScaleBox.ClearTextOnFocus=false
U.cacScaleBox.TextXAlignment=Enum.TextXAlignment.Center
U.cacScaleBox.Parent=U.cacScroll
corner(U.cacScaleBox, 7)
hairline(U.cacScaleBox, 0.88)
local cacScaleHover=nil
U.cacScaleBox.MouseEnter:Connect(function()
if cacScaleHover then
cacScaleHover:Cancel()
end
cacScaleHover=tween(U.cacScaleBox, 0.1, { BackgroundColor3=U.CHIP_HOVER })
cacScaleHover:Play()
end)
U.cacScaleBox.MouseLeave:Connect(function()
if cacScaleHover then
cacScaleHover:Cancel()
end
cacScaleHover=tween(U.cacScaleBox, 0.1, { BackgroundColor3=U.CHIP })
cacScaleHover:Play()
end)
U.cacScaleBox.FocusLost:Connect(function()
local value=tonumber(U.cacScaleBox.Text)
if value then
value=math.clamp(value, 0.5, 3)
U.cacAccessoryScaleFactor=math.floor(value * 100 + 0.5) / 100
end
U.cacScaleBox.Text=tostring(U.cacAccessoryScaleFactor)
saveSettings()
if U.cacAccessoryScaleEnabled then
local character=player.Character
if character then
applyAccessories(character)
end
end
end)
U.cacRefreshPlayerList=function()
if not U.cacPlayerList then
return
end
for _, child in ipairs(U.cacPlayerList:GetChildren()) do
if child:IsA("TextButton") then
child:Destroy()
end
end
local order=0
for _, p in ipairs(Players:GetPlayers()) do
if p ~=player then
order +=1
local entry=Instance.new("TextButton")
entry.Name=p.Name
entry.LayoutOrder=order
entry.Size=UDim2.new(1, 0, 0, 28)
entry.BackgroundColor3=U.CHIP
entry.BorderSizePixel=0
entry.AutoButtonColor=false
entry.Text=""
entry.Parent=U.cacPlayerList
corner(entry, 7)
hairline(entry, 0.88)
local nameLabel=label(entry, p.DisplayName, UDim2.new(1, -12, 1, 0), UDim2.fromOffset(6, 0), U.FONT, 11, U.LABEL_TEXT)
nameLabel.TextTruncate=Enum.TextTruncate.AtEnd
entry.MouseEnter:Connect(function()
entry.BackgroundColor3=U.CHIP_HOVER
end)
entry.MouseLeave:Connect(function()
entry.BackgroundColor3=U.CHIP
end)
entry.MouseButton1Click:Connect(function()
if p.Parent==nil then
return
end
stealAvatar(p, p.UserId)
end)
end
end
U.cacEmptyLabel.Visible=order==0
end
U.cacRefreshPlayerList()
Players.PlayerAdded:Connect(function()
task.defer(U.cacRefreshPlayerList)
end)
Players.PlayerRemoving:Connect(function()
task.defer(U.cacRefreshPlayerList)
end)
local lastAccessoryApply=0
RunService.Heartbeat:Connect(function()
local character=player.Character
if not character then
return
end
if U.cacRainbowEnabled then
applyRainbow(character)
end
if U.cacAccessoryScaleEnabled then
local now=os.clock()
if now - lastAccessoryApply >=0.2 then
lastAccessoryApply=now
applyAccessories(character)
end
end
end)
end
loadSettings()
U.setUIScaleSlider(U.uiScaleValue)
U.rebuildStandCommandList()
U.refreshStandUI()
U.applyAppearance=function(target)
local char=target or player.Character
if U.appearanceChar ~=char then
U.appearanceChar=char
U.appearanceSaved={}
U.korbloxPart=nil
end
for object, transparency in pairs(U.appearanceSaved) do
if object and object.Parent then
pcall(function()
object.Transparency=transparency
end)
end
end
U.appearanceSaved={}
if U.korbloxPart then
pcall(function()
U.korbloxPart:Destroy()
end)
U.korbloxPart=nil
end
if not char then
return
end
local staleLeg=char:FindFirstChild("AsterionKorbloxLeg")
if staleLeg then
staleLeg:Destroy()
end
if not U.korbloxEnabled and not U.headlessEnabled then
return
end
local function hide(object)
if not object then
return
end
if not (object:IsA("BasePart") or object:IsA("Decal") or object:IsA("Texture")) then
return
end
if U.appearanceSaved[object]==nil then
U.appearanceSaved[object]=object.Transparency
object.Transparency=1
end
end
if U.headlessEnabled then
local head=char:FindFirstChild("Head")
if head then
hide(head)
for _, descendant in ipairs(head:GetDescendants()) do
if descendant:IsA("Decal") or descendant:IsA("Texture") then
hide(descendant)
end
end
end
end
if U.korbloxEnabled then
local upper=char:FindFirstChild("RightUpperLeg")
local rightLeg=char:FindFirstChild("Right Leg")
local anchor=nil
local isR15=false
if upper and upper:IsA("BasePart") then
anchor=upper
isR15=true
hide(char:FindFirstChild("RightUpperLeg"))
hide(char:FindFirstChild("RightLowerLeg"))
hide(char:FindFirstChild("RightFoot"))
elseif rightLeg and rightLeg:IsA("BasePart") then
anchor=rightLeg
hide(rightLeg)
end
if anchor then
local humanoid=char:FindFirstChildOfClass("Humanoid")
local heightScale=1
local heightValue=humanoid and humanoid:FindFirstChild("BodyHeightScale")
if heightValue then
local ok, value=pcall(function()
return heightValue.Value
end)
if ok and type(value)=="number" then
heightScale=math.max(value, 0.1)
end
end
local offset=isR15 and CFrame.new(0, -0.66 * heightScale, 0) or CFrame.new(0, 0, 0)
local bone=Instance.new("Part")
bone.Name="AsterionKorbloxLeg"
bone.Size=Vector3.new(1, 2, 1)
bone.CanCollide=false
bone.CanTouch=false
bone.CanQuery=false
bone.Massless=true
bone.Transparency=0
bone.CFrame=anchor.CFrame * offset
local mesh=Instance.new("SpecialMesh")
mesh.MeshType=Enum.MeshType.FileMesh
mesh.MeshId="rbxassetid://101851696"
mesh.TextureId="rbxassetid://101851254"
mesh.Scale=Vector3.one * heightScale
mesh.Parent=bone
local weld=Instance.new("Weld")
weld.Part0=anchor
weld.Part1=bone
weld.C0=offset
weld.Parent=bone
bone.Parent=char
U.korbloxPart=bone
end
end
end
U.clickTpToggle.set(U.clickTpEnabled, true)
U.antiFlingGlobalToggle.set(U.antiFlingGlobalEnabled, true)
U.noclipGlobalToggle.set(U.noclipEnabled, true)
U.antiRagdollGlobalToggle.set(U.antiRagdollEnabled, true)
U.selfFlingToggle.set(U.selfFlingEnabled, true)
U.speedBoostToggle.set(U.speedBoostEnabled, true)
U.speedBoostBox.Text=tostring(U.speedBoostValue)
U.chamsToggle.set(U.chamsEnabled, true)
U.chamsOutlineToggle.set(U.chamsOutline, true)
U.chamsTransparencyBox.Text=tostring(U.chamsTransparency)
U.antiPullToggle.set(U.antiPullEnabled, true)
U.nametagsToggle.set(U.nametagsEnabled, true)
U.nametagsUsernameToggle.set(U.nametagsUseUsername, true)
U.nametagsSizeBox.Text=tostring(U.nametagsSize)
U.nametagsRangeBox.Text=tostring(U.nametagsRange)
U.aimlockToggle.set(U.aimlockEnabled, true)
U.aimlockCircleToggle.set(U.aimlockCircle, true)
U.aimlockStickyToggle.set(U.aimlockSticky, true)
U.aimlockPartButton.Text=U.aimlockPartLabel(U.aimlockPart)
U.triggerbotToggle.set(U.triggerbotEnabled, true)
U.triggerbotTeamToggle.set(U.triggerbotTeamCheck, true)
U.triggerbotVisibleToggle.set(U.triggerbotVisible, true)
U.triggerbotDelayBox.Text=tostring(U.triggerbotDelay)
U.bindsHudToggle.set(U.bindsHudEnabled, true)
U.fpsToggle.set(U.fpsCounterEnabled, true)
U.fpsGui.Enabled=U.fpsCounterEnabled
U.fpsSpoofToggle.set(U.fpsSpoofEnabled, true)
U.fpsSpoofAmountBox.Text=tostring(U.fpsSpoofAmount)
U.deviceSpoofButton.Text=U.deviceSpoofGetLabel(U.deviceSpoofProfile)
U.korbloxToggle.set(U.korbloxEnabled, true)
U.headlessToggle.set(U.headlessEnabled, true)
U.noFogToggle.set(U.noFogEnabled, true)
U.fullbrightToggle.set(U.fullbrightEnabled, true)
U.applyLightingOverrides()
U.applyAppearance()
U.forceJumpToggle.set(U.forceJumpEnabled, true)
U.aimlockFovBox.Text=tostring(U.aimlockFov)
U.aimlockSmoothBox.Text=tostring(U.aimlockSmooth)
if U.inChickenGame then
U.chickenToggles.autoEggs.set(U.autoEggsEnabled, true)
end
if U.inPilgrammedGame then
U.pilgrammedToggles.autoParry.set(U.autoParryEnabled, true)
U.pilgrammedToggles.autoAttack.set(U.autoAttackEnabled, true)
U.pilgrammedToggles.autoHeavy.set(U.autoHeavyEnabled, true)
U.pilgrammedToggles.autoRoll.set(U.autoRollEnabled, true)
U.pilgrammedToggles.gunAutoFire.set(U.gunAutoFireEnabled, true)
U.pilgrammedToggles.autoLoot.set(U.autoLootEnabled, true)
U.pilgrammedToggles.autoHeal.set(U.autoHealEnabled, true)
U.pilgrammedToggles.autoDeposit.set(U.autoDepositEnabled, true)
U.pilgrammedToggles.overtick.set(U.overtickEnabled, true)
U.pilgrammedToggles.godMode.set(U.pilgGodModeEnabled, true)
end
if U.inCacGame then
U.cacToggles.rainbow.set(U.cacRainbowEnabled, true)
U.cacToggles.accessory.set(U.cacAccessoryScaleEnabled, true)
U.cacToggles.saveOutfit.set(U.cacAutoSaveOutfit, true)
U.cacScaleBox.Text=tostring(U.cacAccessoryScaleFactor)
end
if U.inFlingGame then
U.ftapToggles.superThrow.set(U.superThrowEnabled, true)
U.ftapToggles.antiGrab.set(U.antiGrabEnabled, true)
U.ftapToggles.antiFling.set(U.antiFlingEnabled, true)
U.ftapToggles.antiRagdoll.set(U.antiRagdollEnabled, true)
U.ftapToggles.thirdPerson.set(U.thirdPersonEnabled, true)
U.ftapStrengthBox.Text=tostring(U.throwStrength)
if U.thirdPersonEnabled then
setThirdPerson(true)
end
end
U.trollerCardX=148
U.trollerCardWidth=U.MAIN_WIDTH - U.trollerCardX - 12
U.trollerPanelHeight=U.MAIN_HEIGHT - 56 - 68 - 12
U.listFrame=Instance.new("ScrollingFrame")
U.listFrame.Name="PlayerList"
U.listFrame.Position=UDim2.fromOffset(12, 68)
U.listFrame.Size=UDim2.fromOffset(128, U.trollerPanelHeight)
U.listFrame.BackgroundTransparency=1
U.listFrame.BorderSizePixel=0
U.listFrame.ScrollBarThickness=3
U.listFrame.ScrollBarImageColor3=Color3.fromRGB(120, 120, 120)
U.listFrame.CanvasSize=UDim2.new()
U.listFrame.AutomaticCanvasSize=Enum.AutomaticSize.Y
U.listFrame.Parent=U.trollerTab
U.listLayout=Instance.new("UIListLayout")
U.listLayout.Padding=UDim.new(0, 6)
U.listLayout.SortOrder=Enum.SortOrder.LayoutOrder
U.listLayout.Parent=U.listFrame
U.placeholder=label(U.trollerTab, "Select a player", UDim2.fromOffset(U.trollerCardWidth, 24), UDim2.fromOffset(U.trollerCardX, 68 + U.trollerPanelHeight / 2 - 12), U.FONT, 13, U.LABEL_TEXT, Enum.TextXAlignment.Center)
U.card=Instance.new("Frame")
U.card.Name="PlayerCard"
U.card.Position=UDim2.fromOffset(U.trollerCardX, 68)
U.card.Size=UDim2.fromOffset(U.trollerCardWidth, U.trollerPanelHeight)
U.card.BackgroundColor3=U.CHIP
U.card.BorderSizePixel=0
U.card.Visible=false
U.card.Parent=U.trollerTab
corner(U.card, 10)
hairline(U.card, 0.88)
U.cardDisplay=label(U.card, "", UDim2.fromOffset(U.trollerCardWidth - 24, 18), UDim2.fromOffset(12, 8), U.FONT_MEDIUM, 14, U.TITLE_TEXT)
U.cardDisplay.TextTruncate=Enum.TextTruncate.AtEnd
U.cardUser=label(U.card, "", UDim2.fromOffset(U.trollerCardWidth - 24, 14), UDim2.fromOffset(12, 26), U.FONT, 11, U.LABEL_TEXT)
U.cardUser.TextTruncate=Enum.TextTruncate.AtEnd
U.healthTrack=Instance.new("Frame")
U.healthTrack.Name="HealthTrack"
U.healthTrack.Position=UDim2.fromOffset(12, 44)
U.healthTrack.Size=UDim2.fromOffset(U.trollerCardWidth - 24, 16)
U.healthTrack.BackgroundColor3=U.TRACK_OFF
U.healthTrack.BorderSizePixel=0
U.healthTrack.ClipsDescendants=true
U.healthTrack.Parent=U.card
corner(U.healthTrack, 8)
U.healthFill=Instance.new("Frame")
U.healthFill.Name="HealthFill"
U.healthFill.Size=UDim2.fromScale(1, 1)
U.healthFill.BackgroundColor3=Color3.fromRGB(96, 200, 110)
U.healthFill.BorderSizePixel=0
U.healthFill.Parent=U.healthTrack
corner(U.healthFill, 8)
U.healthText=label(U.healthTrack, "", UDim2.fromScale(1, 1), UDim2.fromOffset(0, 0), U.FONT_BOLD, 11, Color3.fromRGB(255, 255, 255), Enum.TextXAlignment.Center)
U.healthText.TextStrokeTransparency=0.35
U.avatarView=Instance.new("ViewportFrame")
U.avatarView.Name="AvatarView"
U.avatarView.Position=UDim2.fromOffset(12, 68)
U.avatarView.Size=UDim2.fromOffset(108, 160)
U.avatarView.BackgroundColor3=Color3.fromRGB(24, 24, 24)
U.avatarView.BorderSizePixel=0
U.avatarView.Ambient=Color3.fromRGB(180, 180, 180)
U.avatarView.LightColor=Color3.fromRGB(255, 255, 255)
U.avatarView.Parent=U.card
corner(U.avatarView, 8)
hairline(U.avatarView, 0.9)
U.viewCam=Instance.new("Camera")
U.viewCam.FieldOfView=40
U.viewCam.CameraType=Enum.CameraType.Scriptable
U.viewCam.Parent=U.avatarView
U.avatarView.CurrentCamera=U.viewCam
U.avatarWorld=Instance.new("WorldModel")
U.avatarWorld.Name="AvatarWorld"
U.avatarWorld.Parent=U.avatarView
U.trollerButtonWidth=U.trollerCardWidth - 168
U.buttonView=control(U.card, U.trollerButtonWidth, 64)
U.buttonView.Text="View"
U.buttonTeleport=control(U.card, U.trollerButtonWidth, 98)
U.buttonTeleport.Text="Teleport"
U.buttonFling=control(U.card, U.trollerButtonWidth, 132)
U.buttonFling.Text="Fling"
U.buttonOrbit=control(U.card, U.trollerButtonWidth, 166)
U.buttonOrbit.Text="Orbit"
U.buttonStand=control(U.card, U.trollerButtonWidth, 200)
U.buttonStand.Text="Stand"
U.cardDisplay.Size=UDim2.fromOffset(U.trollerCardWidth - 60, 18)
U.cardUser.Size=UDim2.fromOffset(U.trollerCardWidth - 60, 14)
U.orbitSpeed=100
U.orbitDistance=10
U.orbitHeight=4
U.orbitPanelOpen=false
U.orbitSettingsPanel=Instance.new("Frame")
U.orbitSettingsPanel.Name="OrbitSettingsPanel"
U.orbitSettingsPanel.Position=UDim2.fromOffset(0, 0)
U.orbitSettingsPanel.Size=UDim2.fromScale(1, 1)
U.orbitSettingsPanel.BackgroundColor3=U.PANEL
U.orbitSettingsPanel.BorderSizePixel=0
U.orbitSettingsPanel.Visible=false
U.orbitSettingsPanel.Active=true
U.orbitSettingsPanel.Parent=U.card
corner(U.orbitSettingsPanel, 10)
hairline(U.orbitSettingsPanel, 0.9)
label(U.orbitSettingsPanel, "Orbit Settings", UDim2.fromOffset(U.trollerCardWidth - 32, 20), UDim2.fromOffset(16, 12), U.FONT_MEDIUM, 14, U.TITLE_TEXT)
U.orbitSliderDrag=nil
local function makeOrbitSlider(y, title, minV, maxV, suffix, initial, apply)
local valueLabel=label(U.orbitSettingsPanel, "", UDim2.fromOffset(90, 16), UDim2.fromOffset(U.trollerCardWidth - 106, y + 2), U.FONT, 12, U.LABEL_TEXT, Enum.TextXAlignment.Right)
label(U.orbitSettingsPanel, title, UDim2.fromOffset(150, 20), UDim2.fromOffset(16, y), U.FONT, 14, U.LABEL_TEXT)
local track=Instance.new("Frame")
track.Name=title .. "Track"
track.Position=UDim2.fromOffset(16, y + 26)
track.Size=UDim2.fromOffset(U.trollerCardWidth - 32, 6)
track.BackgroundColor3=U.TRACK_OFF
track.BorderSizePixel=0
track.Active=true
track.Parent=U.orbitSettingsPanel
corner(track, 3)
local fill=Instance.new("Frame")
fill.Name="Fill"
fill.Size=UDim2.fromScale(0, 1)
fill.BackgroundColor3=U.TITLE_TEXT
fill.BorderSizePixel=0
fill.Parent=track
corner(fill, 3)
local knob=Instance.new("Frame")
knob.Name="Knob"
knob.AnchorPoint=Vector2.new(0.5, 0.5)
knob.Size=UDim2.fromOffset(12, 12)
knob.BackgroundColor3=U.TITLE_TEXT
knob.BorderSizePixel=0
knob.Parent=track
corner(knob, 6)
local function setValue(v)
v=math.clamp(v, minV, maxV)
local t=(v - minV) / (maxV - minV)
fill.Size=UDim2.fromScale(t, 1)
knob.Position=UDim2.fromScale(t, 0.5)
valueLabel.Text=tostring(math.floor(v + 0.5)) .. suffix
apply(v)
end
track.InputBegan:Connect(function(input)
if input.UserInputType ~=Enum.UserInputType.MouseButton1 and input.UserInputType ~=Enum.UserInputType.Touch then
return
end
U.orbitSliderDrag=track
local function update(posX)
local t=math.clamp((posX - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), 0, 1)
setValue(minV + (maxV - minV) * t)
end
update(input.Position.X)
local moveConn
moveConn=UserInputService.InputChanged:Connect(function(moveInput)
if U.orbitSliderDrag ~=track then
if moveConn then moveConn:Disconnect() end
return
end
if moveInput.UserInputType==Enum.UserInputType.MouseMovement or moveInput.UserInputType==Enum.UserInputType.Touch then
update(moveInput.Position.X)
end
end)
end)
UserInputService.InputEnded:Connect(function(input)
if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
U.orbitSliderDrag=nil
end
end)
setValue(initial)
return setValue
end
U.setOrbitSpeed=makeOrbitSlider(46, "Speed", 100, 2500, " deg/s", U.orbitSpeed, function(v) U.orbitSpeed=v end)
U.setOrbitDistance=makeOrbitSlider(100, "Distance", 3, 30, " studs", U.orbitDistance, function(v) U.orbitDistance=v end)
U.setOrbitHeight=makeOrbitSlider(154, "Height", -10, 20, " studs", U.orbitHeight, function(v) U.orbitHeight=v end)
U.orbitCog=makeCog(U.card, "OrbitCog")
U.orbitCog.Position=UDim2.new(1, -20 - U.trollerButtonWidth - 4, 0, 178)
U.orbitCog.ZIndex=50
U.orbitCog:FindFirstChild("CogIcon").ZIndex=51
U.orbitPanelClose=Instance.new("TextButton")
U.orbitPanelClose.Name="Close"
U.orbitPanelClose.AnchorPoint=Vector2.new(1, 0)
U.orbitPanelClose.Position=UDim2.new(1, -12, 0, 10)
U.orbitPanelClose.Size=UDim2.fromOffset(22, 22)
U.orbitPanelClose.BackgroundColor3=U.CHIP
U.orbitPanelClose.BorderSizePixel=0
U.orbitPanelClose.AutoButtonColor=false
U.orbitPanelClose.Font=U.FONT
U.orbitPanelClose.TextSize=12
U.orbitPanelClose.TextColor3=U.TITLE_TEXT
U.orbitPanelClose.Text="X"
U.orbitPanelClose.Parent=U.orbitSettingsPanel
corner(U.orbitPanelClose, 6)
hairline(U.orbitPanelClose, 0.88)
U.setOrbitPanelOpen=function(open)
U.orbitPanelOpen=open
U.orbitSettingsPanel.Visible=open
U.orbitCog.Visible=not open
end
U.orbitCog.MouseButton1Click:Connect(function()
U.setOrbitPanelOpen(true)
end)
U.orbitPanelClose.MouseButton1Click:Connect(function()
U.setOrbitPanelOpen(false)
end)
U.selectedPlayer=nil
U.listButtons={}
U.lastAvatarCharacter=nil
local function refreshViewButton()
if U.trollerViewTarget and U.trollerViewTarget==U.selectedPlayer then
U.buttonView.Text="Stop"
else
U.buttonView.Text="View"
end
end
U.trollerZoom=7
U.stopTrollerView=function()
if U.trollerViewTarget then
U.trollerViewTarget=nil
pcall(function()
RunService:UnbindFromRenderStep("AsterionTrollerView")
end)
end
refreshViewButton()
end
local function startTrollerView(target)
if U.trollerViewTarget then
pcall(function()
RunService:UnbindFromRenderStep("AsterionTrollerView")
end)
end
U.trollerViewTarget=target
U.trollerZoom=7
RunService:BindToRenderStep("AsterionTrollerView", Enum.RenderPriority.Camera.Value + 1, function()
local camera=workspace.CurrentCamera
local character=U.trollerViewTarget and U.trollerViewTarget.Character
local head=character and (character:FindFirstChild("Head") or character:FindFirstChild("HumanoidRootPart"))
if not camera or not head then
return
end
local viewport=camera.ViewportSize
local mouse=UserInputService:GetMouseLocation()
local dx=math.clamp((mouse.X - viewport.X / 2) / math.max(viewport.X / 2, 1), -1, 1)
local dy=math.clamp((mouse.Y - viewport.Y / 2) / math.max(viewport.Y / 2, 1), -1, 1)
local yaw=dx * math.rad(180)
local pitch=-dy * math.rad(80)
local focus=head.Position + Vector3.new(0, 0.5, 0)
local rotation=CFrame.Angles(0, yaw, 0) * CFrame.Angles(pitch, 0, 0)
local offset=rotation:VectorToWorldSpace(Vector3.new(0, 0, U.trollerZoom))
camera.CFrame=CFrame.lookAt(focus + offset, focus)
end)
refreshViewButton()
end
UserInputService.InputChanged:Connect(function(input)
if not U.trollerViewTarget then
return
end
if input.UserInputType==Enum.UserInputType.MouseWheel then
U.trollerZoom=math.clamp(U.trollerZoom - input.Position.Z * 1.5, 2, 40)
end
end)
local function readCustomHealth(target, character, humanoid)
local function num(v)
if type(v)=="number" then
return v
end
return nil
end
local health=nil
local maxHealth=nil
for _, obj in ipairs({character, humanoid, target}) do
if obj then
for _, key in ipairs({"Health", "health", "HP", "hp"}) do
local ok, v=pcall(function()
return obj:GetAttribute(key)
end)
if ok and num(v) then
health=v
end
end
for _, key in ipairs({"MaxHealth", "maxhealth", "MaxHP", "maxhp"}) do
local ok, v=pcall(function()
return obj:GetAttribute(key)
end)
if ok and num(v) then
maxHealth=v
end
end
end
end
if character then
for _, d in ipairs(character:GetDescendants()) do
if d:IsA("ValueBase") then
local n=d.Name:lower()
if n:find("maxhealth") or n:find("maxhp") then
if not maxHealth then
maxHealth=num(d.Value)
end
elseif n=="health" or n=="hp" or n=="healthvalue" then
if health==nil then
health=num(d.Value)
end
end
end
end
end
return health, maxHealth
end
local function updateHealth()
local target=U.selectedPlayer
local character=target and target.Character
local humanoid=character and character:FindFirstChildOfClass("Humanoid")
local health=humanoid and humanoid.Health or 0
local maxHealth=humanoid and humanoid.MaxHealth or 100
local customHealth, customMax=readCustomHealth(target, character, humanoid)
if customHealth then
health=customHealth
maxHealth=customMax or maxHealth
end
if maxHealth <=0 then
maxHealth=100
end
if humanoid and humanoid.Health <=0 and not customHealth then
health=0
end
health=math.clamp(health, 0, maxHealth)
local ratio=math.clamp(health / maxHealth, 0, 1)
U.healthFill.Size=UDim2.fromScale(ratio, 1)
local color=Color3.fromRGB(96, 200, 110)
if ratio <=0.25 then
color=Color3.fromRGB(220, 80, 80)
elseif ratio <=0.5 then
color=Color3.fromRGB(225, 170, 70)
end
U.healthFill.BackgroundColor3=color
if U.healthText then
U.healthText.Text=tostring(math.max(math.floor(health + 0.5), 0))
end
end
local function clearAvatar()
for _, child in ipairs(U.avatarWorld:GetChildren()) do
child:Destroy()
end
end
local function buildAvatar(target)
clearAvatar()
U.lastAvatarCharacter=target.Character
local character=target.Character
local clone=nil
if character then
local ok, result=pcall(function()
return character:Clone()
end)
if ok and result then
clone=result
end
end
if not clone then
local ok, result=pcall(function()
return Players:GetCharacterAppearanceAsync(target.UserId)
end)
if ok and result then
clone=result
end
end
if not clone then
return
end
for _, d in ipairs(clone:GetDescendants()) do
if d:IsA("BasePart") then
d.Anchored=true
d.CanCollide=false
d.CanQuery=false
d.CanTouch=false
d.LocalTransparencyModifier=0
d.Massless=true
elseif d:IsA("LuaSourceContainer") then
d:Destroy()
elseif d:IsA("Humanoid") then
d.DisplayDistanceType=Enum.HumanoidDisplayDistanceType.None
end
end
local firstPart=nil
for _, d in ipairs(clone:GetDescendants()) do
if d:IsA("BasePart") then
firstPart=d
break
end
end
local rootForPivot=clone:FindFirstChild("HumanoidRootPart") or clone:FindFirstChild("Head")
clone.PrimaryPart=rootForPivot or firstPart
clone.Parent=U.avatarWorld
local minPoint=nil
local maxPoint=nil
for _, d in ipairs(clone:GetDescendants()) do
if d:IsA("BasePart") then
local cf=d.CFrame
local half=d.Size / 2
for _, sx in ipairs({-1, 1}) do
for _, sy in ipairs({-1, 1}) do
for _, sz in ipairs({-1, 1}) do
local p=cf:PointToWorldSpace(Vector3.new(half.X * sx, half.Y * sy, half.Z * sz))
if not minPoint then
minPoint=p
maxPoint=p
else
minPoint=Vector3.new(math.min(minPoint.X, p.X), math.min(minPoint.Y, p.Y), math.min(minPoint.Z, p.Z))
maxPoint=Vector3.new(math.max(maxPoint.X, p.X), math.max(maxPoint.Y, p.Y), math.max(maxPoint.Z, p.Z))
end
end
end
end
end
end
if not minPoint or not maxPoint then
return
end
local center=(minPoint + maxPoint) / 2
local boxSize=maxPoint - minPoint
local rootPart=clone:FindFirstChild("HumanoidRootPart") or clone:FindFirstChild("Head")
local facing=Vector3.new(0, 0, -1)
if rootPart then
local look=rootPart.CFrame.LookVector
facing=Vector3.new(look.X, 0, look.Z)
if facing.Magnitude < 0.001 then
facing=Vector3.new(0, 0, -1)
else
facing=facing.Unit
end
end
local aspect=U.avatarView.AbsoluteSize.X / math.max(U.avatarView.AbsoluteSize.Y, 1)
if aspect <=0 then
aspect=108 / 160
end
local tanHalf=math.tan(math.rad(U.viewCam.FieldOfView / 2))
local distH=(boxSize.Y / 2) / tanHalf
local distW=(math.max(boxSize.X, boxSize.Z) / 2) / (tanHalf * math.max(aspect, 0.1))
local dist=math.max(distH, distW) * 1.15 + 0.5
U.viewCam.CFrame=CFrame.lookAt(center + facing * dist, center)
end
local function selectPlayer(target)
if U.selectedPlayer ~=target then
U.standModeWanted=false
U.stopTrollerView()
if U.stopOrbit then
U.stopOrbit()
end
if U.stopStand then
U.stopStand()
end
if U.stopVanish then
U.stopVanish()
end
if U.stopFVanish then
U.stopFVanish()
end
if U.stopWGoto then
U.stopWGoto()
end
if U.stopFloat then
U.stopFloat()
end
if U.stopAnnoy then
U.stopAnnoy()
end
if U.stopFollow then
U.stopFollow()
end
if U.stopFling then
U.stopFling()
end
end
U.selectedPlayer=target
U.placeholder.Visible=false
U.card.Visible=true
U.cardDisplay.Text=target.DisplayName
U.cardUser.Text="@" .. target.Name
updateHealth()
buildAvatar(target)
refreshViewButton()
for p, b in pairs(U.listButtons) do
b.BackgroundColor3=p==target and U.CHIP_ON or U.CHIP
end
end
local function clearSelection()
U.standModeWanted=false
U.stopTrollerView()
if U.stopOrbit then
U.stopOrbit()
end
if U.stopStand then
U.stopStand()
end
if U.stopVanish then
U.stopVanish()
end
if U.stopFVanish then
U.stopFVanish()
end
if U.stopWGoto then
U.stopWGoto()
end
if U.stopFloat then
U.stopFloat()
end
if U.stopAnnoy then
U.stopAnnoy()
end
if U.stopFollow then
U.stopFollow()
end
if U.stopFling then
U.stopFling()
end
U.selectedPlayer=nil
U.lastAvatarCharacter=nil
U.card.Visible=false
U.placeholder.Visible=true
clearAvatar()
end
local function refreshPlayerList()
for _, child in ipairs(U.listFrame:GetChildren()) do
if child:IsA("TextButton") then
child:Destroy()
end
end
U.listButtons={}
local order=0
local query=(U.trollerSearchQuery or ""):lower()
for _, p in ipairs(Players:GetPlayers()) do
if p ~=player then
local matches=query=="" or p.DisplayName:lower():find(query, 1, true) ~=nil or p.Name:lower():find(query, 1, true) ~=nil
if matches then
order +=1
local entry=Instance.new("TextButton")
entry.Name=p.Name
entry.LayoutOrder=order
entry.Size=UDim2.new(1, -4, 0, 30)
entry.BackgroundColor3=p==U.selectedPlayer and U.CHIP_ON or U.CHIP
entry.BorderSizePixel=0
entry.AutoButtonColor=false
entry.Text=""
entry.Parent=U.listFrame
corner(entry, 7)
hairline(entry, 0.88)
local nameLabel=label(entry, p.DisplayName, UDim2.new(1, -16, 1, 0), UDim2.fromOffset(8, 0), U.FONT, 12, U.LABEL_TEXT)
nameLabel.TextTruncate=Enum.TextTruncate.AtEnd
U.listButtons[p]=entry
entry.MouseEnter:Connect(function()
if U.selectedPlayer ~=p then
entry.BackgroundColor3=U.CHIP_HOVER
end
end)
entry.MouseLeave:Connect(function()
entry.BackgroundColor3=U.selectedPlayer==p and U.CHIP_ON or U.CHIP
end)
entry.MouseButton1Click:Connect(function()
if p.Parent==nil then
return
end
selectPlayer(p)
end)
end
end
end
if U.selectedPlayer and U.selectedPlayer.Parent==nil then
clearSelection()
end
end
U.trollerSearchBox=Instance.new("TextBox")
U.trollerSearchBox.Name="PlayerSearch"
U.trollerSearchBox.Position=UDim2.fromOffset(12, 18)
U.trollerSearchBox.Size=UDim2.fromOffset(248, 32)
U.trollerSearchBox.BackgroundColor3=U.CHIP
U.trollerSearchBox.BorderSizePixel=0
U.trollerSearchBox.Font=U.FONT
U.trollerSearchBox.TextSize=13
U.trollerSearchBox.TextColor3=U.TITLE_TEXT
U.trollerSearchBox.PlaceholderText="Search players"
U.trollerSearchBox.PlaceholderColor3=Color3.fromRGB(120, 120, 120)
U.trollerSearchBox.Text=""
U.trollerSearchBox.ClearTextOnFocus=false
U.trollerSearchBox.TextXAlignment=Enum.TextXAlignment.Left
U.trollerSearchBox.TextYAlignment=Enum.TextYAlignment.Center
U.trollerSearchBox.Parent=U.trollerTab
corner(U.trollerSearchBox, 8)
hairline(U.trollerSearchBox, 0.88)
local searchPadding=Instance.new("UIPadding")
searchPadding.PaddingLeft=UDim.new(0, 10)
searchPadding.PaddingRight=UDim.new(0, 10)
searchPadding.Parent=U.trollerSearchBox
drawModuleBox(U.trollerTab, UDim2.fromOffset(264, 12), UDim2.fromOffset(U.MAIN_WIDTH - 276, 40))
label(U.trollerTab, "Click Target", UDim2.fromOffset(112, 32), UDim2.fromOffset(274, 18), U.FONT, 14, U.LABEL_TEXT, Enum.TextXAlignment.Right)
U.clickTargetToggle=makeToggle(U.trollerTab, 34, function(on)
U.clickTargetEnabled=on
saveSettings()
U.notify("Click Target", on)
end)
U.clickTargetToggle.set(U.clickTargetEnabled, true)
U.trollerSearchBox:GetPropertyChangedSignal("Text"):Connect(function()
U.trollerSearchQuery=U.trollerSearchBox.Text
refreshPlayerList()
end)
U.flingActive=false
U.flingRoot=nil
U.flingWasAnchored=false
U.flingHome=nil
U.flingCleanup=nil
local function stopFling()
U.flingActive=false
if U.flingCleanup then
local cleanup=U.flingCleanup
U.flingCleanup=nil
cleanup()
end
U.antiFlingLastPos=nil
U.buttonFling.Text="Fling"
end
U.stopFling=stopFling
local function flingTarget(target)
if not target or target==player or target.Parent==nil then
return
end
local myChar=player.Character
local myHumanoid=myChar and myChar:FindFirstChildOfClass("Humanoid")
local myRoot=myHumanoid and myHumanoid.RootPart
if not myRoot and myChar then
myRoot=myChar:FindFirstChild("HumanoidRootPart")
end
local targetChar=target.Character
local targetHumanoid=targetChar and targetChar:FindFirstChildOfClass("Humanoid")
local targetPart=targetHumanoid and targetHumanoid.RootPart
if not targetPart and targetChar then
targetPart=targetChar:FindFirstChild("HumanoidRootPart") or targetChar:FindFirstChild("Head") or targetChar:FindFirstChildWhichIsA("BasePart")
end
if not myRoot or not myHumanoid or not targetPart then
return
end
if targetHumanoid and targetHumanoid.Health <=0 then
return
end
stopFling()
if U.stopStand then
U.stopStand()
end
if U.stopVanish then
U.stopVanish()
end
if U.stopFVanish then
U.stopFVanish()
end
if U.stopWGoto then
U.stopWGoto()
end
if U.stopFloat then
U.stopFloat()
end
if U.stopAnnoy then
U.stopAnnoy()
end
if U.stopFollow then
U.stopFollow()
end
if U.stopOrbit then
U.stopOrbit()
end
U.setOrbitPanelOpen(false)
local oldCFrame=myRoot.CFrame
local oldDestroyHeight=workspace.FallenPartsDestroyHeight
local camera=workspace.CurrentCamera
local oldSubject=camera and camera.CameraSubject
local oldAnchored=myRoot.Anchored
local pin=nil
pcall(function()
pin=Instance.new("BodyVelocity")
pin.Name="AsterionFlingPin"
pin.MaxForce=Vector3.new(9e9, 9e9, 9e9)
pin.Velocity=Vector3.zero
pin.Parent=myRoot
end)
local seatedWasEnabled=nil
pcall(function()
seatedWasEnabled=myHumanoid:GetStateEnabled(Enum.HumanoidStateType.Seated)
myHumanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, false)
end)
pcall(function()
workspace.FallenPartsDestroyHeight=0 / 0
end)
if camera then
pcall(function()
camera.CameraSubject=targetHumanoid or targetChar
end)
end
myRoot.Anchored=false
myRoot.AssemblyLinearVelocity=Vector3.zero
myRoot.AssemblyAngularVelocity=Vector3.zero
U.flingActive=true
U.flingRoot=myRoot
U.flingHome=oldCFrame
U.flingWasAnchored=oldAnchored
local linear=9e7
local angular=9e8
local function cleanup()
pcall(function()
if pin then
pin:Destroy()
end
end)
if seatedWasEnabled ~=nil then
pcall(function()
myHumanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, seatedWasEnabled)
end)
end
pcall(function()
workspace.FallenPartsDestroyHeight=oldDestroyHeight
end)
if camera then
pcall(function()
camera.CameraSubject=oldSubject or myHumanoid
end)
end
if myRoot and myRoot.Parent then
pcall(function()
myRoot.Anchored=oldAnchored
end)
pcall(function()
myRoot.CFrame=oldCFrame
end)
pcall(function()
myHumanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
end)
myRoot.AssemblyLinearVelocity=Vector3.zero
myRoot.AssemblyAngularVelocity=Vector3.zero
end
U.flingRoot=nil
U.flingHome=nil
U.flingCleanup=nil
U.flingActive=false
U.antiFlingLastPos=nil
U.buttonFling.Text="Fling"
end
U.flingCleanup=cleanup
U.buttonFling.Text="Stop Fling"
local function place(offset, rotation)
local cframe=CFrame.new(targetPart.Position) * offset * rotation
myRoot.CFrame=cframe
if myChar.PivotTo then
pcall(function()
myChar:PivotTo(cframe)
end)
end
myRoot.AssemblyLinearVelocity=Vector3.new(linear, linear * 10, linear)
myRoot.AssemblyAngularVelocity=Vector3.new(angular, angular, angular)
end
task.spawn(function()
local finish=os.clock() + 0.9
local angle=0
while U.flingActive and os.clock() < finish do
local currentChar=target.Character
local currentRoot=currentChar and currentChar:FindFirstChild("HumanoidRootPart")
if not currentRoot or myRoot.Parent==nil or target.Parent==nil or myHumanoid.Health <=0 then
break
end
targetPart=currentRoot
angle +=100
for _=1, 3 do
if not U.flingActive then
break
end
place(CFrame.new(0, 1.5, 0), CFrame.Angles(math.rad(angle), 0, 0))
task.wait()
if not U.flingActive then
break
end
place(CFrame.new(0, -1.5, 0), CFrame.Angles(0, 0, 0))
task.wait()
end
end
if U.flingCleanup then
local cleanup=U.flingCleanup
U.flingCleanup=nil
cleanup()
if U.resumeStandMode then
U.resumeStandMode()
end
end
end)
end
U.orbitConnection=nil
U.orbitRoot=nil
U.orbitHome=nil
U.orbitWasAnchored=false
U.orbitAngle=0
local function stopOrbit()
U.setOrbitPanelOpen(false)
if U.orbitConnection then
U.orbitConnection:Disconnect()
U.orbitConnection=nil
end
if U.orbitRoot and U.orbitRoot.Parent then
U.orbitRoot.Anchored=U.orbitWasAnchored
if U.orbitHome then
U.orbitRoot.CFrame=U.orbitHome
end
U.orbitRoot.AssemblyLinearVelocity=Vector3.zero
U.orbitRoot.AssemblyAngularVelocity=Vector3.zero
end
U.orbitRoot=nil
U.orbitHome=nil
U.buttonOrbit.Text="Orbit"
end
U.stopOrbit=stopOrbit
local function startOrbit(target)
if not target or target==player or target.Parent==nil then
return
end
local myChar=player.Character
local myRoot=myChar and myChar:FindFirstChild("HumanoidRootPart")
if not myRoot then
return
end
stopFling()
stopOrbit()
if U.stopStand then
U.stopStand()
end
if U.stopVanish then
U.stopVanish()
end
if U.stopFVanish then
U.stopFVanish()
end
if U.stopWGoto then
U.stopWGoto()
end
if U.stopFloat then
U.stopFloat()
end
if U.stopAnnoy then
U.stopAnnoy()
end
if U.stopFollow then
U.stopFollow()
end
U.setOrbitPanelOpen(false)
U.orbitRoot=myRoot
U.orbitHome=myRoot.CFrame
U.orbitWasAnchored=myRoot.Anchored
myRoot.Anchored=true
myRoot.AssemblyLinearVelocity=Vector3.zero
myRoot.AssemblyAngularVelocity=Vector3.zero
U.orbitAngle=0
local last=os.clock()
U.orbitConnection=RunService.Heartbeat:Connect(function()
if myRoot.Parent==nil or target.Parent==nil then
stopOrbit()
if U.resumeStandMode then
U.resumeStandMode()
end
return
end
local character=target.Character
local currentTarget=character and character:FindFirstChild("HumanoidRootPart")
if not currentTarget then
last=os.clock()
return
end
local now=os.clock()
local dt=math.clamp(now - last, 0, 0.1)
last=now
U.orbitAngle +=math.rad(U.orbitSpeed) * dt
local center=currentTarget.Position
local offset=Vector3.new(math.cos(U.orbitAngle) * U.orbitDistance, U.orbitHeight, math.sin(U.orbitAngle) * U.orbitDistance)
myRoot.CFrame=CFrame.lookAt(center + offset, center)
end)
U.buttonOrbit.Text="Stop Orbiting"
end
U.standConnection=nil
U.standRoot=nil
U.standHome=nil
U.standPlatform=nil
U.standWasAnchored=false
local function stopStand()
if U.standConnection then
U.standConnection:Disconnect()
U.standConnection=nil
end
if U.standPlatform then
pcall(function()
U.standPlatform:Destroy()
end)
U.standPlatform=nil
end
if U.standRoot and U.standRoot.Parent then
U.standRoot.Anchored=U.standWasAnchored
if U.standHome then
U.standRoot.CFrame=U.standHome
end
U.standRoot.AssemblyLinearVelocity=Vector3.zero
U.standRoot.AssemblyAngularVelocity=Vector3.zero
end
U.standRoot=nil
U.standHome=nil
U.buttonStand.Text="Stand"
end
U.stopStand=stopStand
local function startStand(target, floorMode)
if not target or target==player or target.Parent==nil then
return
end
local onFloor=floorMode==true
U.standBaseMode=onFloor and "fsummon" or "summon"
U.standModeWanted=true
U.standTarget=target
local myChar=player.Character
local myRoot=myChar and myChar:FindFirstChild("HumanoidRootPart")
if not myRoot then
return
end
stopFling()
stopOrbit()
stopStand()
if U.stopVanish then
U.stopVanish()
end
if U.stopFVanish then
U.stopFVanish()
end
if U.stopWGoto then
U.stopWGoto()
end
if U.stopFloat then
U.stopFloat()
end
if U.stopAnnoy then
U.stopAnnoy()
end
if U.stopFollow then
U.stopFollow()
end
U.setOrbitPanelOpen(false)
U.standRoot=myRoot
U.standHome=myRoot.CFrame
U.standWasAnchored=myRoot.Anchored
U.standPlatform=nil
if not onFloor then
local platform=Instance.new("Part")
platform.Name="AsterionStandPlatform"
platform.Size=Vector3.new(6, 1, 6)
platform.Anchored=true
platform.CanCollide=true
platform.CanTouch=false
platform.CanQuery=false
platform.Transparency=1
platform.Massless=true
platform.TopSurface=Enum.SurfaceType.Smooth
platform.BottomSurface=Enum.SurfaceType.Smooth
platform.CFrame=CFrame.new(myRoot.Position.X, myRoot.Position.Y - 3, myRoot.Position.Z)
platform.Parent=workspace
U.standPlatform=platform
end
myRoot.Anchored=false
myRoot.AssemblyLinearVelocity=Vector3.zero
myRoot.AssemblyAngularVelocity=Vector3.zero
local lastCFrame=myRoot.CFrame
local function follow()
if myRoot.Parent==nil or target.Parent==nil then
stopStand()
return false
end
local character=target.Character
local currentTarget=character and character:FindFirstChild("HumanoidRootPart")
if not currentTarget then
myRoot.CFrame=lastCFrame * CFrame.Angles(0, U.spinAngle, 0)
myRoot.AssemblyLinearVelocity=Vector3.zero
myRoot.AssemblyAngularVelocity=Vector3.zero
return true
end
local nextCFrame=currentTarget.CFrame * CFrame.new(-2.5, onFloor and 0 or 3, 4)
myRoot.CFrame=nextCFrame * CFrame.Angles(0, U.spinAngle, 0)
lastCFrame=nextCFrame
myRoot.AssemblyLinearVelocity=Vector3.zero
myRoot.AssemblyAngularVelocity=Vector3.zero
local hum=myChar:FindFirstChildOfClass("Humanoid")
if hum and hum:GetState()==Enum.HumanoidStateType.Freefall then
hum:ChangeState(Enum.HumanoidStateType.Running)
end
local lowest=nil
for _, name in ipairs({ "LeftFoot", "RightFoot", "Left Leg", "Right Leg" }) do
local part=myChar:FindFirstChild(name)
if part and part:IsA("BasePart") then
local bottom=part.Position.Y - part.Size.Y * 0.5
if not lowest or bottom < lowest then
lowest=bottom
end
end
end
if not lowest then
lowest=myRoot.Position.Y - 3
end
local activePlatform=U.standPlatform
if activePlatform and activePlatform.Parent then
activePlatform.CFrame=CFrame.new(myRoot.Position.X, lowest - 0.48, myRoot.Position.Z)
end
return true
end
follow()
U.standConnection=RunService.Heartbeat:Connect(function()
follow()
end)
U.buttonStand.Text="Unstand"
end
U.vanishConnection=nil
U.vanishRoot=nil
U.vanishHome=nil
U.vanishWasAnchored=false
local function stopVanish()
if U.vanishConnection then
U.vanishConnection:Disconnect()
U.vanishConnection=nil
end
if U.vanishRoot and U.vanishRoot.Parent then
U.vanishRoot.Anchored=U.vanishWasAnchored
if U.vanishHome then
U.vanishRoot.CFrame=U.vanishHome
end
U.vanishRoot.AssemblyLinearVelocity=Vector3.zero
U.vanishRoot.AssemblyAngularVelocity=Vector3.zero
end
U.vanishRoot=nil
U.vanishHome=nil
end
U.stopVanish=stopVanish
local function startVanish(target)
if not target or target==player or target.Parent==nil then
return
end
U.standBaseMode="vanish"
U.standModeWanted=true
U.standTarget=target
local myChar=player.Character
local myRoot=myChar and myChar:FindFirstChild("HumanoidRootPart")
if not myRoot then
return
end
stopFling()
stopOrbit()
stopStand()
stopVanish()
if U.stopFVanish then
U.stopFVanish()
end
if U.stopWGoto then
U.stopWGoto()
end
if U.stopFloat then
U.stopFloat()
end
if U.stopAnnoy then
U.stopAnnoy()
end
if U.stopFollow then
U.stopFollow()
end
U.setOrbitPanelOpen(false)
U.vanishRoot=myRoot
U.vanishHome=myRoot.CFrame
U.vanishWasAnchored=myRoot.Anchored
myRoot.Anchored=false
myRoot.AssemblyLinearVelocity=Vector3.zero
myRoot.AssemblyAngularVelocity=Vector3.zero
local myHumanoid=myChar:FindFirstChildOfClass("Humanoid")
local lastCFrame=myRoot.CFrame
local function follow()
if myRoot.Parent==nil or target.Parent==nil then
stopVanish()
return false
end
local character=target.Character
local currentTarget=character and character:FindFirstChild("HumanoidRootPart")
if not currentTarget then
myRoot.CFrame=lastCFrame * CFrame.Angles(0, U.spinAngle, 0)
myRoot.AssemblyLinearVelocity=Vector3.zero
myRoot.AssemblyAngularVelocity=Vector3.zero
return true
end
local targetPosition=currentTarget.Position
local nextCFrame=CFrame.new(targetPosition.X, targetPosition.Y - 20, targetPosition.Z) * currentTarget.CFrame.Rotation
myRoot.CFrame=nextCFrame * CFrame.Angles(0, U.spinAngle, 0)
lastCFrame=nextCFrame
myRoot.AssemblyLinearVelocity=Vector3.zero
myRoot.AssemblyAngularVelocity=Vector3.zero
if myHumanoid and myHumanoid:GetState()==Enum.HumanoidStateType.Freefall then
myHumanoid:ChangeState(Enum.HumanoidStateType.Running)
end
return true
end
follow()
U.vanishConnection=RunService.Heartbeat:Connect(function()
follow()
end)
end
U.fvanishConnection=nil
U.fvanishRoot=nil
U.fvanishHome=nil
U.fvanishWasAnchored=false
local function stopFVanish()
if U.fvanishConnection then
U.fvanishConnection:Disconnect()
U.fvanishConnection=nil
end
if U.fvanishRoot and U.fvanishRoot.Parent then
U.fvanishRoot.Anchored=U.fvanishWasAnchored
if U.fvanishHome then
U.fvanishRoot.CFrame=U.fvanishHome
end
U.fvanishRoot.AssemblyLinearVelocity=Vector3.zero
U.fvanishRoot.AssemblyAngularVelocity=Vector3.zero
end
U.fvanishRoot=nil
U.fvanishHome=nil
end
U.stopFVanish=stopFVanish
local function startFVanish(target)
if not target or target==player or target.Parent==nil then
return
end
U.standBaseMode="fvanish"
U.standModeWanted=true
U.standTarget=target
local myChar=player.Character
local myRoot=myChar and myChar:FindFirstChild("HumanoidRootPart")
if not myRoot then
return
end
stopFling()
stopOrbit()
stopStand()
stopVanish()
stopFVanish()
if U.stopWGoto then
U.stopWGoto()
end
if U.stopFloat then
U.stopFloat()
end
if U.stopAnnoy then
U.stopAnnoy()
end
if U.stopFollow then
U.stopFollow()
end
U.setOrbitPanelOpen(false)
U.fvanishRoot=myRoot
U.fvanishHome=myRoot.CFrame
U.fvanishWasAnchored=myRoot.Anchored
myRoot.Anchored=false
myRoot.AssemblyLinearVelocity=Vector3.zero
myRoot.AssemblyAngularVelocity=Vector3.zero
local myHumanoid=myChar:FindFirstChildOfClass("Humanoid")
local lastCFrame=myRoot.CFrame
local function follow()
if myRoot.Parent==nil or target.Parent==nil then
stopFVanish()
return false
end
local character=target.Character
local currentTarget=character and character:FindFirstChild("HumanoidRootPart")
if not currentTarget then
myRoot.CFrame=lastCFrame * CFrame.Angles(0, U.spinAngle, 0)
myRoot.AssemblyLinearVelocity=Vector3.zero
myRoot.AssemblyAngularVelocity=Vector3.zero
return true
end
local targetPosition=currentTarget.Position
local nextCFrame=CFrame.new(targetPosition.X, targetPosition.Y + 2000, targetPosition.Z) * currentTarget.CFrame.Rotation
myRoot.CFrame=nextCFrame * CFrame.Angles(0, U.spinAngle, 0)
lastCFrame=nextCFrame
myRoot.AssemblyLinearVelocity=Vector3.zero
myRoot.AssemblyAngularVelocity=Vector3.zero
if myHumanoid and myHumanoid:GetState()==Enum.HumanoidStateType.Freefall then
myHumanoid:ChangeState(Enum.HumanoidStateType.Running)
end
return true
end
follow()
U.fvanishConnection=RunService.Heartbeat:Connect(function()
follow()
end)
end
U.floatConnection=nil
U.floatRoot=nil
U.floatHome=nil
U.floatWasAnchored=false
U.floatHumanoid=nil
U.floatSavedAutoRotate=nil
U.floatSpeed=4
U.floatResumeStand=false
U.floatResumeMode=nil
U.floatLiftTarget=nil
U.floatBaseX=0
U.floatBaseZ=0
U.floatY=0
U.floatRotation=CFrame.new().Rotation
U.floatLastTime=0
local FLOAT_START_OFFSET=5
local function currentStandBaseState()
local wanted=U.standModeWanted==true
if U.floatConnection and U.floatResumeStand then
wanted=true
end
if U.annoyConnection and U.annoyResumeStand then
wanted=true
end
if U.followConnection then
wanted=true
end
return wanted, U.standBaseMode or "summon"
end
U.currentStandBaseState=currentStandBaseState
local function stopFloat()
if U.floatConnection then
U.floatConnection:Disconnect()
U.floatConnection=nil
end
if U.floatRoot and U.floatRoot.Parent then
U.floatRoot.Anchored=U.floatWasAnchored
if U.floatHome then
U.floatRoot.CFrame=U.floatHome
end
U.floatRoot.AssemblyLinearVelocity=Vector3.zero
U.floatRoot.AssemblyAngularVelocity=Vector3.zero
end
local humanoid=U.floatHumanoid
if humanoid and humanoid.Parent and U.floatSavedAutoRotate ~=nil then
pcall(function()
humanoid.AutoRotate=U.floatSavedAutoRotate
end)
end
U.floatRoot=nil
U.floatHome=nil
U.floatHumanoid=nil
U.floatSavedAutoRotate=nil
U.floatResumeStand=false
U.floatResumeMode=nil
U.floatLiftTarget=nil
end
U.stopFloat=stopFloat
local function startFloat(target)
if not target or target==player or target.Parent==nil then
return
end
local myChar=player.Character
local myRoot=myChar and myChar:FindFirstChild("HumanoidRootPart")
if not myRoot then
return
end
local resumeStand, resumeMode=currentStandBaseState()
if U.flyEnabled then
stopFly()
end
stopFling()
stopOrbit()
stopStand()
stopVanish()
stopFVanish()
if U.stopWGoto then
U.stopWGoto()
end
stopFloat()
if U.stopAnnoy then
U.stopAnnoy()
end
if U.stopFollow then
U.stopFollow()
end
U.floatResumeStand=resumeStand
U.floatResumeMode=resumeMode
U.floatLiftTarget=nil
U.standModeWanted=false
U.setOrbitPanelOpen(false)
U.floatRoot=myRoot
U.floatHome=myRoot.CFrame
U.floatWasAnchored=myRoot.Anchored
local humanoid=myChar:FindFirstChildOfClass("Humanoid")
U.floatHumanoid=humanoid
if humanoid then
U.floatSavedAutoRotate=humanoid.AutoRotate
pcall(function()
humanoid.AutoRotate=false
end)
end
myRoot.Anchored=false
myRoot.AssemblyLinearVelocity=Vector3.zero
myRoot.AssemblyAngularVelocity=Vector3.zero
local height=nil
local lastTime=os.clock()
local activeTargetRoot=nil
local lastCFrame=myRoot.CFrame
local function bindRoot(character, root)
local oldHumanoid=U.floatHumanoid
if oldHumanoid and oldHumanoid.Parent and U.floatSavedAutoRotate ~=nil then
pcall(function()
oldHumanoid.AutoRotate=U.floatSavedAutoRotate
end)
end
U.floatRoot=root
U.floatHome=root.CFrame
U.floatWasAnchored=root.Anchored
local humanoid=character:FindFirstChildOfClass("Humanoid")
U.floatHumanoid=humanoid
if humanoid then
U.floatSavedAutoRotate=humanoid.AutoRotate
pcall(function()
humanoid.AutoRotate=false
end)
else
U.floatSavedAutoRotate=nil
end
root.Anchored=false
root.AssemblyLinearVelocity=Vector3.zero
root.AssemblyAngularVelocity=Vector3.zero
lastCFrame=root.CFrame
activeTargetRoot=nil
height=nil
lastTime=os.clock()
end
local function follow()
local myCharacter=player.Character
local myRoot=myCharacter and myCharacter:FindFirstChild("HumanoidRootPart")
if not myRoot then
lastTime=os.clock()
return true
end
if myRoot ~=U.floatRoot then
bindRoot(myCharacter, myRoot)
end
local now=os.clock()
if target.Parent==nil then
lastTime=now
myRoot.CFrame=lastCFrame
myRoot.AssemblyLinearVelocity=Vector3.zero
myRoot.AssemblyAngularVelocity=Vector3.zero
return true
end
local character=target.Character
local currentTarget=character and character:FindFirstChild("HumanoidRootPart")
if not currentTarget then
lastTime=now
myRoot.CFrame=lastCFrame
myRoot.AssemblyLinearVelocity=Vector3.zero
myRoot.AssemblyAngularVelocity=Vector3.zero
return true
end
if currentTarget ~=activeTargetRoot then
activeTargetRoot=currentTarget
height=currentTarget.Position.Y - FLOAT_START_OFFSET
lastTime=now
end
local dt=now - lastTime
lastTime=now
if dt < 0 then
dt=0
elseif dt > 0.1 then
dt=0.1
end
height=height + dt * U.floatSpeed
local targetPosition=currentTarget.Position
local targetLook=currentTarget.CFrame.LookVector
local flatLook=Vector3.new(targetLook.X, 0, targetLook.Z)
if flatLook.Magnitude < 0.001 then
flatLook=Vector3.new(0, 0, -1)
else
flatLook=flatLook.Unit
end
local floorRotation=CFrame.lookAt(Vector3.zero, flatLook) * CFrame.Angles(math.rad(90), 0, 0)
local nextCFrame=CFrame.new(targetPosition.X, height, targetPosition.Z) * floorRotation
myRoot.CFrame=nextCFrame
lastCFrame=nextCFrame
myRoot.AssemblyLinearVelocity=Vector3.zero
myRoot.AssemblyAngularVelocity=Vector3.zero
return true
end
U.floatConnection=RunService.Heartbeat:Connect(function()
follow()
end)
follow()
end
local function connectFloatStep(step)
local liftConnection=nil
if RunService.BindToRenderStep and Enum and Enum.RenderPriority and Enum.RenderPriority.Last then
local bound=pcall(function()
RunService:BindToRenderStep("AsterionFloatLift", Enum.RenderPriority.Last.Value, step)
end)
if bound then
liftConnection={Disconnect=function()
if RunService.UnbindFromRenderStep then
pcall(function()
RunService:UnbindFromRenderStep("AsterionFloatLift")
end)
end
end}
end
end
if not liftConnection then
local liftEvent=RunService.RenderStepped or RunService.Heartbeat
liftConnection=liftEvent:Connect(step)
end
return liftConnection
end
local function startFloatLift(target)
if not target or target.Parent==nil then
return false
end
local character=target.Character
local humanoid=character and character:FindFirstChildOfClass("Humanoid")
local root=character and (character:FindFirstChild("HumanoidRootPart") or (humanoid and humanoid.RootPart) or character.PrimaryPart)
if not character or not root or not humanoid or humanoid.Health<=0 then
return false
end
if target==player and U.stopAllStandTasks then
U.stopAllStandTasks()
else
stopFloat()
end
if U.skyStop then
pcall(U.skyStop,false)
end
U.floatResumeStand=false
U.floatResumeMode=nil
U.floatLiftTarget=target
U.floatRoot=root
U.floatHome=root.CFrame
U.floatWasAnchored=root.Anchored
U.floatHumanoid=humanoid
U.floatSavedAutoRotate=humanoid.AutoRotate
pcall(function()
humanoid.AutoRotate=false
end)
U.floatBaseX=root.Position.X
U.floatBaseZ=root.Position.Z
U.floatY=root.Position.Y
U.floatRotation=root.CFrame.Rotation
U.floatLastTime=os.clock()
root.Anchored=false
root.AssemblyLinearVelocity=Vector3.zero
root.AssemblyAngularVelocity=Vector3.zero
local function bindRoot(newCharacter, newRoot, newHumanoid, now)
local oldHumanoid=U.floatHumanoid
if oldHumanoid and oldHumanoid.Parent and U.floatSavedAutoRotate ~=nil then
pcall(function()
oldHumanoid.AutoRotate=U.floatSavedAutoRotate
end)
end
U.floatRoot=newRoot
U.floatHome=newRoot.CFrame
U.floatWasAnchored=newRoot.Anchored
U.floatHumanoid=newHumanoid
U.floatSavedAutoRotate=newHumanoid.AutoRotate
pcall(function()
newHumanoid.AutoRotate=false
end)
U.floatBaseX=newRoot.Position.X
U.floatBaseZ=newRoot.Position.Z
U.floatY=newRoot.Position.Y
U.floatRotation=newRoot.CFrame.Rotation
U.floatLastTime=now
newRoot.Anchored=false
newRoot.AssemblyLinearVelocity=Vector3.zero
newRoot.AssemblyAngularVelocity=Vector3.zero
end
local function stepLift()
if not U.floatConnection then
return
end
local currentTarget=U.floatLiftTarget
if not currentTarget or currentTarget.Parent==nil then
stopFloat()
return
end
local currentCharacter=currentTarget.Character
local currentHumanoid=currentCharacter and currentCharacter:FindFirstChildOfClass("Humanoid")
local currentRoot=currentCharacter and (currentCharacter:FindFirstChild("HumanoidRootPart") or (currentHumanoid and currentHumanoid.RootPart) or currentCharacter.PrimaryPart)
if not currentCharacter or not currentRoot or not currentHumanoid or currentHumanoid.Health<=0 then
stopFloat()
U.notify("Float","Ended")
return
end
local now=os.clock()
if currentRoot~=U.floatRoot then
bindRoot(currentCharacter, currentRoot, currentHumanoid, now)
now=os.clock()
end
local dt=now - (U.floatLastTime or now)
U.floatLastTime=now
if dt < 0 then
dt=0
elseif dt > 0.1 then
dt=0.1
end
U.floatY=(U.floatY or currentRoot.Position.Y) + dt * U.floatSpeed
local liftCFrame=CFrame.new(U.floatBaseX, U.floatY, U.floatBaseZ) * U.floatRotation
currentRoot.Anchored=false
currentRoot.CFrame=liftCFrame
if currentCharacter.PivotTo then
pcall(function()
currentCharacter:PivotTo(liftCFrame)
end)
end
currentRoot.AssemblyLinearVelocity=Vector3.zero
currentRoot.AssemblyAngularVelocity=Vector3.zero
end
U.floatConnection=connectFloatStep(stepLift)
if not U.floatConnection then
stopFloat()
return false
end
stepLift()
return U.floatConnection~=nil
end
U.annoyConnection=nil
U.annoyRoot=nil
U.annoyHumanoid=nil
U.annoySavedAutoRotate=nil
U.annoyWasAnchored=false
U.annoyTarget=nil
U.annoyResumeStand=false
U.annoyResumeMode=nil
U.annoyExact=false
local function stopAnnoy()
if U.annoyConnection then
U.annoyConnection:Disconnect()
U.annoyConnection=nil
end
if U.annoyRoot and U.annoyRoot.Parent then
U.annoyRoot.Anchored=U.annoyWasAnchored
U.annoyRoot.AssemblyLinearVelocity=Vector3.zero
U.annoyRoot.AssemblyAngularVelocity=Vector3.zero
end
local humanoid=U.annoyHumanoid
if humanoid and humanoid.Parent and U.annoySavedAutoRotate ~=nil then
pcall(function()
humanoid.AutoRotate=U.annoySavedAutoRotate
end)
end
U.annoyRoot=nil
U.annoyHumanoid=nil
U.annoySavedAutoRotate=nil
U.annoyWasAnchored=false
U.annoyTarget=nil
U.annoyResumeStand=false
U.annoyResumeMode=nil
U.annoyExact=false
end
U.stopAnnoy=stopAnnoy
local function startAnnoy(target, exact, savedResumeStand, savedResumeMode)
if not target or target==player or target.Parent==nil then
return false
end
local myChar=player.Character
local myRoot=myChar and myChar:FindFirstChild("HumanoidRootPart")
local myHumanoid=myChar and myChar:FindFirstChildOfClass("Humanoid")
if not myRoot or not myHumanoid then
return false
end
local resumeStand, resumeMode
if savedResumeStand ~=nil then
resumeStand=savedResumeStand
resumeMode=savedResumeMode
else
resumeStand, resumeMode=currentStandBaseState()
end
if U.flyEnabled then
stopFly()
end
stopFling()
stopOrbit()
stopStand()
stopVanish()
stopFVanish()
if U.stopWGoto then
U.stopWGoto()
end
stopFloat()
stopAnnoy()
if U.stopFollow then
U.stopFollow()
end
U.annoyResumeStand=resumeStand
U.annoyResumeMode=resumeMode
U.annoyExact=exact==true
U.standModeWanted=false
U.setOrbitPanelOpen(false)
U.annoyRoot=myRoot
U.annoyHumanoid=myHumanoid
U.annoyTarget=target
U.annoySavedAutoRotate=myHumanoid.AutoRotate
pcall(function()
myHumanoid.AutoRotate=false
end)
U.annoyWasAnchored=myRoot.Anchored
myRoot.Anchored=false
myRoot.AssemblyLinearVelocity=Vector3.zero
myRoot.AssemblyAngularVelocity=Vector3.zero
local connection=nil
local function step()
if U.annoyConnection ~=connection then
return
end
local character=player.Character
local root=character and character:FindFirstChild("HumanoidRootPart")
local humanoid=character and character:FindFirstChildOfClass("Humanoid")
if not root or not humanoid then
return
end
if root ~=U.annoyRoot then
local oldHumanoid=U.annoyHumanoid
if oldHumanoid and oldHumanoid.Parent and U.annoySavedAutoRotate ~=nil then
pcall(function()
oldHumanoid.AutoRotate=U.annoySavedAutoRotate
end)
end
U.annoyRoot=root
U.annoyHumanoid=humanoid
U.annoySavedAutoRotate=humanoid.AutoRotate
U.annoyWasAnchored=root.Anchored
pcall(function()
humanoid.AutoRotate=false
end)
root.Anchored=false
end
if target.Parent==nil then
return
end
local targetChar=target.Character
local targetRoot=targetChar and targetChar:FindFirstChild("HumanoidRootPart")
if not targetRoot then
return
end
if U.annoyExact then
root.CFrame=targetRoot.CFrame
root.AssemblyLinearVelocity=Vector3.zero
root.AssemblyAngularVelocity=Vector3.zero
return
end
local targetPos=targetRoot.Position
local flatLook=targetRoot.CFrame.LookVector
flatLook=Vector3.new(flatLook.X, 0, flatLook.Z)
if flatLook.Magnitude < 0.001 then
flatLook=Vector3.new(0, 0, -1)
else
flatLook=flatLook.Unit
end
local standPos=targetPos + flatLook * 3
local stareAt=targetPos + Vector3.new(0, 1.5, 0)
local head=targetChar:FindFirstChild("Head")
if head and head:IsA("BasePart") then
stareAt=head.Position
end
root.CFrame=CFrame.lookAt(standPos, stareAt)
root.AssemblyLinearVelocity=Vector3.zero
root.AssemblyAngularVelocity=Vector3.zero
end
connection=RunService.Heartbeat:Connect(function()
step()
end)
U.annoyConnection=connection
step()
return true
end
U.startAnnoy=startAnnoy
U.followConnection=nil
U.followRoot=nil
U.followHumanoid=nil
U.followSavedSpeed=nil
U.followHome=nil
U.followWasAnchored=false
U.followTarget=nil
U.followSavedAutoRotate=nil
U.followWalkSpeed=50
U.followLeftOffset=2.5
local function stopFollow()
if U.followConnection then
U.followConnection:Disconnect()
U.followConnection=nil
end
local humanoid=U.followHumanoid
if humanoid then
if humanoid.Parent then
pcall(function()
humanoid:Move(Vector3.zero, false)
end)
if U.followSavedSpeed ~=nil then
pcall(function()
humanoid.WalkSpeed=U.followSavedSpeed
end)
end
if U.followSavedAutoRotate ~=nil then
pcall(function()
humanoid.AutoRotate=U.followSavedAutoRotate
end)
end
end
end
if U.followRoot and U.followRoot.Parent then
U.followRoot.Anchored=U.followWasAnchored
if U.followHome then
U.followRoot.CFrame=U.followHome
end
U.followRoot.AssemblyLinearVelocity=Vector3.zero
U.followRoot.AssemblyAngularVelocity=Vector3.zero
end
U.followRoot=nil
U.followHumanoid=nil
U.followSavedSpeed=nil
U.followHome=nil
U.followWasAnchored=false
U.followTarget=nil
U.followSavedAutoRotate=nil
end
U.stopFollow=stopFollow
local function startFollow(target)
if not target or target==player or target.Parent==nil then
return false
end
if U.followConnection then
return true
end
local myChar=player.Character
local myRoot=myChar and myChar:FindFirstChild("HumanoidRootPart")
local myHumanoid=myChar and myChar:FindFirstChildOfClass("Humanoid")
if not myRoot or not myHumanoid or myHumanoid.Health<=0 then
return false
end
stopFling()
stopOrbit()
stopStand()
stopVanish()
stopFVanish()
if U.stopWGoto then
U.stopWGoto()
end
stopFloat()
stopAnnoy()
myChar=player.Character
myRoot=myChar and myChar:FindFirstChild("HumanoidRootPart")
myHumanoid=myChar and myChar:FindFirstChildOfClass("Humanoid")
if not myRoot or not myHumanoid or myHumanoid.Health<=0 then
return false
end
U.standBaseMode="follow"
U.standModeWanted=true
U.standTarget=target
U.followRoot=myRoot
U.followHumanoid=myHumanoid
U.followSavedSpeed=myHumanoid.WalkSpeed
U.followHome=myRoot.CFrame
U.followWasAnchored=myRoot.Anchored
U.followSavedAutoRotate=myHumanoid.AutoRotate
U.followTarget=target
myRoot.Anchored=false
myRoot.AssemblyLinearVelocity=Vector3.zero
myRoot.AssemblyAngularVelocity=Vector3.zero
pcall(function()
myHumanoid.WalkSpeed=U.followWalkSpeed or 50
myHumanoid.AutoRotate=false
end)
local connection=nil
local lastTime=os.clock()
local function step()
if U.followConnection ~=connection then
return
end
local character=player.Character
local root=character and character:FindFirstChild("HumanoidRootPart")
local humanoid=character and character:FindFirstChildOfClass("Humanoid")
if not root or not humanoid or humanoid.Health<=0 or target.Parent==nil then
stopFollow()
return
end
local targetChar=target.Character
local targetRoot=targetChar and targetChar:FindFirstChild("HumanoidRootPart")
if not targetRoot then
return
end
local speed=U.followWalkSpeed or 50
if humanoid.WalkSpeed ~=speed then
pcall(function()
humanoid.WalkSpeed=speed
end)
end
local now=os.clock()
local dt=now-lastTime
lastTime=now
if dt<0 then
dt=0
elseif dt>0.1 then
dt=0.1
end
local look=targetRoot.CFrame.LookVector
local flatLook=Vector3.new(look.X, 0, look.Z)
if flatLook.Magnitude<0.001 then
flatLook=Vector3.new(0, 0, -1)
else
flatLook=flatLook.Unit
end
local left=Vector3.new(flatLook.Z,0,-flatLook.X)
local goal=targetRoot.CFrame.Position-flatLook*4+left*(U.followLeftOffset or 2.5)
local position=root.CFrame.Position
local offset=goal-position
local distance=offset.Magnitude
if distance>0.001 and dt>0 then
position=position+offset.Unit*math.min(distance, speed*dt)
end
root.CFrame=CFrame.lookAt(position, position+flatLook) * CFrame.Angles(0, U.spinAngle or 0, 0)
root.AssemblyLinearVelocity=Vector3.zero
root.AssemblyAngularVelocity=Vector3.zero
end
connection=RunService.Heartbeat:Connect(function()
step()
end)
U.followConnection=connection
step()
return true
end
U.startFollow=startFollow
U.buttonStand.MouseButton1Click:Connect(function()
if U.standConnection then
U.standModeWanted=false
stopStand()
return
end
if U.selectedPlayer then
startStand(U.selectedPlayer)
end
end)
U.buttonFling.MouseButton1Click:Connect(function()
if U.flingActive or U.flingRoot then
stopFling()
if U.resumeStandMode then
U.resumeStandMode()
end
return
end
if U.selectedPlayer then
stopOrbit()
flingTarget(U.selectedPlayer)
end
end)
U.buttonOrbit.MouseButton1Click:Connect(function()
if U.orbitConnection then
stopOrbit()
if U.resumeStandMode then
U.resumeStandMode()
end
return
end
if U.selectedPlayer then
startOrbit(U.selectedPlayer)
end
end)
U.buttonView.MouseButton1Click:Connect(function()
if not U.selectedPlayer then
return
end
if U.trollerViewTarget==U.selectedPlayer then
U.stopTrollerView()
else
startTrollerView(U.selectedPlayer)
end
end)
U.buttonTeleport.MouseButton1Click:Connect(function()
if not U.selectedPlayer then
return
end
local myChar=player.Character
local myRoot=myChar and myChar:FindFirstChild("HumanoidRootPart")
local targetChar=U.selectedPlayer.Character
local targetRoot=targetChar and (targetChar:FindFirstChild("HumanoidRootPart") or targetChar:FindFirstChild("Head"))
if myRoot and targetRoot then
myRoot.CFrame=targetRoot.CFrame * CFrame.new(0, 0, 4)
myRoot.AssemblyLinearVelocity=Vector3.zero
U.antiFlingLastPos=nil
end
end)
Players.PlayerAdded:Connect(function()
task.defer(refreshPlayerList)
end)
Players.PlayerRemoving:Connect(function(leaving)
if U.selectedPlayer==leaving then
clearSelection()
end
task.defer(refreshPlayerList)
end)
RunService.Heartbeat:Connect(function()
if U.selectedPlayer and U.card.Visible then
updateHealth()
if U.selectedPlayer.Character ~=U.lastAvatarCharacter then
buildAvatar(U.selectedPlayer)
end
end
end)
refreshPlayerList()
local clickTargetMouse=player:GetMouse()
local function playerFromPart(part)
local node=part
while node and node ~=workspace do
if node:IsA("Model") then
local found=Players:GetPlayerFromCharacter(node)
if found then
return found
end
end
node=node.Parent
end
return nil
end
local function clickTargetAt(position)
if not position and clickTargetMouse then
local fromMouse=playerFromPart(clickTargetMouse.Target)
if fromMouse and fromMouse ~=player then
return fromMouse
end
end
local camera=workspace.CurrentCamera
local char=player.Character
if not camera or not char then
return nil
end
local ray
if position then
ray=camera:ViewportPointToRay(position.X, position.Y)
else
local mouseLocation=UserInputService:GetMouseLocation()
local guiService=game:GetService("GuiService")
local ok, inset=pcall(function()
return guiService:GetGuiInset()
end)
local offset=(ok and inset) or Vector2.zero
ray=camera:ViewportPointToRay(mouseLocation.X + offset.X, mouseLocation.Y + offset.Y)
end
local params=RaycastParams.new()
params.FilterType=Enum.RaycastFilterType.Exclude
params.FilterDescendantsInstances={char}
local hit=workspace:Raycast(ray.Origin, ray.Direction * 2000, params)
if not hit then
return nil
end
local target=playerFromPart(hit.Instance)
if target and target ~=player then
return target
end
return nil
end
UserInputService.InputBegan:Connect(function(input, processed)
if not U.clickTargetEnabled then
return
end
if processed or U.pendingBind or U.pendingPrefix or UserInputService:GetFocusedTextBox() ~=nil then
return
end
local target=nil
if input.UserInputType==Enum.UserInputType.MouseButton1 then
target=clickTargetAt(nil)
elseif input.UserInputType==Enum.UserInputType.Touch then
target=clickTargetAt(input.Position)
end
if target and target.Parent then
selectPlayer(target)
end
end)
refreshBindButtons()
U.prefixButton.Text=U.chatPrefix
local function startBindCapture(kind)
if U.pendingBind and U.bindButtons[U.pendingBind] then
refreshBindButtons()
end
if U.pendingPrefix then
U.pendingPrefix=false
U.prefixButton.Text=U.chatPrefix
end
U.pendingBind=kind
U.bindButtons[kind].Text="..."
end
U.uiBindButton.MouseButton1Click:Connect(function()
startBindCapture("ui")
end)
U.toggleBindButton.MouseButton1Click:Connect(function()
startBindCapture("toggle")
end)
U.upBindButton.MouseButton1Click:Connect(function()
startBindCapture("up")
end)
U.downBindButton.MouseButton1Click:Connect(function()
startBindCapture("down")
end)
U.unlockBindButton.MouseButton1Click:Connect(function()
startBindCapture("unlock")
end)
U.clickTpBindButton.MouseButton1Click:Connect(function()
startBindCapture("clicktp")
end)
U.noclipBindButton.MouseButton1Click:Connect(function()
startBindCapture("noclip")
end)
U.selfFlingBindButton.MouseButton1Click:Connect(function()
startBindCapture("selffling")
end)
U.speedBoostBindButton.MouseButton1Click:Connect(function()
startBindCapture("speedboost")
end)
U.aimlockBindButton.MouseButton1Click:Connect(function()
startBindCapture("aimlock")
end)
U.prefixButton.MouseButton1Click:Connect(function()
if U.pendingBind and U.bindButtons[U.pendingBind] then
U.pendingBind=nil
refreshBindButtons()
end
U.pendingPrefix=true
U.prefixButton.Text="..."
end)
U.speedBox.FocusLost:Connect(function()
local value=tonumber(U.speedBox.Text)
if value then
U.flySpeed=math.clamp(math.floor(value + 0.5), 10, 500)
end
U.speedBox.Text=tostring(U.flySpeed)
saveSettings()
end)
U.speedBoostBox.FocusLost:Connect(function()
local value=tonumber(U.speedBoostBox.Text)
if value then
U.speedBoostValue=math.clamp(math.floor(value + 0.5), 16, 500)
end
U.speedBoostBox.Text=tostring(U.speedBoostValue)
saveSettings()
end)
U.chamsTransparencyBox.FocusLost:Connect(function()
local value=tonumber(U.chamsTransparencyBox.Text)
if value then
U.chamsTransparency=math.clamp(math.floor(value + 0.5), 0, 100)
end
U.chamsTransparencyBox.Text=tostring(U.chamsTransparency)
saveSettings()
end)
U.nametagsSizeBox.FocusLost:Connect(function()
local value=tonumber(U.nametagsSizeBox.Text)
if value then
U.nametagsSize=math.clamp(math.floor(value + 0.5), 8, 40)
end
U.nametagsSizeBox.Text=tostring(U.nametagsSize)
saveSettings()
end)
U.nametagsRangeBox.FocusLost:Connect(function()
local value=tonumber(U.nametagsRangeBox.Text)
if value then
U.nametagsRange=math.clamp(math.floor(value + 0.5), 0, 5000)
end
U.nametagsRangeBox.Text=tostring(U.nametagsRange)
saveSettings()
end)
U.aimlockFovBox.FocusLost:Connect(function()
local value=tonumber(U.aimlockFovBox.Text)
if value then
U.aimlockFov=math.clamp(math.floor(value + 0.5), 20, 600)
end
U.aimlockFovBox.Text=tostring(U.aimlockFov)
saveSettings()
end)
U.aimlockSmoothBox.FocusLost:Connect(function()
local value=tonumber(U.aimlockSmoothBox.Text)
if value then
U.aimlockSmooth=math.clamp(math.floor(value + 0.5), 1, 100)
end
U.aimlockSmoothBox.Text=tostring(U.aimlockSmooth)
saveSettings()
end)
U.flySettingsOpen=false
U.flySettingsTween=nil
U.flyPanelTween=nil
U.cogRotTween=nil
U.clickTpSettingsOpen=false
U.clickTpClipTween=nil
U.clickTpCogTween=nil
U.clickTpShiftTween=nil
U.noclipSettingsOpen=false
U.noclipClipTween=nil
U.noclipCogTween=nil
U.selfFlingSettingsOpen=false
U.selfFlingClipTween=nil
U.selfFlingCogTween=nil
U.speedBoostSettingsOpen=false
U.speedBoostClipTween=nil
U.speedBoostCogTween=nil
U.spooferSettingsOpen=false
U.spooferClipTween=nil
U.spooferCogTween=nil
U.spooferDropdownOpen=false
U.setClickTpSettingsOpen=function() end
U.setNoclipSettingsOpen=function() end
U.setSelfFlingSettingsOpen=function() end
U.setSpeedBoostSettingsOpen=function() end
U.setSpooferSettingsOpen=function() end
U.setSpooferDropdownOpen=function() end
U.globalLayoutTweens={}
local function refreshGlobalLayout(instant)
local clickOpen=(U.clickTpSettingsOpen and U.clickTpPanelHeight) or 0
local noclipOpen=(U.noclipSettingsOpen and U.noclipPanelHeight) or 0
local selfOpen=(U.selfFlingSettingsOpen and U.selfFlingPanelHeight) or 0
local speedOpen=(U.speedBoostSettingsOpen and U.speedBoostPanelHeight) or 0
local spooferOpen=(U.spooferSettingsOpen and U.spooferPanelHeight) or 0
local spooferListOpen=(U.spooferSettingsOpen and U.spooferDropdownOpen and U.spooferDeviceListHeight) or 0
local noclipY=112 + clickOpen
local noclipClipY=noclipY + 56
local selfRowY=noclipClipY + noclipOpen
local selfClipY=selfRowY + 56
local speedRowY=selfClipY + selfOpen
local speedClipY=speedRowY + 56
local forceJumpY=speedClipY + speedOpen
local antiRagdollY=forceJumpY + 56
local fpsSpoofY=antiRagdollY + 56
local spooferClipY=fpsSpoofY + 56
local sectionHeight=spooferClipY + spooferOpen + spooferListOpen - 2
local moves={
{ U.noclipRow, UDim2.fromOffset(0, noclipY) },
{ U.noclipSettingsClip, UDim2.fromOffset(0, noclipClipY) },
{ U.selfFlingRow, UDim2.fromOffset(0, selfRowY) },
{ U.selfFlingSettingsClip, UDim2.fromOffset(0, selfClipY) },
{ U.speedBoostRow, UDim2.fromOffset(0, speedRowY) },
{ U.speedBoostSettingsClip, UDim2.fromOffset(0, speedClipY) },
{ U.forceJumpRow, UDim2.fromOffset(0, forceJumpY) },
{ U.antiRagdollRow, UDim2.fromOffset(0, antiRagdollY) },
{ U.fpsSpoofRow, UDim2.fromOffset(0, fpsSpoofY) },
{ U.spooferSettingsClip, UDim2.fromOffset(0, spooferClipY) },
}
for _, move in ipairs(moves) do
local object=move[1]
if instant then
object.Position=move[2]
else
if U.globalLayoutTweens[object] then
U.globalLayoutTweens[object]:Cancel()
end
local t=tween(object, 0.16, { Position=move[2] })
U.globalLayoutTweens[object]=t
t:Play()
end
end
if U.fpsSpoofDeviceList then
U.fpsSpoofDeviceList.Position=UDim2.new(1, -190, 0, spooferClipY + rowTop(1, 8) + 28)
end
if instant then
U.clickTpSection.Size=UDim2.new(1, 0, 0, sectionHeight)
else
if U.globalLayoutTweens[U.clickTpSection] then
U.globalLayoutTweens[U.clickTpSection]:Cancel()
end
local t=tween(U.clickTpSection, 0.16, { Size=UDim2.new(1, 0, 0, sectionHeight) })
U.globalLayoutTweens[U.clickTpSection]=t
t:Play()
end
end
U.refreshGlobalLayout=refreshGlobalLayout
refreshGlobalLayout(true)
U.chamsSettingsOpen=false
U.chamsClipTween=nil
U.chamsCogTween=nil
U.nametagsSettingsOpen=false
U.nametagsClipTween=nil
U.nametagsCogTween=nil
U.aimlockSettingsOpen=false
U.aimlockClipTween=nil
U.aimlockCogTween=nil
U.visualsLayoutTweens={}
U.setChamsSettingsOpen=function() end
U.setNametagsSettingsOpen=function() end
U.setAimlockSettingsOpen=function() end
local function refreshVisualsLayout(instant)
local chamsOpen=(U.chamsSettingsOpen and U.chamsPanelHeight) or 0
local nametagsY=56 + chamsOpen
local nametagsClipY=nametagsY + 56
local nametagsOpen=(U.nametagsSettingsOpen and U.nametagsPanelHeight) or 0
local bindsY=nametagsClipY + nametagsOpen
local fpsY=bindsY + 56
local korbloxY=fpsY + 56
local headlessY=korbloxY + 56
local noFogY=headlessY + 56
local fullbrightY=noFogY + 56
local sectionHeight=fullbrightY + 56 - 2
local moves={
{ U.nametagsRow, UDim2.fromOffset(0, nametagsY) },
{ U.nametagsSettingsClip, UDim2.fromOffset(0, nametagsClipY) },
{ U.bindsRow, UDim2.fromOffset(0, bindsY) },
{ U.fpsRow, UDim2.fromOffset(0, fpsY) },
{ U.korbloxRow, UDim2.fromOffset(0, korbloxY) },
{ U.headlessRow, UDim2.fromOffset(0, headlessY) },
{ U.noFogRow, UDim2.fromOffset(0, noFogY) },
{ U.fullbrightRow, UDim2.fromOffset(0, fullbrightY) },
}
for _, move in ipairs(moves) do
local object=move[1]
if instant then
object.Position=move[2]
else
if U.visualsLayoutTweens[object] then
U.visualsLayoutTweens[object]:Cancel()
end
local t=tween(object, 0.16, { Position=move[2] })
U.visualsLayoutTweens[object]=t
t:Play()
end
end
if instant then
U.visualsSection.Size=UDim2.new(1, 0, 0, sectionHeight)
else
if U.visualsLayoutTweens[U.visualsSection] then
U.visualsLayoutTweens[U.visualsSection]:Cancel()
end
local t=tween(U.visualsSection, 0.16, { Size=UDim2.new(1, 0, 0, sectionHeight) })
U.visualsLayoutTweens[U.visualsSection]=t
t:Play()
end
end
refreshVisualsLayout(true)
U.setChamsSettingsOpen=function(open)
if open and U.nametagsSettingsOpen then
U.setNametagsSettingsOpen(false)
end
U.chamsSettingsOpen=open
if U.chamsClipTween then
U.chamsClipTween:Cancel()
end
U.chamsClipTween=tween(U.chamsSettingsClip, 0.16, {
Size=UDim2.new(1, 0, 0, open and U.chamsPanelHeight or 0),
})
U.chamsClipTween:Play()
if U.chamsCogTween then
U.chamsCogTween:Cancel()
end
U.chamsCogTween=tween(U.chamsCogIcon, 0.24, { Rotation=open and 60 or 0 }, Enum.EasingStyle.Back)
U.chamsCogTween:Play()
U.chamsCog.BackgroundColor3=open and U.CHIP_ON or U.CHIP
U.chamsCogIcon.ImageColor3=open and U.TITLE_TEXT or U.LABEL_TEXT
refreshVisualsLayout(false)
end
U.chamsCog.MouseEnter:Connect(function()
U.chamsCog.BackgroundColor3=U.CHIP_HOVER
end)
U.chamsCog.MouseLeave:Connect(function()
U.chamsCog.BackgroundColor3=U.chamsSettingsOpen and U.CHIP_ON or U.CHIP
end)
U.chamsCog.MouseButton1Click:Connect(function()
U.setChamsSettingsOpen(not U.chamsSettingsOpen)
end)
U.setNametagsSettingsOpen=function(open)
if open and U.chamsSettingsOpen then
U.setChamsSettingsOpen(false)
end
U.nametagsSettingsOpen=open
if U.nametagsClipTween then
U.nametagsClipTween:Cancel()
end
U.nametagsClipTween=tween(U.nametagsSettingsClip, 0.16, {
Size=UDim2.new(1, 0, 0, open and U.nametagsPanelHeight or 0),
})
U.nametagsClipTween:Play()
if U.nametagsCogTween then
U.nametagsCogTween:Cancel()
end
U.nametagsCogTween=tween(U.nametagsCogIcon, 0.24, { Rotation=open and 60 or 0 }, Enum.EasingStyle.Back)
U.nametagsCogTween:Play()
U.nametagsCog.BackgroundColor3=open and U.CHIP_ON or U.CHIP
U.nametagsCogIcon.ImageColor3=open and U.TITLE_TEXT or U.LABEL_TEXT
refreshVisualsLayout(false)
end
U.nametagsCog.MouseEnter:Connect(function()
U.nametagsCog.BackgroundColor3=U.CHIP_HOVER
end)
U.nametagsCog.MouseLeave:Connect(function()
U.nametagsCog.BackgroundColor3=U.nametagsSettingsOpen and U.CHIP_ON or U.CHIP
end)
U.nametagsCog.MouseButton1Click:Connect(function()
U.setNametagsSettingsOpen(not U.nametagsSettingsOpen)
end)
U.setAimlockSettingsOpen=function(open)
U.aimlockSettingsOpen=open
if not open and U.aimlockPartList then
U.aimlockPartList.Visible=false
end
if U.pendingBind and U.bindButtons[U.pendingBind] then
U.pendingBind=nil
refreshBindButtons()
end
if U.aimlockClipTween then
U.aimlockClipTween:Cancel()
end
U.aimlockClipTween=tween(U.aimlockSettingsClip, 0.16, {
Size=UDim2.new(1, 0, 0, open and U.aimlockPanelHeight or 0),
})
U.aimlockClipTween:Play()
if U.aimlockCogTween then
U.aimlockCogTween:Cancel()
end
U.aimlockCogTween=tween(U.aimlockCogIcon, 0.24, { Rotation=open and 60 or 0 }, Enum.EasingStyle.Back)
U.aimlockCogTween:Play()
U.aimlockCog.BackgroundColor3=open and U.CHIP_ON or U.CHIP
U.aimlockCogIcon.ImageColor3=open and U.TITLE_TEXT or U.LABEL_TEXT
U.refreshGunsLayout(false)
end
U.aimlockCog.MouseEnter:Connect(function()
U.aimlockCog.BackgroundColor3=U.CHIP_HOVER
end)
U.aimlockCog.MouseLeave:Connect(function()
U.aimlockCog.BackgroundColor3=U.aimlockSettingsOpen and U.CHIP_ON or U.CHIP
end)
U.aimlockCog.MouseButton1Click:Connect(function()
U.setAimlockSettingsOpen(not U.aimlockSettingsOpen)
end)
U.triggerbotSettingsOpen=false
U.triggerbotClipTween=nil
U.triggerbotCogTween=nil
U.setTriggerbotSettingsOpen=function(open)
U.triggerbotSettingsOpen=open
if not open then
end
if U.pendingBind and U.bindButtons[U.pendingBind] then
U.pendingBind=nil
refreshBindButtons()
end
if U.triggerbotClipTween then
U.triggerbotClipTween:Cancel()
end
U.triggerbotClipTween=tween(U.triggerbotSettingsClip, 0.16, {
Size=UDim2.new(1, 0, 0, open and U.triggerbotPanelHeight or 0),
})
U.triggerbotClipTween:Play()
if U.triggerbotCogTween then
U.triggerbotCogTween:Cancel()
end
U.triggerbotCogTween=tween(U.triggerbotCogIcon, 0.24, { Rotation=open and 60 or 0 }, Enum.EasingStyle.Back)
U.triggerbotCogTween:Play()
U.triggerbotCog.BackgroundColor3=open and U.CHIP_ON or U.CHIP
U.triggerbotCogIcon.ImageColor3=open and U.TITLE_TEXT or U.LABEL_TEXT
U.refreshGunsLayout(false)
end
U.triggerbotCog.MouseEnter:Connect(function()
U.triggerbotCog.BackgroundColor3=U.CHIP_HOVER
end)
U.triggerbotCog.MouseLeave:Connect(function()
U.triggerbotCog.BackgroundColor3=U.triggerbotSettingsOpen and U.CHIP_ON or U.CHIP
end)
U.triggerbotCog.MouseButton1Click:Connect(function()
U.setTriggerbotSettingsOpen(not U.triggerbotSettingsOpen)
end)
local function setFlySettingsOpen(open)
if open and U.clickTpSettingsOpen then
U.setClickTpSettingsOpen(false)
end
if open and U.selfFlingSettingsOpen then
U.setSelfFlingSettingsOpen(false)
end
if open and U.speedBoostSettingsOpen then
U.setSpeedBoostSettingsOpen(false)
end
if open and U.spooferSettingsOpen then
U.setSpooferSettingsOpen(false)
end
U.flySettingsOpen=open
if U.pendingBind and U.bindButtons[U.pendingBind] then
U.pendingBind=nil
refreshBindButtons()
end
if U.flySettingsTween then
U.flySettingsTween:Cancel()
end
if U.flyPanelTween then
U.flyPanelTween:Cancel()
end
if U.cogRotTween then
U.cogRotTween:Cancel()
end
U.flySettingsTween=tween(U.flySettingsClip, 0.24, {
Size=UDim2.new(1, 0, 0, open and U.PANEL_HEIGHT or 0),
}, Enum.EasingStyle.Quint)
U.flySettingsTween:Play()
U.flySettingsPanel.Position=UDim2.fromOffset(0, open and -8 or 0)
U.flyPanelTween=tween(U.flySettingsPanel, 0.24, {
Position=UDim2.fromOffset(0, open and 0 or -8),
}, Enum.EasingStyle.Quint)
U.flyPanelTween:Play()
U.cogRotTween=tween(U.cog, 0.24, { Rotation=open and 60 or 0 }, Enum.EasingStyle.Back)
U.cogRotTween:Play()
U.cogButton.BackgroundColor3=open and U.CHIP_ON or U.CHIP
U.cog.ImageColor3=open and U.TITLE_TEXT or U.LABEL_TEXT
if U.clickTpShiftTween then
U.clickTpShiftTween:Cancel()
end
U.clickTpShiftTween=tween(U.clickTpSection, 0.24, {
Position=UDim2.fromOffset(0, open and 56 + U.PANEL_HEIGHT or 56),
}, Enum.EasingStyle.Quint)
U.clickTpShiftTween:Play()
end
U.cogButton.MouseEnter:Connect(function()
U.cogButton.BackgroundColor3=U.CHIP_HOVER
end)
U.cogButton.MouseLeave:Connect(function()
U.cogButton.BackgroundColor3=U.flySettingsOpen and U.CHIP_ON or U.CHIP
end)
U.cogButton.MouseButton1Click:Connect(function()
setFlySettingsOpen(not U.flySettingsOpen)
end)
U.setClickTpSettingsOpen=function(open)
if open and U.flySettingsOpen then
setFlySettingsOpen(false)
end
if open and U.noclipSettingsOpen then
U.setNoclipSettingsOpen(false)
end
if open and U.selfFlingSettingsOpen then
U.setSelfFlingSettingsOpen(false)
end
if open and U.speedBoostSettingsOpen then
U.setSpeedBoostSettingsOpen(false)
end
if open and U.spooferSettingsOpen then
U.setSpooferSettingsOpen(false)
end
U.clickTpSettingsOpen=open
if U.pendingBind and U.bindButtons[U.pendingBind] then
U.pendingBind=nil
refreshBindButtons()
end
if U.clickTpClipTween then
U.clickTpClipTween:Cancel()
end
U.clickTpClipTween=tween(U.clickTpSettingsClip, 0.16, {
Size=UDim2.new(1, 0, 0, open and U.clickTpPanelHeight or 0),
})
U.clickTpClipTween:Play()
if U.clickTpCogTween then
U.clickTpCogTween:Cancel()
end
U.clickTpCogTween=tween(U.clickTpCogIcon, 0.24, { Rotation=open and 60 or 0 }, Enum.EasingStyle.Back)
U.clickTpCogTween:Play()
U.clickTpCog.BackgroundColor3=open and U.CHIP_ON or U.CHIP
U.clickTpCogIcon.ImageColor3=open and U.TITLE_TEXT or U.LABEL_TEXT
refreshGlobalLayout(false)
end
U.clickTpCog.MouseEnter:Connect(function()
U.clickTpCog.BackgroundColor3=U.CHIP_HOVER
end)
U.clickTpCog.MouseLeave:Connect(function()
U.clickTpCog.BackgroundColor3=U.clickTpSettingsOpen and U.CHIP_ON or U.CHIP
end)
U.clickTpCog.MouseButton1Click:Connect(function()
U.setClickTpSettingsOpen(not U.clickTpSettingsOpen)
end)
U.setNoclipSettingsOpen=function(open)
if open and U.flySettingsOpen then
setFlySettingsOpen(false)
end
if open and U.clickTpSettingsOpen then
U.setClickTpSettingsOpen(false)
end
if open and U.selfFlingSettingsOpen then
U.setSelfFlingSettingsOpen(false)
end
if open and U.speedBoostSettingsOpen then
U.setSpeedBoostSettingsOpen(false)
end
if open and U.spooferSettingsOpen then
U.setSpooferSettingsOpen(false)
end
U.noclipSettingsOpen=open
if U.pendingBind and U.bindButtons[U.pendingBind] then
U.pendingBind=nil
refreshBindButtons()
end
if U.noclipClipTween then
U.noclipClipTween:Cancel()
end
U.noclipClipTween=tween(U.noclipSettingsClip, 0.16, {
Size=UDim2.new(1, 0, 0, open and U.noclipPanelHeight or 0),
})
U.noclipClipTween:Play()
if U.noclipCogTween then
U.noclipCogTween:Cancel()
end
U.noclipCogTween=tween(U.noclipCogIcon, 0.24, { Rotation=open and 60 or 0 }, Enum.EasingStyle.Back)
U.noclipCogTween:Play()
U.noclipCog.BackgroundColor3=open and U.CHIP_ON or U.CHIP
U.noclipCogIcon.ImageColor3=open and U.TITLE_TEXT or U.LABEL_TEXT
refreshGlobalLayout(false)
end
U.noclipCog.MouseEnter:Connect(function()
U.noclipCog.BackgroundColor3=U.CHIP_HOVER
end)
U.noclipCog.MouseLeave:Connect(function()
U.noclipCog.BackgroundColor3=U.noclipSettingsOpen and U.CHIP_ON or U.CHIP
end)
U.noclipCog.MouseButton1Click:Connect(function()
U.setNoclipSettingsOpen(not U.noclipSettingsOpen)
end)
U.setSelfFlingSettingsOpen=function(open)
if open and U.flySettingsOpen then
setFlySettingsOpen(false)
end
if open and U.clickTpSettingsOpen then
U.setClickTpSettingsOpen(false)
end
if open and U.noclipSettingsOpen then
U.setNoclipSettingsOpen(false)
end
if open and U.speedBoostSettingsOpen then
U.setSpeedBoostSettingsOpen(false)
end
if open and U.spooferSettingsOpen then
U.setSpooferSettingsOpen(false)
end
U.selfFlingSettingsOpen=open
if U.pendingBind and U.bindButtons[U.pendingBind] then
U.pendingBind=nil
refreshBindButtons()
end
if U.selfFlingClipTween then
U.selfFlingClipTween:Cancel()
end
U.selfFlingClipTween=tween(U.selfFlingSettingsClip, 0.16, {
Size=UDim2.new(1, 0, 0, open and U.selfFlingPanelHeight or 0),
})
U.selfFlingClipTween:Play()
if U.selfFlingCogTween then
U.selfFlingCogTween:Cancel()
end
U.selfFlingCogTween=tween(U.selfFlingCogIcon, 0.24, { Rotation=open and 60 or 0 }, Enum.EasingStyle.Back)
U.selfFlingCogTween:Play()
U.selfFlingCog.BackgroundColor3=open and U.CHIP_ON or U.CHIP
U.selfFlingCogIcon.ImageColor3=open and U.TITLE_TEXT or U.LABEL_TEXT
refreshGlobalLayout(false)
end
U.selfFlingCog.MouseEnter:Connect(function()
U.selfFlingCog.BackgroundColor3=U.CHIP_HOVER
end)
U.selfFlingCog.MouseLeave:Connect(function()
U.selfFlingCog.BackgroundColor3=U.selfFlingSettingsOpen and U.CHIP_ON or U.CHIP
end)
U.selfFlingCog.MouseButton1Click:Connect(function()
U.setSelfFlingSettingsOpen(not U.selfFlingSettingsOpen)
end)
U.setSpeedBoostSettingsOpen=function(open)
if open and U.flySettingsOpen then
setFlySettingsOpen(false)
end
if open and U.clickTpSettingsOpen then
U.setClickTpSettingsOpen(false)
end
if open and U.noclipSettingsOpen then
U.setNoclipSettingsOpen(false)
end
if open and U.selfFlingSettingsOpen then
U.setSelfFlingSettingsOpen(false)
end
if open and U.spooferSettingsOpen then
U.setSpooferSettingsOpen(false)
end
U.speedBoostSettingsOpen=open
if U.pendingBind and U.bindButtons[U.pendingBind] then
U.pendingBind=nil
refreshBindButtons()
end
if U.speedBoostClipTween then
U.speedBoostClipTween:Cancel()
end
U.speedBoostClipTween=tween(U.speedBoostSettingsClip, 0.16, {
Size=UDim2.new(1, 0, 0, open and U.speedBoostPanelHeight or 0),
})
U.speedBoostClipTween:Play()
if U.speedBoostCogTween then
U.speedBoostCogTween:Cancel()
end
U.speedBoostCogTween=tween(U.speedBoostCogIcon, 0.24, { Rotation=open and 60 or 0 }, Enum.EasingStyle.Back)
U.speedBoostCogTween:Play()
U.speedBoostCog.BackgroundColor3=open and U.CHIP_ON or U.CHIP
U.speedBoostCogIcon.ImageColor3=open and U.TITLE_TEXT or U.LABEL_TEXT
refreshGlobalLayout(false)
end
U.speedBoostCog.MouseEnter:Connect(function()
U.speedBoostCog.BackgroundColor3=U.CHIP_HOVER
end)
U.speedBoostCog.MouseLeave:Connect(function()
U.speedBoostCog.BackgroundColor3=U.speedBoostSettingsOpen and U.CHIP_ON or U.CHIP
end)
U.speedBoostCog.MouseButton1Click:Connect(function()
U.setSpeedBoostSettingsOpen(not U.speedBoostSettingsOpen)
end)
U.setSpooferDropdownOpen=function(open)
open=open and true or false
if open and not U.spooferSettingsOpen then
open=false
end
if U.spooferDropdownOpen==open then
return
end
U.spooferDropdownOpen=open
if U.fpsSpoofDeviceList then
U.fpsSpoofDeviceList.Visible=open
end
refreshGlobalLayout(false)
end
U.setSpooferSettingsOpen=function(open)
if open then
if U.flySettingsOpen then
setFlySettingsOpen(false)
end
if U.clickTpSettingsOpen then
U.setClickTpSettingsOpen(false)
end
if U.noclipSettingsOpen then
U.setNoclipSettingsOpen(false)
end
if U.selfFlingSettingsOpen then
U.setSelfFlingSettingsOpen(false)
end
if U.speedBoostSettingsOpen then
U.setSpeedBoostSettingsOpen(false)
end
end
U.spooferSettingsOpen=open
if not open then
U.setSpooferDropdownOpen(false)
end
if U.pendingBind and U.bindButtons[U.pendingBind] then
U.pendingBind=nil
refreshBindButtons()
end
if U.spooferClipTween then
U.spooferClipTween:Cancel()
end
U.spooferClipTween=tween(U.spooferSettingsClip, 0.16, {
Size=UDim2.new(1, 0, 0, open and U.spooferPanelHeight or 0),
})
U.spooferClipTween:Play()
if U.spooferCogTween then
U.spooferCogTween:Cancel()
end
U.spooferCogTween=tween(U.fpsSpoofCogIcon, 0.24, { Rotation=open and 60 or 0 }, Enum.EasingStyle.Back)
U.spooferCogTween:Play()
U.fpsSpoofCog.BackgroundColor3=open and U.CHIP_ON or U.CHIP
U.fpsSpoofCogIcon.ImageColor3=open and U.TITLE_TEXT or U.LABEL_TEXT
refreshGlobalLayout(false)
end
U.fpsSpoofCog.MouseEnter:Connect(function()
U.fpsSpoofCog.BackgroundColor3=U.CHIP_HOVER
end)
U.fpsSpoofCog.MouseLeave:Connect(function()
U.fpsSpoofCog.BackgroundColor3=U.spooferSettingsOpen and U.CHIP_ON or U.CHIP
end)
U.fpsSpoofCog.MouseButton1Click:Connect(function()
U.setSpooferSettingsOpen(not U.spooferSettingsOpen)
end)
U.tabButtonTween=nil
U.tabFadeTween=nil
U.tabScaleTween=nil
U.tabSlideTween=nil
local function setTabButtonColor(color)
if U.tabButtonTween then
U.tabButtonTween:Cancel()
end
U.tabButtonTween=tween(U.tabButton, 0.12, { BackgroundColor3=color })
U.tabButtonTween:Play()
end
local function animateTabIn(tab, scale)
if U.tabFadeTween then
U.tabFadeTween:Cancel()
end
if U.tabScaleTween then
U.tabScaleTween:Cancel()
end
if U.tabSlideTween then
U.tabSlideTween:Cancel()
end
tab.GroupTransparency=1
scale.Scale=0.97
tab.Position=UDim2.fromOffset(0, 60)
U.tabFadeTween=tween(tab, 0.18, { GroupTransparency=0 })
U.tabScaleTween=tween(scale, 0.18, { Scale=1 }, Enum.EasingStyle.Back)
U.tabSlideTween=tween(tab, 0.18, { Position=UDim2.fromOffset(0, 56) })
U.tabFadeTween:Play()
U.tabScaleTween:Play()
U.tabSlideTween:Play()
end
U.headerTabTweens={}
local function applyHeaderTab(button, name, colorOverride)
if not button then
return
end
local existing=U.headerTabTweens[button]
if existing then
existing:Cancel()
end
local active=U.activeTab==name
local textLabel=U.sidebarTabLabels[button]
if textLabel then
textLabel.TextColor3=active and U.TITLE_TEXT or U.LABEL_TEXT
end
U.headerTabTweens[button]=tween(button, 0.12, {
BackgroundColor3=colorOverride or (active and U.CHIP_ON or U.CHIP),
})
U.headerTabTweens[button]:Play()
end
local function refreshHeaderTabs()
applyHeaderTab(U.globalTabButton, "global")
applyHeaderTab(U.standTabButton, "stand")
applyHeaderTab(U.visualsTabButton, "visuals")
applyHeaderTab(U.gunsTabButton, "guns")
applyHeaderTab(U.ftapTabButton, "ftap")
applyHeaderTab(U.pilgrammedTabButton, "pilgrammed")
applyHeaderTab(U.cacTabButton, "cac")
applyHeaderTab(U.trollerTabButton, "troller")
applyHeaderTab(U.chickenTabButton, "chicken")
end
U.prevTab="global"
local function setTab(name)
if name=="ftap" and not U.ftapTab then
name="global"
end
if name=="pilgrammed" and not U.pilgrammedTab then
name="global"
end
if name=="cac" and not U.cacTab then
name="global"
end
if name=="troller" and not U.trollerTab then
name="global"
end
if name=="chicken" and not U.chickenTab then
name="global"
end
if name==U.activeTab then
return
end
if name ~="troller" then
U.stopTrollerView()
end
if U.pendingBind and U.bindButtons[U.pendingBind] then
U.pendingBind=nil
refreshBindButtons()
end
U.activeTab=name
if name ~="settings" then
U.prevTab=name
end
local isSettings=name=="settings"
U.globalTab.Visible=name=="global"
U.standTab.Visible=name=="stand"
U.visualsTab.Visible=name=="visuals"
U.gunsTab.Visible=name=="guns"
if U.ftapTab then
U.ftapTab.Visible=name=="ftap"
end
if U.pilgrammedTab then
U.pilgrammedTab.Visible=name=="pilgrammed"
end
if U.cacTab then
U.cacTab.Visible=name=="cac"
end
if U.trollerTab then
U.trollerTab.Visible=name=="troller"
end
if U.chickenTab then
U.chickenTab.Visible=name=="chicken"
end
U.settingsTab.Visible=isSettings
local targetTab=U.settingsTab
local targetScale=U.settingsTabScale
if name=="global" then
targetTab=U.globalTab
targetScale=U.globalTabScale
elseif name=="stand" then
targetTab=U.standTab
targetScale=U.standTabScale
elseif name=="visuals" then
targetTab=U.visualsTab
targetScale=U.visualsTabScale
elseif name=="guns" then
targetTab=U.gunsTab
targetScale=U.gunsTabScale
elseif name=="ftap" and U.ftapTab then
targetTab=U.ftapTab
targetScale=U.ftapTabScale
elseif name=="pilgrammed" and U.pilgrammedTab then
targetTab=U.pilgrammedTab
targetScale=U.pilgrammedTabScale
elseif name=="cac" and U.cacTab then
targetTab=U.cacTab
targetScale=U.cacTabScale
elseif name=="troller" and U.trollerTab then
targetTab=U.trollerTab
targetScale=U.trollerTabScale
elseif name=="chicken" and U.chickenTab then
targetTab=U.chickenTab
targetScale=U.chickenTabScale
end
animateTabIn(targetTab, targetScale)
refreshHeaderTabs()
setTabButtonColor(isSettings and U.CHIP_ON or U.CHIP)
local dotColor=isSettings and U.TITLE_TEXT or U.LABEL_TEXT
for _, dot in ipairs(U.tabDots) do
local dotTween=tween(dot, 0.12, { BackgroundColor3=dotColor })
dotTween:Play()
end
end
U.globalTabButton.MouseEnter:Connect(function()
if U.activeTab ~="global" then
applyHeaderTab(U.globalTabButton, "global", U.CHIP_HOVER)
end
end)
U.globalTabButton.MouseLeave:Connect(refreshHeaderTabs)
U.globalTabButton.MouseButton1Click:Connect(function()
setTab("global")
end)
U.standTabButton.MouseEnter:Connect(function()
if U.activeTab ~="stand" then
applyHeaderTab(U.standTabButton, "stand", U.CHIP_HOVER)
end
end)
U.standTabButton.MouseLeave:Connect(refreshHeaderTabs)
U.standTabButton.MouseButton1Click:Connect(function()
setTab("stand")
end)
if U.ftapTabButton then
U.ftapTabButton.MouseEnter:Connect(function()
if U.activeTab ~="ftap" then
applyHeaderTab(U.ftapTabButton, "ftap", U.CHIP_HOVER)
end
end)
U.ftapTabButton.MouseLeave:Connect(refreshHeaderTabs)
U.ftapTabButton.MouseButton1Click:Connect(function()
setTab("ftap")
end)
end
if U.pilgrammedTabButton then
U.pilgrammedTabButton.MouseEnter:Connect(function()
if U.activeTab ~="pilgrammed" then
applyHeaderTab(U.pilgrammedTabButton, "pilgrammed", U.CHIP_HOVER)
end
end)
U.pilgrammedTabButton.MouseLeave:Connect(refreshHeaderTabs)
U.pilgrammedTabButton.MouseButton1Click:Connect(function()
setTab("pilgrammed")
end)
end
if U.cacTabButton then
U.cacTabButton.MouseEnter:Connect(function()
if U.activeTab ~="cac" then
applyHeaderTab(U.cacTabButton, "cac", U.CHIP_HOVER)
end
end)
U.cacTabButton.MouseLeave:Connect(refreshHeaderTabs)
U.cacTabButton.MouseButton1Click:Connect(function()
setTab("cac")
end)
end
U.visualsTabButton.MouseEnter:Connect(function()
if U.activeTab ~="visuals" then
applyHeaderTab(U.visualsTabButton, "visuals", U.CHIP_HOVER)
end
end)
U.visualsTabButton.MouseLeave:Connect(refreshHeaderTabs)
U.visualsTabButton.MouseButton1Click:Connect(function()
setTab("visuals")
end)
U.gunsTabButton.MouseEnter:Connect(function()
if U.activeTab ~="guns" then
applyHeaderTab(U.gunsTabButton, "guns", U.CHIP_HOVER)
end
end)
U.gunsTabButton.MouseLeave:Connect(refreshHeaderTabs)
U.gunsTabButton.MouseButton1Click:Connect(function()
setTab("guns")
end)
if U.trollerTabButton then
U.trollerTabButton.MouseEnter:Connect(function()
if U.activeTab ~="troller" then
applyHeaderTab(U.trollerTabButton, "troller", U.CHIP_HOVER)
end
end)
U.trollerTabButton.MouseLeave:Connect(refreshHeaderTabs)
U.trollerTabButton.MouseButton1Click:Connect(function()
setTab("troller")
end)
end
if U.chickenTabButton then
U.chickenTabButton.MouseEnter:Connect(function()
if U.activeTab ~="chicken" then
applyHeaderTab(U.chickenTabButton, "chicken", U.CHIP_HOVER)
end
end)
U.chickenTabButton.MouseLeave:Connect(refreshHeaderTabs)
U.chickenTabButton.MouseButton1Click:Connect(function()
setTab("chicken")
end)
end
U.tabButton.MouseEnter:Connect(function()
if U.activeTab ~="settings" then
setTabButtonColor(U.CHIP_HOVER)
end
end)
U.tabButton.MouseLeave:Connect(function()
setTabButtonColor(U.activeTab=="settings" and U.CHIP_ON or U.CHIP)
end)
U.tabButton.MouseButton1Click:Connect(function()
if U.activeTab=="settings" then
setTab(U.prevTab)
else
setTab("settings")
end
end)
U.flyGyro=nil
U.flyVelocity=nil
U.flyConnection=nil
U.knobTween=nil
U.trackTween=nil
local function getCharacterParts()
local character=player.Character
if not character then
return nil, nil
end
local root=character:FindFirstChild("HumanoidRootPart") or character:WaitForChild("HumanoidRootPart", 2)
local humanoid=character:FindFirstChildOfClass("Humanoid")
return root, humanoid
end
local function refreshUI()
local on=U.flyEnabled
if U.knobTween then
U.knobTween:Cancel()
end
if U.trackTween then
U.trackTween:Cancel()
end
U.knobTween=tween(U.flyKnob, 0.16, {
Position=on and UDim2.new(1, -3, 0.5, 0) or UDim2.new(0, 21, 0.5, 0),
BackgroundColor3=on and U.KNOB_ON or U.KNOB_OFF,
})
U.knobTween:Play()
U.trackTween=tween(U.flyToggle, 0.16, {
BackgroundColor3=on and U.TRACK_ON or U.TRACK_OFF,
})
U.trackTween:Play()
end
local function cleanupFlyObjects()
if U.flyGyro then
U.flyGyro:Destroy()
U.flyGyro=nil
end
if U.flyVelocity then
U.flyVelocity:Destroy()
U.flyVelocity=nil
end
if U.flyConnection then
U.flyConnection:Disconnect()
U.flyConnection=nil
end
end
local function stopFly()
U.flyEnabled=false
U.touchUp=false
U.touchDown=false
cleanupFlyObjects()
local root, humanoid=getCharacterParts()
if humanoid then
humanoid.PlatformStand=false
humanoid.AutoRotate=true
end
if root then
root.AssemblyLinearVelocity=Vector3.zero
root.AssemblyAngularVelocity=Vector3.zero
end
refreshUI()
end
local function startFly()
if U.stopWGoto then
U.stopWGoto()
end
if U.stopFloat then
U.stopFloat()
end
if U.stopAnnoy then
U.stopAnnoy()
end
if U.stopFollow then
U.stopFollow()
end
local root, humanoid=getCharacterParts()
if not root or not humanoid or humanoid.Health <=0 then
U.flyEnabled=true
refreshUI()
task.spawn(function()
for _=1, 50 do
if not U.flyEnabled then
return
end
local r, h=getCharacterParts()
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
U.flyEnabled=true
U.flyGyro=Instance.new("BodyGyro")
U.flyGyro.Name="AsterionGyro"
U.flyGyro.MaxTorque=Vector3.new(9e9, 9e9, 9e9)
U.flyGyro.P=9e4
U.flyGyro.D=800
U.flyGyro.CFrame=root.CFrame
U.flyGyro.Parent=root
U.flyVelocity=Instance.new("BodyVelocity")
U.flyVelocity.Name="AsterionVelocity"
U.flyVelocity.MaxForce=Vector3.new(9e9, 9e9, 9e9)
U.flyVelocity.Velocity=Vector3.zero
U.flyVelocity.Parent=root
humanoid.PlatformStand=true
humanoid.AutoRotate=false
U.flyConnection=RunService.Stepped:Connect(function()
if not U.flyEnabled or not U.flyGyro or not U.flyVelocity then
return
end
local character=player.Character
local currentRoot=character and character:FindFirstChild("HumanoidRootPart")
local currentHumanoid=character and character:FindFirstChildOfClass("Humanoid")
if not currentRoot or U.flyVelocity.Parent ~=currentRoot then
return
end
if currentHumanoid then
if not currentHumanoid.PlatformStand then
currentHumanoid.PlatformStand=true
end
if currentHumanoid.AutoRotate then
currentHumanoid.AutoRotate=false
end
end
if currentRoot.Anchored then
currentRoot.Anchored=false
end
if U.antiPullEnabled then
local now=os.clock()
if U.antiPullLastRoot==currentRoot and U.antiPullLastCFrame then
local dt=math.max(now - (U.antiPullLastTime or now), 1 / 240)
local delta=(currentRoot.Position - U.antiPullLastCFrame.Position).Magnitude
local limit=math.max(U.flySpeed, 16) * dt * 1.5 + 6
if delta > math.max(limit, 8) then
currentRoot.CFrame=U.antiPullLastCFrame
currentRoot.AssemblyLinearVelocity=Vector3.zero
currentRoot.AssemblyAngularVelocity=Vector3.zero
if U.flyVelocity then
U.flyVelocity.Velocity=Vector3.zero
end
end
end
U.antiPullLastRoot=currentRoot
U.antiPullLastCFrame=currentRoot.CFrame
U.antiPullLastTime=now
else
U.antiPullLastRoot=nil
U.antiPullLastCFrame=nil
end
local camera=workspace.CurrentCamera
if not camera then
return
end
local move=Vector3.zero
local cam=camera.CFrame
local typing=UserInputService:GetFocusedTextBox() ~=nil
if not typing then
if UserInputService:IsKeyDown(Enum.KeyCode.W) or UserInputService:IsKeyDown(Enum.KeyCode.Up) then
move +=cam.LookVector
end
if UserInputService:IsKeyDown(Enum.KeyCode.S) or UserInputService:IsKeyDown(Enum.KeyCode.Down) then
move -=cam.LookVector
end
if UserInputService:IsKeyDown(Enum.KeyCode.A) or UserInputService:IsKeyDown(Enum.KeyCode.Left) then
move -=cam.RightVector
end
if UserInputService:IsKeyDown(Enum.KeyCode.D) or UserInputService:IsKeyDown(Enum.KeyCode.Right) then
move +=cam.RightVector
end
if isBindHeld(U.upKey) or U.touchUp then
move +=Vector3.yAxis
end
if isBindHeld(U.downKey) or U.touchDown then
move -=Vector3.yAxis
end
end
if move.Magnitude > 0 then
move=move.Unit * U.flySpeed
end
U.flyVelocity.Velocity=move
U.flyGyro.CFrame=cam
currentRoot.AssemblyLinearVelocity=move
end)
refreshUI()
end
local function toggleFly()
if U.flyEnabled then
stopFly()
else
startFly()
end
U.notify("Fly", U.flyEnabled)
end
U.uiFadeTween=nil
U.uiScaleTween=nil
U.uiSidebarFadeTween=nil
U.uiSidebarScaleTween=nil
local function setUIVisible(visible)
if visible==U.uiVisible then
return
end
U.uiVisible=visible
if U.uiFadeTween then
U.uiFadeTween:Cancel()
end
if U.uiScaleTween then
U.uiScaleTween:Cancel()
end
if U.uiSidebarFadeTween then
U.uiSidebarFadeTween:Cancel()
end
if U.uiSidebarScaleTween then
U.uiSidebarScaleTween:Cancel()
end
local baseScale=U.uiScaleValue or 1
if visible then
U.gui.Enabled=true
U.main.GroupTransparency=1
U.mainScale.Scale=baseScale * 0.96
U.sidebar.GroupTransparency=1
U.sidebarScale.Scale=baseScale * 0.96
U.uiFadeTween=tween(U.main, 0.2, { GroupTransparency=0 })
U.uiScaleTween=tween(U.mainScale, 0.22, { Scale=baseScale }, Enum.EasingStyle.Back)
U.uiSidebarFadeTween=tween(U.sidebar, 0.2, { GroupTransparency=0 })
U.uiSidebarScaleTween=tween(U.sidebarScale, 0.22, { Scale=baseScale }, Enum.EasingStyle.Back)
U.uiFadeTween:Play()
U.uiScaleTween:Play()
U.uiSidebarFadeTween:Play()
U.uiSidebarScaleTween:Play()
else
U.uiFadeTween=tween(U.main, 0.16, { GroupTransparency=1 })
U.uiScaleTween=tween(U.mainScale, 0.16, { Scale=baseScale * 0.96 })
U.uiSidebarFadeTween=tween(U.sidebar, 0.16, { GroupTransparency=1 })
U.uiSidebarScaleTween=tween(U.sidebarScale, 0.16, { Scale=baseScale * 0.96 })
U.uiFadeTween:Play()
U.uiScaleTween:Play()
U.uiSidebarFadeTween:Play()
U.uiSidebarScaleTween:Play()
local fade=U.uiFadeTween
U.uiFadeTween.Completed:Connect(function(state)
if fade==U.uiFadeTween and state==Enum.PlaybackState.Completed and not U.uiVisible then
U.gui.Enabled=false
end
end)
end
end
U.flyToggle.MouseButton1Click:Connect(toggleFly)
if U.inFlingGame then
workspace.ChildAdded:Connect(function(model)
if model.Name ~="GrabParts" then
return
end
local grabPart=model:FindFirstChild("GrabPart")
local weld=grabPart and grabPart:FindFirstChild("WeldConstraint")
local target=weld and weld.Part1
if not target then
return
end
model:GetPropertyChangedSignal("Parent"):Connect(function()
if model.Parent then
return
end
if not U.superThrowEnabled or UserInputService:GetLastInputType() ~=Enum.UserInputType.MouseButton2 then
return
end
local velocityObject=Instance.new("BodyVelocity")
velocityObject.MaxForce=Vector3.new(math.huge, math.huge, math.huge)
velocityObject.Velocity=workspace.CurrentCamera.CFrame.LookVector * U.throwStrength
velocityObject.Parent=target
Debris:AddItem(velocityObject, 1)
end)
end)
task.spawn(function()
local replicated=game:GetService("ReplicatedStorage")
while true do
task.wait(0.01)
if U.antiGrabEnabled then
local isHeld=player:FindFirstChild("IsHeld")
if isHeld and isHeld.Value then
local events=replicated:FindFirstChild("CharacterEvents")
local struggle=events and events:FindFirstChild("Struggle")
if struggle then
pcall(function()
struggle:FireServer(player)
end)
end
end
end
end
end)
end
RunService.Heartbeat:Connect(function()
if not U.antiRagdollEnabled then
return
end
local character=player.Character
if not character then
return
end
local humanoid=character:FindFirstChildOfClass("Humanoid")
if not humanoid or humanoid.Health <=0 then
return
end
local ok=pcall(function()
humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
humanoid:SetStateEnabled(Enum.HumanoidStateType.GettingUp, true)
end)
if not ok then
return
end
local ragdolled=humanoid:FindFirstChild("Ragdolled")
if ragdolled and ragdolled:IsA("BoolValue") and ragdolled.Value then
ragdolled.Value=false
end
for _, obj in ipairs(character:GetDescendants()) do
if obj:IsA("BallSocketConstraint") and obj.Enabled then
obj.Enabled=false
end
end
pcall(function()
local state=humanoid:GetState()
local ragdollState=state==Enum.HumanoidStateType.Ragdoll or state==Enum.HumanoidStateType.FallingDown or state==Enum.HumanoidStateType.PlatformStanding
if humanoid.PlatformStand then
humanoid.PlatformStand=false
ragdollState=true
end
if ragdollState then
humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
end
end)
end)
U.speedBoostSavedHumanoid=nil
U.speedBoostSavedSpeed=nil
U.speedBoostConn=nil
local function bindSpeedBoostHumanoid(humanoid)
if U.speedBoostConn then
U.speedBoostConn:Disconnect()
U.speedBoostConn=nil
end
if humanoid then
U.speedBoostConn=humanoid:GetPropertyChangedSignal("WalkSpeed"):Connect(function()
if U.speedBoostEnabled and not U.wgotoActive and not U.followConnection and humanoid.Parent and humanoid.WalkSpeed ~=U.speedBoostValue then
humanoid.WalkSpeed=U.speedBoostValue
end
end)
end
end
local function toggleSpeedBoost()
U.speedBoostEnabled=not U.speedBoostEnabled
U.speedBoostToggle.set(U.speedBoostEnabled, true)
saveSettings()
U.notify("Speed", U.speedBoostEnabled)
end
RunService.RenderStepped:Connect(function()
local character=player.Character
local humanoid=character and character:FindFirstChildOfClass("Humanoid")
if not humanoid then
if U.speedBoostSavedHumanoid then
U.speedBoostSavedHumanoid=nil
U.speedBoostSavedSpeed=nil
bindSpeedBoostHumanoid(nil)
end
return
end
if U.wgotoActive or U.followConnection then
return
end
if U.speedBoostEnabled then
if U.speedBoostSavedHumanoid ~=humanoid then
U.speedBoostSavedHumanoid=humanoid
U.speedBoostSavedSpeed=humanoid.WalkSpeed
bindSpeedBoostHumanoid(humanoid)
end
if humanoid.WalkSpeed ~=U.speedBoostValue then
humanoid.WalkSpeed=U.speedBoostValue
end
elseif U.speedBoostSavedHumanoid then
if U.speedBoostSavedHumanoid.Parent then
U.speedBoostSavedHumanoid.WalkSpeed=U.speedBoostSavedSpeed or 16
end
U.speedBoostSavedHumanoid=nil
U.speedBoostSavedSpeed=nil
bindSpeedBoostHumanoid(nil)
end
end)
U.noclipSaved={}
U.wasNoclip=false
U.chamsHighlights={}
U.chamsClock=0
local function clearChams()
for _, highlight in pairs(U.chamsHighlights) do
if highlight and highlight.Parent then
highlight:Destroy()
end
end
U.chamsHighlights={}
end
local function updateChams()
if not U.chamsEnabled then
if next(U.chamsHighlights) then
clearChams()
end
return
end
for _, other in ipairs(Players:GetPlayers()) do
if other ~=player then
local otherCharacter=other.Character
if otherCharacter then
local highlight=U.chamsHighlights[otherCharacter]
if not highlight or highlight.Parent ~=otherCharacter then
if highlight then
highlight:Destroy()
end
local oldChams=otherCharacter:FindFirstChild("AsterionChams")
if oldChams then
oldChams:Destroy()
end
highlight=Instance.new("Highlight")
highlight.Name="AsterionChams"
highlight.Adornee=otherCharacter
highlight.FillColor=Color3.fromRGB(255, 70, 70)
highlight.OutlineColor=Color3.fromRGB(255, 255, 255)
highlight.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
highlight.Parent=otherCharacter
U.chamsHighlights[otherCharacter]=highlight
end
highlight.FillTransparency=math.clamp(U.chamsTransparency / 100, 0, 1)
highlight.OutlineTransparency=U.chamsOutline and 0 or 1
end
end
end
for otherCharacter, highlight in pairs(U.chamsHighlights) do
if not otherCharacter.Parent then
if highlight then
highlight:Destroy()
end
U.chamsHighlights[otherCharacter]=nil
end
end
end
U.forceJumpWasDown=false
U.forceJumpCooldown=0
local function forceJumpGrounded(state)
return state==Enum.HumanoidStateType.Running
or state==Enum.HumanoidStateType.RunningNoPhysics
or state==Enum.HumanoidStateType.Landed
or state==Enum.HumanoidStateType.Climbing
end
local function doForceJump(humanoid, root, state)
if humanoid.PlatformStand then
humanoid.PlatformStand=false
end
pcall(function()
humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
humanoid:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
end)
humanoid.Jump=true
if not forceJumpGrounded(state) then
return
end
pcall(function()
humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
end)
local jumpVelocity=0
if humanoid.UseJumpPower then
jumpVelocity=humanoid.JumpPower
else
jumpVelocity=math.sqrt(2 * workspace.Gravity * humanoid.JumpHeight)
end
if not jumpVelocity or jumpVelocity <=0 then
jumpVelocity=50
end
local velocity=root.AssemblyLinearVelocity
if velocity.Y < jumpVelocity * 0.9 then
root.AssemblyLinearVelocity=Vector3.new(velocity.X, jumpVelocity, velocity.Z)
end
end
RunService.Heartbeat:Connect(function(deltaTime)
if U.forceJumpCooldown > 0 then
U.forceJumpCooldown=math.max(0, U.forceJumpCooldown - deltaTime)
end
if not U.forceJumpEnabled then
U.forceJumpWasDown=false
return
end
if UserInputService:GetFocusedTextBox() ~=nil then
U.forceJumpWasDown=false
return
end
local down=UserInputService:IsKeyDown(Enum.KeyCode.Space)
if not down then
U.forceJumpWasDown=false
return
end
local justPressed=not U.forceJumpWasDown
U.forceJumpWasDown=true
if U.flyEnabled or U.selfFlingActive then
return
end
if not justPressed and U.forceJumpCooldown > 0 then
return
end
local character=player.Character
local humanoid=character and character:FindFirstChildOfClass("Humanoid")
local root=character and character:FindFirstChild("HumanoidRootPart")
if not humanoid or humanoid.Health <=0 or not root then
return
end
local state=humanoid:GetState()
local airborne=state==Enum.HumanoidStateType.Jumping
or state==Enum.HumanoidStateType.Freefall
or state==Enum.HumanoidStateType.FallingDown
or state==Enum.HumanoidStateType.Ragdoll
if airborne then
return
end
if not forceJumpGrounded(state) then
return
end
if humanoid.FloorMaterial==Enum.Material.Air or root.AssemblyLinearVelocity.Y > 2 then
return
end
local rayParams=RaycastParams.new()
rayParams.FilterType=Enum.RaycastFilterType.Exclude
rayParams.FilterDescendantsInstances={character}
local floorHit=workspace:Raycast(root.Position, Vector3.new(0, -8, 0), rayParams)
if not floorHit or root.Position.Y - floorHit.Position.Y > 4.5 then
return
end
doForceJump(humanoid, root, state)
U.forceJumpCooldown=0.18
end)
U.nametagGuis={}
local function clearNametags()
for _, gui in pairs(U.nametagGuis) do
if gui and gui.Parent then
gui:Destroy()
end
end
U.nametagGuis={}
end
local function updateNametags()
if not U.nametagsEnabled then
if next(U.nametagGuis) then
clearNametags()
end
return
end
for _, other in ipairs(Players:GetPlayers()) do
if other ~=player then
local otherCharacter=other.Character
local head=otherCharacter and otherCharacter:FindFirstChild("Head")
if head then
local gui=U.nametagGuis[other]
if not gui or gui.Parent ~=head then
if gui then
gui:Destroy()
end
local oldTag=head:FindFirstChild("AsterionNametag")
if oldTag then
oldTag:Destroy()
end
gui=Instance.new("BillboardGui")
gui.Name="AsterionNametag"
gui.Adornee=head
gui.Size=UDim2.fromOffset(220, 40)
gui.StudsOffset=Vector3.new(0, 2.2, 0)
gui.AlwaysOnTop=true
gui.LightInfluence=0
local textLabel=Instance.new("TextLabel")
textLabel.Name="Label"
textLabel.BackgroundTransparency=1
textLabel.Size=UDim2.fromScale(1, 1)
textLabel.Font=U.FONT_BOLD
textLabel.TextColor3=Color3.fromRGB(255, 255, 255)
textLabel.TextStrokeColor3=Color3.fromRGB(0, 0, 0)
textLabel.TextStrokeTransparency=0.35
textLabel.Text=U.nametagsUseUsername and other.Name or other.DisplayName
textLabel.TextSize=U.nametagsSize
textLabel.Parent=gui
gui.Parent=head
U.nametagGuis[other]=gui
end
local textLabel=gui:FindFirstChild("Label")
if textLabel then
textLabel.Text=U.nametagsUseUsername and other.Name or other.DisplayName
textLabel.TextSize=U.nametagsSize
end
gui.MaxDistance=U.nametagsRange > 0 and U.nametagsRange or 100000
end
end
end
for other, gui in pairs(U.nametagGuis) do
local head=other.Character and other.Character:FindFirstChild("Head")
if not other.Parent or gui.Parent ~=head then
if gui then
gui:Destroy()
end
U.nametagGuis[other]=nil
end
end
end
local oldBindsGui=player.PlayerGui:FindFirstChild("AsterionBinds")
if oldBindsGui then
oldBindsGui:Destroy()
end
U.bindsGui=Instance.new("ScreenGui")
U.bindsGui.Name="AsterionBinds"
U.bindsGui.ResetOnSpawn=false
U.bindsGui.DisplayOrder=4
U.bindsGui.IgnoreGuiInset=true
U.bindsGui.Parent=player:WaitForChild("PlayerGui")
U.bindsFrame=Instance.new("Frame")
U.bindsFrame.Name="BindsPanel"
U.bindsFrame.AnchorPoint=Vector2.new(1, 0.5)
U.bindsFrame.Position=UDim2.new(1, -12, 0.5, 0)
U.bindsFrame.AutomaticSize=Enum.AutomaticSize.Y
U.bindsFrame.Size=UDim2.fromOffset(168, 0)
U.bindsFrame.BackgroundColor3=U.PANEL
U.bindsFrame.BackgroundTransparency=0.12
U.bindsFrame.BorderSizePixel=0
U.bindsFrame.Visible=false
U.bindsFrame.Parent=U.bindsGui
corner(U.bindsFrame, 10)
hairline(U.bindsFrame, 0.85)
local bindsPadding=Instance.new("UIPadding")
bindsPadding.PaddingTop=UDim.new(0, 8)
bindsPadding.PaddingBottom=UDim.new(0, 8)
bindsPadding.PaddingLeft=UDim.new(0, 10)
bindsPadding.PaddingRight=UDim.new(0, 10)
bindsPadding.Parent=U.bindsFrame
local bindsLayout=Instance.new("UIListLayout")
bindsLayout.Padding=UDim.new(0, 4)
bindsLayout.SortOrder=Enum.SortOrder.LayoutOrder
bindsLayout.Parent=U.bindsFrame
local bindsHudModules={
{ name="Fly", field="toggleKey" },
{ name="Speed", field="speedBoostKey" },
{ name="Click TP", field="clickTpKey" },
{ name="Self-Fling", field="selfFlingKey" },
{ name="Aimlock", field="aimlockKey" },
{ name="Unlock Mouse", field="unlockKey" },
}
table.insert(bindsHudModules, 2, { name="Noclip", field="noclipKey" })
U.bindsHudSignature=nil
U.updateBindsHud=function()
if not U.bindsFrame then
return
end
if not U.bindsHudEnabled then
U.bindsFrame.Visible=false
return
end
local entries={}
for _, module in ipairs(bindsHudModules) do
local key=U[module.field]
if key then
table.insert(entries, { name=module.name, key=bindDisplayLabel(key) })
end
end
if U.uiKey then
table.insert(entries, { name="Menu", key=bindDisplayLabel(U.uiKey) })
end
local signature=""
for _, entry in ipairs(entries) do
signature=signature .. entry.name .. "=" .. entry.key .. ";"
end
if signature ~=U.bindsHudSignature then
U.bindsHudSignature=signature
for _, child in ipairs(U.bindsFrame:GetChildren()) do
if child:IsA("Frame") then
child:Destroy()
end
end
for index, entry in ipairs(entries) do
local row=Instance.new("Frame")
row.Name="BindRow"
row.LayoutOrder=index
row.Size=UDim2.new(1, 0, 0, 22)
row.BackgroundTransparency=1
row.Parent=U.bindsFrame
local nameLabel=Instance.new("TextLabel")
nameLabel.Name="ModuleName"
nameLabel.BackgroundTransparency=1
nameLabel.Size=UDim2.new(1, -76, 1, 0)
nameLabel.Position=UDim2.fromOffset(0, 0)
nameLabel.Font=U.FONT_MEDIUM
nameLabel.TextSize=13
nameLabel.TextColor3=U.TITLE_TEXT
nameLabel.TextXAlignment=Enum.TextXAlignment.Left
nameLabel.Text=entry.name
nameLabel.Parent=row
local keyLabelText=Instance.new("TextLabel")
keyLabelText.Name="BindKey"
keyLabelText.AnchorPoint=Vector2.new(1, 0)
keyLabelText.BackgroundTransparency=1
keyLabelText.Size=UDim2.fromOffset(76, 22)
keyLabelText.Position=UDim2.new(1, 0, 0, 0)
keyLabelText.Font=U.FONT_BOLD
keyLabelText.TextSize=12
keyLabelText.TextColor3=U.LABEL_TEXT
keyLabelText.TextXAlignment=Enum.TextXAlignment.Right
keyLabelText.Text=entry.key
keyLabelText.Parent=row
end
end
U.bindsFrame.Visible=true
end
U.updateBindsHud()
local function resolveDevicePlatformEnum(profile)
for _, name in ipairs(profile.platformNames or { profile.platform }) do
local ok, value=pcall(function()
return Enum.Platform[name]
end)
if ok and value then
return value
end
end
local ok, fallback=pcall(function()
return Enum.Platform.Windows
end)
if ok then
return fallback
end
return nil
end
local function resolveDeviceInputEnum(profile)
local ok, value=pcall(function()
return Enum.UserInputType[profile.lastInput]
end)
if ok and value then
return value
end
local okFallback, fallback=pcall(function()
return Enum.UserInputType.MouseMovement
end)
if okFallback then
return fallback
end
return nil
end
U.installFpsSpoofHook=function()
if U.fpsSpoofHookInstalled then
return
end
U.fpsSpoofHookInstalled=true
local okStats, stats=pcall(function()
return game:GetService("Stats")
end)
local perf=nil
if okStats and stats then
local okPerf, result=pcall(function()
return stats.PerformanceStats
end)
if okPerf then
perf=result
end
U.fpsSpoofStats=stats
U.fpsSpoofPerformance=perf
end
local okUserInput, userInput=pcall(function()
return game:GetService("UserInputService")
end)
if not okUserInput then
userInput=nil
end
local okGuiService, guiService=pcall(function()
return game:GetService("GuiService")
end)
if not okGuiService then
guiService=nil
end
local okVrService, vrService=pcall(function()
return game:GetService("VRService")
end)
if not okVrService then
vrService=nil
end
local hookState={
enabled=U.fpsSpoofEnabled==true,
perf=perf,
userInput=userInput,
guiService=guiService,
vrService=vrService,
}
U.fpsSpoofHookState=hookState
local platformEnumCache={}
local inputEnumCache={}
local function selectedPlatformEnum(profile)
local cached=platformEnumCache[profile.value]
if cached ~=nil then
return cached or nil
end
local value=resolveDevicePlatformEnum(profile)
platformEnumCache[profile.value]=value or false
return value
end
local function selectedInputEnum(profile)
local cached=inputEnumCache[profile.value]
if cached ~=nil then
return cached or nil
end
local value=resolveDeviceInputEnum(profile)
inputEnumCache[profile.value]=value or false
return value
end
local function selectedGamepads(profile)
if not profile.gamepad then
return {}
end
local ok, gamepad=pcall(function()
return Enum.UserInputType.Gamepad1
end)
if ok and gamepad then
return { gamepad }
end
return {}
end
local function spoofIndex(self, key)
if not U.fpsSpoofEnabled then
return nil
end
if perf and self==perf and key=="FrameTime" then
return U.fpsSpoofFrameTime
end
local isUserInput=userInput and self==userInput
local isGuiService=guiService and self==guiService
local isVrService=vrService and self==vrService
if not isUserInput and not isGuiService and not isVrService then
return nil
end
local profile=U.deviceSpoofGetProfile()
if not profile then
return nil
end
if isUserInput then
if key=="TouchEnabled" or key=="TouchscreenEnabled" then
return profile.touch
elseif key=="KeyboardEnabled" then
return profile.keyboard
elseif key=="MouseEnabled" then
return profile.mouse
elseif key=="GamepadEnabled" then
return profile.gamepad
elseif key=="VREnabled" then
return profile.vr
elseif key=="GetPlatform" then
return function()
return selectedPlatformEnum(profile)
end
elseif key=="GetLastInputType" then
return function()
return selectedInputEnum(profile)
end
elseif key=="GetConnectedGamepads" then
return function()
return selectedGamepads(profile)
end
end
elseif isGuiService then
if key=="IsTenFootInterface" then
return function()
return profile.tenFoot
end
end
elseif isVrService then
if key=="VREnabled" then
return profile.vr
end
end
return nil
end
local function spoofNamecall(self)
if not U.fpsSpoofEnabled then
return nil
end
if type(getnamecallmethod) ~="function" then
return nil
end
local method=getnamecallmethod()
if not method then
return nil
end
if userInput and self==userInput then
if method=="GetPlatform" then
local profile=U.deviceSpoofGetProfile()
if profile then
return selectedPlatformEnum(profile)
end
elseif method=="GetLastInputType" then
local profile=U.deviceSpoofGetProfile()
if profile then
return selectedInputEnum(profile)
end
elseif method=="GetConnectedGamepads" then
local profile=U.deviceSpoofGetProfile()
if profile then
return selectedGamepads(profile)
end
end
elseif guiService and self==guiService and method=="IsTenFootInterface" then
local profile=U.deviceSpoofGetProfile()
if profile then
return profile.tenFoot
end
end
return nil
end
local function hideHook(fn)
if type(newcclosure)=="function" then
local ok, wrapped=pcall(newcclosure, fn)
if ok and type(wrapped)=="function" then
return wrapped
end
end
return fn
end
local namecallFactory=nil
local function getNamecallFactory()
if namecallFactory ~=nil then
return namecallFactory or nil
end
local loader=nil
if type(loadstring)=="function" then
loader=loadstring
elseif type(load)=="function" then
loader=load
end
if type(loader) ~="function" then
namecallFactory=false
return nil
end
		local okLoad, chunk=pcall(loader, [[
return function(handler, state)
	return function(self, ...)
		if state.enabled then
			local userInput = state.userInput
			local guiService = state.guiService
			if self == userInput or self == guiService then
				local spoofed = handler(self)
				if spoofed ~= nil then
					return spoofed
				end
			end
		end
		local fallback = state.oldNamecall
		if type(fallback) == "function" then
			return fallback(self, ...)
		end
		return nil
	end
end
]])
if not okLoad or type(chunk) ~="function" then
namecallFactory=false
return nil
end
local okRun, factory=pcall(chunk)
if not okRun or type(factory) ~="function" then
namecallFactory=false
return nil
end
namecallFactory=factory
return factory
end
local function makeNamecallHook(state)
local factory=getNamecallFactory()
if not factory then
return nil
end
local ok, wrapper=pcall(factory, spoofNamecall, state)
if not ok or type(wrapper) ~="function" then
return nil
end
return hideHook(wrapper)
end
local hookedIndex=false
local hookedNamecall=false
if type(hookmetamethod)=="function" then
local oldIndex
local okIndexHook=pcall(function()
oldIndex=hookmetamethod(game, "__index", hideHook(function(self, key)
if hookState.enabled and (
(hookState.perf and self==hookState.perf)
or (hookState.userInput and self==hookState.userInput)
or (hookState.guiService and self==hookState.guiService)
or (hookState.vrService and self==hookState.vrService)
) then
local spoofed=spoofIndex(self, key)
if spoofed ~=nil then
return spoofed
end
end
if type(oldIndex)=="function" then
return oldIndex(self, key)
end
return nil
end))
end)
hookedIndex=okIndexHook and type(oldIndex)=="function"
local oldNamecall
local namecallState={
enabled=hookState.enabled,
userInput=userInput,
guiService=guiService,
oldNamecall=nil,
}
U.fpsSpoofNamecallState=namecallState
local namecallWrapper=makeNamecallHook(namecallState)
if namecallWrapper then
local okNamecallHook=pcall(function()
oldNamecall=hookmetamethod(game, "__namecall", namecallWrapper)
end)
hookedNamecall=okNamecallHook and type(oldNamecall)=="function"
if hookedNamecall then
namecallState.oldNamecall=oldNamecall
end
end
end
if (not hookedIndex or not hookedNamecall) and type(getrawmetatable)=="function" and type(setreadonly)=="function" then
local okMt, mt=pcall(getrawmetatable, game)
if okMt and mt then
pcall(function()
setreadonly(mt, false)
if not hookedIndex and type(mt.__index)=="function" then
local previous=mt.__index
mt.__index=hideHook(function(self, key)
if hookState.enabled and (
(hookState.perf and self==hookState.perf)
or (hookState.userInput and self==hookState.userInput)
or (hookState.guiService and self==hookState.guiService)
or (hookState.vrService and self==hookState.vrService)
) then
local spoofed=spoofIndex(self, key)
if spoofed ~=nil then
return spoofed
end
end
return previous(self, key)
end)
hookedIndex=true
end
if not hookedNamecall and type(mt.__namecall)=="function" then
local previous=mt.__namecall
local namecallState={
enabled=hookState.enabled,
userInput=userInput,
guiService=guiService,
oldNamecall=previous,
}
U.fpsSpoofNamecallState=namecallState
local namecallWrapper=makeNamecallHook(namecallState)
if namecallWrapper then
mt.__namecall=namecallWrapper
hookedNamecall=true
end
end
setreadonly(mt, true)
end)
end
end
end
if U.fpsSpoofEnabled then
U.installFpsSpoofHook()
end
RunService.RenderStepped:Connect(function(deltaTime)
if U.fpsGui.Enabled ~=U.fpsCounterEnabled then
U.fpsGui.Enabled=U.fpsCounterEnabled
end
if U.fpsSpoofEnabled then
if U.fpsSpoofAmount > 0 then
U.fpsSpoofValue=U.fpsSpoofAmount
else
U.fpsSpoofValue=math.random(2000, 2500)
end
U.fpsSpoofFrameTime=1 / U.fpsSpoofValue
local profile=U.deviceSpoofGetProfile()
if profile then
U.fpsSpoofPayload.Platform=profile.platform
U.fpsSpoofPayload.Device=profile.device
if profile.resolutionX then
U.fpsSpoofPayload.ResolutionX=profile.resolutionX
end
if profile.resolutionY then
U.fpsSpoofPayload.ResolutionY=profile.resolutionY
end
end
if not U.fpsSpoofRemote or not U.fpsSpoofRemote.Parent then
local now=os.clock()
if now - U.fpsSpoofRemoteCheckAt >=1 then
U.fpsSpoofRemoteCheckAt=now
local ok, remote=pcall(function()
local replicatedStorage=game:GetService("ReplicatedStorage")
return replicatedStorage:FindFirstChild("RequestData")
end)
if ok and remote and remote:IsA("RemoteEvent") then
U.fpsSpoofRemote=remote
else
U.fpsSpoofRemote=nil
end
end
end
if U.fpsSpoofRemote then
U.fpsSpoofPayload.FPS=U.fpsSpoofValue
pcall(function()
U.fpsSpoofRemote:FireServer(U.fpsSpoofPayload)
end)
end
end
if U.fpsCounterEnabled then
if U.fpsSpoofEnabled then
U.fpsLabel.Text="FPS: " .. tostring(U.fpsSpoofValue)
else
U.fpsFrames +=1
U.fpsAccum +=deltaTime
if U.fpsAccum >=0.25 then
U.fpsValue=math.floor(U.fpsFrames / U.fpsAccum + 0.5)
U.fpsFrames=0
U.fpsAccum=0
U.fpsLabel.Text="FPS: " .. tostring(U.fpsValue)
end
end
end
if U.noFogEnabled or U.fullbrightEnabled or U.lightingNoFogActive or U.lightingFullbrightActive then
U.applyLightingOverrides()
end
end)
RunService.Heartbeat:Connect(function(deltaTime)
local character=player.Character
if U.noclipEnabled then
U.wasNoclip=true
if character then
for _, part in ipairs(character:GetDescendants()) do
if part:IsA("BasePart") then
if U.noclipSaved[part]==nil then
U.noclipSaved[part]=part.CanCollide
end
part.CanCollide=false
end
end
end
elseif U.wasNoclip then
U.wasNoclip=false
for part, state in pairs(U.noclipSaved) do
if part.Parent then
part.CanCollide=state
end
end
U.noclipSaved={}
end
U.chamsClock +=deltaTime
if U.chamsClock >=0.25 then
U.chamsClock=0
updateChams()
updateNametags()
U.updateBindsHud()
end
end)
if U.inChickenGame then
task.spawn(function()
local tracked={}
local lastScan=0
while true do
task.wait(0.05)
if U.autoEggsEnabled then
local now=os.clock()
if now - lastScan >=0.5 then
lastScan=now
tracked={}
for _, obj in ipairs(workspace:GetDescendants()) do
if obj.Name=="Eggs" then
for _, desc in ipairs(obj:GetDescendants()) do
local className=desc.ClassName
if className=="TouchInterest" or className=="TouchTransmitter" then
local part=desc.Parent
if part and part:IsA("BasePart") then
table.insert(tracked, part)
end
end
end
end
end
end
local character=player.Character
local root=character and character:FindFirstChild("HumanoidRootPart")
if root then
for _, part in ipairs(tracked) do
if part.Parent then
pcall(firetouchinterest, root, part, 0)
pcall(firetouchinterest, root, part, 1)
pcall(firetouchinterest, part, root, 0)
pcall(firetouchinterest, part, root, 1)
end
end
end
else
tracked={}
lastScan=0
end
end
end)
end
if U.inPilgrammedGame then
local CollectionService=game:GetService("CollectionService")
local PILG_DEF={
range=44,
pressRange=34,
leadBuffer=0.52,
minLead=0.48,
maxLead=1.2,
perfectWindow=0.72,
preblockLead=0,
keepAfter=0.04,
reblockDelay=0.4,
reblockOnset=0.32,
reblockGap=0.6,
defaultHitOffset=0.55,
loopHitFraction=0.68,
projectileRange=70,
projectileLead=0.3,
warningMargin=4,
learnRate=0.5,
}
local blockState={
blocking=false,
blockStart=0,
lastPress=0,
sawBlockingChild=false,
holdUntil=0,
keyDown=false,
forceRelease=false,
releasing=false,
releasingAt=0,
fastReuse=false,
coveredUntil=0,
keepUntil=0,
}
local learnedOffsets={}
local animInfo={}
local enemyState={}
local projectileState={}
local warningThreats={}
local warningSeq=0
local mobSeen={}
local projSeen={}
local pingCache={ value=0.12, checkedAt=-1 }
local blockHitPendingAt=nil
local lastHumHealth=nil
local recentPresses={}
local hitQueue={}
local hitSeq=0
local animNames={}
local function getBlockRemote()
return U.pilgRemote("Block")
end
local function sendBlock(remote, state)
return pcall(function()
if remote:IsA("RemoteFunction") then
remote:InvokeServer(state)
else
remote:FireServer(state)
end
end)
end
local function pingSeconds(now)
if now - pingCache.checkedAt < 1 then
return pingCache.value
end
pingCache.checkedAt=now
pcall(function()
local stats=game:GetService("Stats")
local item=stats.Network.ServerStatsItem["Data Ping"]
local ms=item and item:GetValue()
if type(ms)=="number" and ms > 0 then
pingCache.value=math.clamp(ms / 1000, 0.03, 0.6)
end
end)
return pingCache.value
end
local function leadFor(ping)
local p=ping or pingCache.value
return math.clamp(p * 0.5 + PILG_DEF.leadBuffer, PILG_DEF.minLead, PILG_DEF.maxLead)
end
local function blockKey()
return U.pilgControlKey("Block", Enum.KeyCode.F)
end
local function pressBlock(now)
local remote=getBlockRemote()
if not remote then
return false
end
pcall(function()
U.pilgSuppressKey(blockKey())
end)
if not sendBlock(remote, true) then
return false
end
blockState.blocking=true
blockState.blockStart=now
blockState.lastPress=now
blockState.keyDown=false
blockState.sawBlockingChild=false
blockState.forceRelease=false
blockState.releasing=false
blockState.fastReuse=false
blockState.coveredUntil=now + leadFor(pingSeconds(now)) + 0.25
blockState.keepUntil=now + 0.35
return true
end
local function releaseBlock(now, fast)
local remote=getBlockRemote()
if remote then
sendBlock(remote, false)
end
blockState.blocking=false
blockState.blockStart=0
blockState.lastPress=now
blockState.holdUntil=0
blockState.forceRelease=false
blockState.keyDown=false
blockState.releasing=true
blockState.releasingAt=now
blockState.fastReuse=fast==true
blockState.coveredUntil=0
blockState.keepUntil=0
end
local function hitOffset(animId)
if animId and learnedOffsets[animId] then
return learnedOffsets[animId]
end
if animId and animInfo[animId] then
local info=animInfo[animId]
if type(info.length)=="number" and info.length > 0 then
if info.looped then
return math.clamp(info.length * PILG_DEF.loopHitFraction, 0.15, 2.0)
end
return math.clamp(info.length * 0.55, 0.15, 1.5)
end
end
return PILG_DEF.defaultHitOffset
end
local function learnOffset(animId, observed)
if not animId or type(observed) ~="number" then
return
end
observed=math.clamp(observed, 0.05, 3.0)
local prev=learnedOffsets[animId]
if prev then
learnedOffsets[animId]=prev + (observed - prev) * PILG_DEF.learnRate
else
learnedOffsets[animId]=observed
end
end
local animMapReady=false
local function buildAnimNames()
if animMapReady then
return
end
local okCount=0
pcall(function()
local rs=game:GetService("ReplicatedStorage")
local mobs=rs:FindFirstChild("Mobs")
if mobs then
for _, d in ipairs(mobs:GetDescendants()) do
if d:IsA("Animation") then
local ok, id=pcall(function()
return d.AnimationId
end)
if ok and type(id)=="string" and #id > 0 and not animNames[id] then
animNames[id]=d.Name
okCount=okCount + 1
end
end
end
end
end)
if okCount > 0 then
animMapReady=true
end
end
local function normalizeName(name)
if type(name) ~="string" then
return nil
end
return string.lower((string.gsub(name, "%s+", "")))
end
local NON_ATTACK_ANIMS={
idle=true, idle2=true, actualidle=true, shieldidle=true,
walk=true, walk2=true, walking=true,
run=true, running=true, fastrun=true, run2=true,
sprint=true, sprinting=true,
jump=true, fall=true, fall2=true, land=true,
roll=true, roll2=true, rollleft=true, rollright=true,
leftroll=true, rightroll=true, rollback=true,
dodge=true, dodge1=true, dodge2=true, dodge3=true,
strafe=true, strafeleft=true, straferight=true,
sidestep=true, backstep=true, step=true, slide=true,
crawl=true, hop=true, retreat=true, rise=true,
flip=true, unflip=true, climb=true, swim=true, fly=true,
float=true, hover=true, glide=true,
stagger=true, otherstagger=true, phasestagger=true,
stun=true, stunned=true, stun1=true, stun2=true,
frozen=true, death=true, dead=true, die=true, dying=true,
knockdown=true, knockout=true, knockedout=true,
spawn=true, despawn=true, appear=true, disappear=true,
disappearalt=true, vanish=true, respawn=true, emerge=true,
wakeup=true, done=true, unagro=true, ready=true,
start=true, intro=true, entrance=true,
sit=true, sleep=true, hide=true, hide2=true, hiding=true,
taunt=true, growl=true, smileandwave=true, dance=true,
pose=true, pose1=true, pose2=true, pose3=true, pose4=true,
talk=true, whistle=true, laugh=true, cheer=true, cry=true,
sob=true, weep=true, tears=true, sneeze=true, panic=true,
surprise=true, point=true, drink=true, eat=true, bottle=true,
reload=true, load=true, sharpen=true, sheathe=true,
unsheath=true, draw=true, heal=true, buff=true, rage=true,
angry=true, chargedup=true, enrage=true, transform=true,
phase=true, phase2=true, secondphase=true,
parry=true, parry1=true, parry2=true, parried=true,
block=true, blockhit=true, guard=true, shield=true,
exhaust=true, mad=true, hold=true, prepare=true, windup=true,
equip=true, unequip=true, burn=true, burning=true,
victory=true, defeat=true, default=true, stand=true, turn=true,
}
local NON_ATTACK_PREFIXES={
"dodge", "strafe", "pose", "parry", "stun",
}
local NON_ATTACK_SUFFIXES={
"idle", "stagger", "parried", "windup", "recovery", "recover",
"prepare", "success",
}
local ATTACK_HINTS={
"slash", "slam", "sweep", "spin", "breath", "attack", "bite", "claw",
"punch", "kick", "hit", "shoot", "shot", "cast", "beam", "strike", "smash",
"charge", "lunge", "stab", "sting", "tail", "head", "dash", "throw", "spit",
"fire", "blast", "wave", "roar", "scream", "crush", "stomp", "quake",
"fist", "heavy", "overhead", "uppercut", "bash", "flurry", "thrash",
"whirl", "cleave", "thrust", "execute", "grab", "chomp", "spear",
"gun", "cannon", "laser", "saw", "acid", "rock", "meteor", "nova",
}
local function isNonAttackName(name)
local n=normalizeName(name)
if not n or n=="" then
return false
end
if NON_ATTACK_ANIMS[n] then
return true
end
for _, prefix in ipairs(NON_ATTACK_PREFIXES) do
if string.sub(n, 1, #prefix)==prefix then
return true
end
end
for _, suffix in ipairs(NON_ATTACK_SUFFIXES) do
if string.sub(n, -#suffix)==suffix then
return true
end
end
return false
end
local function looksLikeAttackName(name)
local n=normalizeName(name)
if not n then
return false
end
for _, hint in ipairs(ATTACK_HINTS) do
if string.find(n, hint, 1, true) then
return true
end
end
return false
end
local function animNameOf(anim, id)
if id and animNames[id] then
return animNames[id]
end
local ok, n=pcall(function()
return anim.Name
end)
if ok and type(n)=="string" and n ~="" and n ~="Animation" then
return n
end
return nil
end
local function isTurtle(inst)
return inst ~=nil and string.find(string.lower(inst.Name), "turtle", 1, true) ~=nil
end
local function isEnraged(inst)
local hum=inst and (inst:FindFirstChild("Human") or inst:FindFirstChildOfClass("Humanoid"))
return hum ~=nil and hum.MaxHealth > 0 and hum.Health <=hum.MaxHealth * 0.5
end
local function playerRoot()
local char=player.Character
if not char then
return nil
end
return char:FindFirstChild("HumanoidRootPart") or char.PrimaryPart
end
local function pruneQueue(now)
for i=#hitQueue, 1, -1 do
local ent=hitQueue[i]
local dead=false
if ent.pressed then
dead=now - (ent.pressedAt or now) > 0.45
else
dead=now > ent.due + 0.3
end
if not dead and ent.check then
local ok, valid=pcall(ent.check)
if not (ok and valid) then
dead=true
end
end
if dead then
table.remove(hitQueue, i)
end
end
end
local function nextUnpressed(now)
local best
for _, ent in ipairs(hitQueue) do
if not ent.pressed and (ent.due >=now - 0.06 or ent.kind=="preblock") then
if not best or ent.due < best.due then
best=ent
end
end
end
return best
end
local function addHit(inst, name, animId, due, windup, check)
local now=os.clock()
if type(due) ~="number" or due < now + 0.1 then
return nil
end
for _, e in ipairs(hitQueue) do
if e.inst==inst and e.animId==animId and math.abs(e.due - due) < 0.08 then
return nil
end
end
hitSeq=hitSeq + 1
local ent={
seq=hitSeq,
inst=inst,
name=name,
animId=animId,
due=due,
windup=windup,
check=check,
pressed=false,
}
hitQueue[#hitQueue + 1]=ent
if blockState.blocking and blockState.coveredUntil > now and due <=blockState.coveredUntil and due >=now - 0.02 then
ent.pressed=true
ent.pressedAt=blockState.lastPress
if due + PILG_DEF.keepAfter > blockState.keepUntil then
blockState.keepUntil=due + PILG_DEF.keepAfter
end
end
return ent
end
local function mobCheck(inst)
return function()
local root=playerRoot()
if not root or not inst or inst.Parent==nil then
return false
end
local hum=inst:FindFirstChild("Human") or inst:FindFirstChildOfClass("Humanoid")
if not hum or hum.Health <=0 then
return false
end
local mobRoot=inst.PrimaryPart or inst:FindFirstChild("HumanoidRootPart") or hum.RootPart
if not mobRoot then
return false
end
return (mobRoot.Position - root.Position).Magnitude <=PILG_DEF.pressRange + 10
end
end
local TURTLE_BREATH={ 1.07, 1.27, 1.47, 1.67, 1.87, 2.07 }
local TURTLE_SPIN_NORMAL={ 1.0, 1.3, 1.6, 1.9, 2.2 }
local TURTLE_SPIN_ENRAGED={ 1.0, 1.2, 1.4, 1.6 }
local function addPreblock(inst, groupName, firstDue, lastDue, group, check)
local now=os.clock()
if lastDue < now + 0.1 then
return nil
end
for _, e in ipairs(hitQueue) do
if e.kind=="preblock" and e.inst==inst and e.name==groupName and math.abs(e.holdUntil - lastDue) < 0.1 then
return e
end
end
local due=firstDue - PILG_DEF.preblockLead
if due < now - 0.03 then
due=now
end
hitSeq=hitSeq + 1
local ent={
kind="preblock",
seq=hitSeq,
inst=inst,
name=groupName,
due=due,
holdUntil=lastDue,
check=check,
pressed=false,
group=group,
}
hitQueue[#hitQueue + 1]=ent
return ent
end
local function scheduleTurtle(es, inst, name, animId, startTime)
if name=="tailslam" then
return
end
local enraged=isEnraged(inst)
local check=mobCheck(inst)
local function add(offset)
addHit(inst, name, animId, startTime + offset, startTime, check)
end
if name=="sweep" then
add(1.05)
elseif name=="headslam" then
add(0.6625)
elseif name=="slash1" or name=="slash2" then
if enraged then
add(0.6666667)
else
add(0.8)
end
elseif name=="breath" then
for _, offset in ipairs(TURTLE_BREATH) do
add(offset)
end
elseif name=="spinstart" or name=="spin" then
local offsets
if name=="spinstart" then
es.spinUntil=startTime + 2.9
if enraged then
offsets=TURTLE_SPIN_ENRAGED
else
offsets=TURTLE_SPIN_NORMAL
end
else
if es.spinUntil and startTime <=es.spinUntil then
return
end
es.spinUntil=startTime + 2.2
if enraged then
offsets={ 0.2, 0.4, 0.6, 0.8 }
else
offsets={ 0.2, 0.5, 0.8, 1.1, 1.4 }
end
end
local group={}
local firstDue, lastDue
for _, offset in ipairs(offsets) do
local due=startTime + offset
local ent=addHit(inst, name, animId, due, startTime, check)
if ent then
ent.group=group
group[#group + 1]=ent
if not firstDue or due < firstDue then
firstDue=due
end
if not lastDue or due > lastDue then
lastDue=due
end
end
end
if firstDue and lastDue then
addPreblock(inst, name, firstDue, lastDue, group, check)
end
end
end
local function scheduleAttack(es, inst, name, animId, startTime, now)
local n=normalizeName(name)
if not n or isNonAttackName(n) then
return
end
if isTurtle(inst) then
if n=="sweep" or n=="headslam" or n=="tailslam" or n=="slash1" or n=="slash2" or n=="breath" or n=="spinstart" or n=="spin" then
scheduleTurtle(es, inst, n, animId, startTime)
return
end
end
addHit(inst, name, animId, startTime + hitOffset(animId), startTime, mobCheck(inst))
end
local function onParry(now)
for _, ent in ipairs(hitQueue) do
if ent.animId and ent.windup and ent.pressed and ent.pressedAt and now - ent.pressedAt <=0.7 then
learnOffset(ent.animId, now - ent.windup)
end
if not ent.pressed and ent.due and ent.due >=now - 0.05 and ent.due <=now + 0.22 then
ent.pressed=true
ent.pressedAt=now
end
end
end
local function canAct(char)
if not char or UserInputService:GetFocusedTextBox() ~=nil then
return false
end
if char:FindFirstChild("InDialog") then
return false
end
local cooldown=char:FindFirstChild("Cooldown")
if cooldown then
local hit=cooldown:GetAttribute("Hit")
if hit==true or (type(hit)=="number" and hit > 0) then
return false
end
end
return true
end
task.spawn(function()
while true do
local parryRemote=U.pilgRemote("Parry")
if parryRemote and (parryRemote:IsA("RemoteEvent") or parryRemote:IsA("UnreliableRemoteEvent")) then
parryRemote.OnClientEvent:Connect(function(hit)
local pos
if typeof(hit)=="CFrame" then
pos=hit.Position
elseif typeof(hit)=="Vector3" then
pos=hit
else
return
end
local root=playerRoot()
if not root or (pos - root.Position).Magnitude > 18 then
return
end
onParry(os.clock())
end)
break
end
task.wait(0.5)
end
end)
task.spawn(function()
while true do
local warningRemote=U.pilgRemote("AttackWarning")
if warningRemote and warningRemote:IsA("RemoteEvent") then
warningRemote.OnClientEvent:Connect(function(pos, radius, delay)
if typeof(pos)=="CFrame" then
pos=pos.Position
end
if typeof(pos) ~="Vector3" or type(delay) ~="number" or delay <=0 or delay > 10 then
return
end
if type(radius) ~="number" or radius < 0 then
radius=8
end
warningSeq=warningSeq + 1
warningThreats[warningSeq]={
t0=os.clock(),
delay=delay,
radius=radius,
pos=pos,
pressed=false,
}
end)
break
end
task.wait(0.5)
end
end)
task.spawn(function()
while true do
local blockRemote=U.pilgRemote("Block")
if blockRemote and (blockRemote:IsA("RemoteEvent") or blockRemote:IsA("UnreliableRemoteEvent")) then
blockRemote.OnClientEvent:Connect(function(state)
if state==0 then
blockHitPendingAt=os.clock()
elseif state==1 then
blockState.forceRelease=true
blockState.fastReuse=true
elseif state==2 then
blockState.sawBlockingChild=true
end
end)
break
end
task.wait(0.5)
end
end)
RunService.Heartbeat:Connect(function()
local god=U.pilgGodModeEnabled==true
local auto=U.autoParryEnabled==true
local now=os.clock()
if U.pilgGodDefense.held and (not god or auto) then
U.pilgGodReleaseDefense()
end
if not god and not auto then
if blockState.blocking then
releaseBlock(now)
end
table.clear(hitQueue)
table.clear(enemyState)
lastHumHealth=nil
return
end
local char=player.Character
local hum=char and char:FindFirstChildOfClass("Humanoid")
local root=char and (char:FindFirstChild("HumanoidRootPart") or char.PrimaryPart)
if not char or not hum or hum.Health <=0 or not root then
if blockState.blocking then
releaseBlock(now)
end
lastHumHealth=nil
return
end
lastHumHealth=hum.Health
if not auto then
if blockState.blocking then
releaseBlock(now)
end
table.clear(hitQueue)
table.clear(enemyState)
return
end
if not canAct(char) then
if blockState.blocking then
releaseBlock(now)
end
return
end
buildAnimNames()
local myPos=root.Position
local ping=pingSeconds(now)
local lead=leadFor(ping)
local blockingChild=char:FindFirstChild("Blocking")
local parryingChild=char:FindFirstChild("Parrying")
if blockingChild or parryingChild then
blockState.sawBlockingChild=true
end
table.clear(mobSeen)
for _, mob in ipairs(CollectionService:GetTagged("Mob")) do
if mob ~=char and mob:IsA("Model") then
local mobHum=mob:FindFirstChild("Human") or mob:FindFirstChildOfClass("Humanoid")
local mobRoot=mob.PrimaryPart or mob:FindFirstChild("HumanoidRootPart") or (mobHum and mobHum.RootPart)
if mobHum and mobHum.Health > 0 and mobRoot and not mob:GetAttribute("Friendly") then
mobSeen[mob]=true
local rel=mobRoot.Position - myPos
local dist=rel.Magnitude
if dist <=PILG_DEF.range then
local targetedElsewhere=false
local targetsPlayer=false
local targeted=mob:FindFirstChild("Targeted")
if targeted and targeted:IsA("ObjectValue") and targeted.Value ~=nil then
local tv=targeted.Value
if typeof(tv)=="Instance" then
if tv==player or tv==char or tv:IsDescendantOf(char) or tv:IsDescendantOf(player) then
targetsPlayer=true
else
targetedElsewhere=true
end
end
end
local toPlayer=-rel
local flatToPlayer=Vector3.new(toPlayer.X, 0, toPlayer.Z)
local facingDot=0
if flatToPlayer.Magnitude > 0.01 then
local look=mobRoot.CFrame.LookVector
local flatLook=Vector3.new(look.X, 0, look.Z)
if flatLook.Magnitude > 0.01 then
facingDot=flatToPlayer.Unit:Dot(flatLook.Unit)
end
end
local canTrigger=not targetedElsewhere and math.abs(rel.Y) <=12 and (targetsPlayer or dist <=8 or facingDot >=0.2)
local es=enemyState[mob]
if not es then
es={ tracks={} }
enemyState[mob]=es
end
local animator=mobHum.Animator or mobHum:FindFirstChildOfClass("Animator")
if canTrigger and animator then
local tracks={}
local ok, playing=pcall(function()
return animator:GetPlayingAnimationTracks()
end)
if ok and type(playing)=="table" then
tracks=playing
end
local seenIds={}
for _, track in ipairs(tracks) do
local okA, anim=pcall(function()
return track.Animation
end)
local id=okA and anim and anim.AnimationId or ""
if id ~="" then
local timePos, length, looped, priority, speed
pcall(function()
timePos=track.TimePosition
length=track.Length
looped=track.Looped
speed=track.Speed
local p=track.Priority
priority=p and p.Value or 0
end)
local name=animNameOf(anim, id)
if name and type(timePos)=="number" and priority and priority >=Enum.AnimationPriority.Action.Value then
seenIds[id]=true
local info=animInfo[id]
if not info then
info={}
animInfo[id]=info
end
info.length=length
info.looped=looped
local sp=1
if type(speed)=="number" and speed > 0.05 then
sp=speed
end
local startTime=now - timePos / sp
local ts=es.tracks[id]
if not ts then
ts={ start=startTime, lastTime=timePos, scheduled=false }
es.tracks[id]=ts
else
if timePos < ts.lastTime - 0.05 or startTime > ts.start + 0.12 then
ts.start=startTime
ts.scheduled=false
end
ts.lastTime=timePos
end
if not ts.scheduled and (not looped or looksLikeAttackName(name)) then
ts.scheduled=true
scheduleAttack(es, mob, name, id, ts.start, now)
end
end
end
end
for id in pairs(es.tracks) do
if not seenIds[id] then
es.tracks[id]=nil
end
end
end
else
enemyState[mob]=nil
end
end
end
end
for mob in pairs(enemyState) do
if not mobSeen[mob] then
enemyState[mob]=nil
end
end
for id, warning in pairs(warningThreats) do
local landsAt=warning.t0 + warning.delay
if now > landsAt + 0.35 then
warningThreats[id]=nil
elseif not warning.scheduled and (warning.pos - myPos).Magnitude <=warning.radius + PILG_DEF.warningMargin + 4 then
warning.scheduled=true
addHit(warning, "warning", nil, landsAt, nil, function()
local rootNow=playerRoot()
if not rootNow then
return false
end
return (warning.pos - rootNow.Position).Magnitude <=warning.radius + PILG_DEF.warningMargin + 4
end)
end
end
table.clear(projSeen)
for _, proj in ipairs(CollectionService:GetTagged("Proj")) do
if proj:IsA("BasePart") then
projSeen[proj]=true
if proj:IsDescendantOf(char) then
projectileState[proj]=nil
else
local rel=myPos - proj.Position
local dist=rel.Magnitude
if dist <=PILG_DEF.projectileRange and dist > 0.1 then
local ps=projectileState[proj]
if not ps then
ps={
lastPos=proj.Position,
lastT=now,
lastDist=dist,
closing=0,
scheduled=false,
}
projectileState[proj]=ps
else
local dt=now - ps.lastT
if dt > 0.001 then
local travelled=(proj.Position - ps.lastPos).Magnitude
if travelled < 30 then
ps.closing=(ps.lastDist - dist) / dt
end
ps.lastPos=proj.Position
ps.lastT=now
ps.lastDist=dist
end
if ps.closing <=5 then
local vel=proj.AssemblyLinearVelocity
if vel then
local closingVelocity=rel.Unit:Dot(vel)
if closingVelocity > ps.closing then
ps.closing=closingVelocity
end
end
end
if ps.closing > 5 then
local timeToHit=dist / ps.closing
local projLead=math.max(lead, PILG_DEF.projectileLead)
if not ps.scheduled and timeToHit <=projLead then
if addHit(proj, "projectile", nil, now + math.max(timeToHit, 0), nil, function()
if proj.Parent==nil then
return false
end
local rootNow=playerRoot()
if not rootNow then
return false
end
local v=proj.AssemblyLinearVelocity
if v then
local toward=rootNow.Position - proj.Position
if toward.Magnitude > 0.01 and toward.Unit:Dot(v) <=0 then
return false
end
end
return true
end) then
ps.scheduled=true
end
end
end
end
else
projectileState[proj]=nil
end
end
end
end
for proj in pairs(projectileState) do
if not projSeen[proj] or proj.Parent==nil then
projectileState[proj]=nil
end
end
pruneQueue(now)
if blockState.blocking and blockState.keepUntil > now + 0.05 then
local hasUpcoming=false
for _, ent in ipairs(hitQueue) do
if ent.kind ~="preblock" and ent.due >=now - 0.05 then
hasUpcoming=true
break
end
end
if not hasUpcoming then
blockState.keepUntil=now
end
end
if blockState.blocking then
if blockingChild then
blockState.sawBlockingChild=true
elseif blockState.sawBlockingChild and not blockState.forceRelease and now - blockState.lastPress >=0.28 then
blockState.blocking=false
blockState.blockStart=0
blockState.coveredUntil=0
blockState.keepUntil=0
blockState.releasing=true
blockState.releasingAt=now
blockState.fastReuse=true
end
end
if blockState.forceRelease then
if blockState.blocking then
releaseBlock(now, blockState.fastReuse)
else
blockState.forceRelease=false
blockState.fastReuse=false
end
end
if blockState.blocking and now >=blockState.keepUntil then
local nextFuture
for _, ent in ipairs(hitQueue) do
if ent.kind ~="preblock" and not ent.pressed and ent.due > now + 0.02 then
if not nextFuture or ent.due < nextFuture.due then
nextFuture=ent
end
end
end
if nextFuture and now + PILG_DEF.reblockDelay + PILG_DEF.reblockOnset > nextFuture.due then
blockState.keepUntil=nextFuture.due + PILG_DEF.keepAfter
else
releaseBlock(now)
end
end
if blockState.releasing then
if blockState.fastReuse then
if not blockingChild then
blockState.releasing=false
blockState.fastReuse=false
end
elseif (not blockingChild and now - blockState.releasingAt >=PILG_DEF.reblockDelay) or now - blockState.releasingAt >=PILG_DEF.reblockDelay + 0.15 then
blockState.releasing=false
end
end
if blockingChild and not blockState.blocking and not blockState.releasing then
local remote=getBlockRemote()
if remote then
sendBlock(remote, false)
end
blockState.releasing=true
blockState.releasingAt=now
blockState.fastReuse=false
end
local nextEnt=nextUnpressed(now)
if nextEnt then
local canPress=not blockState.blocking and not blockState.releasing and not blockingChild
if nextEnt.kind=="preblock" then
if nextEnt.due <=now + lead and canPress then
if pressBlock(now) then
blockState.coveredUntil=0
blockState.keepUntil=nextEnt.holdUntil + PILG_DEF.keepAfter
nextEnt.pressed=true
nextEnt.pressedAt=now
end
end
elseif nextEnt.due - now < 0.11 then
nextEnt.pressed=true
nextEnt.pressedAt=now
elseif nextEnt.due <=now + lead and canPress then
if pressBlock(now) then
local untilT=blockState.coveredUntil - 0.08
local maxDue=now + 0.35
for _, ent in ipairs(hitQueue) do
if not ent.pressed and ent.due >=now - 0.03 and ent.due <=untilT then
ent.pressed=true
ent.pressedAt=now
if ent.due > maxDue then
maxDue=ent.due
end
end
end
local earliestBeyond
for _, ent in ipairs(hitQueue) do
if not ent.pressed and ent.due > untilT and (not earliestBeyond or ent.due < earliestBeyond.due) then
earliestBeyond=ent
end
end
local holdDue=maxDue
if earliestBeyond then
local releaseAt=maxDue + PILG_DEF.keepAfter
if releaseAt + PILG_DEF.reblockDelay > earliestBeyond.due - lead then
local holdLimit=now + PILG_DEF.perfectWindow + PILG_DEF.reblockGap + 0.6
for _, ent in ipairs(hitQueue) do
if not ent.pressed and ent.due > maxDue and ent.due <=holdLimit and ent.due > holdDue then
holdDue=ent.due
end
end
end
end
blockState.keepUntil=holdDue + PILG_DEF.keepAfter
end
end
end
if blockState.blocking and blockState.coveredUntil > now then
for _, ent in ipairs(hitQueue) do
if not ent.pressed and ent.due >=now - 0.03 and ent.due <=blockState.coveredUntil then
ent.pressed=true
ent.pressedAt=blockState.lastPress
if ent.due + PILG_DEF.keepAfter > blockState.keepUntil then
blockState.keepUntil=ent.due + PILG_DEF.keepAfter
end
end
end
end
end)
task.spawn(function()
while true do
if U.pilgGodModeEnabled then
U.pilgGodModeTick()
task.wait(0.05)
else
task.wait(0.25)
end
end
end)
task.spawn(function()
while true do
if U.overtickEnabled then
local remote=U.pilgRemote("DrinkUp")
if remote then
if remote:IsA("RemoteEvent") or remote:IsA("UnreliableRemoteEvent") then
pcall(function()
remote:FireServer()
end)
elseif remote:IsA("RemoteFunction") then
pcall(function()
remote:InvokeServer()
end)
end
task.wait()
else
task.wait(0.1)
end
else
task.wait(0.1)
end
end
end)
task.spawn(function()
while true do
if U.autoAttackEnabled then
local tool=U.pilgFindTool("Slash")
local slash=tool and tool:FindFirstChild("Slash")
if slash then
pcall(function()
slash:FireServer(1)
end)
end
task.wait(0.35)
else
task.wait(0.2)
end
end
end)
task.spawn(function()
while true do
if U.autoHeavyEnabled then
local tool=U.pilgFindTool("Slash")
local slash=tool and tool:FindFirstChild("Slash")
if slash then
pcall(function()
slash:FireServer(2)
end)
task.wait(0.1)
pcall(function()
slash:FireServer(4)
end)
end
task.wait(1.2)
else
task.wait(0.2)
end
end
end)
task.spawn(function()
while true do
if U.autoRollEnabled then
local char=player.Character
local cooldown=char and char:FindFirstChild("Cooldown")
local rollCD=cooldown and cooldown:GetAttribute("Roll")
if char and not char:FindFirstChild("FreeRoll") and (not rollCD or rollCD <=0) then
U.pilgRollNow()
end
task.wait(0.3)
else
task.wait(0.2)
end
end
end)
task.spawn(function()
while true do
if U.gunAutoFireEnabled then
local tool=U.pilgFindTool("Shoot")
local shoot=tool and tool:FindFirstChild("Shoot")
local camera=workspace.CurrentCamera
if shoot and camera then
pcall(function()
shoot:FireServer(camera.CFrame * CFrame.new(0, 0, -1), 1)
end)
end
task.wait(0.3)
else
task.wait(0.2)
end
end
end)
task.spawn(function()
while true do
if U.autoLootEnabled then
local char=player.Character
local hrp=char and char:FindFirstChild("HumanoidRootPart")
if hrp then
for _, folderName in ipairs({"Chests", "GoldChests"}) do
local folder=workspace:FindFirstChild(folderName)
if folder then
local count=0
for _, chest in ipairs(folder:GetChildren()) do
if count >=80 then
break
end
local part=chest:FindFirstChild("Root") or chest:FindFirstChildWhichIsA("BasePart", true)
if part and (part.Position - hrp.Position).Magnitude < 150 then
count +=1
pcall(firetouchinterest, hrp, part, 0)
pcall(firetouchinterest, hrp, part, 1)
end
end
end
end
end
task.wait(0.5)
else
task.wait(0.3)
end
end
end)
task.spawn(function()
while true do
if U.autoHealEnabled then
local char=player.Character
local hum=char and char:FindFirstChildOfClass("Humanoid")
if hum and hum.Health > 0 and hum.Health < hum.MaxHealth * 0.5 then
local tool=U.pilgBestHealTool()
if tool then
U.pilgUseHealTool(tool, hum)
task.wait(0.5)
else
task.wait(1)
end
else
task.wait(0.5)
end
else
task.wait(0.4)
end
end
end)
task.spawn(function()
while true do
if U.autoDepositEnabled then
U.pilgBank(true, 9000000000)
task.wait(0.5)
else
task.wait(0.3)
end
end
end)
end
U.dragging=false
U.dragStart=nil
U.dragStartOffset=nil
U.currentOffset=Vector2.new(0, 0)
U.targetOffset=Vector2.new(0, 0)
U.titleBar.InputBegan:Connect(function(input)
if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
U.dragging=true
U.dragStart=Vector2.new(input.Position.X, input.Position.Y)
U.dragStartOffset=U.targetOffset
end
end)
UserInputService.InputChanged:Connect(function(input)
if not U.dragging then
return
end
if input.UserInputType==Enum.UserInputType.MouseMovement or input.UserInputType==Enum.UserInputType.Touch then
local pos=Vector2.new(input.Position.X, input.Position.Y)
U.targetOffset=U.dragStartOffset + (pos - U.dragStart)
end
end)
UserInputService.InputEnded:Connect(function(input)
if not U.dragging then
return
end
if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
U.dragging=false
end
end)
RunService.RenderStepped:Connect(function(dt)
if U.currentOffset ~=U.targetOffset then
local alpha=1 - math.exp(-16 * dt)
U.currentOffset=U.currentOffset:Lerp(U.targetOffset, alpha)
if (U.targetOffset - U.currentOffset).Magnitude < 0.05 then
U.currentOffset=U.targetOffset
end
U.main.Position=UDim2.new(0.5, U.currentOffset.X, 0.5, U.currentOffset.Y)
end
if U.uiVisible then
placeSidebar(U.currentOffset)
end
end)
U.unlockRender="AsterionMouseUnlock"
local prevB, prevI
local function setMouseUnlocked(on)
if U.mouseFree==on then return end
U.mouseFree=on
local u=UserInputService
if on then
prevB, prevI=u.MouseBehavior, u.MouseIconEnabled
u.MouseBehavior=Enum.MouseBehavior.Default
u.MouseIconEnabled=true
RunService:BindToRenderStep(U.unlockRender, 201, function()
u.MouseBehavior=Enum.MouseBehavior.Default
u.MouseIconEnabled=true
end)
else
RunService:UnbindFromRenderStep(U.unlockRender)
u.MouseBehavior=prevB or Enum.MouseBehavior.Default
if prevI ~=nil then u.MouseIconEnabled=prevI end
end
end
local function doClickTp()
if not U.clickTpEnabled then
return
end
local camera=workspace.CurrentCamera
local character=player.Character
local root=character and character:FindFirstChild("HumanoidRootPart")
if not camera or not root then
return
end
local mouseLocation=UserInputService:GetMouseLocation()
local ray=camera:ViewportPointToRay(mouseLocation.X, mouseLocation.Y)
local params=RaycastParams.new()
params.FilterType=Enum.RaycastFilterType.Exclude
params.FilterDescendantsInstances={character}
local hit=workspace:Raycast(ray.Origin, ray.Direction * 2000, params)
if not hit then
return
end
local destination=hit.Position + hit.Normal * 3
root.CFrame=CFrame.new(destination) * root.CFrame.Rotation
root.AssemblyLinearVelocity=Vector3.zero
root.AssemblyAngularVelocity=Vector3.zero
U.antiFlingLastPos=nil
end
U.selfFlingConnection=nil
U.selfFlingRoot=nil
U.selfFlingHumanoid=nil
U.selfFlingWasAnchored=false
U.selfFlingHome=nil
U.selfFlingPin=nil
U.selfFlingAngularPin=nil
U.selfFlingSeated=nil
U.selfFlingVectors=function(root)
local camera=workspace.CurrentCamera
local look=camera and camera.CFrame.LookVector or root.CFrame.LookVector
local flat=Vector3.new(look.X, 0, look.Z)
if flat.Magnitude < 0.01 then
look=root.CFrame.LookVector
flat=Vector3.new(look.X, 0, look.Z)
end
if flat.Magnitude < 0.01 then
flat=Vector3.new(0, 0, -1)
end
flat=flat.Unit
local vertical=1000 + math.clamp(look.Y, -0.25, 0.65) * 2200
local velocity=flat * 4800 + Vector3.new(0, vertical, 0)
local spinAxis=Vector3.new(-flat.Z, 0.55, flat.X)
local angular=spinAxis * 340 + Vector3.new(0, 150, 0)
return velocity, angular
end
local function stopSelfFling()
if U.selfFlingConnection then
U.selfFlingConnection:Disconnect()
U.selfFlingConnection=nil
end
if U.selfFlingPin then
pcall(function()
U.selfFlingPin:Destroy()
end)
U.selfFlingPin=nil
end
if U.selfFlingAngularPin then
pcall(function()
U.selfFlingAngularPin:Destroy()
end)
U.selfFlingAngularPin=nil
end
if U.selfFlingHumanoid and U.selfFlingSeated ~=nil then
local humanoid=U.selfFlingHumanoid
local seated=U.selfFlingSeated
pcall(function()
humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, seated)
end)
end
U.selfFlingSeated=nil
U.selfFlingRoot=nil
U.selfFlingHumanoid=nil
U.selfFlingHome=nil
U.selfFlingActive=false
U.antiFlingLastPos=nil
U.antiFlingLastVel=nil
end
local function doSelfFling()
if not U.selfFlingEnabled or U.selfFlingActive then
return
end
local character=player.Character
local root=character and character:FindFirstChild("HumanoidRootPart")
local humanoid=character and character:FindFirstChildOfClass("Humanoid")
if not root or not humanoid or humanoid.Health <=0 then
return
end
if U.flyEnabled then
stopFly()
end
if U.flingRoot then
stopFling()
end
local velocity, angular=U.selfFlingVectors(root)
U.selfFlingActive=true
U.selfFlingStartedAt=os.clock()
U.selfFlingRoot=root
U.selfFlingHumanoid=humanoid
U.selfFlingWasAnchored=root.Anchored
U.selfFlingHome=root.CFrame
U.antiFlingLastPos=nil
U.antiFlingLastVel=nil
root.Anchored=false
root.AssemblyLinearVelocity=Vector3.zero
root.AssemblyAngularVelocity=Vector3.zero
pcall(function()
humanoid.Sit=false
humanoid.PlatformStand=false
humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
end)
local seatedWasEnabled=nil
pcall(function()
seatedWasEnabled=humanoid:GetStateEnabled(Enum.HumanoidStateType.Seated)
humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, false)
end)
U.selfFlingSeated=seatedWasEnabled
local pin=nil
pcall(function()
pin=Instance.new("BodyVelocity")
pin.Name="AsterionSelfFlingPin"
pin.MaxForce=Vector3.new(9e7, 9e7, 9e7)
pin.Velocity=velocity
pin.Parent=root
end)
U.selfFlingPin=pin
local angularPin=nil
pcall(function()
angularPin=Instance.new("BodyAngularVelocity")
angularPin.Name="AsterionSelfFlingSpin"
angularPin.MaxTorque=Vector3.new(9e7, 9e7, 9e7)
angularPin.AngularVelocity=angular
angularPin.Parent=root
end)
U.selfFlingAngularPin=angularPin
local start=os.clock()
local hold=0.28
local maxDuration=1.0
local pulseDuration=0.1
local nextPulse=start + pulseDuration
local anchor=U.selfFlingHome
U.selfFlingConnection=RunService.Heartbeat:Connect(function()
local activeRoot=U.selfFlingRoot
if not activeRoot or activeRoot.Parent==nil then
stopSelfFling()
return
end
local activeHumanoid=U.selfFlingHumanoid
if activeHumanoid and activeHumanoid.Health <=0 then
stopSelfFling()
return
end
local now=os.clock()
if U.selfFlingEnabled and isBindHeld(U.selfFlingKey) then
if now >=nextPulse then
nextPulse=now + pulseDuration
if anchor then
pcall(function()
activeRoot.CFrame=anchor
end)
end
activeRoot.AssemblyLinearVelocity=Vector3.zero
activeRoot.AssemblyAngularVelocity=Vector3.zero
U.antiFlingLastPos=nil
U.antiFlingLastVel=nil
end
velocity, angular=U.selfFlingVectors(activeRoot)
if not U.selfFlingPin then
local pin=nil
pcall(function()
pin=Instance.new("BodyVelocity")
pin.Name="AsterionSelfFlingPin"
pin.MaxForce=Vector3.new(9e7, 9e7, 9e7)
pin.Velocity=velocity
pin.Parent=activeRoot
end)
U.selfFlingPin=pin
end
if not U.selfFlingAngularPin then
local angularPin=nil
pcall(function()
angularPin=Instance.new("BodyAngularVelocity")
angularPin.Name="AsterionSelfFlingSpin"
angularPin.MaxTorque=Vector3.new(9e7, 9e7, 9e7)
angularPin.AngularVelocity=angular
angularPin.Parent=activeRoot
end)
U.selfFlingAngularPin=angularPin
end
if U.selfFlingPin then
U.selfFlingPin.Velocity=velocity
end
if U.selfFlingAngularPin then
U.selfFlingAngularPin.AngularVelocity=angular
end
activeRoot.AssemblyLinearVelocity=velocity
activeRoot.AssemblyAngularVelocity=angular
return
end
if now - start < hold then
if U.selfFlingPin then
U.selfFlingPin.Velocity=velocity
end
if U.selfFlingAngularPin then
U.selfFlingAngularPin.AngularVelocity=angular
end
return
end
if U.selfFlingPin then
pcall(function()
U.selfFlingPin:Destroy()
end)
U.selfFlingPin=nil
end
if U.selfFlingAngularPin then
pcall(function()
U.selfFlingAngularPin:Destroy()
end)
U.selfFlingAngularPin=nil
end
activeRoot.AssemblyLinearVelocity=velocity
activeRoot.AssemblyAngularVelocity=angular
if now - start >=maxDuration then
stopSelfFling()
return
end
end)
end
RunService.Heartbeat:Connect(function()
if not U.selfFlingActive and U.selfFlingEnabled and isBindHeld(U.selfFlingKey) then
doSelfFling()
end
end)
local function aimlockPartCandidates(character)
local mode=U.aimlockPart
if mode=="head" then
local head=character:FindFirstChild("Head")
if head and head:IsA("BasePart") then
return { head }
end
local root=character:FindFirstChild("HumanoidRootPart")
return root and { root } or {}
elseif mode=="torso" then
local torso=character:FindFirstChild("UpperTorso") or character:FindFirstChild("Torso")
if torso and torso:IsA("BasePart") then
return { torso }
end
local root=character:FindFirstChild("HumanoidRootPart")
return root and { root } or {}
end
local candidates={}
for _, name in ipairs({"Head", "UpperTorso", "Torso", "LowerTorso", "HumanoidRootPart"}) do
local part=character:FindFirstChild(name)
if part and part:IsA("BasePart") then
table.insert(candidates, part)
end
end
return candidates
end
local function getAimlockTarget(camera)
local mousePos=UserInputService:GetMouseLocation()
local locked=U.aimlockLockedPart
if locked and U.aimlockSticky then
local lockedCharacter=locked.Parent
local lockedHumanoid=lockedCharacter and lockedCharacter:FindFirstChildOfClass("Humanoid")
if locked.Parent and lockedCharacter:IsDescendantOf(workspace) and lockedHumanoid and lockedHumanoid.Health > 0 then
return locked
end
U.aimlockLockedPart=nil
end
local bestPart=nil
local bestDistance=U.aimlockFov
for _, other in ipairs(Players:GetPlayers()) do
if other ~=player then
local character=other.Character
if character then
local humanoid=character:FindFirstChildOfClass("Humanoid")
if humanoid and humanoid.Health > 0 then
local candidates=aimlockPartCandidates(character)
for _, part in ipairs(candidates) do
local screenPos, onScreen=camera:WorldToViewportPoint(part.Position)
if onScreen and screenPos.Z > 0 then
local distance=(Vector2.new(screenPos.X, screenPos.Y) - mousePos).Magnitude
if distance <=bestDistance then
bestDistance=distance
bestPart=part
end
end
end
end
end
end
end
U.aimlockLockedPart=bestPart
return bestPart
end
U.stickyAimPrev=nil
local function releaseStickyAim()
if U.stickyAimPrev ~=nil then
UserInputService.MouseBehavior=U.stickyAimPrev
U.stickyAimPrev=nil
end
end
local function stopAimlock()
U.aimlockLockedPart=nil
releaseStickyAim()
end
RunService:BindToRenderStep("AsterionAimlock", Enum.RenderPriority.Camera.Value + 2, function(deltaTime)
local camera=workspace.CurrentCamera
if not camera then
stopAimlock()
return
end
local showCircle=U.aimlockEnabled and U.aimlockCircle and U.trollerViewTarget==nil
U.aimlockCircleFrame.Visible=showCircle
if showCircle then
local mousePos=UserInputService:GetMouseLocation()
local side=U.aimlockFov * 2
U.aimlockCircleFrame.Position=UDim2.fromOffset(mousePos.X, mousePos.Y)
U.aimlockCircleFrame.Size=UDim2.fromOffset(side, side)
U.aimlockCircleCorner.CornerRadius=UDim.new(0, math.floor(U.aimlockFov))
end
if not U.aimlockEnabled or U.trollerViewTarget or U.selfFlingActive then
stopAimlock()
return
end
if not isBindHeld(U.aimlockKey) then
stopAimlock()
return
end
local character=player.Character
local root=character and character:FindFirstChild("HumanoidRootPart")
if not root then
stopAimlock()
return
end
local target=getAimlockTarget(camera)
if not target then
stopAimlock()
return
end
local camPos=camera.CFrame.Position
local desired=CFrame.lookAt(camPos, target.Position)
if U.aimlockSticky then
if U.stickyAimPrev==nil then
U.stickyAimPrev=UserInputService.MouseBehavior
end
UserInputService.MouseBehavior=Enum.MouseBehavior.LockCenter
camera.CFrame=desired
return
end
releaseStickyAim()
local alpha=1 - math.exp(-(U.aimlockSmooth / 100) * 25 * deltaTime)
if type(mousemoverel)=="function" and UserInputService.MouseBehavior ~=Enum.MouseBehavior.LockCenter then
local look=target.Position - camPos
if look.Magnitude > 0.001 then
local localDir=camera.CFrame:VectorToObjectSpace(look.Unit)
local yaw=math.atan2(localDir.X, -localDir.Z)
local pitch=math.asin(math.clamp(localDir.Y, -1, 1))
local focal=(camera.ViewportSize.Y / 2) / math.tan(math.rad(camera.FieldOfView / 2))
pcall(mousemoverel, yaw * focal * alpha, -pitch * focal * alpha)
end
else
camera.CFrame=camera.CFrame:Lerp(desired, alpha)
end
end)
U.triggerbotHeld=false
U.triggerbotPressId=0
U.triggerbotReleaseMode="release"
U.triggerbotRayParams=RaycastParams.new()
U.triggerbotRayParams.FilterType=Enum.RaycastFilterType.Exclude
U.triggerbotRayParams.IgnoreWater=true
U.triggerbotHitboxIgnore=nil
local playerMouse=player:GetMouse()
U.triggerbotIsTeammate=function(other)
if not U.triggerbotTeamCheck then
return false
end
local myTeam=player.Team
return myTeam ~=nil and other.Team==myTeam
end
U.triggerbotPlayerFromPart=function(part)
if not part then
return nil, nil
end
local current=part
for _=1, 8 do
if current:IsA("Model") then
local other=Players:GetPlayerFromCharacter(current)
if other then
return other, current
end
end
current=current.Parent
if current==nil or current==workspace then
break
end
end
return nil, nil
end
U.triggerbotPlayerValid=function(other, character)
if not other or other==player then
return false
end
if U.triggerbotIsTeammate(other) then
return false
end
local otherCharacter=character or other.Character
if not otherCharacter then
return false
end
local otherHumanoid=otherCharacter:FindFirstChildOfClass("Humanoid")
return otherHumanoid ~=nil and otherHumanoid.Health > 0
end
U.triggerbotRaySetup=function()
local exclude={}
local localCharacter=player.Character
if localCharacter then
table.insert(exclude, localCharacter)
end
local camera=workspace.CurrentCamera
if camera then
table.insert(exclude, camera)
end
U.triggerbotRayParams.FilterDescendantsInstances=exclude
end
U.triggerbotHasLineOfSight=function(camera, character, part)
local params=RaycastParams.new()
params.FilterType=Enum.RaycastFilterType.Exclude
params.IgnoreWater=true
local exclude={ character, camera }
local localCharacter=player.Character
if localCharacter and localCharacter ~=character then
table.insert(exclude, localCharacter)
end
params.FilterDescendantsInstances=exclude
local origin=camera.CFrame.Position
local hit=workspace:Raycast(origin, part.Position - origin, params)
return hit==nil or hit.Instance==part or hit.Instance:IsDescendantOf(character)
end
U.triggerbotMouseTarget=function()
local target=playerMouse and playerMouse.Target
if not target then
return false
end
local other, otherCharacter=U.triggerbotPlayerFromPart(target)
return other ~=nil and U.triggerbotPlayerValid(other, otherCharacter)
end
U.triggerbotPointTarget=function(camera, point)
if not camera or not point then
return false
end
local viewport=camera.ViewportSize
if point.X < 0 or point.Y < 0 or point.X > viewport.X or point.Y > viewport.Y then
return false
end
local okRay, ray=pcall(function()
return camera:ViewportPointToRay(point.X, point.Y)
end)
if not okRay or not ray then
return false
end
local okCast, result=pcall(function()
return workspace:Raycast(ray.Origin, ray.Direction * 2000, U.triggerbotRayParams)
end)
if not okCast or not result then
return false
end
local other, otherCharacter=U.triggerbotPlayerFromPart(result.Instance)
return other ~=nil and U.triggerbotPlayerValid(other, otherCharacter)
end
U.triggerbotCrosshairTarget=function(camera)
local okCast, result=pcall(function()
return workspace:Raycast(camera.CFrame.Position, camera.CFrame.LookVector * 2000, U.triggerbotRayParams)
end)
if not okCast or not result then
return false
end
local other, otherCharacter=U.triggerbotPlayerFromPart(result.Instance)
return other ~=nil and U.triggerbotPlayerValid(other, otherCharacter)
end
U.triggerbotPointerBlocked=function(points)
if not U.uiVisible or not U.gui or not U.gui.Enabled then
return false
end
for _, point in ipairs(points) do
local okGui, guis=pcall(function()
return player.PlayerGui:GetGuiObjectsAtPosition(point.X, point.Y)
end)
if okGui and guis then
for _, object in ipairs(guis) do
if object==U.gui or object:IsDescendantOf(U.gui) then
return true
end
end
end
end
return false
end
local function triggerbotRelease(clickX, clickY)
if not U.triggerbotHeld then
return
end
U.triggerbotHeld=false
U.triggerbotPressId=U.triggerbotPressId + 1
local mode=U.triggerbotReleaseMode
if mode=="up" then
if type(mouse1up)=="function" then
pcall(mouse1up)
end
elseif mode=="vim" then
pcall(function()
local location=UserInputService:GetMouseLocation()
local x=tonumber(clickX) or (playerMouse and playerMouse.X) or location.X
local y=tonumber(clickY) or (playerMouse and playerMouse.Y) or location.Y
local vim=game:GetService("VirtualInputManager")
vim:SendMouseButtonEvent(x, y, 0, false, game, 1)
end)
else
if type(mouse1release)=="function" then
pcall(mouse1release)
elseif type(mouse1up)=="function" then
pcall(mouse1up)
end
end
end
U.triggerbotScheduleRelease=function(delay, clickX, clickY)
local id=U.triggerbotPressId + 1
U.triggerbotPressId=id
U.triggerbotHeld=true
task.delay(delay, function()
if not U.triggerbotHeld or U.triggerbotPressId ~=id then
return
end
U.triggerbotHeld=false
local mode=U.triggerbotReleaseMode
if mode=="up" then
if type(mouse1up)=="function" then
pcall(mouse1up)
end
elseif mode=="vim" then
pcall(function()
local location=UserInputService:GetMouseLocation()
local x=tonumber(clickX) or (playerMouse and playerMouse.X) or location.X
local y=tonumber(clickY) or (playerMouse and playerMouse.Y) or location.Y
local vim=game:GetService("VirtualInputManager")
vim:SendMouseButtonEvent(x, y, 0, false, game, 1)
end)
else
if type(mouse1release)=="function" then
pcall(mouse1release)
elseif type(mouse1up)=="function" then
pcall(mouse1up)
end
end
end)
end
local function triggerbotClick(clickX, clickY, fallbackTool, hold)
local releaseDelay=tonumber(hold) or 0.03
if type(mouse1press)=="function" and type(mouse1release)=="function" then
if pcall(mouse1press) then
U.triggerbotReleaseMode="release"
U.triggerbotScheduleRelease(releaseDelay, clickX, clickY)
return true
end
end
if type(mouse1down)=="function" and type(mouse1up)=="function" then
if pcall(mouse1down) then
U.triggerbotReleaseMode="up"
U.triggerbotScheduleRelease(releaseDelay, clickX, clickY)
return true
end
end
if type(mouse1click)=="function" then
if pcall(mouse1click) then
return true
end
end
local vimOk=pcall(function()
local location=UserInputService:GetMouseLocation()
local x=tonumber(clickX) or (playerMouse and playerMouse.X) or location.X
local y=tonumber(clickY) or (playerMouse and playerMouse.Y) or location.Y
local vim=game:GetService("VirtualInputManager")
vim:SendMouseButtonEvent(x, y, 0, true, game, 1)
end)
if vimOk then
U.triggerbotReleaseMode="vim"
U.triggerbotScheduleRelease(releaseDelay, clickX, clickY)
return true
end
local tool=fallbackTool
if not tool then
local character=player.Character
tool=character and character:FindFirstChildOfClass("Tool")
end
if tool then
local okActivate=pcall(function()
tool:Activate()
end)
return okActivate
end
return false
end
RunService.RenderStepped:Connect(function()
if U.killActive then
U.triggerbotNextFire=0
return
end
local camera=workspace.CurrentCamera
local character=player.Character
local humanoid=character and character:FindFirstChildOfClass("Humanoid")
local active=U.triggerbotEnabled and humanoid and humanoid.Health > 0 and UserInputService:GetFocusedTextBox()==nil
if not active or not camera then
U.triggerbotNextFire=0
triggerbotRelease()
return
end
U.triggerbotRaySetup()
local mouseLocation=UserInputService:GetMouseLocation()
local mousePoints={}
local seenPoints={}
local function addMousePoint(x, y)
local key=tostring(math.floor(x + 0.5)) .. ":" .. tostring(math.floor(y + 0.5))
if not seenPoints[key] then
seenPoints[key]=true
table.insert(mousePoints, Vector2.new(x, y))
end
end
addMousePoint(mouseLocation.X, mouseLocation.Y)
if playerMouse then
addMousePoint(playerMouse.X, playerMouse.Y)
end
pcall(function()
local inset=game:GetService("GuiService"):GetGuiInset()
if inset then
addMousePoint(mouseLocation.X + inset.X, mouseLocation.Y + inset.Y)
addMousePoint(mouseLocation.X - inset.X, mouseLocation.Y - inset.Y)
end
end)
if U.triggerbotPointerBlocked(mousePoints) then
U.triggerbotNextFire=0
triggerbotRelease()
return
end
local found=U.triggerbotMouseTarget()
if not found then
for _, point in ipairs(mousePoints) do
if U.triggerbotPointTarget(camera, point) then
found=true
break
end
end
end
if not found then
found=U.triggerbotCrosshairTarget(camera)
end
if not found then
local viewport=camera.ViewportSize
local focal=(viewport.Y / 2) / math.tan(math.rad(camera.FieldOfView / 2))
local camPos=camera.CFrame.Position
for _, other in ipairs(Players:GetPlayers()) do
local otherCharacter=other.Character
if other ~=player and U.triggerbotPlayerValid(other, otherCharacter) then
for _, part in ipairs(otherCharacter:GetChildren()) do
if part:IsA("BasePart") and part.Transparency < 0.9 then
local screenPos, onScreen=camera:WorldToScreenPoint(part.Position)
if onScreen and screenPos.Z > 0 then
local distance=(part.Position - camPos).Magnitude
if distance > 0.1 then
local radius=math.max((part.Size.Magnitude * 0.5) * focal / distance, 8)
local screenPoint=Vector2.new(screenPos.X, screenPos.Y)
for _, mousePoint in ipairs(mousePoints) do
if (screenPoint - mousePoint).Magnitude <=radius then
if not U.triggerbotVisible or U.triggerbotHasLineOfSight(camera, otherCharacter, part) then
found=true
break
end
end
end
if found then
break
end
end
end
end
end
end
if found then
break
end
end
end
if not found then
U.triggerbotNextFire=0
triggerbotRelease()
return
end
local now=os.clock()
if now < U.triggerbotNextFire then
return
end
if triggerbotClick() then
U.triggerbotNextFire=now + math.max(U.triggerbotDelay, 0) / 1000 + 0.03
else
U.triggerbotNextFire=now + 0.05
end
end)
RunService.Stepped:Connect(function()
local active=(U.antiFlingGlobalEnabled or (U.inFlingGame and U.antiFlingEnabled))
and not U.flyEnabled and U.flingRoot==nil and not U.selfFlingActive
if not active then
if next(U.antiFlingSaved) ~=nil then
for part in pairs(U.antiFlingSaved) do
pcall(function()
part.CanCollide=true
end)
end
U.antiFlingSaved=setmetatable({}, { __mode="k" })
end
return
end
for _, other in ipairs(Players:GetPlayers()) do
if other ~=player then
local character=other.Character
if character then
for _, part in ipairs(character:GetDescendants()) do
if part:IsA("BasePart") and part.CanCollide then
U.antiFlingSaved[part]=true
part.CanCollide=false
end
end
end
end
end
end)
UserInputService.InputBegan:Connect(function(input, processed)
if input.KeyCode and U.suppressBindUntil[input.KeyCode] and os.clock() < U.suppressBindUntil[input.KeyCode] then
return
end
if input.KeyCode and input.KeyCode ~=Enum.KeyCode.Unknown then
U.bindHeld[input.KeyCode]=true
end
U.bindHeld[input.UserInputType]=true
if U.pendingBind then return end
if processed or UserInputService:GetFocusedTextBox() ~=nil then return end
if matchesBind(input, U.unlockKey) then
setMouseUnlocked(not U.mouseFree)
end
end)
UserInputService.InputEnded:Connect(function(input)
if input.KeyCode and input.KeyCode ~=Enum.KeyCode.Unknown then
U.bindHeld[input.KeyCode]=false
end
U.bindHeld[input.UserInputType]=false
end)
UserInputService.InputBegan:Connect(function(input, processed)
if input.KeyCode and U.suppressBindUntil[input.KeyCode] and os.clock() < U.suppressBindUntil[input.KeyCode] then
return
end
if U.pendingPrefix then
if input.KeyCode==Enum.KeyCode.Escape then
U.pendingPrefix=false
U.prefixButton.Text=U.chatPrefix
return
end
local ch=prefixCharFor(input)
if ch then
U.chatPrefix=ch
U.pendingPrefix=false
U.prefixButton.Text=ch
saveSettings()
U.notify("Chat prefix", ch)
end
return
end
if U.pendingBind then
local kind=U.pendingBind
if input.KeyCode==Enum.KeyCode.Escape then
U.pendingBind=nil
refreshBindButtons()
return
end
if UserInputService:GetFocusedTextBox() ~=nil then
return
end
if isBindBlocked(input.UserInputType) or isBindBlocked(input.KeyCode) then
return
end
local captured=nil
local hasCapture=false
if input.KeyCode==Enum.KeyCode.Backspace then
hasCapture=true
captured=nil
elseif input.UserInputType==Enum.UserInputType.Keyboard and input.KeyCode ~=Enum.KeyCode.Unknown then
hasCapture=true
captured=input.KeyCode
elseif tostring(input.UserInputType):match("^Enum%.UserInputType%.MouseButton") then
hasCapture=true
captured=input.UserInputType
elseif input.KeyCode and input.KeyCode ~=Enum.KeyCode.Unknown and tostring(input.KeyCode):match("Mouse") then
hasCapture=true
captured=input.KeyCode
elseif input.KeyCode and input.KeyCode ~=Enum.KeyCode.Unknown then
hasCapture=true
captured=input.KeyCode
end
if not hasCapture then
return
end
if captured and isBindBlocked(captured) then
return
end
U.pendingBind=nil
if kind=="ui" then
U.uiKey=captured
elseif kind=="toggle" then
U.toggleKey=captured
elseif kind=="up" then
U.upKey=captured
elseif kind=="down" then
U.downKey=captured
elseif kind=="unlock" then
U.unlockKey=captured
elseif kind=="clicktp" then
U.clickTpKey=captured
elseif kind=="noclip" then
U.noclipKey=captured
elseif kind=="selffling" then
U.selfFlingKey=captured
elseif kind=="speedboost" then
U.speedBoostKey=captured
elseif kind=="aimlock" then
U.aimlockKey=captured
end
refreshBindButtons()
saveSettings()
return
end
if processed or UserInputService:GetFocusedTextBox() ~=nil then
return
end
if matchesBind(input, U.uiKey) then
setUIVisible(not U.uiVisible)
elseif matchesBind(input, U.toggleKey) then
toggleFly()
elseif matchesBind(input, U.clickTpKey) then
doClickTp()
elseif matchesBind(input, U.noclipKey) then
U.noclipEnabled=not U.noclipEnabled
U.noclipGlobalToggle.set(U.noclipEnabled, true)
saveSettings()
U.notify("Noclip", U.noclipEnabled)
elseif matchesBind(input, U.selfFlingKey) then
doSelfFling()
elseif matchesBind(input, U.speedBoostKey) then
toggleSpeedBoost()
end
end)
player.CharacterAdded:Connect(function(character)
character:WaitForChild("HumanoidRootPart")
character:WaitForChild("Humanoid")
local humanoid=character:FindFirstChildOfClass("Humanoid")
if humanoid then
humanoid.Died:Connect(function()
stopFly()
end)
end
if U.flyEnabled then
task.wait(0.15)
if U.korbloxEnabled or U.headlessEnabled then
U.applyAppearance(character)
end
startFly()
elseif U.korbloxEnabled or U.headlessEnabled then
task.wait(0.1)
U.applyAppearance(character)
end
if U.standModeWanted and U.resumeStandMode then
task.wait(0.2)
if U.standModeWanted and player.Character==character then
U.resumeStandMode()
end
end
end)
task.spawn(function()
while true do
task.wait(0.5)
if U.korbloxEnabled or U.headlessEnabled then
local char=player.Character
if char and char ~=U.appearanceChar then
U.applyAppearance(char)
elseif char then
local dirty=false
if U.headlessEnabled then
local head=char:FindFirstChild("Head")
if head and head:IsA("BasePart") and head.Transparency < 1 then
dirty=true
end
end
if U.korbloxEnabled then
local upper=char:FindFirstChild("RightUpperLeg")
if upper and upper:IsA("BasePart") and upper.Transparency < 1 then
dirty=true
end
local r6Leg=char:FindFirstChild("Right Leg")
if r6Leg and r6Leg:IsA("BasePart") and r6Leg.Transparency < 1 then
dirty=true
end
if not U.korbloxPart or not U.korbloxPart.Parent then
dirty=true
end
end
if dirty then
U.applyAppearance(char)
end
end
end
end
end)
local _, initialHumanoid=getCharacterParts()
if initialHumanoid then
initialHumanoid.Died:Connect(stopFly)
end
U.chatHelpGui=Instance.new("ScreenGui")
U.chatHelpGui.Name="AsterionChatHelp"
U.chatHelpGui.ResetOnSpawn=false
U.chatHelpGui.DisplayOrder=8
U.chatHelpGui.IgnoreGuiInset=true
U.chatHelpGui.Enabled=false
U.chatHelpGui.Parent=player:WaitForChild("PlayerGui")
U.chatHelpFrame=Instance.new("Frame")
U.chatHelpFrame.Name="ChatHelpFrame"
U.chatHelpFrame.AnchorPoint=Vector2.new(0.5, 0.5)
U.chatHelpFrame.Position=UDim2.fromScale(0.5, 0.5)
U.chatHelpFrame.Size=UDim2.fromOffset(380, 640)
U.chatHelpFrame.BackgroundColor3=U.PANEL
U.chatHelpFrame.BackgroundTransparency=0.04
U.chatHelpFrame.BorderSizePixel=0
U.chatHelpFrame.Parent=U.chatHelpGui
corner(U.chatHelpFrame, 14)
hairline(U.chatHelpFrame, 0.86)
label(U.chatHelpFrame, "Chat Commands", UDim2.new(1, -80, 0, 42), UDim2.fromOffset(20, 0), U.FONT_BOLD, 16, U.TITLE_TEXT)
U.chatHelpClose=Instance.new("TextButton")
U.chatHelpClose.Name="CloseButton"
U.chatHelpClose.AnchorPoint=Vector2.new(1, 0.5)
U.chatHelpClose.Position=UDim2.new(1, -16, 0, 21)
U.chatHelpClose.Size=UDim2.fromOffset(24, 24)
U.chatHelpClose.BackgroundColor3=U.CHIP
U.chatHelpClose.BorderSizePixel=0
U.chatHelpClose.Text="X"
U.chatHelpClose.Font=U.FONT_BOLD
U.chatHelpClose.TextSize=12
U.chatHelpClose.TextColor3=U.LABEL_TEXT
U.chatHelpClose.AutoButtonColor=false
U.chatHelpClose.Parent=U.chatHelpFrame
corner(U.chatHelpClose, 8)
hairline(U.chatHelpClose, 0.88)
U.chatHelpClose.MouseButton1Click:Connect(function()
U.chatHelpGui.Enabled=false
end)
U.chatHelpBody=Instance.new("TextLabel")
U.chatHelpBody.Name="Commands"
U.chatHelpBody.Position=UDim2.fromOffset(20, 46)
U.chatHelpBody.Size=UDim2.new(1, -40, 1, -60)
U.chatHelpBody.BackgroundTransparency=1
U.chatHelpBody.Font=U.FONT
U.chatHelpBody.TextSize=14
U.chatHelpBody.TextColor3=U.LABEL_TEXT
U.chatHelpBody.TextXAlignment=Enum.TextXAlignment.Left
U.chatHelpBody.TextYAlignment=Enum.TextYAlignment.Top
U.chatHelpBody.TextWrapped=true
U.chatHelpBody.Text=""
U.chatHelpBody.Parent=U.chatHelpFrame
U.showChatHelp=function(customPrefix)
local p=customPrefix or U.chatPrefix
U.chatHelpBody.Text=table.concat({
p .. "goto <player>  —  teleport to a player (name or display name)",
p .. "wgoto <player> [speed]  —  walk to a player; wgoto <number> sets speed",
p .. "fling <player>  —  fling a player (name or display name)",
p .. "gkill <player>  —  get behind the target and shoot/click with your equipped item",
p .. "sgkill <player>  —  stay where the stand already is and shoot/click the target",
p .. "shoot <player>  —  shoot a player once with the currently equipped weapon",
p .. "carry <player>  —  walk to a player, press G on them, and resume your previous state",
p .. "drop  —  press G to drop whoever the stand is carrying",
p .. "unkill  —  stop any active kill, gkill, or sgkill",
p .. "summon  —  follow behind the stand user",
p .. "fsummon  —  summon on the floor behind the stand user",
p .. "follow  —  walk behind the stand user at 50 walk speed",
p .. "vanish  —  stay 20 studs below the stand user",
p .. "fvanish  —  stay 2000 studs above the stand user",
p .. "fix  —  stop all tasks and restore the previous stand mode",
p .. "float [speed] [player]  —  float under the command user or a named player; lifts you if no target",
p .. "say <message>  —  make the stand say a message in chat",
p .. "promote <player>  —  let a player run stand commands (not summon/vanish)",
p .. "revoke <player|everyone>  —  remove stand access; everyone keeps your access",
p .. "unfloat  —  stop floating",
p .. "annoy <player>  —  teleport in front of a player and stare",
p .. "fannoy <player>  —  lock the stand exactly onto the target",
p .. "protect [studs]  —  fling players near the stand user; no arg toggles",
p .. "unprotect  —  turn protect off",
p .. "spin [speed]  —  spin the stand while idle; spin <number> sets turns/sec",
p .. "dance  —  run /e dance every 2 seconds",
p .. "rejoin  —  rejoin the server",
p .. "reset  —  force reset your character",
p .. "prisonlifecommands [on|off]  —  unlock Prison Life commands in any game",
p .. "prefix  —  show the current prefix",
p .. "prefix set <char>  —  change the chat prefix",
}, "\n")
if U.inPrisonGame or U.forcePrisonCommands==true then
U.chatHelpBody.Text=U.chatHelpBody.Text .. "\n" .. table.concat({
p .. "kill <player>  —  use inventory guns, or punch from underground",
p .. "sentry  —  auto-kill players who attack the stand user; rerun stops",
p .. "armory  —  gather the free guns from the prison armory",
p .. "arrest <player>  —  handcuff a criminal or hostile inmate (Guards)",
p .. "taze <player>  —  shoot a target with the stand's Taser (Guards)",
p .. "team <name>  —  switch team and re-summon or re-vanish",
p .. "heal  —  grab food from the cafeteria and eat it",
}, "\n")
end
U.chatHelpBody.Text=U.chatHelpBody.Text .. "\n" .. p .. "equip <number>  —  equip the tool in hotbar slot 1-10"
U.chatHelpBody.Text=U.chatHelpBody.Text .. "\n" .. p .. "help  —  show this window"
if U.inFlingGame then
U.chatHelpBody.Text=table.concat({
p .. "bring <player>  —  bring a player to you (or the stand user)",
p .. "sky <player>  —  grab a player and hold them 20,000 studs up for 5s",
p .. "slam [player]  —  slam the held or named player into the ground",
p .. "toss [player] [power]  —  launch the held or named player forward",
}, "\n") .. "\n" .. U.chatHelpBody.Text
end
U.chatHelpGui.Enabled=true
end
U.matchPlayerQuery=function(rawArgs)
local query=(rawArgs or ""):lower():match("^%s*(.-)%s*$")
if query:sub(1, 1)=="@" then
query=query:sub(2)
end
if query=="" then
return nil
end
local compactQuery=query:gsub("[^%w]", "")
local target=nil
local bestScore=math.huge
for _, other in ipairs(Players:GetPlayers()) do
if other ~=player then
local username=other.Name:lower()
local display=other.DisplayName:lower()
local score=nil
if username==query then
score=0
elseif display==query then
score=1
elseif username:sub(1, #query)==query then
score=2
elseif display:sub(1, #query)==query then
score=3
elseif username:find(query, 1, true) then
score=4
elseif display:find(query, 1, true) then
score=5
elseif compactQuery ~="" then
local compactName=username:gsub("[^%w]", "")
local compactDisplay=display:gsub("[^%w]", "")
if compactName:sub(1, #compactQuery)==compactQuery then
score=6
elseif compactName:find(compactQuery, 1, true) then
score=7
elseif compactDisplay:find(compactQuery, 1, true) then
score=8
end
end
if score and score < bestScore then
bestScore=score
target=other
end
end
end
return target
end
local function teleportMyCharacter(cframe)
local character=player.Character
local humanoid=character and character:FindFirstChildOfClass("Humanoid")
local root=humanoid and humanoid.RootPart
if not root and character then
root=character:FindFirstChild("HumanoidRootPart")
end
if not character or not root then
return false
end
root.Anchored=false
if character.PivotTo then
pcall(function()
character:PivotTo(cframe)
end)
end
root.CFrame=cframe
root.AssemblyLinearVelocity=Vector3.zero
root.AssemblyAngularVelocity=Vector3.zero
return true
end
U.chatGoto=function(rawArgs)
local query=rawArgs:lower()
if query=="" then
U.notify("Goto", "Usage: goto <player>")
return
end
local target=U.matchPlayerQuery(rawArgs)
if not target then
U.notify("Goto", "No player matching " .. rawArgs)
return
end
local targetCharacter=target.Character
local targetHumanoid=targetCharacter and targetCharacter:FindFirstChildOfClass("Humanoid")
local targetPart=targetHumanoid and targetHumanoid.RootPart
if not targetPart and targetCharacter then
targetPart=targetCharacter:FindFirstChild("HumanoidRootPart") or targetCharacter:FindFirstChild("UpperTorso") or targetCharacter:FindFirstChild("Torso") or targetCharacter:FindFirstChild("Head")
end
local myCharacter=player.Character
local myHumanoid=myCharacter and myCharacter:FindFirstChildOfClass("Humanoid")
local myRoot=myHumanoid and myHumanoid.RootPart
if not myRoot and myCharacter then
myRoot=myCharacter:FindFirstChild("HumanoidRootPart")
end
if targetPart and targetPart:IsA("BasePart") and myCharacter and myRoot then
if U.stopAllStandTasks then
U.stopAllStandTasks()
end
local destination=targetPart.CFrame * CFrame.new(0, 3, 0)
if teleportMyCharacter(destination) then
if myHumanoid then
pcall(function()
myHumanoid:ChangeState(Enum.HumanoidStateType.Running)
end)
end
U.notify("Goto " .. target.DisplayName, true)
else
U.notify("Goto", "Character not ready")
end
else
U.notify("Goto", "Target not spawned")
end
end
U.chatFling=function(rawArgs)
local query=rawArgs:lower()
if query=="" then
U.notify("Fling", "Usage: fling <player>")
return
end
local target=U.matchPlayerQuery(rawArgs)
if not target then
U.notify("Fling", "No player matching " .. rawArgs)
return
end
flingTarget(target)
U.notify("Fling " .. target.DisplayName, true)
end
U.getFlingHeldTarget=function()
if not U.inFlingGame then
return nil
end
local grabParts=workspace:FindFirstChild("GrabParts")
local grabPart=grabParts and grabParts:FindFirstChild("GrabPart")
local weld=grabPart and grabPart:FindFirstChild("WeldConstraint")
local heldPart=weld and weld.Part1
if not heldPart or not heldPart:IsA("BasePart") then
return nil
end
local character=heldPart:FindFirstAncestorOfClass("Model")
local target=character and Players:GetPlayerFromCharacter(character)
if not target or target==player then
return nil
end
return target, character, heldPart
end
U.chatBring=function(rawArgs, stand, actor)
local raw=(rawArgs or ""):match("^%s*(.-)%s*$")
local target=nil
if raw=="" then
if U.getFlingHeldTarget then
target=U.getFlingHeldTarget()
end
if not target then
U.notify("Bring", "Usage: bring <player>")
return
end
else
target=U.matchPlayerQuery(raw)
if not target then
U.notify("Bring", "No player matching " .. raw)
return
end
end
if target==player then
U.notify("Bring", "Cannot bring yourself")
return
end
local anchor=stand and (actor or U.findStandPlayer()) or player
if not anchor then
U.notify("Bring", "Stand user not in server")
return
end
if target==anchor then
U.notify("Bring", "Already with " .. anchor.DisplayName)
return
end
local anchorChar=anchor.Character
local anchorRoot=anchorChar and anchorChar:FindFirstChild("HumanoidRootPart")
if not anchorRoot then
U.notify("Bring", stand and "Stand user not ready" or "Character not ready")
return
end
local targetChar=target.Character
local targetRoot=targetChar and targetChar:FindFirstChild("HumanoidRootPart")
local targetHumanoid=targetChar and targetChar:FindFirstChildOfClass("Humanoid")
if not targetChar or not targetRoot or not targetHumanoid or targetHumanoid.Health<=0 then
U.notify("Bring", "Character not ready")
return
end
local destination=anchorRoot.Position + anchorRoot.CFrame.LookVector * 4
local cframe=CFrame.new(destination) * targetRoot.CFrame.Rotation
if targetChar.PivotTo then
pcall(function()
targetChar:PivotTo(cframe)
end)
end
targetRoot.Anchored=false
targetRoot.CFrame=cframe
targetRoot.AssemblyLinearVelocity=Vector3.zero
targetRoot.AssemblyAngularVelocity=Vector3.zero
U.notify("Bring " .. target.DisplayName, true)
end
U.wgotoActive=false
U.wgotoConnection=nil
U.wgotoHumanoid=nil
U.wgotoRoot=nil
U.wgotoSavedSpeed=nil
U.wgotoTarget=nil
U.wgotoStartedAt=0
U.wgotoWalkSpeed=300
local function stopWGoto()
local connection=U.wgotoConnection
U.wgotoConnection=nil
if connection then
connection:Disconnect()
end
if not U.wgotoActive then
return
end
U.wgotoActive=false
local humanoid=U.wgotoHumanoid
if humanoid and humanoid.Parent then
pcall(function()
humanoid:Move(Vector3.zero, false)
end)
pcall(function()
humanoid.WalkSpeed=U.wgotoSavedSpeed or 16
end)
end
U.wgotoHumanoid=nil
U.wgotoRoot=nil
U.wgotoSavedSpeed=nil
U.wgotoTarget=nil
U.wgotoStartedAt=0
end
U.stopWGoto=stopWGoto
local function parseWGotoSpeed(token)
if not token then
return nil
end
if not token:match("^[+-]?[%d%.]+$") or not token:match("%d") then
return nil
end
return tonumber(token)
end
U.chatWGoto=function(rawArgs, stand, actor)
local trimmed=(rawArgs or ""):match("^%s*(.-)%s*$")
local tokens={}
for token in trimmed:gmatch("%S+") do
tokens[#tokens + 1]=token
end
local speed=nil
local targetQuery=""
if #tokens==1 then
local numeric=parseWGotoSpeed(tokens[1])
if numeric ~=nil then
speed=numeric
else
targetQuery=tokens[1]
end
elseif #tokens > 1 then
local firstNumber=parseWGotoSpeed(tokens[1])
local lastNumber=parseWGotoSpeed(tokens[#tokens])
if firstNumber ~=nil then
speed=firstNumber
table.remove(tokens, 1)
targetQuery=table.concat(tokens, " ")
elseif lastNumber ~=nil then
speed=lastNumber
table.remove(tokens)
targetQuery=table.concat(tokens, " ")
else
targetQuery=table.concat(tokens, " ")
end
end
if speed ~=nil then
U.wgotoWalkSpeed=speed
end
local target=nil
if targetQuery=="" then
if speed ~=nil then
if U.wgotoActive and U.wgotoHumanoid and U.wgotoHumanoid.Parent then
U.wgotoHumanoid.WalkSpeed=speed
end
U.notify("Wgoto speed " .. tostring(speed), true)
return
end
if stand then
target=actor or U.findStandPlayer()
if not target then
U.notify("Wgoto", "Stand user not in server")
return
end
end
if not target then
U.notify("Wgoto", "Usage: wgoto <player> [speed]")
return
end
else
target=U.matchPlayerQuery(targetQuery)
if not target then
U.notify("Wgoto", "No player matching " .. targetQuery)
return
end
end
if target==player then
U.notify("Wgoto", "Cannot target self")
return
end
local myCharacter=player.Character
local myHumanoid=myCharacter and myCharacter:FindFirstChildOfClass("Humanoid")
local myRoot=myHumanoid and myHumanoid.RootPart
if not myRoot and myCharacter then
myRoot=myCharacter:FindFirstChild("HumanoidRootPart")
end
if not myHumanoid or myHumanoid.Health <=0 or not myRoot then
U.notify("Wgoto", "Character not ready")
return
end
local targetCharacter=target.Character
local targetRoot=targetCharacter and targetCharacter:FindFirstChild("HumanoidRootPart")
if not targetRoot then
U.notify("Wgoto", "Target not spawned")
return
end
local spawnCFrame=nil
if stand then
local standUser=actor or U.findStandPlayer()
local standUserCharacter=standUser and standUser.Character
local standUserRoot=standUserCharacter and standUserCharacter:FindFirstChild("HumanoidRootPart")
if not standUserRoot then
U.notify("Wgoto", "Stand user not spawned")
return
end
spawnCFrame=standUserRoot.CFrame * CFrame.new(-2.5, 3, 4)
end
stopWGoto()
U.standModeWanted=false
if U.flyEnabled then
stopFly()
end
if U.stopStand then
U.stopStand()
end
if U.stopVanish then
U.stopVanish()
end
if U.stopFVanish then
U.stopFVanish()
end
if U.stopOrbit then
U.stopOrbit()
end
if U.stopFloat then
U.stopFloat()
end
if U.stopAnnoy then
U.stopAnnoy()
end
if U.stopFollow then
U.stopFollow()
end
stopFling()
if spawnCFrame and not teleportMyCharacter(spawnCFrame) then
U.notify("Wgoto", "Character not ready")
return
end
U.wgotoActive=true
U.wgotoHumanoid=myHumanoid
U.wgotoRoot=myRoot
U.wgotoSavedSpeed=myHumanoid.WalkSpeed
U.wgotoTarget=target
U.wgotoStartedAt=os.clock()
myHumanoid.WalkSpeed=U.wgotoWalkSpeed
local connection=nil
local function step()
if not U.wgotoActive or U.wgotoConnection ~=connection then
return
end
if myRoot.Parent==nil or myHumanoid.Parent==nil or myHumanoid.Health <=0 then
stopWGoto()
return
end
if target.Parent==nil then
stopWGoto()
U.notify("Wgoto", "Target left")
return
end
local currentCharacter=target.Character
local currentTarget=currentCharacter and currentCharacter:FindFirstChild("HumanoidRootPart")
if not currentTarget then
stopWGoto()
U.notify("Wgoto", "Target not spawned")
return
end
local delta=currentTarget.Position - myRoot.Position
if delta.Magnitude <=4 then
stopWGoto()
U.notify("Wgoto " .. target.DisplayName, true)
return
end
if os.clock() - U.wgotoStartedAt > 20 then
stopWGoto()
U.notify("Wgoto", "Timed out")
return
end
if myHumanoid.WalkSpeed ~=U.wgotoWalkSpeed then
myHumanoid.WalkSpeed=U.wgotoWalkSpeed
end
myHumanoid:MoveTo(currentTarget.Position)
end
connection=RunService.Heartbeat:Connect(step)
U.wgotoConnection=connection
U.notify("Wgoto " .. target.DisplayName)
step()
end
U.chatRejoin=function()
U.notify("Chat", "Rejoining")
local placeId=game.PlaceId
local jobId=game.JobId
local privateId=game.PrivateServerId
local playerCount=#Players:GetPlayers()
task.spawn(function()
local failed=false
local connection=nil
if type(TeleportService.TeleportInitFailed)=="RBXScriptSignal" then
connection=TeleportService.TeleportInitFailed:Connect(function(failedPlayer, result, message)
if failedPlayer ~=player or failed then
return
end
failed=true
if connection then
connection:Disconnect()
end
U.notify("Rejoin fallback", tostring(message))
pcall(function()
TeleportService:Teleport(placeId, player)
end)
end)
end
if type(privateId)=="string" and privateId ~="" then
local okPrivate=pcall(function()
TeleportService:TeleportToPrivateServer(placeId, privateId, { player })
end)
if okPrivate then
return
end
end
if playerCount > 1 and type(jobId)=="string" and jobId ~="" then
local okInstance=pcall(function()
TeleportService:TeleportToPlaceInstance(placeId, jobId, player)
end)
if okInstance then
return
end
end
local okNew=pcall(function()
TeleportService:Teleport(placeId, player)
end)
if not okNew then
pcall(function()
TeleportService:Teleport(placeId)
end)
end
if connection then
task.delay(6, function()
if connection then
connection:Disconnect()
end
end)
end
end)
end
U.chatReset=function()
local character=player.Character
if not character then
U.notify("Reset", "Loading character")
pcall(function()
player:LoadCharacter()
end)
return
end
U.notify("Reset", "Forcing reset")
local function killCharacter()
local target=player.Character or character
if not target then
return
end
local humanoid=target:FindFirstChildOfClass("Humanoid")
if humanoid then
pcall(function()
humanoid:SetStateEnabled(Enum.HumanoidStateType.Dead, true)
humanoid.MaxHealth=0
humanoid.Health=0
humanoid:ChangeState(Enum.HumanoidStateType.Dead)
end)
pcall(function()
humanoid:TakeDamage(1e9)
end)
end
pcall(function()
target:BreakJoints()
end)
for _, part in ipairs(target:GetDescendants()) do
if part:IsA("BasePart") then
pcall(function()
part.AssemblyLinearVelocity=Vector3.zero
part.AssemblyAngularVelocity=Vector3.zero
end)
end
end
end
killCharacter()
task.spawn(function()
for _=1, 25 do
task.wait(0.04)
if player.Character ~=character or not character.Parent then
return
end
local humanoid=character:FindFirstChildOfClass("Humanoid")
if not humanoid then
break
end
local dead=humanoid.Health <=0
if not dead then
pcall(function()
dead=humanoid:GetState()==Enum.HumanoidStateType.Dead
end)
end
if dead then
return
end
killCharacter()
end
if player.Character==character and character.Parent then
pcall(function()
player:LoadCharacter()
end)
end
end)
end
U.findStandPlayer=function()
local username=U.standUsername
if username=="" then
return nil
end
for _, other in ipairs(Players:GetPlayers()) do
if other.Name:lower()==username:lower() then
return other
end
end
return nil
end
U.stopAllStandTasks=function()
if U.passiveReloadCancel then
U.passiveReloadCancel()
end
if U.healStop then
U.healStop(true)
end
if U.teamStop then
U.teamStop(false)
end
if U.arrestStop then
U.arrestStop(false)
end
if U.tazeStop then
U.tazeStop(false)
end
if U.carryStop then
U.carryStop(false)
end
if U.killStop then
U.killStop(false)
end
if U.armoryStop then
U.armoryStop(true)
end
if U.skyStop then
U.skyStop(false)
end
U.standModeWanted=false
if U.stopTrollerView then
U.stopTrollerView()
end
if U.flyEnabled then
stopFly()
end
stopFling()
stopOrbit()
stopStand()
stopVanish()
stopFVanish()
if U.stopWGoto then
U.stopWGoto()
end
if U.stopFloat then
U.stopFloat()
end
if U.stopAnnoy then
U.stopAnnoy()
end
if U.stopFollow then
U.stopFollow()
end
U.setOrbitPanelOpen(false)
end
U.resumeStandMode=function(target)
if not U.standModeWanted then
return false
end
target=target or U.findStandPlayer() or U.standTarget
if not target then
return false
end
if U.standBaseMode=="follow" then
U.startFollow(target)
return U.followConnection ~=nil
end
if U.standBaseMode=="fsummon" then
startStand(target, true)
return U.standConnection ~=nil
end
if U.standBaseMode=="vanish" then
startVanish(target)
return U.vanishConnection ~=nil
end
if U.standBaseMode=="fvanish" then
startFVanish(target)
return U.fvanishConnection ~=nil
end
startStand(target)
return U.standConnection ~=nil
end
U.restoreStandBase=function(resumeStand, resumeMode, target)
if not resumeStand then
return false
end
if resumeMode then
U.standBaseMode=resumeMode
end
U.standModeWanted=true
if U.resumeStandMode and U.resumeStandMode(target) then
return true
end
U.standModeWanted=false
return false
end
U.protectEnabled=false
U.protectDistance=5
U.protectCooldowns={}
U.protectActor=nil
U.sentryEnabled=false
U.spinLastTime=os.clock()
U.spinConnection=RunService.Heartbeat:Connect(function()
local now=os.clock()
if U.protectEnabled then
	U.protectStep(now)
end
if U.sentryEnabled then
	U.sentryStep(now)
end
local dt=now - U.spinLastTime
U.spinLastTime=now
if not U.spinEnabled then
return
end
if dt < 0 then
dt=0
elseif dt > 0.1 then
dt=0.1
end
if dt <=0 then
return
end
if U.wgotoActive or U.flingActive or U.flingRoot ~=nil or U.orbitConnection ~=nil or U.floatConnection ~=nil then
return
end
local character=player.Character
local root=character and character:FindFirstChild("HumanoidRootPart")
if not root then
return
end
local delta=dt * U.spinSpeed * math.pi * 2
U.spinAngle=(U.spinAngle + delta) % (math.pi * 2)
if U.standConnection==nil and U.vanishConnection==nil and U.fvanishConnection==nil and U.followConnection==nil then
root.CFrame=root.CFrame * CFrame.Angles(0, delta, 0)
end
end)
U.sendChatMessage=function(message)
if type(message)~="string" or message=="" then
return false
end
local okService, textChat=pcall(function()
return game:GetService("TextChatService")
end)
if okService and textChat then
local okVersion, useTextChat=pcall(function()
return textChat.ChatVersion==Enum.ChatVersion.TextChatService
end)
if okVersion and useTextChat then
local channels=textChat:FindFirstChild("TextChannels")
local channel=channels and channels:FindFirstChild("RBXGeneral")
if not channel and channels then
for _, child in ipairs(channels:GetChildren()) do
if child:IsA("TextChannel") then
channel=child
break
end
end
end
if channel then
local ok=pcall(function()
channel:SendAsync(message)
end)
if ok then
return true
end
end
end
end
local replicatedStorage=game:GetService("ReplicatedStorage")
local legacyChat=replicatedStorage:FindFirstChild("DefaultChatSystemChatEvents")
local messageRequest=legacyChat and legacyChat:FindFirstChild("SayMessageRequest")
if messageRequest and messageRequest:IsA("RemoteEvent") then
local ok=pcall(function()
messageRequest:FireServer(message, "All")
end)
if ok then
return true
end
end
return false
end
U.sendDanceEmote=function()
if U.sendChatMessage("/e dance") then
return true
end
local character=player.Character
local humanoid=character and character:FindFirstChildOfClass("Humanoid")
if humanoid then
local ok=pcall(function()
if humanoid.PlayEmoteAsync then
return humanoid:PlayEmoteAsync("dance")
end
return humanoid:PlayEmote("dance")
end)
if ok then
return true
end
end
return false
end
U.danceHeartbeat=RunService.Heartbeat:Connect(function()
if not U.danceEnabled then
return
end
local now=os.clock()
if now < U.danceNextAt then
return
end
U.danceNextAt=now + 2
U.sendDanceEmote()
end)
U.armoryGunOrder={"M9","MP5","Remington 870"}
U.armoryPaidGunSet={["M4A1"]=true,["M700"]=true,["Revolver"]=true,["FAL"]=true}
U.armoryGunSet={}
U.armoryGunRank={}
for index, name in ipairs(U.armoryGunOrder) do
U.armoryGunSet[name]=true
U.armoryGunRank[name]=index
end
U.armoryCenter=Vector3.new(829.2570190429688,99.9766616821289,2242.1328125)
U.armoryRadius=120
U.armoryActive=false
U.armoryToken=nil
U.armoryStop=nil
U.armoryNormalizeWeapon=function(raw)
if type(raw)~="string" then
return nil
end
local name=raw:lower():match("^%s*(.-)%s*$") or ""
if name=="" then
return nil
end
if name:find("remington",1,true) or name:find("shotgun",1,true) or name:find("870",1,true) then
return "Remington 870"
end
if name:find("m4a1",1,true) or name=="m4" or name:find("m4 ",1,true) or name:find("m-4",1,true) then
return "M4A1"
end
if name:find("mp5",1,true) then
return "MP5"
end
if name:find("m700",1,true) or name:find("model 700",1,true) or name:find("sniper",1,true) then
return "M700"
end
if name:find("revolver",1,true) then
return "Revolver"
end
if name:find("m9",1,true) then
return "M9"
end
if name:find("ak-47",1,true) or name:find("ak47",1,true) or name=="ak" then
return "AK-47"
end
if name:find("fnfal",1,true) or name=="fal" or name:find("fn fal",1,true) then
return "FAL"
end
return nil
end
U.armoryToolNameFrom=function(inst)
if not inst then
return nil
end
local attributeNames={"ToolName","WeaponName","GunName","FoodName","MealName","ItemName"}
local function fromObject(object)
if not object then
return nil
end
for _, attribute in ipairs(attributeNames) do
local ok, value=pcall(function()
return object:GetAttribute(attribute)
end)
if ok and type(value)=="string" and value~="" then
return value
end
end
if object.FindFirstChild then
for _, attribute in ipairs(attributeNames) do
local child=object:FindFirstChild(attribute)
if child and child:IsA("StringValue") and child.Value~="" then
return child.Value
end
end
end
return nil
end
local raw=fromObject(inst)
if raw then
return raw
end
local current=inst.Parent
local depth=0
while current and current~=workspace and depth<5 do
raw=fromObject(current)
if raw then
return raw
end
current=current.Parent
depth+=1
end
if inst.GetDescendants then
local checked=0
for _, descendant in ipairs(inst:GetDescendants()) do
checked+=1
raw=fromObject(descendant)
if raw then
return raw
end
if checked>=100 then
break
end
end
end
return nil
end
U.armoryResolveGiver=function(inst)
if not inst or not inst:IsDescendantOf(workspace) then
return nil
end
local part=nil
local model=nil
if inst:IsA("BasePart") then
part=inst
local current=inst.Parent
local depth=0
while current and current~=workspace and depth<5 do
if current:IsA("Model") and current.Name=="TouchGiver" then
model=current
break
end
current=current.Parent
depth+=1
end
if not model and inst.Parent and inst.Parent:IsA("Model") then
model=inst.Parent
end
else
local candidate=inst:FindFirstChild("TouchGiver",true)
if candidate then
if candidate:IsA("BasePart") then
part=candidate
elseif candidate:IsA("Model") then
local inner=candidate:FindFirstChild("TouchGiver",true)
if inner and inner:IsA("BasePart") then
part=inner
else
part=candidate:FindFirstChildWhichIsA("BasePart",true)
end
end
end
if not part and inst:IsA("Model") then
part=inst:FindFirstChildWhichIsA("BasePart",true)
end
if inst:IsA("Model") then
model=inst
end
end
if not part then
return nil
end
if not model then
local current=part.Parent
while current and current~=workspace do
if current:IsA("Model") then
model=current
break
end
current=current.Parent
end
end
model=model or part
local raw=U.armoryToolNameFrom(inst) or U.armoryToolNameFrom(part) or U.armoryToolNameFrom(model)
local name=raw and U.armoryNormalizeWeapon(raw) or nil
return { part=part, model=model, rawName=raw, name=name, pos=part.Position }
end
U.armoryFindModernGivers=function()
local objects={}
local queried=false
if type(workspace.QueryDescendants)=="function" then
local ok, result=pcall(function()
return workspace:QueryDescendants("#TouchGiver")
end)
if ok and type(result)=="table" then
objects=result
queried=true
end
end
if not queried then
local scanned=0
for _, object in ipairs(workspace:GetDescendants()) do
scanned+=1
if object.Name=="TouchGiver" then
objects[#objects+1]=object
end
if scanned>=25000 then
break
end
end
end
local found={}
local seenObjects={}
local seenParts={}
for _, object in ipairs(objects) do
if not seenObjects[object] then
seenObjects[object]=true
local giver=U.armoryResolveGiver(object)
if giver and giver.name and not seenParts[giver.part] then
seenParts[giver.part]=true
found[#found+1]=giver
end
end
end
return found
end
U.armoryBuildEntries=function()
local givers=U.armoryFindModernGivers()
local anchor=U.armoryCenter
for _, name in ipairs({"MP5","Remington 870","M9","M4A1","M700","Revolver"}) do
local best=nil
local bestDistance=math.huge
for _, giver in ipairs(givers) do
if giver.name==name then
local distance=(giver.pos - U.armoryCenter).Magnitude
if distance < bestDistance then
bestDistance=distance
best=giver
end
end
end
if best then
anchor=best.pos
break
end
end
local entries={}
for _, giver in ipairs(givers) do
local distance=(giver.pos - anchor).Magnitude
if distance <= U.armoryRadius and U.armoryGunSet[giver.name] and not U.armoryPaidGunSet[giver.name] then
local existing=entries[giver.name]
if not existing then
entries[giver.name]={ name=giver.name, modern=giver, modernDistance=distance }
elseif distance < (existing.modernDistance or math.huge) then
existing.modern=giver
existing.modernDistance=distance
end
end
end
local prisonItems=workspace:FindFirstChild("Prison_ITEMS")
local legacyGiver=prisonItems and prisonItems:FindFirstChild("giver")
if legacyGiver then
for _, item in ipairs(legacyGiver:GetChildren()) do
local name=U.armoryNormalizeWeapon(item.Name)
if name and U.armoryGunSet[name] and not U.armoryPaidGunSet[name] then
local pickup=item:FindFirstChild("ITEMPICKUP",true)
if not pickup and item:IsA("BasePart") then
pickup=item
end
if not pickup then
pickup=item:FindFirstChildWhichIsA("BasePart",true)
end
if pickup then
local entry=entries[name]
if not entry then
entry={ name=name }
entries[name]=entry
end
local distance=(pickup.Position - anchor).Magnitude
if not entry.legacy or distance < (entry.legacyDistance or math.huge) then
entry.legacy={ item=item, pickup=pickup }
entry.legacyDistance=distance
end
end
end
end
end
local list={}
for _, entry in pairs(entries) do
list[#list+1]=entry
end
table.sort(list, function(a, b)
local aRank=U.armoryGunRank[a.name] or 1000
local bRank=U.armoryGunRank[b.name] or 1000
if aRank~=bRank then
return aRank < bRank
end
return a.name < b.name
end)
return list
end
U.armoryOwned=function()
local owned={}
local function add(container)
if not container then
return
end
for _, tool in ipairs(container:GetChildren()) do
if tool:IsA("Tool") then
local name=U.armoryNormalizeWeapon(tool.Name)
if name then
owned[name]=tool
end
end
end
end
add(player.Character)
add(player:FindFirstChildOfClass("Backpack"))
return owned
end
U.runArmoryCommand=function()
if not (U.inPrisonGame or U.forcePrisonCommands==true) then
U.notifyAction("Armory","Run prisonlifecommands first",false)
return
end
if U.armoryActive then
U.notifyAction("Armory","Already gathering",false)
return
end
local character=player.Character
local humanoid=character and character:FindFirstChildOfClass("Humanoid")
local root=character and character:FindFirstChild("HumanoidRootPart")
if not character or not humanoid or not root or humanoid.Health<=0 then
U.notifyAction("Armory","Character not ready",false)
return
end
local resumeStand,resumeMode=false,U.standBaseMode or "summon"
if U.currentStandBaseState then
resumeStand,resumeMode=U.currentStandBaseState()
end
local function restorePreviousStand()
if not resumeStand or U.standModeWanted==true then
return
end
if U.standConnection or U.vanishConnection or U.fvanishConnection or U.followConnection or U.floatConnection or U.annoyConnection then
return
end
if U.restoreStandBase then
U.restoreStandBase(true,resumeMode)
end
end
U.stopAllStandTasks()
character=player.Character
humanoid=character and character:FindFirstChildOfClass("Humanoid")
root=character and character:FindFirstChild("HumanoidRootPart")
if not character or not humanoid or not root or humanoid.Health<=0 then
U.notifyAction("Armory","Character not ready",false)
return
end
local entries=U.armoryBuildEntries()
if #entries==0 then
restorePreviousStand()
U.notifyAction("Armory","No armory guns found",false)
return
end
local initialOwned=U.armoryOwned()
local homeCFrame=root.CFrame
local token={}
local stopped=false
local stopFunction=nil
local bodyVelocity=nil
local function cleanupVelocity()
if bodyVelocity then
pcall(function()
bodyVelocity:Destroy()
end)
bodyVelocity=nil
end
end
local function currentCharacter()
return U.armoryToken==token and player.Character==character and root.Parent~=nil and humanoid.Parent~=nil and humanoid.Health>0
end
local function restoreHome()
if player.Character~=character or root.Parent==nil then
return
end
pcall(function()
root.Anchored=false
root.AssemblyLinearVelocity=Vector3.zero
root.AssemblyAngularVelocity=Vector3.zero
root.CFrame=homeCFrame
end)
if humanoid.Parent then
pcall(function()
humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
end)
end
end
local function finish(restore)
if stopped then
return
end
stopped=true
cleanupVelocity()
if restore then
restoreHome()
end
if U.armoryToken==token then
U.armoryActive=false
U.armoryToken=nil
end
if U.armoryStop==stopFunction then
U.armoryStop=nil
end
end
stopFunction=function(restore)
finish(restore~=false)
end
U.armoryActive=true
U.armoryToken=token
U.armoryStop=stopFunction
task.spawn(function()
local ok, err=pcall(function()
local replicatedStorage=game:GetService("ReplicatedStorage")
local remotesFolder=replicatedStorage:FindFirstChild("Remotes")
local giverPressed=remotesFolder and remotesFolder:FindFirstChild("GiverPressed")
local interactWithItem=remotesFolder and remotesFolder:FindFirstChild("InteractWithItem")
local legacyRemoteRoot=workspace:FindFirstChild("Remote")
local itemHandler=legacyRemoteRoot and legacyRemoteRoot:FindFirstChild("ItemHandler")
if not itemHandler and legacyRemoteRoot and (legacyRemoteRoot:IsA("RemoteFunction") or legacyRemoteRoot:IsA("RemoteEvent")) then
itemHandler=legacyRemoteRoot
end
if not itemHandler then
itemHandler=workspace:FindFirstChild("ItemHandler")
end
local legacyRemote=interactWithItem or itemHandler
local function callRemote(remote, argument, preferFire)
if not remote then
return
end
task.spawn(function()
if preferFire then
local ok=pcall(function()
remote:FireServer(argument)
end)
if not ok then
pcall(function()
remote:InvokeServer(argument)
end)
end
else
local ok=pcall(function()
remote:InvokeServer(argument)
end)
if not ok then
pcall(function()
remote:FireServer(argument)
end)
end
end
end)
end
local function moveTo(part)
cleanupVelocity()
if not currentCharacter() or not part or part.Parent==nil then
return false
end
local offset=Vector3.new(0,3,2)
root.Anchored=false
root.AssemblyLinearVelocity=Vector3.zero
root.AssemblyAngularVelocity=Vector3.zero
root.CFrame=part.CFrame + offset
pcall(function()
humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
end)
bodyVelocity=Instance.new("BodyVelocity")
bodyVelocity.Name="AsterionArmoryVelocity"
bodyVelocity.MaxForce=Vector3.new(1e6,1e6,1e6)
bodyVelocity.Velocity=-offset.Unit * 50
bodyVelocity.Parent=root
return true
end
local function touch(part)
if type(firetouchinterest)~="function" or not part or part.Parent==nil or root.Parent==nil then
return
end
pcall(firetouchinterest, root, part, 0)
pcall(firetouchinterest, part, root, 0)
task.wait(0.05)
pcall(firetouchinterest, root, part, 1)
pcall(firetouchinterest, part, root, 1)
end
local function isOwned(name)
return U.armoryOwned()[name]~=nil
end
local function callLegacy(entry)
if entry.legacy and legacyRemote then
callRemote(legacyRemote, entry.legacy.pickup, false)
end
end
local function callModern(entry)
if entry.modern and giverPressed then
callRemote(giverPressed, entry.modern.model, true)
end
end
local function attemptModern(entry)
local part=entry.modern and entry.modern.part
if not moveTo(part) then
return false
end
callModern(entry)
touch(part)
task.wait(0.35)
if isOwned(entry.name) then
return true
end
if not currentCharacter() then
return false
end
callModern(entry)
touch(part)
task.wait(0.25)
cleanupVelocity()
return isOwned(entry.name)
end
local function attemptLegacy(entry)
local part=entry.legacy and entry.legacy.pickup
if not moveTo(part) then
return false
end
callLegacy(entry)
touch(part)
task.wait(0.35)
if isOwned(entry.name) then
return true
end
if not currentCharacter() then
return false
end
callLegacy(entry)
touch(part)
task.wait(0.25)
cleanupVelocity()
return isOwned(entry.name)
end
for _, entry in ipairs(entries) do
if not currentCharacter() then
break
end
if not isOwned(entry.name) then
if entry.legacy and legacyRemote then
callLegacy(entry)
task.wait(0.18)
end
if not isOwned(entry.name) and currentCharacter() then
if entry.modern then
local got=attemptModern(entry)
if not got and entry.legacy and legacyRemote and currentCharacter() then
attemptLegacy(entry)
end
elseif entry.legacy then
attemptLegacy(entry)
end
end
end
cleanupVelocity()
end
cleanupVelocity()
if stopped or U.armoryToken~=token then
return
end
if player.Character~=character or root.Parent==nil or humanoid.Parent==nil or humanoid.Health<=0 then
finish(false)
U.notifyAction("Armory","Stopped: character changed",false)
return
end
local finalOwned=U.armoryOwned()
local got={}
local had={}
local failed={}
for _, entry in ipairs(entries) do
if initialOwned[entry.name] then
had[#had+1]=entry.name
elseif finalOwned[entry.name] then
got[#got+1]=entry.name
else
failed[#failed+1]=entry.name
end
end
finish(true)
local summary
if #got==0 and #failed==0 then
summary="Already had "..tostring(#had).." guns"
elseif #failed==0 then
summary="Collected "..tostring(#got).." guns"..(#had>0 and ("; had "..tostring(#had)) or "")
else
summary="Collected "..tostring(#got).."; failed "..tostring(#failed)
end
U.notifyAction("Armory",summary,#failed==0)
if #failed>0 then
U.notifyAction("Armory failed",table.concat(failed,", "),false)
end
restorePreviousStand()
end)
if not ok then
finish(true)
warn("[Asterion] armory failed:",err)
U.notifyAction("Armory","Stopped: script error",false)
restorePreviousStand()
end
end)
end
U.equipKeys={Enum.KeyCode.One,Enum.KeyCode.Two,Enum.KeyCode.Three,Enum.KeyCode.Four,Enum.KeyCode.Five,Enum.KeyCode.Six,Enum.KeyCode.Seven,Enum.KeyCode.Eight,Enum.KeyCode.Nine,Enum.KeyCode.Zero}
U.equipToolsForSlots=function()
local tools={}
local backpack=player:FindFirstChildOfClass("Backpack")
if backpack then
for _, tool in ipairs(backpack:GetChildren()) do
if tool:IsA("Tool") then
tools[#tools+1]=tool
end
end
end
local character=player.Character
if character then
for _, tool in ipairs(character:GetChildren()) do
if tool:IsA("Tool") then
tools[#tools+1]=tool
end
end
end
return tools
end
U.equippedTool=function()
local character=player.Character
if not character then
return nil
end
for _, tool in ipairs(character:GetChildren()) do
if tool:IsA("Tool") then
return tool
end
end
return nil
end
U.runEquipCommand=function(rawArgs)
local raw=(rawArgs or ""):match("^%s*(.-)%s*$") or ""
if raw=="" or not raw:match("^%d+$") then
U.notifyAction("Equip","Usage: equip <1-10>",false)
return
end
local slot=tonumber(raw)
if not slot or slot<1 or slot>10 then
U.notifyAction("Equip","Usage: equip <1-10>",false)
return
end
local character=player.Character
local humanoid=character and character:FindFirstChildOfClass("Humanoid")
if not character or not humanoid or humanoid.Health<=0 then
U.notifyAction("Equip","Character not ready",false)
return
end
local tools=U.equipToolsForSlots()
if #tools < slot then
U.notifyAction("Equip","No tool in slot "..tostring(slot),false)
return
end
local equippedBefore=U.equippedTool()
if UserInputService:GetFocusedTextBox() then
task.wait(0.08)
end
local key=U.equipKeys[slot]
local usedKey=false
if not UserInputService:GetFocusedTextBox() then
local pressed=pcall(function()
local virtualInput=game:GetService("VirtualInputManager")
virtualInput:SendKeyEvent(true,key,false,game)
end)
if pressed then
task.wait(0.05)
pcall(function()
local virtualInput=game:GetService("VirtualInputManager")
virtualInput:SendKeyEvent(false,key,false,game)
end)
usedKey=true
end
end
if usedKey then
task.wait(0.1)
local equippedNow=U.equippedTool()
if equippedNow and equippedNow~=equippedBefore then
U.notifyAction("Equip","Hotbar slot "..tostring(slot),true)
return
end
end
local tool=tools[slot]
if not tool or not tool.Parent then
U.notifyAction("Equip","No tool in slot "..tostring(slot),false)
return
end
if tool.Parent==character then
U.notifyAction("Equip","Already equipped "..tool.Name,true)
return
end
local ok=pcall(function()
humanoid:EquipTool(tool)
end)
task.wait(0.1)
if ok and tool.Parent==character then
U.notifyAction("Equip",tool.Name,true)
else
U.notifyAction("Equip","Could not equip slot "..tostring(slot),false)
end
end
U.killHoverHeight=8
U.killUndergroundDepth=4
U.killPunchInterval=0.4
U.killDuration=25
U.killGunPhaseReserve=10
U.killMaxShots=120
U.killMaxReloads=2
U.killReloadWait=3.5
U.killActive=false
U.killToken=nil
U.killStop=nil
U.killMode=nil
U.killGunBurstHold=0.1
U.gkillBurstHold=0.012
U.gkillBehindDistance=4
U.gkillWalkSpeed=75
U.gkillMaxTools=8
U.killGunModRate=0
U.killGunModOriginals=setmetatable({},{__mode="k"})
U.killGunModApply=function(tool)
if not tool then
return false
end
local ok=pcall(function()
local orig=U.killGunModOriginals[tool]
if not orig then
orig={FireRate=tool:GetAttribute("FireRate"),AutoFire=tool:GetAttribute("AutoFire")}
U.killGunModOriginals[tool]=orig
end
tool:SetAttribute("FireRate",U.killGunModRate)
tool:SetAttribute("AutoFire",true)
return true
end)
return ok
end
U.killGunModRestoreAll=function()
for tool,orig in pairs(U.killGunModOriginals) do
pcall(function()
tool:SetAttribute("FireRate",orig.FireRate)
tool:SetAttribute("AutoFire",orig.AutoFire)
end)
end
U.killGunModOriginals=setmetatable({},{__mode="k"})
end
U.killIsGun=function(tool)
if not tool then
return false
end
local okTool,isTool=pcall(function()
return tool:IsA("Tool")
end)
if not okTool or not isTool then
return false
end
local name=""
pcall(function()
name=tostring(tool.Name)
end)
local lower=name:lower()
if lower:find("taser",1,true) or lower:find("stun",1,true) then
return false
end
local behavior=nil
pcall(function()
behavior=tool:GetAttribute("Behavior")
end)
if behavior=="Taser" then
return false
end
local toolType=nil
pcall(function()
toolType=tool:GetAttribute("ToolType")
end)
if toolType=="Gun" then
return true
end
for _,hint in ipairs({"gun","pistol","rifle","shotgun","smg","m9","mp5","remington","revolver","m4a1","m700","fal","ak-47","ak47"}) do
if lower:find(hint,1,true) then
return true
end
end
return false
end
U.killGunTools=function()
local tools={}
local seen={}
local function add(container)
if not container then
return
end
local ok,children=pcall(function()
return container:GetChildren()
end)
if not ok or type(children)~="table" then
return
end
for _,tool in ipairs(children) do
if not seen[tool] and U.killIsGun(tool) then
seen[tool]=true
tools[#tools+1]=tool
end
end
end
add(player.Character)
local okBackpack,backpack=pcall(function()
return player:FindFirstChildOfClass("Backpack")
end)
if okBackpack then
add(backpack)
end
return tools
end
U.killTargetPart=function(character)
if not character then
return nil
end
for _,name in ipairs({"UpperTorso","Torso","Head","HumanoidRootPart"}) do
local ok,part=pcall(function()
return character:FindFirstChild(name)
end)
if ok and part then
local okPart,isPart=pcall(function()
return part:IsA("BasePart")
end)
if okPart and isPart then
return part
end
end
end
return nil
end
U.killGunAmmoState=function(tool)
local srv=nil
local loc=nil
local reloading=false
pcall(function()
srv=tonumber(tool:GetAttribute("CurrentAmmo"))
end)
pcall(function()
loc=tonumber(tool:GetAttribute("Local_CurrentAmmo"))
end)
pcall(function()
reloading=tool:GetAttribute("IsReloading")==true
end)
local known=srv~=nil or loc~=nil
local empty=false
if known then
if srv~=nil and loc~=nil then
empty=srv<=0 and loc<=0
elseif srv~=nil then
empty=srv<=0
else
empty=loc<=0
end
end
return empty,reloading,known
end
U.killEquippedTool=function()
local character=player and player.Character
if not character then
return nil
end
local ok,children=pcall(function()
return character:GetChildren()
end)
if not ok or type(children)~="table" then
return nil
end
for _,child in ipairs(children) do
local okTool,isTool=pcall(function()
return child:IsA("Tool")
end)
if okTool and isTool then
return child
end
end
return nil
end
U.gkillTools=function()
local tools={}
local seen={}
local limit=U.gkillMaxTools or 8
local function addContainer(container)
if #tools>=limit or not container then
return
end
local ok,children=pcall(function()
return container:GetChildren()
end)
if not ok or type(children)~="table" then
return
end
for _,child in ipairs(children) do
if #tools>=limit then
break
end
if not seen[child] then
local okTool,isTool=pcall(function()
return child:IsA("Tool")
end)
if okTool and isTool then
seen[child]=true
tools[#tools+1]=child
end
end
end
end
local equipped=U.killEquippedTool()
if equipped then
seen[equipped]=true
tools[1]=equipped
end
if #tools<limit then
addContainer(player and player.Character)
end
if #tools<limit then
local okBackpack,backpack=pcall(function()
return player:FindFirstChildOfClass("Backpack")
end)
if okBackpack then
addContainer(backpack)
end
end
return tools
end
U.passiveReloadEnabled=(U.inPrisonGame or U.forcePrisonCommands==true)
U.passiveReloadInterval=0.4
U.passiveReloadBusy=false
U.passiveReloadGeneration=0
U.passiveReloadRetry={}
U.passiveReloadIsGun=function(tool)
if not tool then
return false
end
local okTool,isTool=pcall(function()
return tool:IsA("Tool")
end)
if not okTool or not isTool then
return false
end
local toolType=nil
pcall(function()
toolType=tool:GetAttribute("ToolType")
end)
if toolType=="Gun" then
return true
end
return U.killIsGun and U.killIsGun(tool) or false
end
U.passiveReloadState=function(tool)
if not tool then
return false,false,false
end
local empty,reloading,known=U.killGunAmmoState(tool)
local session=false
pcall(function()
local value=tonumber(tool:GetAttribute("Local_ReloadSession"))
session=value~=nil and value>0
end)
return empty,reloading or session,known
end
U.passiveReloadCanReload=function(tool)
if not tool then
return false
end
local behavior=nil
local stored=nil
pcall(function()
behavior=tool:GetAttribute("Behavior")
stored=tonumber(tool:GetAttribute("StoredAmmo"))
end)
if behavior=="Sniper" and stored~=nil and stored<=0 then
return false
end
return true
end
U.passiveReloadTasksActive=function()
if U.killActive or U.tazeActive or U.arrestActive or U.armoryActive or U.teamActive or U.healActive or U.skyActive or U.wgotoActive or U.flyEnabled or U.selfFlingActive or U.flingActive then
return true
end
if U.flingRoot~=nil or U.orbitConnection~=nil or U.floatConnection~=nil or U.flingCleanup~=nil then
return true
end
return false
end
U.passiveReloadSendR=function()
local focused=false
pcall(function()
focused=UserInputService:GetFocusedTextBox()~=nil
end)
if focused then
return false
end
local okVim,vim=pcall(function()
return game:GetService("VirtualInputManager")
end)
if not okVim or not vim or vim.SendKeyEvent==nil then
return false
end
local pressed=pcall(function()
vim:SendKeyEvent(true,Enum.KeyCode.R,false,game)
end)
if not pressed then
return false
end
task.wait(0.05)
pcall(function()
vim:SendKeyEvent(false,Enum.KeyCode.R,false,game)
end)
return true
end
U.passiveReloadGunList=function()
local tools={}
local seen={}
local function add(container)
if not container then
return
end
local ok,children=pcall(function()
return container:GetChildren()
end)
if not ok or type(children)~="table" then
return
end
for _,child in ipairs(children) do
if not seen[child] and U.passiveReloadIsGun(child) then
seen[child]=true
tools[#tools+1]=child
end
end
end
add(player.Character)
local okBackpack,backpack=pcall(function()
return player:FindFirstChildOfClass("Backpack")
end)
if okBackpack then
add(backpack)
end
return tools
end
U.passiveReloadCancel=function()
U.passiveReloadGeneration=(U.passiveReloadGeneration or 0)+1
end
U.passiveReloadWait=function(gen,seconds)
local deadline=os.clock()+seconds
while os.clock()<deadline do
if U.passiveReloadGeneration~=gen then
return false
end
task.wait(0.05)
end
return U.passiveReloadGeneration==gen
end
U.passiveReloadBackpackGun=function(character,target,original,gen)
if not target or target.Parent==nil or not character or player.Character~=character then
return
end
local humanoid=character:FindFirstChildOfClass("Humanoid")
if not humanoid or humanoid.Health<=0 then
return
end
if target.Parent~=character then
pcall(function()
humanoid:UnequipTools()
end)
task.wait(0.04)
if U.passiveReloadGeneration~=gen then
return
end
pcall(function()
humanoid:EquipTool(target)
end)
local waitUntil=os.clock()+0.9
while target.Parent~=character and os.clock()<waitUntil do
if U.passiveReloadGeneration~=gen or player.Character~=character then
return
end
task.wait(0.03)
end
if target.Parent~=character then
return
end
end
local equipTime=0.2
pcall(function()
local value=tonumber(target:GetAttribute("EquipTime"))
if value then
equipTime=math.clamp(value,0.05,0.6)
end
end)
if not U.passiveReloadWait(gen,equipTime) then
return
end
local empty,reloading,known=U.passiveReloadState(target)
if not reloading and (not known or empty) and U.passiveReloadCanReload(target) then
U.passiveReloadRetry[target]=os.clock()+2.2
U.passiveReloadSendR()
end
local reloadWait=3.5
pcall(function()
local value=tonumber(target:GetAttribute("ReloadTime"))
if value then
reloadWait=math.clamp(value,0.6,5)
end
end)
local waitUntil=os.clock()+reloadWait+0.8
local sawReloading=false
while os.clock()<waitUntil do
if U.passiveReloadGeneration~=gen then
return
end
if player.Character~=character or target.Parent==nil then
return
end
local e,r,k=U.passiveReloadState(target)
if r then
sawReloading=true
end
if k and not e and not r then
break
end
if sawReloading and not r then
break
end
task.wait(0.08)
end
if U.passiveReloadGeneration~=gen or player.Character~=character or target.Parent~=character then
return
end
local hum=character:FindFirstChildOfClass("Humanoid")
if not hum or hum.Health<=0 then
return
end
if original and original.Parent and original~=target and (original.Parent==character or original.Parent==player:FindFirstChildOfClass("Backpack")) then
pcall(function()
hum:EquipTool(original)
end)
else
local equipped=U.equippedTool and U.equippedTool() or nil
if equipped==target then
pcall(function()
hum:UnequipTools()
end)
end
end
end
U.passiveReloadTick=function()
if U.passiveReloadBusy then
return false
end
local character=player.Character
if not character or character.Parent==nil then
return false
end
local humanoid=character:FindFirstChildOfClass("Humanoid")
if not humanoid or humanoid.Health<=0 then
return false
end
local now=os.clock()
local retry=U.passiveReloadRetry
local retryCount=0
for _ in pairs(retry) do
retryCount=retryCount+1
if retryCount>64 then
U.passiveReloadRetry={}
retry=U.passiveReloadRetry
break
end
end
local function canTry(tool)
local at=retry[tool]
return at==nil or now>=at
end
local tools=U.passiveReloadGunList()
local equipped=nil
if U.equippedTool then
equipped=U.equippedTool()
end
if equipped and U.passiveReloadIsGun(equipped) then
local empty,reloading,known=U.passiveReloadState(equipped)
if reloading then
return false
end
if known and empty and U.passiveReloadCanReload(equipped) and canTry(equipped) then
U.passiveReloadRetry[equipped]=now+2.2
U.passiveReloadSendR()
return true
end
end
if U.passiveReloadTasksActive() then
return false
end
local target=nil
for _,tool in ipairs(tools) do
if tool~=equipped and tool.Parent then
local empty,reloading,known=U.passiveReloadState(tool)
if known and empty and not reloading and U.passiveReloadCanReload(tool) and canTry(tool) then
target=tool
break
end
end
end
if not target then
return false
end
local gen=U.passiveReloadGeneration
U.passiveReloadBusy=true
local ok=pcall(function()
U.passiveReloadBackpackGun(character,target,equipped,gen)
end)
U.passiveReloadBusy=false
if not ok then
U.passiveReloadRetry[target]=os.clock()+3
end
return true
end
U.passiveReloadLoopStarted=false
U.ensurePassiveReloadLoop=function()
if U.passiveReloadLoopStarted then
return
end
U.passiveReloadLoopStarted=true
task.spawn(function()
while true do
task.wait(U.passiveReloadInterval)
if U.passiveReloadEnabled and (U.inPrisonGame or U.forcePrisonCommands) then
pcall(U.passiveReloadTick)
end
end
end)
end
if U.passiveReloadEnabled then
U.ensurePassiveReloadLoop()
end
U.killInputDrivers=nil
U.killInputDriversAt=0
U.killGetInputDrivers=function()
local now=os.clock()
if U.killInputDrivers and now-U.killInputDriversAt<0.5 then
return U.killInputDrivers
end
local out={}
local loose={}
U.killInputDriversAt=now
pcall(function()
if type(getconnections)=="function" and type(debug)=="table" and type(debug.getconstants)=="function" then
local cons=getconnections(UserInputService.InputBegan)
if type(cons)=="table" then
for _,c in ipairs(cons) do
local f=nil
pcall(function()
f=c.Function
end)
if type(f)=="function" then
local cs=nil
pcall(function()
cs=debug.getconstants(f)
end)
if type(cs)=="table" then
local abs=false
local tt=false
local gp=false
for _,k in pairs(cs) do
if k=="AbsoluteSize" then
abs=true
elseif k=="ToolType" then
tt=true
elseif k=="Gamepad1" then
gp=true
end
end
if abs and tt and gp then
out[#out+1]=f
elseif tt then
loose[#loose+1]=f
end
end
end
end
end
end
end)
if #out==0 then
out=loose
end
U.killInputDrivers=out
return out
end
U.killDriveInput=function(x,y,hold)
local drivers=U.killGetInputDrivers()
if #drivers==0 then
return false
end
local input={UserInputType=Enum.UserInputType.Touch,UserInputState=Enum.UserInputState.Begin,KeyCode=Enum.KeyCode.Unknown,Position=Vector3.new(x,y,0),Delta=Vector3.zero}
task.delay(hold or 0.04,function()
pcall(function()
input.UserInputState=Enum.UserInputState.End
end)
end)
local sent=false
for _,f in ipairs(drivers) do
local ok=pcall(f,input,false)
if ok then
sent=true
end
end
return sent
end
U.runKillCommand=function(rawArgs, options)
local generic=type(options)=="table" and options.generic==true
local stationary=type(options)=="table" and options.stationary==true
if stationary then
generic=true
end
local tag=stationary and "Sgkill" or (generic and "Gkill" or "Kill")
local commandName=stationary and "sgkill" or (generic and "gkill" or "kill")
local raw=(rawArgs or ""):match("^%s*(.-)%s*$") or ""
local rawLower=raw:lower()
if U.killActive then
if raw=="" or rawLower=="off" or rawLower=="stop" then
if U.killStop then
U.killStop(true)
end
U.notify(tag,"Off")
return
end
if U.killStop then
U.killStop(true)
end
end
if raw=="" or rawLower=="off" or rawLower=="stop" then
U.notify(tag,"Usage: "..commandName.." <player>")
return
end
local target=U.matchPlayerQuery(raw)
if not target then
U.notify(tag,"No player matching "..raw)
return
end
local targetChar=target.Character
local targetRoot=targetChar and targetChar:FindFirstChild("HumanoidRootPart")
local targetHum=targetChar and targetChar:FindFirstChildOfClass("Humanoid")
if not targetChar or not targetRoot or not targetHum or targetHum.Health<=0 then
U.notify(tag,"Target not ready")
return
end
local myChar=player.Character
local myHum=myChar and myChar:FindFirstChildOfClass("Humanoid")
local myRoot=myChar and myChar:FindFirstChild("HumanoidRootPart")
if not myChar or not myHum or not myRoot or myHum.Health<=0 then
U.notify(tag,"Character not ready")
return
end
local equippedTool=nil
if generic then
equippedTool=U.killEquippedTool()
if not equippedTool then
U.notify(tag,"Equip an item first")
return
end
end
local resumeStand,resumeMode=false,U.standBaseMode or "summon"
if U.currentStandBaseState then
resumeStand,resumeMode=U.currentStandBaseState()
end
local restoreTarget=type(options)=="table" and options.actor or nil
local sgkillBaseMode=nil
if stationary and resumeStand and (resumeMode=="follow" or resumeMode=="fsummon" or resumeMode=="summon") then
sgkillBaseMode=resumeMode
end
local sgkillOwner=nil
if sgkillBaseMode then
sgkillOwner=restoreTarget
if not (sgkillOwner and sgkillOwner.Character) then
if U.standTarget and U.standTarget.Character then
sgkillOwner=U.standTarget
elseif U.findStandPlayer then
sgkillOwner=U.findStandPlayer()
end
end
end
local function restorePreviousStand()
if not resumeStand or U.standModeWanted==true then
return
end
if U.standConnection or U.vanishConnection or U.fvanishConnection or U.followConnection or U.floatConnection or U.annoyConnection then
return
end
if U.restoreStandBase then
U.restoreStandBase(true,resumeMode,restoreTarget)
end
end
local stationaryCFrame=nil
if stationary and myRoot then
stationaryCFrame=myRoot.CFrame
end
U.stopAllStandTasks()
myChar=player.Character
myHum=myChar and myChar:FindFirstChildOfClass("Humanoid")
myRoot=myChar and myChar:FindFirstChild("HumanoidRootPart")
if not myChar or not myHum or not myRoot or myHum.Health<=0 then
restorePreviousStand()
U.notify(tag,"Character not ready")
return
end
targetChar=target.Character
targetRoot=targetChar and targetChar:FindFirstChild("HumanoidRootPart")
targetHum=targetChar and targetChar:FindFirstChildOfClass("Humanoid")
if not target or not target.Parent or not targetChar or not targetRoot or not targetHum or targetHum.Health<=0 then
restorePreviousStand()
U.notify(tag,"Target not ready")
return
end
local focused=UserInputService:GetFocusedTextBox()
if focused then
pcall(function()
focused:ReleaseFocus()
end)
end
if stationaryCFrame and myRoot then
myRoot.CFrame=stationaryCFrame
myRoot.AssemblyLinearVelocity=Vector3.zero
myRoot.AssemblyAngularVelocity=Vector3.zero
end
local guns=nil
if generic then
equippedTool=U.killEquippedTool()
if not equippedTool then
restorePreviousStand()
U.notify(tag,"Equip an item first")
return
end
guns={equippedTool}
else
guns=U.killGunTools()
end
local token={}
local stopped=false
local activeTool=guns[1]
local mode=(generic or #guns>0) and "gun" or "punch"
local homeCFrame=myRoot.CFrame
local savedAnchored=myRoot.Anchored
local savedAutoRotate=myHum.AutoRotate
local savedWalkSpeed=myHum.WalkSpeed
local originalTool=nil
for _,child in ipairs(myChar:GetChildren()) do
if child:IsA("Tool") then
originalTool=child
break
end
end
local camera=workspace.CurrentCamera
local savedCameraType=nil
local savedMouseBehavior=nil
if mode=="gun" and camera then
savedCameraType=camera.CameraType
savedMouseBehavior=UserInputService.MouseBehavior
if not generic then
pcall(function()
camera.CameraType=Enum.CameraType.Scriptable
end)
end
pcall(function()
UserInputService.MouseBehavior=Enum.MouseBehavior.LockCenter
end)
end
U.killActive=true
U.killToken=token
U.killMode=mode
pcall(function()
myRoot.Anchored=false
myHum.AutoRotate=false
if generic and not stationary then
myHum.WalkSpeed=U.gkillWalkSpeed or 500
end
end)
pcall(function()
myRoot.AssemblyLinearVelocity=Vector3.zero
myRoot.AssemblyAngularVelocity=Vector3.zero
end)
local connection=nil
local deathConnection=nil
local aimBindName="AsterionKillAim_"..tostring({})
local aimBound=false
local aimLockedPart=nil
local gkillLastTime=os.clock()
local gkillReady=true
local finish
local stopFunction
local function killAimPartCandidates(character)
local partMode=U.aimlockPart
if partMode=="head" then
local head=character:FindFirstChild("Head")
if head and head:IsA("BasePart") then
return { head }
end
local root=character:FindFirstChild("HumanoidRootPart")
return root and { root } or {}
elseif partMode=="torso" then
local torso=character:FindFirstChild("UpperTorso") or character:FindFirstChild("Torso")
if torso and torso:IsA("BasePart") then
return { torso }
end
local root=character:FindFirstChild("HumanoidRootPart")
return root and { root } or {}
end
local candidates={}
for _, name in ipairs({"Head", "UpperTorso", "Torso", "LowerTorso", "HumanoidRootPart"}) do
local part=character:FindFirstChild(name)
if part and part:IsA("BasePart") then
table.insert(candidates, part)
end
end
return candidates
end
local function killAimTarget()
local cam=workspace.CurrentCamera or camera
if not cam or not targetChar then
return nil
end
local hum=targetChar:FindFirstChildOfClass("Humanoid")
local locked=aimLockedPart
if locked and locked.Parent==targetChar and hum and hum.Health>0 then
return locked
end
aimLockedPart=nil
local mousePos=UserInputService:GetMouseLocation()
local bestPart=nil
local bestDistance=U.aimlockFov or 160
local candidates=killAimPartCandidates(targetChar)
for _, part in ipairs(candidates) do
local ok, screenPos, onScreen=pcall(function()
return cam:WorldToViewportPoint(part.Position)
end)
if ok and onScreen and screenPos and tonumber(screenPos.Z) and screenPos.Z>0 then
local distance=(Vector2.new(screenPos.X, screenPos.Y) - mousePos).Magnitude
if distance <=bestDistance then
bestDistance=distance
bestPart=part
end
end
end
if not bestPart then
bestPart=candidates[1]
end
aimLockedPart=bestPart
return bestPart
end
local function currentTarget()
if stopped or U.killToken~=token then
return nil
end
if player.Character~=myChar or myRoot.Parent==nil or myHum.Parent==nil or myHum.Health<=0 then
return nil
end
if target.Parent==nil or target.Character~=targetChar then
return nil
end
local hum=targetChar:FindFirstChildOfClass("Humanoid")
local root=targetChar:FindFirstChild("HumanoidRootPart")
if not hum or not root or hum.Health<=0 then
return nil
end
local dead=false
pcall(function()
dead=hum:GetState()==Enum.HumanoidStateType.Dead
end)
if dead then
return nil
end
local part=nil
if generic then
part=killAimTarget()
else
part=U.killTargetPart(targetChar)
end
if not part then
part=U.killTargetPart(targetChar)
end
if not part then
return nil
end
return root,part,hum
end
local function targetHealthDead()
local ok,dead=pcall(function()
local hum=targetChar and targetChar:FindFirstChildOfClass("Humanoid")
if not hum then
return false
end
local health=tonumber(hum.Health)
if health and health<=0 then
return true
end
return hum:GetState()==Enum.HumanoidStateType.Dead
end)
return ok and dead==true
end
local function alive()
if targetHealthDead() then
return false
end
local ok,root=pcall(currentTarget)
return ok and root~=nil
end
local killedNotified=false
local function notifyKilled()
if killedNotified then
return
end
killedNotified=true
U.notifyAction(tag,target.DisplayName.." killed",true)
end
local function placeStand(targetRootPart)
if stationary then
gkillReady=true
if sgkillBaseMode and sgkillOwner then
local ownerChar=sgkillOwner.Character
local ownerRoot=ownerChar and ownerChar:FindFirstChild("HumanoidRootPart")
if ownerRoot then
if sgkillBaseMode=="follow" then
local speed=U.followWalkSpeed or 50
if myHum.WalkSpeed~=speed then
pcall(function()
myHum.WalkSpeed=speed
end)
end
local now=os.clock()
local dt=now-gkillLastTime
gkillLastTime=now
if dt<0 then
dt=0
elseif dt>0.1 then
dt=0.1
end
local look=ownerRoot.CFrame.LookVector
local flatLook=Vector3.new(look.X,0,look.Z)
if flatLook.Magnitude<0.001 then
flatLook=Vector3.new(0,0,-1)
else
flatLook=flatLook.Unit
end
local left=Vector3.new(flatLook.Z,0,-flatLook.X)
local goal=ownerRoot.CFrame.Position-flatLook*4+left*(U.followLeftOffset or 2.5)
local position=myRoot.CFrame.Position
local offset=goal-position
local distance=offset.Magnitude
if distance>0.001 and dt>0 then
position=position+offset.Unit*math.min(distance,speed*dt)
end
myRoot.CFrame=CFrame.lookAt(position,position+flatLook)
else
local offsetY=sgkillBaseMode=="fsummon" and 0 or 3
myRoot.CFrame=ownerRoot.CFrame*CFrame.new(-2.5,offsetY,4)*CFrame.Angles(0,U.spinAngle or 0,0)
end
myRoot.AssemblyLinearVelocity=Vector3.zero
myRoot.AssemblyAngularVelocity=Vector3.zero
pcall(function()
if myHum:GetState()==Enum.HumanoidStateType.Freefall then
myHum:ChangeState(Enum.HumanoidStateType.Running)
end
end)
return
end
end
myRoot.CFrame=homeCFrame
myRoot.AssemblyLinearVelocity=Vector3.zero
myRoot.AssemblyAngularVelocity=Vector3.zero
pcall(function()
if myHum:GetState()==Enum.HumanoidStateType.Freefall then
myHum:ChangeState(Enum.HumanoidStateType.Running)
end
end)
return
end
if mode=="gun" and generic then
local speed=U.gkillWalkSpeed or 500
if myHum.WalkSpeed~=speed then
pcall(function()
myHum.WalkSpeed=speed
end)
end
local now=os.clock()
local dt=now-gkillLastTime
gkillLastTime=now
if dt<0 then
dt=0
elseif dt>0.1 then
dt=0.1
end
local targetPos=targetRootPart.Position
local flatLook=targetRootPart.CFrame.LookVector
flatLook=Vector3.new(flatLook.X,0,flatLook.Z)
if flatLook.Magnitude<0.001 then
flatLook=Vector3.new(0,0,-1)
else
flatLook=flatLook.Unit
end
local goal=targetPos-flatLook*(U.gkillBehindDistance or 4)
local position=myRoot.CFrame.Position
local offset=goal-position
local distance=offset.Magnitude
local remaining=distance
if distance>0.001 and dt>0 then
local step=math.min(distance,speed*dt)
position=position+offset.Unit*step
remaining=distance-step
end
gkillReady=remaining<=0.05
myRoot.CFrame=CFrame.lookAt(position,position+flatLook)
myRoot.AssemblyLinearVelocity=Vector3.zero
myRoot.AssemblyAngularVelocity=Vector3.zero
pcall(function()
if myHum:GetState()==Enum.HumanoidStateType.Freefall then
myHum:ChangeState(Enum.HumanoidStateType.Running)
end
end)
return
end
local cframe
if mode=="gun" then
if generic then
local targetPos=targetRootPart.Position
local flatLook=targetRootPart.CFrame.LookVector
flatLook=Vector3.new(flatLook.X,0,flatLook.Z)
if flatLook.Magnitude<0.001 then
flatLook=Vector3.new(0,0,-1)
else
flatLook=flatLook.Unit
end
local standPos=targetPos-flatLook*(U.gkillBehindDistance or 4)
cframe=CFrame.lookAt(standPos,targetPos)
else
cframe=CFrame.new(targetRootPart.Position+Vector3.new(0,U.killHoverHeight,0))
end
else
cframe=CFrame.new(targetRootPart.Position-Vector3.new(0,U.killUndergroundDepth,0))*CFrame.Angles(math.rad(90),0,0)
end
myRoot.CFrame=cframe
myRoot.AssemblyLinearVelocity=Vector3.zero
myRoot.AssemblyAngularVelocity=Vector3.zero
pcall(function()
if myHum:GetState()==Enum.HumanoidStateType.Freefall then
myHum:ChangeState(Enum.HumanoidStateType.Running)
end
end)
end
local function aimAt(part)
local cam=workspace.CurrentCamera or camera
if not cam or not part then
return false
end
camera=cam
if generic then
local camPos=cam.CFrame.Position
local desired=CFrame.lookAt(camPos,part.Position)
pcall(function()
UserInputService.MouseBehavior=Enum.MouseBehavior.LockCenter
end)
cam.CFrame=desired
local rootPos=myRoot and myRoot.Position
if rootPos and part then
local dx=part.Position.X-rootPos.X
local dz=part.Position.Z-rootPos.Z
if dx*dx+dz*dz>0.000001 then
local okFace,face=pcall(CFrame.lookAt,rootPos,Vector3.new(part.Position.X,rootPos.Y,part.Position.Z))
if okFace and face then
myRoot.CFrame=face
end
end
end
return true
end
pcall(function()
if cam.CameraType~=Enum.CameraType.Scriptable then
cam.CameraType=Enum.CameraType.Scriptable
end
end)
local camPos=myRoot.Position+Vector3.new(0,1.5,3)
cam.CFrame=CFrame.lookAt(camPos,part.Position)
pcall(function()
UserInputService.MouseBehavior=Enum.MouseBehavior.LockCenter
end)
return true
end
local function shootPoint(part)
local cam=workspace.CurrentCamera or camera
local viewport=Vector2.new(1920,1080)
if cam then
pcall(function()
viewport=cam.ViewportSize or viewport
end)
end
if cam and part then
local ok,sp,on=pcall(function()
return cam:WorldToViewportPoint(part.Position)
end)
if ok and sp and on and tonumber(sp.Z) and sp.Z>0 then
local x=math.clamp(sp.X,0,viewport.X)
local y=math.clamp(sp.Y,0,viewport.Y)
return x,y
end
end
return viewport.X*0.5,viewport.Y*0.5
end
local function pressShot(gun,part)
local hold=U.killGunBurstHold or 0.05
if generic then
hold=U.gkillBurstHold or 0.012
end
local x,y=shootPoint(part)
if generic then
pcall(aimAt,part)
x,y=shootPoint(part)
if type(mousemoveabs)=="function" then
pcall(mousemoveabs,x,y)
end
local okFire=pcall(triggerbotClick,x,y,gun,hold)
task.wait(hold)
pcall(triggerbotRelease,x,y)
return okFire
end
local started=os.clock()
local driven=U.killDriveInput(x,y,hold)
if not driven then
local okVim,vim=pcall(function()
return game:GetService("VirtualInputManager")
end)
if okVim and vim then
local touch=false
pcall(function()
touch=UserInputService.TouchEnabled==true and vim.SendTouchEvent~=nil
end)
if touch then
pcall(function()
vim:SendTouchEvent(42,Enum.UserInputState.Begin.Value,x,y)
end)
task.delay(hold,function()
pcall(function()
vim:SendTouchEvent(42,Enum.UserInputState.End.Value,x,y)
end)
end)
else
pcall(function()
vim:SendMouseButtonEvent(x,y,0,true,game,0)
end)
task.delay(hold,function()
pcall(function()
vim:SendMouseButtonEvent(x,y,0,false,game,0)
end)
end)
end
end
end
local elapsed=os.clock()-started
if elapsed<hold then
task.wait(hold-elapsed)
end
if gun then
pcall(function()
gun:Activate()
end)
end
return true
end
local function pressKey(keyCode,hold)
local okVim,vim=pcall(function()
return game:GetService("VirtualInputManager")
end)
if not okVim or not vim then
return false
end
local pressed=pcall(function()
vim:SendKeyEvent(true,keyCode,false,game)
end)
task.wait(hold or 0.05)
pcall(function()
vim:SendKeyEvent(false,keyCode,false,game)
end)
return pressed
end
local nextReloadSpam=nil
local function spamReload()
if not generic or stopped or U.killToken~=token or not alive() then
return
end
local now=os.clock()
if nextReloadSpam==nil then
nextReloadSpam=now+2
return
end
if now<nextReloadSpam then
return
end
nextReloadSpam=now+2
pcall(pressKey,Enum.KeyCode.R,0.05)
end
local function canModifyTool(tool)
if not tool then
return false
end
if not generic then
return true
end
return U.killIsGun and U.killIsGun(tool)==true
end
local function equipFromHotbar(tool)
if not generic or not tool or tool.Parent==myChar then
return tool~=nil and tool.Parent==myChar
end
if type(U.equipToolsForSlots)~="function" or type(U.equipKeys)~="table" then
return false
end
local okList,list=pcall(U.equipToolsForSlots)
if not okList or type(list)~="table" then
return false
end
local slot=nil
for index,candidate in ipairs(list) do
if candidate==tool then
slot=index
break
end
end
if not slot or not U.equipKeys[slot] then
return false
end
pressKey(U.equipKeys[slot],0.05)
task.wait(0.1)
return tool.Parent==myChar
end
local function equipGun(gun)
if canModifyTool(gun) then
pcall(U.killGunModApply,gun)
end
if gun.Parent==myChar then
pcall(function()
myHum:UnequipTools()
end)
task.wait(0.05)
end
if canModifyTool(gun) then
pcall(U.killGunModApply,gun)
end
if not equipFromHotbar(gun) then
pcall(function()
myHum:EquipTool(gun)
end)
end
local waitUntil=os.clock()+0.8
while not stopped and U.killToken==token and os.clock()<waitUntil and gun.Parent~=myChar do
task.wait(0.03)
end
if gun.Parent~=myChar then
return false
end
if canModifyTool(gun) then
pcall(U.killGunModApply,gun)
end
local equipTime=0.2
pcall(function()
local value=tonumber(gun:GetAttribute("EquipTime"))
if value then
equipTime=math.clamp(value,0.05,0.6)
end
end)
task.wait(equipTime)
return true
end
local function reloadGun(gun)
local isReloading=false
pcall(function()
isReloading=gun:GetAttribute("IsReloading")==true
end)
if isReloading then
return
end
pressKey(Enum.KeyCode.R,0.05)
local waitUntil=os.clock()+U.killReloadWait
while not stopped and U.killToken==token and os.clock()<waitUntil do
task.wait(0.1)
if not alive() then
return
end
local empty,reloading,known=U.killGunAmmoState(gun)
if not known then
return
end
if not reloading and not empty then
return
end
end
end
finish=function(restoreMode)
if stopped then
return
end
stopped=true
aimLockedPart=nil
if connection then
pcall(function()
connection:Disconnect()
end)
connection=nil
end
if deathConnection then
pcall(function()
deathConnection:Disconnect()
end)
deathConnection=nil
end
if aimBound then
pcall(function()
RunService:UnbindFromRenderStep(aimBindName)
end)
aimBound=false
end
pcall(U.killGunModRestoreAll)
local currentChar=player.Character
if currentChar==myChar and currentChar.Parent then
local currentRoot=currentChar:FindFirstChild("HumanoidRootPart")
local currentHum=currentChar:FindFirstChildOfClass("Humanoid")
if currentRoot then
pcall(function()
currentRoot.Anchored=savedAnchored
currentRoot.CFrame=homeCFrame
currentRoot.AssemblyLinearVelocity=Vector3.zero
currentRoot.AssemblyAngularVelocity=Vector3.zero
end)
end
if currentHum then
pcall(function()
currentHum.AutoRotate=savedAutoRotate
currentHum.WalkSpeed=savedWalkSpeed
end)
if not generic then
if originalTool and originalTool.Parent and originalTool:IsDescendantOf(player) then
pcall(function()
currentHum:EquipTool(originalTool)
end)
else
pcall(function()
currentHum:UnequipTools()
end)
end
end
end
end
if savedCameraType~=nil and camera then
pcall(function()
camera.CameraType=savedCameraType
end)
end
if savedMouseBehavior~=nil then
pcall(function()
UserInputService.MouseBehavior=savedMouseBehavior
end)
end
if U.killToken==token then
U.killActive=false
U.killToken=nil
U.killMode=nil
end
if U.killStop==stopFunction then
U.killStop=nil
end
if restoreMode then
restorePreviousStand()
end
end
stopFunction=function(restoreMode)
finish(restoreMode~=false)
end
U.killStop=stopFunction
local okInit,initialRoot,initialPart=pcall(currentTarget)
if not okInit or not initialRoot or not initialPart then
finish(true)
U.notify(tag,"Target not ready")
return
end
pcall(placeStand,initialRoot)
if mode=="gun" then
pcall(aimAt,initialPart)
end
connection=RunService.Heartbeat:Connect(function()
if stopped or U.killToken~=token then
return
end
pcall(function()
local ok,root,part=pcall(currentTarget)
if not ok or not root or not part then
return
end
placeStand(root)
if mode=="gun" then
aimAt(part)
end
end)
end)
if generic then
deathConnection=RunService.Heartbeat:Connect(function()
if stopped or U.killToken~=token then
return
end
if targetHealthDead() then
notifyKilled()
finish(true)
end
end)
end
if mode=="gun" then
local bound=pcall(function()
RunService:BindToRenderStep(aimBindName,Enum.RenderPriority.Camera.Value+2,function()
if stopped or U.killToken~=token or mode~="gun" then
return
end
pcall(function()
local ok,root,part=pcall(currentTarget)
if not ok or not root or not part then
return
end
placeStand(root)
aimAt(part)
end)
end)
end)
if bound then
aimBound=true
end
end
local activeLabel=generic and "gun" or "punch"
if #guns>0 then
if generic then
local toolName="tool"
if guns[1] then
pcall(function()
toolName=tostring(guns[1].Name or "tool")
end)
end
activeLabel=toolName~="" and toolName or "tool"
else
activeLabel="guns"
end
end
U.notifyAction(tag,target.DisplayName.." ("..activeLabel..")",true)
task.spawn(function()
local ok,err=pcall(function()
local deadline=os.clock()+U.killDuration
local gunDeadline=deadline-U.killGunPhaseReserve
if mode=="gun" then
for _,gun in ipairs(guns) do
if stopped or U.killToken~=token or os.clock()>=gunDeadline then
break
end
if alive() and gun and gun.Parent then
activeTool=gun
local okEquip,equipped=true,gun.Parent==myChar
if not generic then
okEquip,equipped=pcall(equipGun,gun)
end
if okEquip and equipped then
local reloads=0
local shots=0
while not stopped and U.killToken==token and alive() and os.clock()<gunDeadline and shots<U.killMaxShots do
if gun.Parent~=myChar then
if generic then
break
end
local okRe,reequipped=pcall(equipGun,gun)
if not okRe or not reequipped then
break
end
end
local currentPart=nil
local okTarget=pcall(function()
local root,part=currentTarget()
if root and part then
placeStand(root)
aimAt(part)
currentPart=part
end
end)
if not okTarget then
break
end
if not gkillReady then
task.wait(0.03)
else
local empty,reloading,known=U.killGunAmmoState(gun)
if reloading then
task.wait(0.08)
elseif empty and known then
if reloads>=U.killMaxReloads then
break
end
reloads=reloads+1
pcall(reloadGun,gun)
local stillEmpty=U.killGunAmmoState(gun)
if stillEmpty then
break
end
else
spamReload()
if canModifyTool(gun) then
pcall(U.killGunModApply,gun)
end
pcall(pressShot,gun,currentPart)
shots=shots+1
if not alive() then
break
end
end
end
end
end
end
end
end
if not stopped and U.killToken==token and alive() and os.clock()<deadline then
if generic then
local fallbackTool=activeTool
activeTool=nil
U.killMode="gun"
while not stopped and U.killToken==token and alive() and os.clock()<deadline do
local currentPart=nil
local okTarget=pcall(function()
local root,part=currentTarget()
if root and part then
placeStand(root)
aimAt(part)
currentPart=part
end
end)
if not okTarget then
break
end
if not gkillReady then
task.wait(0.03)
else
spamReload()
if canModifyTool(fallbackTool) then
pcall(U.killGunModApply,fallbackTool)
end
local okShot=pcall(pressShot,fallbackTool,currentPart)
if not alive() then
break
end
if not okShot then
task.wait(U.gkillBurstHold or 0.012)
end
end
end
else
mode="punch"
activeTool=nil
U.killMode="punch"
if savedCameraType~=nil and camera then
pcall(function()
camera.CameraType=savedCameraType
end)
savedCameraType=nil
end
if savedMouseBehavior~=nil then
pcall(function()
UserInputService.MouseBehavior=savedMouseBehavior
end)
savedMouseBehavior=nil
end
pcall(function()
myHum:UnequipTools()
end)
task.wait(0.12)
local nextPunch=0
while not stopped and U.killToken==token and alive() and os.clock()<deadline do
local okTarget=pcall(function()
local root,part=currentTarget()
if root and part then
placeStand(root)
end
end)
if not okTarget then
break
end
local now=os.clock()
if now>=nextPunch then
pcall(pressKey,Enum.KeyCode.F,0.05)
nextPunch=os.clock()+U.killPunchInterval
end
task.wait(0.05)
end
end
end
local killed=targetHealthDead()
if stopped or U.killToken~=token then
return
end
if killed then
notifyKilled()
elseif player.Character~=myChar or myHum.Parent==nil or myHum.Health<=0 then
U.notifyAction(tag,"Stand lost",false)
elseif target.Parent==nil or target.Character~=targetChar then
U.notifyAction(tag,"Target lost",false)
else
U.notifyAction(tag,"Could not kill "..target.DisplayName,false)
end
finish(true)
end)
if not ok then
local wasActive=U.killToken==token and not stopped
finish(true)
if wasActive then
warn("[Asterion] kill failed:",err)
local detail=tostring(err)
if #detail>90 then
detail=detail:sub(1,90)
end
U.notifyAction(tag,"Stopped: "..detail,false)
end
end
end)
end
U.runGkillCommand=function(rawArgs, actor)
return U.runKillCommand(rawArgs,{generic=true,actor=actor})
end
U.runSgkillCommand=function(rawArgs, actor)
return U.runKillCommand(rawArgs,{generic=true,stationary=true,actor=actor})
end
U.runUnkillCommand=function()
if U.killStop then
local ok=pcall(U.killStop,true)
if ok then
U.killActive=false
U.notify("Unkill","Off")
else
U.notify("Unkill","Could not stop",false)
end
elseif U.killActive then
U.killActive=false
U.notify("Unkill","Off")
else
U.notify("Unkill","Not killing")
end
end
U.shootTurnTime=0.18
U.shootAimSettle=0.15
U.shootLookHold=0.35
U.shootReloadTimeout=3
U.runShootCommand=function(rawArgs, actor)
local raw=(rawArgs or ""):match("^%s*(.-)%s*$") or ""
if raw=="" then
U.notify("Shoot","Usage: shoot <player>")
return
end
if U.killActive then
U.notify("Shoot","Kill active")
return
end
local target=U.matchPlayerQuery(raw)
if not target then
U.notify("Shoot","No player matching "..raw)
return
end
local targetChar=target.Character
local targetHum=targetChar and targetChar:FindFirstChildOfClass("Humanoid")
if not targetChar or not targetHum or targetHum.Health<=0 then
U.notify("Shoot","Target not ready")
return
end
local part=U.killTargetPart(targetChar)
if not part then
U.notify("Shoot","Target not ready")
return
end
local myChar=player.Character
local myRoot=myChar and myChar:FindFirstChild("HumanoidRootPart")
local myHum=myChar and myChar:FindFirstChildOfClass("Humanoid")
if not myChar or not myRoot or not myHum or myHum.Health<=0 then
U.notify("Shoot","Character not ready")
return
end
local tool=U.killEquippedTool()
if not tool then
U.notify("Shoot","Equip an item first")
return
end
local resumeStand,resumeMode=false,U.standBaseMode or "summon"
if U.currentStandBaseState then
resumeStand,resumeMode=U.currentStandBaseState()
end
local restoreTarget=actor or U.standTarget
local function restorePreviousStand()
if not resumeStand or U.standModeWanted==true then
return
end
if U.standConnection or U.vanishConnection or U.fvanishConnection or U.followConnection or U.floatConnection or U.annoyConnection then
return
end
if U.restoreStandBase then
U.restoreStandBase(true,resumeMode,restoreTarget)
end
end
local shootCFrame=myRoot.CFrame
U.stopAllStandTasks()
myChar=player.Character
myHum=myChar and myChar:FindFirstChildOfClass("Humanoid")
myRoot=myChar and myChar:FindFirstChild("HumanoidRootPart")
if not myChar or not myHum or not myRoot or myHum.Health<=0 then
restorePreviousStand()
U.notify("Shoot","Character not ready")
return
end
target=U.matchPlayerQuery(raw)
targetChar=target and target.Character
targetHum=targetChar and targetChar:FindFirstChildOfClass("Humanoid")
if not target or target.Parent==nil or not targetChar or not targetHum or targetHum.Health<=0 then
restorePreviousStand()
U.notify("Shoot","Target not ready")
return
end
part=U.killTargetPart(targetChar)
if not part then
restorePreviousStand()
U.notify("Shoot","Target not ready")
return
end
if myChar.PivotTo then
pcall(function()
myChar:PivotTo(shootCFrame)
end)
end
myRoot.CFrame=shootCFrame
myRoot.AssemblyLinearVelocity=Vector3.zero
myRoot.AssemblyAngularVelocity=Vector3.zero
tool=U.killEquippedTool()
if not tool then
restorePreviousStand()
U.notify("Shoot","Equip an item first")
return
end
local savedAutoRotate=myHum.AutoRotate
pcall(function()
myHum.AutoRotate=false
end)
local function sendGameKey(keyCode,hold)
hold=hold or 0.05
local okVim,vim=pcall(function()
return game:GetService("VirtualInputManager")
end)
if okVim and vim then
local okDown=pcall(function()
vim:SendKeyEvent(true,keyCode,false,game)
end)
if okDown then
task.wait(hold)
pcall(function()
vim:SendKeyEvent(false,keyCode,false,game)
end)
return true
end
end
if type(keypress)=="function" then
local ok=pcall(keypress,keyCode,hold)
if ok then
return true
end
end
if type(keytap)=="function" then
local ok=pcall(keytap,keyCode)
if ok then
return true
end
end
return false
end
if U.killGunAmmoState then
local empty,reloading,known=false,false,false
pcall(function()
empty,reloading,known=U.killGunAmmoState(tool)
end)
if known and (empty or reloading) then
if empty and not reloading then
sendGameKey(Enum.KeyCode.R,0.05)
end
local reloadDeadline=os.clock()+(U.shootReloadTimeout or 3)
while os.clock()<reloadDeadline do
task.wait(0.08)
local e,r,k=false,false,false
pcall(function()
e,r,k=U.killGunAmmoState(tool)
end)
if not k or (not e and not r) then
break
end
end
end
end
local camera=workspace.CurrentCamera
local savedCameraCFrame=camera and camera.CFrame
local savedMouseBehavior=UserInputService.MouseBehavior
local savedRootCFrame=myRoot.CFrame
local hold=0.02
local startLook=savedRootCFrame and savedRootCFrame.LookVector or Vector3.new(0,0,-1)
local startDir=Vector3.new(startLook.X,0,startLook.Z)
if startDir.Magnitude<0.001 then
startDir=Vector3.new(0,0,-1)
else
startDir=startDir.Unit
end
local turnTime=U.shootTurnTime or 0.18
local turnStart=os.clock()
local lastPart=part
local targetDir=nil
local function targetDirection(p)
if not p then
return nil
end
local rootPos=myRoot.CFrame.Position
local dir=Vector3.new(p.Position.X-rootPos.X,0,p.Position.Z-rootPos.Z)
if dir.Magnitude<0.001 then
return nil
end
return dir.Unit
end
targetDir=targetDirection(part)
local function applyFacing(dir)
if not dir then
return
end
local rootPos=myRoot.CFrame.Position
local okFace,face=pcall(CFrame.lookAt,rootPos,rootPos+dir)
if not okFace or not face then
return
end
if myChar.PivotTo then
pcall(function()
myChar:PivotTo(face)
end)
end
myRoot.CFrame=face
myRoot.AssemblyLinearVelocity=Vector3.zero
myRoot.AssemblyAngularVelocity=Vector3.zero
end
local function aimCamera(p)
if not camera or not p then
return
end
local okAim,cf=pcall(CFrame.lookAt,camera.CFrame.Position,p.Position)
if okAim and cf then
pcall(function()
camera.CFrame=cf
end)
end
end
local function liveTargetPart()
if not target or target.Parent==nil or target.Character~=targetChar then
return nil
end
local okPart,lp=pcall(U.killTargetPart,targetChar)
if okPart and lp then
local okHum,hum=pcall(function()
return targetChar:FindFirstChildOfClass("Humanoid")
end)
if not okHum or not hum or hum.Health<=0 then
return nil
end
return lp
end
return nil
end
local function projectToScreen(p)
local vx,vy=1920*0.5,1080*0.5
if camera and p then
local viewport=Vector2.new(1920,1080)
pcall(function()
viewport=camera.ViewportSize or viewport
end)
vx=viewport.X*0.5
vy=viewport.Y*0.5
local okProj,sp,on=pcall(function()
return camera:WorldToViewportPoint(p.Position)
end)
if okProj and sp and on and tonumber(sp.Z) and sp.Z>0 then
vx=math.clamp(sp.X,0,viewport.X)
vy=math.clamp(sp.Y,0,viewport.Y)
end
end
return vx,vy
end
local finished=false
local function renderAim()
if finished then
return
end
local lp=liveTargetPart()
if lp then
lastPart=lp
local dir=targetDirection(lp)
if dir then
targetDir=dir
end
end
if not targetDir then
return
end
local alpha=math.clamp((os.clock()-turnStart)/turnTime,0,1)
local mix=Vector3.new(startDir.X*(1-alpha)+targetDir.X*alpha,0,startDir.Z*(1-alpha)+targetDir.Z*alpha)
if mix.Magnitude<0.001 then
mix=targetDir
else
mix=mix.Unit
end
if camera then
aimCamera(lastPart)
end
applyFacing(mix)
if camera and lastPart and type(mousemoveabs)=="function" then
local px,py=projectToScreen(lastPart)
pcall(mousemoveabs,px,py)
end
end
if camera then
pcall(function()
UserInputService.MouseBehavior=Enum.MouseBehavior.LockCenter
end)
end
local aimBindName="AsterionShootAim_"..tostring({})
local bound=false
if RunService and RunService.BindToRenderStep and Enum and Enum.RenderPriority and Enum.RenderPriority.Camera then
bound=pcall(RunService.BindToRenderStep,RunService,aimBindName,Enum.RenderPriority.Camera.Value+2,renderAim)
end
renderAim()
local turnEnd=turnStart+turnTime
while os.clock()<turnEnd do
renderAim()
task.wait(0.02)
end
local settleEnd=os.clock()+(U.shootAimSettle or 0.15)
while os.clock()<settleEnd do
renderAim()
task.wait(0.02)
end
renderAim()
local currentPart=liveTargetPart()
local x,y=projectToScreen(currentPart or lastPart)
local okShot=false
local failReason=nil
if currentPart then
if type(mousemoveabs)=="function" then
pcall(mousemoveabs,x,y)
end
okShot=pcall(triggerbotClick,x,y,tool,hold)
task.wait(hold)
pcall(triggerbotRelease,x,y)
else
failReason="Target lost"
end
if okShot then
local lookUntil=os.clock()+(U.shootLookHold or 0.35)
while os.clock()<lookUntil do
renderAim()
local remaining=lookUntil-os.clock()
if remaining<=0 then
break
end
task.wait(math.min(0.03,remaining))
end
end
finished=true
if bound then
pcall(function()
RunService:UnbindFromRenderStep(aimBindName)
end)
end
if camera and savedCameraCFrame then
pcall(function()
camera.CFrame=savedCameraCFrame
end)
end
pcall(function()
UserInputService.MouseBehavior=savedMouseBehavior
end)
local currentChar=player.Character
if currentChar==myChar and currentChar.Parent then
local currentRoot=currentChar:FindFirstChild("HumanoidRootPart")
local currentHum=currentChar:FindFirstChildOfClass("Humanoid")
if currentHum then
pcall(function()
currentHum.AutoRotate=savedAutoRotate
end)
end
if currentRoot then
pcall(function()
currentRoot.AssemblyLinearVelocity=Vector3.zero
currentRoot.AssemblyAngularVelocity=Vector3.zero
end)
end
end
restorePreviousStand()
if okShot then
U.notify("Shoot",target.DisplayName)
elseif failReason then
U.notify("Shoot",failReason)
else
U.notify("Shoot","Could not shoot")
end
end
U.carryWalkSpeed=75
U.carryReachDistance=1.2
U.carrySettle=0.12
U.carryWait=1.2
U.carryKeyHold=0.05
U.carryTimeout=20
U.carryActive=false
U.carryToken=nil
U.carryStop=nil
U.pressGKey=function(hold)
hold=hold or U.carryKeyHold or 0.05
local okVim,vim=pcall(function()
return game:GetService("VirtualInputManager")
end)
if okVim and vim then
local okDown=pcall(function()
vim:SendKeyEvent(true,Enum.KeyCode.G,false,game)
end)
if okDown then
task.wait(hold)
pcall(function()
vim:SendKeyEvent(false,Enum.KeyCode.G,false,game)
end)
return true
end
end
if type(keypress)=="function" then
local ok=pcall(keypress,Enum.KeyCode.G,hold)
if ok then
return true
end
end
if type(keytap)=="function" then
local ok=pcall(keytap,Enum.KeyCode.G)
if ok then
return true
end
end
return false
end
U.runCarryCommand=function(rawArgs, actor)
local raw=(rawArgs or ""):match("^%s*(.-)%s*$") or ""
local rawLower=raw:lower()
if raw=="" or rawLower=="off" or rawLower=="stop" then
U.notify("Carry","Usage: carry <player>")
return
end
if U.carryActive then
U.notify("Carry","Already carrying")
return
end
local target=U.matchPlayerQuery(raw)
if not target or target==player or target.Parent==nil then
U.notify("Carry","No player matching "..raw)
return
end
local targetChar=target.Character
local targetRoot=targetChar and targetChar:FindFirstChild("HumanoidRootPart")
local targetHum=targetChar and targetChar:FindFirstChildOfClass("Humanoid")
if not targetChar or not targetRoot or not targetHum or targetHum.Health<=0 then
U.notify("Carry","Target not ready")
return
end
local myChar=player.Character
local myHum=myChar and myChar:FindFirstChildOfClass("Humanoid")
local myRoot=myChar and myChar:FindFirstChild("HumanoidRootPart")
if not myChar or not myHum or not myRoot or myHum.Health<=0 then
U.notify("Carry","Character not ready")
return
end
local resumeStand,resumeMode=false,U.standBaseMode or "summon"
if U.currentStandBaseState then
resumeStand,resumeMode=U.currentStandBaseState()
end
local restoreTarget=actor or U.standTarget
local function restorePreviousStand()
if not resumeStand or U.standModeWanted==true then
return
end
if U.standConnection or U.vanishConnection or U.fvanishConnection or U.followConnection or U.floatConnection or U.annoyConnection then
return
end
if U.restoreStandBase then
U.restoreStandBase(true,resumeMode,restoreTarget)
end
end
U.stopAllStandTasks()
myChar=player.Character
myHum=myChar and myChar:FindFirstChildOfClass("Humanoid")
myRoot=myChar and myChar:FindFirstChild("HumanoidRootPart")
if not myChar or not myHum or not myRoot or myHum.Health<=0 then
restorePreviousStand()
U.notify("Carry","Character not ready")
return
end
target=U.matchPlayerQuery(raw)
targetChar=target and target.Character
targetRoot=targetChar and targetChar:FindFirstChild("HumanoidRootPart")
targetHum=targetChar and targetChar:FindFirstChildOfClass("Humanoid")
if not target or target==player or target.Parent==nil or not targetChar or not targetRoot or not targetHum or targetHum.Health<=0 then
restorePreviousStand()
U.notify("Carry","Target not ready")
return
end
local token={}
local stopped=false
local savedAnchored=myRoot.Anchored
local savedAutoRotate=myHum.AutoRotate
local savedWalkSpeed=myHum.WalkSpeed
local function pressCarryKey()
return U.pressGKey(U.carryKeyHold or 0.05)
end
local finish
local stopFunction
finish=function(restoreMode)
if stopped then
return
end
stopped=true
if U.carryToken==token then
U.carryActive=false
U.carryToken=nil
end
if U.carryStop==stopFunction then
U.carryStop=nil
end
local currentChar=player.Character
if currentChar==myChar and currentChar.Parent then
local currentRoot=currentChar:FindFirstChild("HumanoidRootPart")
local currentHum=currentChar:FindFirstChildOfClass("Humanoid")
if currentRoot then
pcall(function()
currentRoot.Anchored=savedAnchored
currentRoot.AssemblyLinearVelocity=Vector3.zero
currentRoot.AssemblyAngularVelocity=Vector3.zero
end)
end
if currentHum then
pcall(function()
currentHum.AutoRotate=savedAutoRotate
currentHum.WalkSpeed=savedWalkSpeed
end)
end
end
if restoreMode then
restorePreviousStand()
end
end
stopFunction=function(restoreMode)
finish(restoreMode~=false)
end
U.carryActive=true
U.carryToken=token
U.carryStop=stopFunction
U.notifyAction("Carry",target.DisplayName,true)
task.spawn(function()
local ok,err=pcall(function()
local lastTime=os.clock()
local deadline=os.clock()+(U.carryTimeout or 20)
local reach=U.carryReachDistance or 1.2
local speed=U.carryWalkSpeed or 75
while not stopped and U.carryToken==token do
local currentChar=player.Character
if currentChar~=myChar or not currentChar.Parent or myRoot.Parent==nil or myHum.Parent==nil or myHum.Health<=0 then
error("Character lost")
end
if target.Parent==nil or target.Character~=targetChar then
error("Target lost")
end
local currentTargetRoot=targetChar:FindFirstChild("HumanoidRootPart")
local currentTargetHum=targetChar:FindFirstChildOfClass("Humanoid")
if not currentTargetRoot or not currentTargetHum or currentTargetHum.Health<=0 then
error("Target lost")
end
local now=os.clock()
local dt=now-lastTime
lastTime=now
if dt<0 then
dt=0
elseif dt>0.1 then
dt=0.1
end
local pos=myRoot.CFrame.Position
local goal=currentTargetRoot.Position
local offset=goal-pos
local distance=offset.Magnitude
if distance<=reach then
break
end
if now>=deadline then
error("Target too far")
end
pcall(function()
myHum.WalkSpeed=speed
end)
if myRoot.Anchored then
pcall(function()
myRoot.Anchored=false
end)
end
local flat=Vector3.new(offset.X,0,offset.Z)
if flat.Magnitude<0.001 then
flat=Vector3.new(0,0,-1)
else
flat=flat.Unit
end
if dt>0 then
pos=pos+offset.Unit*math.min(distance,speed*dt)
end
local okFace,face=pcall(CFrame.lookAt,pos,pos+flat)
if okFace and face then
myRoot.CFrame=face
end
myRoot.AssemblyLinearVelocity=Vector3.zero
myRoot.AssemblyAngularVelocity=Vector3.zero
task.wait()
end
if stopped or U.carryToken~=token then
return
end
local function snapOnTarget()
if target.Parent==nil or target.Character~=targetChar then
error("Target lost")
end
local root=targetChar:FindFirstChild("HumanoidRootPart")
if not root then
error("Target lost")
end
pcall(function()
myRoot.Anchored=false
end)
if myChar.PivotTo then
pcall(function()
myChar:PivotTo(root.CFrame)
end)
end
myRoot.CFrame=root.CFrame
myRoot.AssemblyLinearVelocity=Vector3.zero
myRoot.AssemblyAngularVelocity=Vector3.zero
end
snapOnTarget()
local settleUntil=os.clock()+(U.carrySettle or 0.12)
while not stopped and U.carryToken==token and os.clock()<settleUntil do
snapOnTarget()
task.wait(0.03)
end
if stopped or U.carryToken~=token then
return
end
snapOnTarget()
pcall(function()
myRoot.Anchored=true
end)
pcall(pressCarryKey)
if stopped or U.carryToken~=token then
return
end
local waitUntil=os.clock()+(U.carryWait or 0.5)
while not stopped and U.carryToken==token and os.clock()<waitUntil do
local remaining=waitUntil-os.clock()
if remaining<=0 then
break
end
task.wait(math.min(0.05,remaining))
end
if stopped or U.carryToken~=token then
return
end
finish(true)
end)
if not ok then
local wasActive=U.carryToken==token and not stopped
finish(true)
if wasActive then
warn("[Asterion] carry failed:",err)
U.notify("Carry",tostring(err))
end
end
end)
end
U.runDropCommand=function()
local ok=U.pressGKey(U.carryKeyHold or 0.05)
if ok then
U.notify("Drop","Dropped")
else
U.notify("Drop","Could not press G",false)
end
end
U.arrestStandoff=3
U.arrestActive=false
U.arrestToken=nil
U.arrestStop=nil
U.arrestFindRemote=function()
local replicated=game:GetService("ReplicatedStorage")
local remotes=replicated and replicated:FindFirstChild("Remotes")
local remote=remotes and remotes:FindFirstChild("ArrestPlayer")
if remote then
return remote,true
end
local legacy=workspace and workspace:FindFirstChild("Remote")
remote=legacy and legacy:FindFirstChild("arrest")
if remote then
return remote,false
end
return nil,false
end
U.arrestFindTool=function()
local found=nil
local function scan(container)
if found or not container then
return
end
local ok,children=pcall(function()
return container:GetChildren()
end)
if not ok or type(children)~="table" then
return
end
for _,child in ipairs(children) do
local name=""
pcall(function()
name=tostring(child.Name or "")
end)
local lower=name:lower()
if lower:find("handcuff",1,true) or lower:find("cuff",1,true) then
found=child
return
end
end
end
scan(player.Character)
local okBackpack,backpack=pcall(function()
return player:FindFirstChildOfClass("Backpack")
end)
if okBackpack then
scan(backpack)
end
return found
end
U.arrestEligibility=function(target,character)
if not target or not character then
return false,"Target not ready"
end
local hasForceField=false
pcall(function()
hasForceField=character:FindFirstChildOfClass("ForceField")~=nil
end)
if hasForceField then
return false,"Target has a forcefield"
end
local teamName=""
pcall(function()
if target.Team then
teamName=tostring(target.Team.Name)
end
end)
if teamName=="Guards" then
return false,"Cannot arrest a Guard"
end
if teamName=="Criminals" then
return true,""
end
if teamName=="Inmates" then
local attrs={}
pcall(function()
local ok,value=pcall(function()
return character:GetAttributes()
end)
if ok and type(value)=="table" then
attrs=value
end
end)
local hostile=attrs.Hostile==true
local tased=attrs.Tased==true
local trespassing=attrs.Trespassing==true
if hostile and tased then
return true,""
end
if not hostile and trespassing then
return true,""
end
if hostile then
return false,"Inmate must be tased first"
end
return false,"Inmate is not trespassing"
end
return false,"Target is not arrestable"
end
U.arrestTargetMarked=function(target,initialTeam)
if not target then
return false
end
local marked=false
pcall(function()
local character=target.Character
local head=character and character:FindFirstChild("Head")
if head and head:FindFirstChild("handcuffedGui") then
marked=true
return
end
if initialTeam=="Criminals" and target.Team and target.Team.Name=="Inmates" then
marked=true
end
end)
return marked
end
U.runArrestCommand=function(rawArgs)
local raw=(rawArgs or ""):match("^%s*(.-)%s*$") or ""
if raw=="" then
U.notify("Arrest","Usage: arrest <player>")
return
end
if not (U.inPrisonGame or U.forcePrisonCommands==true) then
U.notify("Arrest","Run prisonlifecommands first")
return
end
local myTeam=nil
pcall(function()
myTeam=player.Team
end)
if not myTeam or myTeam.Name~="Guards" then
U.notify("Arrest","Only Guards can arrest")
return
end
local target=U.matchPlayerQuery(raw)
if not target then
U.notify("Arrest","No player matching "..raw)
return
end
local targetTeam=nil
pcall(function()
targetTeam=target.Team
end)
if targetTeam and targetTeam.Name=="Guards" then
U.notify("Arrest","Cannot arrest a Guard")
return
end
local remote,modern=U.arrestFindRemote()
if not remote then
U.notify("Arrest","Arrest remote not found")
return
end
local targetChar=target.Character
local targetRoot=targetChar and targetChar:FindFirstChild("HumanoidRootPart")
local targetHum=targetChar and targetChar:FindFirstChildOfClass("Humanoid")
if not targetChar or not targetRoot or not targetHum or targetHum.Health<=0 then
U.notify("Arrest","Target not ready")
return
end
local myChar=player.Character
local myHum=myChar and myChar:FindFirstChildOfClass("Humanoid")
local myRoot=myChar and myChar:FindFirstChild("HumanoidRootPart")
if not myChar or not myHum or not myRoot or myHum.Health<=0 then
U.notify("Arrest","Character not ready")
return
end
local resumeStand,resumeMode=false,U.standBaseMode or "summon"
if U.currentStandBaseState then
resumeStand,resumeMode=U.currentStandBaseState()
end
local function restorePreviousStand()
if not resumeStand or U.standModeWanted==true then
return
end
if U.standConnection or U.vanishConnection or U.fvanishConnection or U.followConnection or U.floatConnection or U.annoyConnection then
return
end
if U.restoreStandBase then
U.restoreStandBase(true,resumeMode)
end
end
U.stopAllStandTasks()
myChar=player.Character
myHum=myChar and myChar:FindFirstChildOfClass("Humanoid")
myRoot=myChar and myChar:FindFirstChild("HumanoidRootPart")
if not myChar or not myHum or not myRoot or myHum.Health<=0 then
restorePreviousStand()
U.notify("Arrest","Character not ready")
return
end
targetChar=target.Character
targetRoot=targetChar and targetChar:FindFirstChild("HumanoidRootPart")
targetHum=targetChar and targetChar:FindFirstChildOfClass("Humanoid")
if not target or not target.Parent or not targetChar or not targetRoot or not targetHum or targetHum.Health<=0 then
restorePreviousStand()
U.notify("Arrest","Target not ready")
return
end
local eligible,reason=U.arrestEligibility(target,targetChar)
if not eligible then
restorePreviousStand()
U.notify("Arrest",reason)
return
end
remote,modern=U.arrestFindRemote()
if not remote then
restorePreviousStand()
U.notify("Arrest","Arrest remote not found")
return
end
local targetHead=targetChar:FindFirstChild("Head")
local initialTeam=""
pcall(function()
if target.Team then
initialTeam=tostring(target.Team.Name)
end
end)
local variants={}
if modern then
table.insert(variants,{target,1})
table.insert(variants,{target})
table.insert(variants,{targetRoot})
if targetHead then
table.insert(variants,{targetHead})
end
else
table.insert(variants,{targetRoot})
if targetHead then
table.insert(variants,{targetHead})
end
table.insert(variants,{target,1})
table.insert(variants,{target})
end
local remoteIsFunction=false
local remoteIsEvent=false
pcall(function()
if remote:IsA("RemoteFunction") then
remoteIsFunction=true
elseif remote:IsA("RemoteEvent") then
remoteIsEvent=true
end
end)
local token={}
local stopped=false
local connection=nil
local homeCFrame=myRoot.CFrame
local savedAnchored=myRoot.Anchored
local savedAutoRotate=myHum.AutoRotate
local originalTool=nil
for _,child in ipairs(myChar:GetChildren()) do
local okTool,isTool=pcall(function()
return child:IsA("Tool")
end)
if okTool and isTool then
originalTool=child
break
end
end
local cuffTool=U.arrestFindTool()
local finish
local stopFunction
local function equipCuffs()
if not cuffTool then
return false
end
if cuffTool.Parent==myChar then
return true
end
pcall(function()
myHum:UnequipTools()
end)
task.wait(0.05)
pcall(function()
myHum:EquipTool(cuffTool)
end)
if cuffTool.Parent~=myChar then
pcall(function()
cuffTool.Parent=myChar
end)
end
local waitUntil=os.clock()+0.5
while not stopped and U.arrestToken==token and os.clock()<waitUntil and cuffTool.Parent~=myChar do
task.wait(0.03)
end
if cuffTool.Parent~=myChar then
return false
end
task.wait(0.08)
return true
end
local function invokeVariant(args)
if remoteIsFunction then
return pcall(function()
return remote:InvokeServer(unpack(args))
end)
elseif remoteIsEvent then
return pcall(function()
remote:FireServer(unpack(args))
return nil
end)
end
local callOk,callResult=pcall(function()
return remote:InvokeServer(unpack(args))
end)
if callOk then
return true,callResult
end
return pcall(function()
remote:FireServer(unpack(args))
return nil
end)
end
local function placeNear(targetRootPart)
if not targetRootPart then
return
end
local offset=myRoot.Position-targetRootPart.Position
offset=Vector3.new(offset.X,0,offset.Z)
if offset.Magnitude<0.1 then
offset=Vector3.new(U.arrestStandoff,0,0)
else
offset=offset.Unit*U.arrestStandoff
end
local position=targetRootPart.Position+offset
myRoot.CFrame=CFrame.lookAt(position,Vector3.new(targetRootPart.Position.X,position.Y,targetRootPart.Position.Z))
myRoot.AssemblyLinearVelocity=Vector3.zero
myRoot.AssemblyAngularVelocity=Vector3.zero
pcall(function()
if myHum:GetState()==Enum.HumanoidStateType.Freefall then
myHum:ChangeState(Enum.HumanoidStateType.Running)
end
end)
end
finish=function(restoreMode)
if stopped then
return
end
stopped=true
if connection then
pcall(function()
connection:Disconnect()
end)
connection=nil
end
local currentChar=player.Character
if currentChar==myChar and currentChar.Parent then
local currentRoot=currentChar:FindFirstChild("HumanoidRootPart")
local currentHum=currentChar:FindFirstChildOfClass("Humanoid")
if currentRoot then
pcall(function()
currentRoot.Anchored=savedAnchored
currentRoot.CFrame=homeCFrame
currentRoot.AssemblyLinearVelocity=Vector3.zero
currentRoot.AssemblyAngularVelocity=Vector3.zero
end)
end
if currentHum then
pcall(function()
currentHum.AutoRotate=savedAutoRotate
end)
if originalTool and originalTool.Parent and originalTool:IsDescendantOf(player) then
pcall(function()
currentHum:EquipTool(originalTool)
end)
elseif cuffTool and cuffTool.Parent==myChar then
pcall(function()
currentHum:UnequipTools()
end)
end
end
end
if U.arrestToken==token then
U.arrestActive=false
U.arrestToken=nil
end
if U.arrestStop==stopFunction then
U.arrestStop=nil
end
if restoreMode then
restorePreviousStand()
end
end
stopFunction=function(restoreMode)
finish(restoreMode~=false)
end
U.arrestStop=stopFunction
U.arrestActive=true
U.arrestToken=token
pcall(function()
myRoot.Anchored=false
myHum.AutoRotate=false
end)
pcall(function()
myRoot.AssemblyLinearVelocity=Vector3.zero
myRoot.AssemblyAngularVelocity=Vector3.zero
end)
pcall(placeNear,targetRoot)
connection=RunService.Heartbeat:Connect(function()
if stopped or U.arrestToken~=token then
return
end
pcall(function()
if player.Character~=myChar or myRoot.Parent==nil or myHum.Health<=0 then
return
end
local currentRoot=target.Character and target.Character:FindFirstChild("HumanoidRootPart")
if currentRoot then
placeNear(currentRoot)
end
end)
end)
task.spawn(function()
local ok,err=pcall(function()
local settleUntil=os.clock()+0.35
while not stopped and U.arrestToken==token and os.clock()<settleUntil do
task.wait(0.03)
local currentRoot=target.Character and target.Character:FindFirstChild("HumanoidRootPart")
if currentRoot then
pcall(placeNear,currentRoot)
end
end
if stopped or U.arrestToken~=token then
return
end
pcall(equipCuffs)
local succeeded=false
local uncertain=false
local cycles=remoteIsEvent and 1 or 4
for _=1,cycles do
if stopped or U.arrestToken~=token or succeeded then
break
end
for _,variant in ipairs(variants) do
if stopped or U.arrestToken~=token then
break
end
if U.arrestTargetMarked(target,initialTeam) then
succeeded=true
break
end
local currentRoot=target.Character and target.Character:FindFirstChild("HumanoidRootPart")
if currentRoot then
pcall(placeNear,currentRoot)
end
pcall(equipCuffs)
local callOk,result=invokeVariant(variant)
if callOk then
if result==true then
succeeded=true
break
end
if result~=false then
uncertain=true
end
end
task.wait(0.1)
if U.arrestTargetMarked(target,initialTeam) then
succeeded=true
break
end
if remoteIsEvent then
break
end
end
end
if stopped or U.arrestToken~=token then
return
end
if not succeeded then
task.wait(0.2)
if U.arrestTargetMarked(target,initialTeam) then
succeeded=true
end
end
if succeeded then
U.notifyAction("Arrest",target.DisplayName.." arrested",true)
elseif uncertain then
U.notifyAction("Arrest","Arrest sent to "..target.DisplayName,true)
else
U.notifyAction("Arrest","Could not arrest "..target.DisplayName,false)
end
finish(true)
end)
if not ok then
local wasActive=U.arrestToken==token and not stopped
finish(true)
if wasActive then
warn("[Asterion] arrest failed:",err)
local detail=tostring(err)
if #detail>90 then
detail=detail:sub(1,90)
end
U.notifyAction("Arrest","Stopped: "..detail,false)
end
end
end)
end
U.tazeHoverHeight=6
U.tazeHold=0.35
U.tazeReloadWait=4
U.tazeActive=false
U.tazeToken=nil
U.tazeStop=nil
U.tazeIsTaser=function(tool)
if not tool then
return false
end
local okTool,isTool=pcall(function()
return tool:IsA("Tool")
end)
if not okTool or not isTool then
return false
end
local name=""
pcall(function()
name=tostring(tool.Name)
end)
local lower=name:lower()
if lower:find("taser",1,true) or lower:find("stun",1,true) then
return true
end
local behavior=nil
pcall(function()
behavior=tool:GetAttribute("Behavior")
end)
if behavior=="Taser" then
return true
end
local toolType=nil
pcall(function()
toolType=tool:GetAttribute("ToolType")
end)
return toolType=="Taser"
end
U.tazeFindTool=function()
local found=nil
local function scan(container)
if found or not container then
return
end
local ok,children=pcall(function()
return container:GetChildren()
end)
if not ok or type(children)~="table" then
return
end
for _,tool in ipairs(children) do
if U.tazeIsTaser(tool) then
found=tool
return
end
end
end
scan(player.Character)
local okBackpack,backpack=pcall(function()
return player:FindFirstChildOfClass("Backpack")
end)
if okBackpack then
scan(backpack)
end
return found
end
U.runTazeCommand=function(rawArgs)
local raw=(rawArgs or ""):match("^%s*(.-)%s*$") or ""
if raw=="" then
U.notify("Taze","Usage: taze <player>")
return
end
if not (U.inPrisonGame or U.forcePrisonCommands==true) then
U.notify("Taze","Run prisonlifecommands first")
return
end
local myTeam=nil
pcall(function()
myTeam=player.Team
end)
if not myTeam or myTeam.Name~="Guards" then
U.notify("Taze","Only Guards can taze")
return
end
local target=U.matchPlayerQuery(raw)
if not target then
U.notify("Taze","No player matching "..raw)
return
end
local targetTeam=nil
pcall(function()
targetTeam=target.Team
end)
if targetTeam and targetTeam.Name=="Guards" then
U.notify("Taze","Cannot taze a Guard")
return
end
local targetChar=target.Character
local targetRoot=targetChar and targetChar:FindFirstChild("HumanoidRootPart")
local targetHum=targetChar and targetChar:FindFirstChildOfClass("Humanoid")
if not targetChar or not targetRoot or not targetHum or targetHum.Health<=0 then
U.notify("Taze","Target not ready")
return
end
local myChar=player.Character
local myHum=myChar and myChar:FindFirstChildOfClass("Humanoid")
local myRoot=myChar and myChar:FindFirstChild("HumanoidRootPart")
if not myChar or not myHum or not myRoot or myHum.Health<=0 then
U.notify("Taze","Character not ready")
return
end
if not U.tazeFindTool() then
U.notify("Taze","No Taser in inventory")
return
end
local resumeStand,resumeMode=false,U.standBaseMode or "summon"
if U.currentStandBaseState then
resumeStand,resumeMode=U.currentStandBaseState()
end
local function restorePreviousStand()
if not resumeStand or U.standModeWanted==true then
return
end
if U.standConnection or U.vanishConnection or U.fvanishConnection or U.followConnection or U.floatConnection or U.annoyConnection then
return
end
if U.restoreStandBase then
U.restoreStandBase(true,resumeMode)
end
end
U.stopAllStandTasks()
myChar=player.Character
myHum=myChar and myChar:FindFirstChildOfClass("Humanoid")
myRoot=myChar and myChar:FindFirstChild("HumanoidRootPart")
if not myChar or not myHum or not myRoot or myHum.Health<=0 then
restorePreviousStand()
U.notify("Taze","Character not ready")
return
end
targetChar=target.Character
targetRoot=targetChar and targetChar:FindFirstChild("HumanoidRootPart")
targetHum=targetChar and targetChar:FindFirstChildOfClass("Humanoid")
if not target or not target.Parent or not targetChar or not targetRoot or not targetHum or targetHum.Health<=0 then
restorePreviousStand()
U.notify("Taze","Target not ready")
return
end
local tool=U.tazeFindTool()
if not tool then
restorePreviousStand()
U.notify("Taze","No Taser in inventory")
return
end
local focused=UserInputService:GetFocusedTextBox()
if focused then
pcall(function()
focused:ReleaseFocus()
end)
end
local wasTased=false
local wasStand=false
local wasWalk=16
pcall(function()
local attrs=targetChar:GetAttributes()
if type(attrs)=="table" then
wasTased=attrs.Tased==true
end
end)
pcall(function()
wasStand=targetHum.PlatformStand==true
end)
pcall(function()
local speed=tonumber(targetHum.WalkSpeed)
if speed then
wasWalk=speed
end
end)
local token={}
local stopped=false
local connection=nil
local homeCFrame=myRoot.CFrame
local savedAnchored=myRoot.Anchored
local savedAutoRotate=myHum.AutoRotate
local originalTool=nil
for _,child in ipairs(myChar:GetChildren()) do
if child:IsA("Tool") then
originalTool=child
break
end
end
local camera=workspace.CurrentCamera
local savedCameraType=nil
local savedMouseBehavior=nil
if camera then
savedCameraType=camera.CameraType
savedMouseBehavior=UserInputService.MouseBehavior
pcall(function()
camera.CameraType=Enum.CameraType.Scriptable
end)
pcall(function()
UserInputService.MouseBehavior=Enum.MouseBehavior.LockCenter
end)
end
local aimBindName="AsterionTazeAim_"..tostring({})
local aimBound=false
local finish
local stopFunction
local function tazedNow()
if stopped or U.tazeToken~=token then
return false
end
local landed=false
pcall(function()
local attrs=targetChar:GetAttributes()
if type(attrs)=="table" and attrs.Tased==true and not wasTased then
landed=true
end
end)
pcall(function()
local attrs=targetHum:GetAttributes()
if type(attrs)=="table" and attrs.Tased==true and not wasTased then
landed=true
end
end)
pcall(function()
if targetHum.PlatformStand==true and not wasStand then
landed=true
end
end)
pcall(function()
local speed=tonumber(targetHum.WalkSpeed)
if speed and speed<=0.5 and wasWalk>0.5 then
landed=true
end
end)
return landed
end
local function currentTarget()
if stopped or U.tazeToken~=token then
return nil
end
if player.Character~=myChar or myRoot.Parent==nil or myHum.Parent==nil or myHum.Health<=0 then
return nil
end
if target.Parent==nil or target.Character~=targetChar then
return nil
end
local hum=targetChar:FindFirstChildOfClass("Humanoid")
local root=targetChar:FindFirstChild("HumanoidRootPart")
if not hum or not root or hum.Health<=0 then
return nil
end
local dead=false
pcall(function()
dead=hum:GetState()==Enum.HumanoidStateType.Dead
end)
if dead then
return nil
end
local part=U.killTargetPart(targetChar)
if not part then
return nil
end
return root,part,hum
end
local function placeStand(targetRootPart)
if not targetRootPart then
return
end
myRoot.CFrame=CFrame.new(targetRootPart.Position+Vector3.new(0,U.tazeHoverHeight,0))
myRoot.AssemblyLinearVelocity=Vector3.zero
myRoot.AssemblyAngularVelocity=Vector3.zero
pcall(function()
if myHum:GetState()==Enum.HumanoidStateType.Freefall then
myHum:ChangeState(Enum.HumanoidStateType.Running)
end
end)
end
local function aimAt(part)
local cam=workspace.CurrentCamera or camera
if not cam or not part then
return false
end
camera=cam
pcall(function()
if cam.CameraType~=Enum.CameraType.Scriptable then
cam.CameraType=Enum.CameraType.Scriptable
end
end)
local camPos=myRoot.Position+Vector3.new(0,1.5,3)
cam.CFrame=CFrame.lookAt(camPos,part.Position)
pcall(function()
UserInputService.MouseBehavior=Enum.MouseBehavior.LockCenter
end)
return true
end
local function shootPoint(part)
local cam=workspace.CurrentCamera or camera
local viewport=Vector2.new(1920,1080)
if cam then
pcall(function()
viewport=cam.ViewportSize or viewport
end)
end
if cam and part then
local ok,sp,on=pcall(function()
return cam:WorldToViewportPoint(part.Position)
end)
if ok and sp and on and tonumber(sp.Z) and sp.Z>0 then
local x=math.clamp(sp.X,0,viewport.X)
local y=math.clamp(sp.Y,0,viewport.Y)
return x,y
end
end
return viewport.X*0.5,viewport.Y*0.5
end
local function pressKey(keyCode,hold)
local okVim,vim=pcall(function()
return game:GetService("VirtualInputManager")
end)
if not okVim or not vim then
return false
end
local pressed=pcall(function()
vim:SendKeyEvent(true,keyCode,false,game)
end)
task.wait(hold or 0.05)
pcall(function()
vim:SendKeyEvent(false,keyCode,false,game)
end)
return pressed
end
local function equipTaser(taser)
if taser.Parent==myChar then
return true
end
pcall(function()
myHum:UnequipTools()
end)
task.wait(0.05)
pcall(function()
myHum:EquipTool(taser)
end)
local waitUntil=os.clock()+0.8
while not stopped and U.tazeToken==token and os.clock()<waitUntil and taser.Parent~=myChar do
task.wait(0.03)
end
if taser.Parent~=myChar then
return false
end
local equipTime=0.18
pcall(function()
local value=tonumber(taser:GetAttribute("EquipTime"))
if value then
equipTime=math.clamp(value,0.05,0.5)
end
end)
task.wait(equipTime)
return true
end
local function reloadTaser(taser)
local isReloading=false
pcall(function()
isReloading=taser:GetAttribute("IsReloading")==true
end)
if isReloading then
return true
end
pressKey(Enum.KeyCode.R,0.05)
local deadline=os.clock()+U.tazeReloadWait
while not stopped and U.tazeToken==token and os.clock()<deadline do
task.wait(0.08)
local empty,reloading,known=U.killGunAmmoState(taser)
if not known then
task.wait(0.25)
return true
end
if not reloading and not empty then
return true
end
end
local empty,reloading,known=U.killGunAmmoState(taser)
return not known or (not empty and not reloading)
end
local function fireTaser(taser,part)
local x,y=shootPoint(part)
local driven=U.killDriveInput(x,y,U.tazeHold)
if not driven then
local okVim,vim=pcall(function()
return game:GetService("VirtualInputManager")
end)
if okVim and vim then
local touch=false
pcall(function()
touch=UserInputService.TouchEnabled==true and vim.SendTouchEvent~=nil
end)
if touch then
pcall(function()
vim:SendTouchEvent(42,Enum.UserInputState.Begin.Value,x,y)
end)
task.delay(U.tazeHold,function()
pcall(function()
vim:SendTouchEvent(42,Enum.UserInputState.End.Value,x,y)
end)
end)
else
pcall(function()
vim:SendMouseButtonEvent(x,y,0,true,game,0)
end)
task.delay(U.tazeHold,function()
pcall(function()
vim:SendMouseButtonEvent(x,y,0,false,game,0)
end)
end)
end
end
end
pcall(function()
taser:Activate()
end)
return true
end
finish=function(restoreMode)
if stopped then
return
end
stopped=true
if connection then
pcall(function()
connection:Disconnect()
end)
connection=nil
end
if aimBound then
pcall(function()
RunService:UnbindFromRenderStep(aimBindName)
end)
aimBound=false
end
local currentChar=player.Character
if currentChar==myChar and currentChar.Parent then
local currentRoot=currentChar:FindFirstChild("HumanoidRootPart")
local currentHum=currentChar:FindFirstChildOfClass("Humanoid")
if currentRoot then
pcall(function()
currentRoot.Anchored=savedAnchored
currentRoot.CFrame=homeCFrame
currentRoot.AssemblyLinearVelocity=Vector3.zero
currentRoot.AssemblyAngularVelocity=Vector3.zero
end)
end
if currentHum then
pcall(function()
currentHum.AutoRotate=savedAutoRotate
end)
if originalTool and originalTool.Parent and originalTool:IsDescendantOf(player) then
pcall(function()
currentHum:EquipTool(originalTool)
end)
else
pcall(function()
currentHum:UnequipTools()
end)
end
end
end
if savedCameraType~=nil and camera then
pcall(function()
camera.CameraType=savedCameraType
end)
end
if savedMouseBehavior~=nil then
pcall(function()
UserInputService.MouseBehavior=savedMouseBehavior
end)
end
if U.tazeToken==token then
U.tazeActive=false
U.tazeToken=nil
end
if U.tazeStop==stopFunction then
U.tazeStop=nil
end
if restoreMode then
restorePreviousStand()
end
end
stopFunction=function(restoreMode)
finish(restoreMode~=false)
end
U.tazeStop=stopFunction
U.tazeActive=true
U.tazeToken=token
pcall(function()
myRoot.Anchored=false
myHum.AutoRotate=false
end)
pcall(function()
myRoot.AssemblyLinearVelocity=Vector3.zero
myRoot.AssemblyAngularVelocity=Vector3.zero
end)
pcall(placeStand,targetRoot)
pcall(aimAt,U.killTargetPart(targetChar) or targetRoot)
connection=RunService.Heartbeat:Connect(function()
if stopped or U.tazeToken~=token then
return
end
pcall(function()
local ok,root,part=pcall(currentTarget)
if not ok or not root or not part then
return
end
placeStand(root)
aimAt(part)
end)
end)
local bound=pcall(function()
RunService:BindToRenderStep(aimBindName,Enum.RenderPriority.Camera.Value+1,function()
if stopped or U.tazeToken~=token then
return
end
pcall(function()
local ok,root,part=pcall(currentTarget)
if not ok or not root or not part then
return
end
placeStand(root)
aimAt(part)
end)
end)
end)
if bound then
aimBound=true
end
U.notifyAction("Taze",target.DisplayName,true)
task.spawn(function()
local ok,err=pcall(function()
local settleUntil=os.clock()+0.25
while not stopped and U.tazeToken==token and os.clock()<settleUntil do
task.wait(0.03)
local root,part=currentTarget()
if root and part then
pcall(placeStand,root)
pcall(aimAt,part)
end
end
if stopped or U.tazeToken~=token then
return
end
local fired=false
local landed=false
local lostReason=nil
for attempt=1,2 do
if stopped or U.tazeToken~=token then
return
end
local root,part=currentTarget()
if not root or not part then
lostReason="Target lost"
break
end
if tazedNow() then
landed=true
break
end
local okEquip,equipped=pcall(equipTaser,tool)
if not okEquip or not equipped then
lostReason="Could not equip Taser"
break
end
local empty,reloading,known=U.killGunAmmoState(tool)
if reloading then
local waitUntil=os.clock()+U.tazeReloadWait
while not stopped and U.tazeToken==token and os.clock()<waitUntil do
task.wait(0.08)
local emptyNow,reloadingNow,_=U.killGunAmmoState(tool)
if not reloadingNow then
empty=emptyNow
break
end
end
end
if empty and known then
if not pcall(reloadTaser,tool) then
lostReason="Taser reload failed"
break
end
end
if stopped or U.tazeToken~=token then
return
end
local okTarget,rootNow,partNow=pcall(currentTarget)
if not okTarget or not rootNow or not partNow then
lostReason="Target lost"
break
end
pcall(placeStand,rootNow)
pcall(aimAt,partNow)
task.wait(0.1)
local okFire=pcall(fireTaser,tool,partNow)
if not okFire then
lostReason="Taser input failed"
break
end
fired=true
local waitUntil=os.clock()+1.2
while not stopped and U.tazeToken==token and os.clock()<waitUntil do
task.wait(0.08)
if tazedNow() then
landed=true
break
end
local okAlive,aliveRoot=pcall(currentTarget)
if not okAlive or not aliveRoot then
break
end
end
if landed then
break
end
if stopped or U.tazeToken~=token then
return
end
if attempt<2 then
local stillAlive=false
pcall(function()
local aliveRoot=currentTarget()
stillAlive=aliveRoot~=nil
end)
if not stillAlive then
break
end
local emptyNow,reloadingNow,knownNow=U.killGunAmmoState(tool)
if knownNow and not emptyNow and not reloadingNow then
else
if not pcall(reloadTaser,tool) then
break
end
end
end
end
if stopped or U.tazeToken~=token then
return
end
if not landed then
task.wait(0.15)
landed=tazedNow()
end
if landed then
U.notifyAction("Taze",target.DisplayName.." tased",true)
elseif fired then
U.notifyAction("Taze","Taser fired at "..target.DisplayName,true)
elseif lostReason then
U.notifyAction("Taze",lostReason,false)
else
U.notifyAction("Taze","Could not taze "..target.DisplayName,false)
end
finish(true)
end)
if not ok then
local wasActive=U.tazeToken==token and not stopped
finish(true)
if wasActive then
warn("[Asterion] taze failed:",err)
local detail=tostring(err)
if #detail>90 then
detail=detail:sub(1,90)
end
U.notifyAction("Taze","Stopped: "..detail,false)
end
end
end)
end
U.healActive=false
U.healToken=nil
U.healStop=nil
U.healMeals={"Breakfast","Lunch","Dinner"}
U.healSnacks={"Chips","Chocolate","Soda"}
U.healSnackSet={Chips=true,Chocolate=true,Soda=true}
U.healNormalizeFood=function(raw)
if type(raw)~="string" then
return nil
end
local value=raw:lower()
for _,meal in ipairs(U.healMeals) do
if value:find(meal:lower(),1,true) then
return meal
end
end
for _,snack in ipairs(U.healSnacks) do
if value:find(snack:lower(),1,true) then
return snack
end
end
return nil
end
U.healFoodInfo=function(tool)
if not tool then
return nil,false,99
end
local okTool,isTool=pcall(function()
return tool:IsA("Tool")
end)
if not okTool or not isTool then
return nil,false,99
end
local rawName=nil
pcall(function()
rawName=tool.Name
end)
local name=U.healNormalizeFood(rawName)
local toolType=nil
pcall(function()
toolType=tool:GetAttribute("ToolType")
end)
local isSnack=(name and U.healSnackSet[name]==true) or toolType=="Snack"
if not name and isSnack then
name=type(rawName)=="string" and rawName or nil
end
if not name or name=="" then
return nil,false,99
end
local rank=9
if isSnack then
rank=10
else
for index,meal in ipairs(U.healMeals) do
if name==meal then
rank=index
break
end
end
end
return name,isSnack,rank
end
U.healOwnedFood=function()
local best=nil
local bestName=nil
local bestSnack=false
local bestRank=99
local function scan(container)
if not container then
return
end
local ok,children=pcall(function()
return container:GetChildren()
end)
if not ok or type(children)~="table" then
return
end
for _,child in ipairs(children) do
local name,isSnack,rank=U.healFoodInfo(child)
if name and rank<bestRank then
best=child
bestName=name
bestSnack=isSnack
bestRank=rank
end
end
end
scan(player.Character)
local okBackpack,backpack=pcall(function()
return player:FindFirstChildOfClass("Backpack")
end)
if okBackpack then
scan(backpack)
end
return best,bestName,bestSnack
end
U.healNameFrom=function(inst)
if not inst then
return nil
end
if U.armoryToolNameFrom then
local raw=U.armoryToolNameFrom(inst)
local normalized=U.healNormalizeFood(raw)
if normalized then
return normalized
end
end
local attributeNames={"FoodName","MealName","SnackName","ItemName","ToolName"}
local function fromObject(object)
if not object then
return nil
end
local okName,rawName=pcall(function()
return object.Name
end)
if okName then
local normalized=U.healNormalizeFood(rawName)
if normalized then
return normalized
end
end
for _,attribute in ipairs(attributeNames) do
local okAttr,value=pcall(function()
return object:GetAttribute(attribute)
end)
if okAttr then
local normalized=U.healNormalizeFood(value)
if normalized then
return normalized
end
end
local okChild,child=pcall(function()
return object:FindFirstChild(attribute)
end)
if okChild and child then
local okValue,childValue=pcall(function()
return child.Value
end)
if okValue then
local normalized=U.healNormalizeFood(childValue)
if normalized then
return normalized
end
end
end
end
return nil
end
local normalized=fromObject(inst)
if normalized then
return normalized
end
local current=inst.Parent
local depth=0
while current and current~=workspace and depth<4 do
normalized=fromObject(current)
if normalized then
return normalized
end
current=current.Parent
depth=depth+1
end
local okDescendants,descendants=pcall(function()
return inst:GetDescendants()
end)
if okDescendants and type(descendants)=="table" then
local checked=0
for _,descendant in ipairs(descendants) do
checked=checked+1
normalized=fromObject(descendant)
if normalized then
return normalized
end
if checked>=100 then
break
end
end
end
return nil
end
U.healFindWorldCandidates=function()
local out={}
local seen={}
local touchGivers={}
local function distanceTo(part)
local distance=0
pcall(function()
local character=player.Character
local root=character and character:FindFirstChild("HumanoidRootPart")
if root and part and part.Position then
local difference=part.Position-root.Position
distance=difference.Magnitude
end
end)
return distance
end
local function add(kind,name,part,object)
if not name or not part then
return
end
local okParent,parent=pcall(function()
return part.Parent
end)
if not okParent or parent==nil or seen[part] then
return
end
seen[part]=true
local isSnack=U.healSnackSet[name]==true
local rank=10
if not isSnack then
for index,meal in ipairs(U.healMeals) do
if name==meal then
rank=index
break
end
end
end
out[#out+1]={kind=kind,name=name,isSnack=isSnack,rank=rank,part=part,object=object or part,distance=distanceTo(part)}
end
local objects=nil
local okObjects,allObjects=pcall(function()
return workspace:GetDescendants()
end)
if okObjects and type(allObjects)=="table" then
objects=allObjects
end
if objects then
local scanned=0
for _,object in ipairs(objects) do
scanned=scanned+1
if scanned>25000 then
break
end
local okName,objectName=pcall(function()
return object.Name
end)
if okName and objectName=="TouchGiver" then
touchGivers[#touchGivers+1]=object
end
local okTool,isTool=pcall(function()
return object:IsA("Tool")
end)
if okTool and isTool then
local ownTool=false
pcall(function()
ownTool=player.Character~=nil and object:IsDescendantOf(player.Character)
end)
if not ownTool then
local name=U.healNormalizeFood(objectName)
if name then
local okHandle,part=pcall(function()
return object:FindFirstChild("Handle") or object:FindFirstChildWhichIsA("BasePart",true)
end)
if okHandle and part then
add("loose",name,part,object)
end
end
end
end
end
end
if U.armoryResolveGiver then
for _,object in ipairs(touchGivers) do
local okGiver,giver=pcall(U.armoryResolveGiver,object)
if okGiver and giver and giver.part then
local name=U.healNameFrom(giver.model) or U.healNameFrom(giver.part) or U.healNameFrom(object)
if name then
add("modern",name,giver.part,giver.model or giver.part)
end
end
end
end
local prisonItems=nil
pcall(function()
prisonItems=workspace:FindFirstChild("Prison_ITEMS")
end)
local legacyGiver=prisonItems and prisonItems:FindFirstChild("giver")
if legacyGiver then
local okChildren,children=pcall(function()
return legacyGiver:GetChildren()
end)
if okChildren and type(children)=="table" then
for _,item in ipairs(children) do
local itemName=nil
pcall(function()
itemName=item.Name
end)
local name=U.healNormalizeFood(itemName)
if name then
local okPickup,pickup=pcall(function()
return item:FindFirstChild("ITEMPICKUP",true) or item:FindFirstChildWhichIsA("BasePart",true)
end)
if okPickup and pickup then
add("legacy",name,pickup,item)
end
end
end
end
end
table.sort(out,function(a,b)
if a.rank~=b.rank then
return a.rank<b.rank
end
if a.distance~=b.distance then
return a.distance<b.distance
end
return a.kind<b.kind
end)
return out
end
U.healClickFood=function()
local okVim,vim=pcall(function()
return game:GetService("VirtualInputManager")
end)
if okVim and vim and vim.SendMouseButtonEvent then
local x=800
local y=500
pcall(function()
local camera=workspace.CurrentCamera
local viewport=camera and camera.ViewportSize
if viewport then
x=viewport.X*0.78
y=viewport.Y*0.55
end
end)
local sent=pcall(function()
vim:SendMouseButtonEvent(x,y,0,true,game,0)
end)
if sent then
task.wait(0.05)
pcall(function()
vim:SendMouseButtonEvent(x,y,0,false,game,0)
end)
return true
end
end
if type(mouse1click)=="function" then
return pcall(mouse1click)
end
return false
end
U.healFireEatRemote=function(food,isSnack)
local replicated=game:GetService("ReplicatedStorage")
local remotes=replicated and replicated:FindFirstChild("Remotes")
local remote=nil
if isSnack then
local snackFolder=remotes and remotes:FindFirstChild("Snack")
remote=snackFolder and snackFolder:FindFirstChild("SnackEaten")
else
remote=remotes and remotes:FindFirstChild("EatFood")
if not remote then
local okRemote,candidate=pcall(function()
return replicated:FindFirstChild("EatFood")
end)
if okRemote then
remote=candidate
end
end
end
if not remote then
return false
end
local fired=pcall(function()
remote:FireServer()
end)
if not fired and isSnack then
fired=pcall(function()
remote:FireServer(food)
end)
end
return fired
end
U.runHealCommand=function()
if not (U.inPrisonGame or U.forcePrisonCommands==true) then
U.notifyAction("Heal","Run prisonlifecommands first",false)
return
end
if U.healActive then
U.notifyAction("Heal","Already healing",false)
return
end
local character=player.Character
local humanoid=character and character:FindFirstChildOfClass("Humanoid")
local root=character and character:FindFirstChild("HumanoidRootPart")
if not character or not humanoid or not root or humanoid.Health<=0 then
U.notifyAction("Heal","Character not ready",false)
return
end
local resumeStand,resumeMode=false,U.standBaseMode or "summon"
if U.currentStandBaseState then
resumeStand,resumeMode=U.currentStandBaseState()
end
local function restorePreviousStand()
if not resumeStand or U.standModeWanted==true then
return
end
if U.standConnection or U.vanishConnection or U.fvanishConnection or U.followConnection or U.floatConnection or U.annoyConnection then
return
end
if U.restoreStandBase then
U.restoreStandBase(true,resumeMode)
end
end
U.stopAllStandTasks()
character=player.Character
humanoid=character and character:FindFirstChildOfClass("Humanoid")
root=character and character:FindFirstChild("HumanoidRootPart")
if not character or not humanoid or not root or humanoid.Health<=0 then
U.notifyAction("Heal","Character not ready",false)
restorePreviousStand()
return
end
local originalTool=nil
for _,child in ipairs(character:GetChildren()) do
if child:IsA("Tool") then
originalTool=child
break
end
end
local homeCFrame=root.CFrame
local token={}
local stopped=false
local stopFunction=nil
local function currentCharacter()
return U.healToken==token and player.Character==character and root.Parent~=nil and humanoid.Parent~=nil and humanoid.Health>0
end
local function restoreTool()
if player.Character~=character then
return
end
local hum=character:FindFirstChildOfClass("Humanoid")
if not hum or hum.Health<=0 then
return
end
local backpack=nil
pcall(function()
backpack=player:FindFirstChildOfClass("Backpack")
end)
if originalTool and originalTool.Parent and (originalTool.Parent==character or originalTool.Parent==backpack) then
pcall(function()
hum:EquipTool(originalTool)
end)
return
end
local equipped=U.equippedTool and U.equippedTool() or nil
if equipped and U.healFoodInfo(equipped) then
pcall(function()
hum:UnequipTools()
end)
end
end
local function restoreHome()
if player.Character~=character or root.Parent==nil then
return
end
pcall(function()
root.Anchored=false
root.AssemblyLinearVelocity=Vector3.zero
root.AssemblyAngularVelocity=Vector3.zero
root.CFrame=homeCFrame
end)
if humanoid.Parent then
pcall(function()
humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
end)
end
end
local function finish(restore)
if stopped then
return
end
stopped=true
if restore then
restoreTool()
restoreHome()
end
if U.healToken==token then
U.healActive=false
U.healToken=nil
end
if U.healStop==stopFunction then
U.healStop=nil
end
end
stopFunction=function(restore)
finish(restore~=false)
end
U.healActive=true
U.healToken=token
U.healStop=stopFunction
U.notifyAction("Heal","Looking for food",true)
task.spawn(function()
local ok,err=pcall(function()
local replicatedStorage=game:GetService("ReplicatedStorage")
local remotesFolder=replicatedStorage:FindFirstChild("Remotes")
local giverPressed=remotesFolder and remotesFolder:FindFirstChild("GiverPressed")
local interactWithItem=remotesFolder and remotesFolder:FindFirstChild("InteractWithItem")
local legacyRemoteRoot=workspace:FindFirstChild("Remote")
local itemHandler=legacyRemoteRoot and legacyRemoteRoot:FindFirstChild("ItemHandler")
if not itemHandler and legacyRemoteRoot and (legacyRemoteRoot:IsA("RemoteFunction") or legacyRemoteRoot:IsA("RemoteEvent")) then
itemHandler=legacyRemoteRoot
end
if not itemHandler then
itemHandler=workspace:FindFirstChild("ItemHandler")
end
local legacyRemote=interactWithItem or itemHandler
local function waitActive(seconds)
local deadline=os.clock()+seconds
while os.clock()<deadline do
if stopped or U.healToken~=token then
return false
end
if not currentCharacter() then
return false
end
local remaining=deadline-os.clock()
task.wait(math.min(0.08,remaining))
end
return not stopped and U.healToken==token and currentCharacter()
end
local function callRemote(remote,argument,preferFire)
if not remote then
return false
end
if preferFire then
local okFire=pcall(function()
remote:FireServer(argument)
end)
if okFire then
return true
end
return pcall(function()
remote:InvokeServer(argument)
end)
end
local okInvoke=pcall(function()
remote:InvokeServer(argument)
end)
if okInvoke then
return true
end
return pcall(function()
remote:FireServer(argument)
end)
end
local function touch(part)
if type(firetouchinterest)~="function" or not part or part.Parent==nil or root.Parent==nil then
return
end
pcall(firetouchinterest,root,part,0)
pcall(firetouchinterest,part,root,0)
task.wait(0.05)
pcall(firetouchinterest,root,part,1)
pcall(firetouchinterest,part,root,1)
end
local function moveTo(part)
if not currentCharacter() or not part or part.Parent==nil then
return false
end
pcall(function()
root.Anchored=false
root.AssemblyLinearVelocity=Vector3.zero
root.AssemblyAngularVelocity=Vector3.zero
root.CFrame=part.CFrame+Vector3.new(0,3,2)
end)
pcall(function()
humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
end)
return true
end
local function waitForFood(seconds)
local deadline=os.clock()+seconds
while os.clock()<deadline do
if stopped or U.healToken~=token then
return nil,nil,false
end
if not currentCharacter() then
return nil,nil,false
end
local food,foodName,isSnack=U.healOwnedFood()
if food then
return food,foodName,isSnack
end
task.wait(0.06)
end
return U.healOwnedFood()
end
local function fireMain(candidate)
if candidate.kind=="modern" and giverPressed then
callRemote(giverPressed,candidate.object or candidate.part,true)
elseif legacyRemote then
callRemote(legacyRemote,candidate.part,false)
elseif giverPressed then
callRemote(giverPressed,candidate.object or candidate.part,true)
end
touch(candidate.part)
end
local function fireFallback(candidate)
if candidate.kind=="modern" and legacyRemote then
callRemote(legacyRemote,candidate.part,false)
elseif candidate.kind~="modern" and giverPressed then
callRemote(giverPressed,candidate.object or candidate.part,true)
elseif legacyRemote then
callRemote(legacyRemote,candidate.part,false)
end
touch(candidate.part)
end
local food,foodName,isSnack=U.healOwnedFood()
if not food then
local candidates=U.healFindWorldCandidates()
if #candidates==0 then
local wasActive=not stopped and U.healToken==token
finish(true)
if wasActive then
U.notifyAction("Heal","No food found",false)
restorePreviousStand()
end
return
end
U.notifyAction("Heal","Grabbing food",true)
local limit=math.min(#candidates,6)
for index=1,limit do
if stopped or U.healToken~=token or not currentCharacter() then
break
end
local candidate=candidates[index]
if candidate and candidate.part and candidate.part.Parent then
moveTo(candidate.part)
fireMain(candidate)
food,foodName,isSnack=waitForFood(0.45)
if not food and not stopped and U.healToken==token and currentCharacter() then
fireFallback(candidate)
food,foodName,isSnack=waitForFood(0.55)
end
if food then
break
end
end
end
end
if stopped or U.healToken~=token then
return
end
if not food then
if not currentCharacter() then
local wasActive=not stopped and U.healToken==token
finish(false)
if wasActive then
U.notifyAction("Heal","Stopped: character changed",false)
end
return
end
finish(true)
U.notifyAction("Heal","Could not grab food",false)
restorePreviousStand()
return
end
if not foodName then
foodName,isSnack=U.healFoodInfo(food)
foodName=foodName or "food"
end
if not currentCharacter() then
local wasActive=not stopped and U.healToken==token
finish(false)
if wasActive then
U.notifyAction("Heal","Stopped: character changed",false)
end
return
end
if food.Parent~=character then
pcall(function()
humanoid:UnequipTools()
end)
if not waitActive(0.06) then
return
end
pcall(function()
humanoid:EquipTool(food)
end)
local equipDeadline=os.clock()+0.9
while food.Parent~=character and os.clock()<equipDeadline do
if stopped or U.healToken~=token then
return
end
if not currentCharacter() then
break
end
task.wait(0.03)
end
if food.Parent~=character then
local wasActive=not stopped and U.healToken==token
if not currentCharacter() then
finish(false)
if wasActive then
U.notifyAction("Heal","Stopped: character changed",false)
end
return
end
finish(true)
U.notifyAction("Heal","Could not equip food",false)
restorePreviousStand()
return
end
end
local equipTime=0.2
pcall(function()
local value=tonumber(food:GetAttribute("EquipTime"))
if value then
equipTime=math.clamp(value,0.05,0.6)
end
end)
if not waitActive(equipTime) then
return
end
if not currentCharacter() then
local wasActive=not stopped and U.healToken==token
finish(false)
if wasActive then
U.notifyAction("Heal","Stopped: character changed",false)
end
return
end
local startHealth=humanoid.Health
local eaten=0
local attempts=0
local noChange=0
local cooldown=isSnack and 4.15 or 3.2
while not stopped and U.healToken==token and currentCharacter() and attempts<8 do
local quantityBefore=nil
pcall(function()
quantityBefore=tonumber(food:GetAttribute("Quantity"))
end)
if quantityBefore~=nil and quantityBefore<=0 then
break
end
local healthBefore=humanoid.Health
attempts=attempts+1
U.healClickFood()
if not waitActive(0.55) then
break
end
if not currentCharacter() then
break
end
local healthAfter=humanoid.Health
local quantityAfter=nil
pcall(function()
quantityAfter=tonumber(food:GetAttribute("Quantity"))
end)
local consumed=healthAfter>healthBefore or (quantityBefore~=nil and quantityAfter~=nil and quantityAfter<quantityBefore) or food.Parent==nil
if not consumed then
U.healFireEatRemote(food,isSnack)
if not waitActive(0.55) then
break
end
if not currentCharacter() then
break
end
healthAfter=humanoid.Health
pcall(function()
quantityAfter=tonumber(food:GetAttribute("Quantity"))
end)
consumed=healthAfter>healthBefore or (quantityBefore~=nil and quantityAfter~=nil and quantityAfter<quantityBefore) or food.Parent==nil
end
if consumed then
eaten=eaten+1
noChange=0
if healthAfter>=humanoid.MaxHealth then
break
end
if food.Parent==nil then
break
end
if quantityAfter~=nil and quantityAfter<=0 then
break
end
if not waitActive(cooldown) then
break
end
else
noChange=noChange+1
if noChange>=2 then
break
end
if not waitActive(math.max(cooldown,1)) then
break
end
end
end
if not currentCharacter() then
local wasActive=not stopped and U.healToken==token
finish(false)
if wasActive then
U.notifyAction("Heal","Stopped: character changed",false)
end
return
end
local resultHealth=humanoid.Health
local gained=math.max(0,resultHealth-startHealth)
local wasActive=not stopped and U.healToken==token
finish(true)
if not wasActive then
return
end
if eaten>0 then
local summary
if gained>0 then
summary="Healed +"..tostring(math.floor(gained+0.5)).." ("..foodName..")"
else
summary="Ate "..foodName
end
U.notifyAction("Heal",summary,true)
else
U.notifyAction("Heal","Could not eat "..foodName,false)
end
restorePreviousStand()
end)
if not ok then
local wasActive=U.healToken==token and not stopped
finish(true)
if wasActive then
warn("[Asterion] heal failed:",err)
local detail=tostring(err)
if #detail>90 then
detail=detail:sub(1,90)
end
U.notifyAction("Heal","Stopped: "..detail,false)
restorePreviousStand()
end
end
end)
end
U.teamActive=false
U.teamToken=nil
U.teamStop=nil
U.teamAliases={
guard="Guards",guards="Guards",cop="Guards",cops="Guards",officer="Guards",officers="Guards",police="Guards",
inmate="Inmates",inmates="Inmates",prisoner="Inmates",prisoners="Inmates",
criminal="Criminals",criminals="Criminals",crim="Criminals",hostile="Criminals",
neutral="Neutral",none="Neutral",
}
U.teamFindRemote=function()
local replicated=game:GetService("ReplicatedStorage")
local remotes=replicated and replicated:FindFirstChild("Remotes")
local remote=remotes and remotes:FindFirstChild("RequestTeamChange")
if remote then
return remote,"modern"
end
local legacy=workspace and workspace:FindFirstChild("Remote")
remote=legacy and legacy:FindFirstChild("TeamEvent")
if remote then
return remote,"legacy"
end
remote=workspace and workspace:FindFirstChild("TeamEvent")
if remote then
return remote,"legacy"
end
return nil,nil
end
U.teamResolve=function(rawArgs)
local raw=(rawArgs or ""):match("^%s*(.-)%s*$") or ""
if raw=="" then
return nil,"Usage: team <Guards|Inmates>"
end
local wanted=U.teamAliases[raw:lower()] or raw
local found=nil
pcall(function()
local teams=game:GetService("Teams")
if not teams then
return
end
local team=teams:FindFirstChild(wanted)
if not team then
local ok,list=pcall(function()
return teams:GetTeams()
end)
if ok and type(list)=="table" then
for _,candidate in ipairs(list) do
if candidate.Name:lower()==wanted:lower() or candidate.Name:lower()==raw:lower() then
team=candidate
break
end
end
end
end
found=team
end)
if not found then
return nil,"Unknown team: "..raw
end
return found
end
U.teamCharacterReady=function(char)
if not char or char.Parent==nil then
return false
end
local root=char:FindFirstChild("HumanoidRootPart")
if not root then
return false
end
local humanoid=char:FindFirstChildOfClass("Humanoid")
if not humanoid then
return false
end
local health=tonumber(humanoid.Health)
return health~=nil and health>0
end
U.runTeamCommand=function(rawArgs)
local raw=(rawArgs or ""):match("^%s*(.-)%s*$") or ""
if raw=="" then
U.notify("Team","Usage: team <Guards|Inmates>")
return
end
if not (U.inPrisonGame or U.forcePrisonCommands==true) then
U.notify("Team","Run prisonlifecommands first")
return
end
local team,err=U.teamResolve(raw)
if not team then
U.notify("Team",err)
return
end
local currentTeam=nil
pcall(function()
currentTeam=player.Team
end)
if currentTeam and currentTeam.Name==team.Name then
U.notifyAction("Team","Already on "..team.Name,true)
return
end
local remote,remoteMode=U.teamFindRemote()
if not remote then
U.notifyAction("Team","Team remote not found",false)
return
end
local resumeStand,resumeMode=false,U.standBaseMode or "summon"
if U.currentStandBaseState then
resumeStand,resumeMode=U.currentStandBaseState()
end
local function restorePreviousStand()
if not resumeStand or U.standModeWanted==true then
return
end
if U.standConnection or U.vanishConnection or U.fvanishConnection or U.followConnection or U.floatConnection or U.annoyConnection then
return
end
if U.restoreStandBase then
U.restoreStandBase(true,resumeMode)
end
end
U.stopAllStandTasks()
local token={}
local stopped=false
local stopFunction=nil
local function finish(restoreMode)
if stopped then
return
end
stopped=true
if U.teamToken==token then
U.teamActive=false
U.teamToken=nil
end
if U.teamStop==stopFunction then
U.teamStop=nil
end
if restoreMode then
restorePreviousStand()
end
end
stopFunction=function(restoreMode)
finish(restoreMode~=false)
end
U.teamStop=stopFunction
U.teamActive=true
U.teamToken=token
local oldChar=player.Character
local invokeDone=false
local invokeOk=false
local invokeResult=nil
local invokeError=nil
U.notifyAction("Team","Switching to "..team.Name,true)
task.spawn(function()
local ok,err=pcall(function()
task.spawn(function()
local invoked,result=pcall(function()
if remoteMode=="modern" then
return remote:InvokeServer(team,1)
end
local color=nil
pcall(function()
color=team.TeamColor
end)
remote:FireServer(color)
return true
end)
invokeDone=true
invokeOk=invoked
if invoked then
invokeResult=result
else
invokeError=result
end
end)
local deadline=os.clock()+8
local teamChanged=false
local teamChangedAt=nil
local characterReady=false
while not stopped and U.teamToken==token and os.clock()<deadline do
local nowTeam=nil
pcall(function()
nowTeam=player.Team
end)
if nowTeam and nowTeam.Name==team.Name and not teamChanged then
teamChanged=true
teamChangedAt=os.clock()
end
local char=player.Character
if teamChanged and char and U.teamCharacterReady(char) then
if char~=oldChar then
characterReady=true
break
end
if (oldChar==nil or char==oldChar) and os.clock()-teamChangedAt>=0.75 then
characterReady=true
break
end
end
if invokeDone and invokeOk and invokeResult==false and not teamChanged then
break
end
if invokeDone and not invokeOk and not teamChanged then
break
end
task.wait(0.05)
end
if stopped or U.teamToken~=token then
return
end
if not teamChanged then
local reason="Team change timed out"
if invokeDone and not invokeOk then
local detail=tostring(invokeError or "unknown")
if #detail>80 then
detail=detail:sub(1,80)
end
reason="Team change error: "..detail
elseif invokeDone and invokeOk and invokeResult==false then
reason="Team change denied"
end
finish(true)
U.notifyAction("Team",reason,false)
return
end
if not characterReady then
local settleDeadline=os.clock()+2.5
while not stopped and U.teamToken==token and os.clock()<settleDeadline do
local char=player.Character
if char and char~=oldChar and U.teamCharacterReady(char) then
characterReady=true
break
end
task.wait(0.05)
end
end
if stopped or U.teamToken~=token then
return
end
task.wait(0.2)
if stopped or U.teamToken~=token then
return
end
finish(true)
U.notifyAction("Team","Now on "..team.Name,true)
end)
if not ok then
local wasActive=U.teamToken==token and not stopped
finish(true)
if wasActive then
warn("[Asterion] team failed:",err)
local detail=tostring(err)
if #detail>90 then
detail=detail:sub(1,90)
end
U.notifyAction("Team","Stopped: "..detail,false)
end
end
end)
end
U.runPrisonLifeCommandsCommand=function(args)
local raw=(args or ""):match("^%s*(.-)%s*$"):lower()
local enable
if raw=="" or raw=="on" or raw=="1" or raw=="enable" then
enable=true
elseif raw=="off" or raw=="0" or raw=="disable" then
enable=false
else
U.notifyAction("Prison Life Commands","Usage: prisonlifecommands [on|off]",false)
return
end
U.forcePrisonCommands=enable
if enable then
U.passiveReloadEnabled=true
else
U.passiveReloadEnabled=U.inPrisonGame==true
end
if U.ensurePassiveReloadLoop then
U.ensurePassiveReloadLoop()
end
if U.rebuildStandCommandList then
U.rebuildStandCommandList()
if U.refreshStandUI then
U.refreshStandUI()
end
end
saveSettings()
U.notifyAction("Prison Life Commands",enable and "Unlocked in any game" or "Locked outside Prison Life",enable)
end
U.runRevokeCommand=function(rawArgs)
if type(U.promotedPlayers)~="table" then
U.promotedPlayers={}
end
local raw=(rawArgs or ""):match("^%s*(.-)%s*$") or ""
if raw=="" then
U.notify("Revoke","Usage: revoke <player|everyone>")
return
end
local query=raw:lower()
local keyword=query:sub(1,1)=="@" and query:sub(2) or query
if keyword=="everyone" or keyword=="all" or keyword=="*" then
local ownerName=type(U.standUsername)=="string" and U.standUsername:lower() or ""
local ownerId=type(player)=="table" and player.UserId or nil
local removed=0
for userId,name in pairs(U.promotedPlayers) do
local isOwner=(ownerName~="" and type(name)=="string" and name:lower()==ownerName) or (ownerId~=nil and tostring(userId)==tostring(ownerId))
if not isOwner then
U.promotedPlayers[userId]=nil
removed=removed+1
end
end
if removed>0 then
saveSettings()
U.notifyAction("Revoke",tostring(removed)..(removed==1 and " player lost stand command access" or " players lost stand command access"),true)
else
U.notify("Revoke","No promoted players to revoke")
end
return
end
local target=U.matchPlayerQuery(raw)
if target then
if U.promotedPlayers[target.UserId] then
U.promotedPlayers[target.UserId]=nil
saveSettings()
U.notifyAction("Revoke", target.DisplayName .. " lost stand command access", true)
else
U.notifyAction("Revoke", target.DisplayName .. " is not promoted", false)
end
return
end
local exactId=nil
local exactName=nil
for userId, name in pairs(U.promotedPlayers) do
if type(name)=="string" and name:lower()==query then
exactId,exactName=userId,name
break
end
end
if exactName==nil then
local matches={}
for userId, name in pairs(U.promotedPlayers) do
if type(name)=="string" and (name:lower():sub(1, #query)==query or name:lower():find(query, 1, true)) then
matches[#matches+1]={ id=userId, name=name }
end
end
if #matches==1 then
exactId=matches[1].id
exactName=matches[1].name
elseif #matches>1 then
U.notify("Revoke", "Multiple promoted players match " .. raw)
return
end
end
if exactName==nil then
U.notify("Revoke", "No promoted player matching " .. raw)
return
end
U.promotedPlayers[exactId]=nil
saveSettings()
U.notifyAction("Revoke", tostring(exactName) .. " lost stand command access", true)
end
U.runChatCommandCore=function(command, args, stand, actor)
local hasActor=actor~=nil
actor=actor or U.findStandPlayer() or player
local selfTarget=hasActor and actor or player
local function ownerTarget()
if hasActor then
return actor
end
return U.findStandPlayer()
end
if command=="goto" then
U.chatGoto(args)
elseif command=="wgoto" then
U.chatWGoto(args, stand, actor)
elseif command=="fling" then
U.chatFling(args)
elseif command=="bring" then
U.chatBring(args, stand, actor)
elseif command=="kill" then
U.runKillCommand(args or "")
elseif command=="gkill" then
U.runGkillCommand(args or "", stand and actor or nil)
elseif command=="sgkill" then
U.runSgkillCommand(args or "", stand and actor or nil)
elseif command=="shoot" then
U.runShootCommand(args or "", stand and actor or nil)
elseif command=="carry" then
U.runCarryCommand(args or "", stand and actor or nil)
elseif command=="drop" then
U.runDropCommand()
elseif command=="unkill" then
U.runUnkillCommand()
elseif command=="arrest" then
U.runArrestCommand(args or "")
elseif command=="taze" then
U.runTazeCommand(args or "")
elseif command=="team" then
U.runTeamCommand(args or "")
elseif command=="heal" then
U.runHealCommand()
elseif command=="summon" then
local target=ownerTarget()
if not target then
U.notify("Summon", "Stand user not in server")
return
end
startStand(target)
if U.standConnection then
U.notify("Summon", "On")
else
U.notify("Summon", "Could not summon")
end
elseif command=="fsummon" then
local target=ownerTarget()
if not target then
U.notify("FSummon", "Stand user not in server")
return
end
startStand(target, true)
if U.standConnection then
U.notify("FSummon", "On")
else
U.notify("FSummon", "Could not summon")
end
elseif command=="follow" then
local target=ownerTarget()
if not target then
U.notify("Follow", "Stand user not in server")
return
end
U.startFollow(target)
if U.followConnection then
U.notify("Follow", "On")
else
U.notify("Follow", "Could not follow")
end
elseif command=="unprotect" then
U.runProtectCommand("off")
elseif command=="vanish" then
local target=ownerTarget()
if not target then
U.notify("Vanish", "Stand user not in server")
return
end
startVanish(target)
if U.vanishConnection then
U.notify("Vanish", "On")
else
U.notify("Vanish", "Could not vanish")
end
elseif command=="fvanish" then
local target=ownerTarget()
if not target then
U.notify("FVanish", "Stand user not in server")
return
end
startFVanish(target)
if U.fvanishConnection then
U.notify("FVanish", "On")
else
U.notify("FVanish", "Could not fvanish")
end
elseif command=="fix" then
local resumeStand,resumeMode=false,U.standBaseMode or "summon"
if U.currentStandBaseState then
resumeStand,resumeMode=U.currentStandBaseState()
end
U.stopAllStandTasks()
local target=(hasActor and ownerTarget()) or U.standTarget or ownerTarget()
if not target then
U.notify("Fix", "Stand user not in server")
return
end
local restored=false
if resumeStand and U.restoreStandBase then
restored=U.restoreStandBase(true,resumeMode,target)==true
end
if restored then
U.notify("Fix","Restored "..tostring(resumeMode))
else
startStand(target)
if U.standConnection then
U.notify("Fix", "Summoned")
else
U.notify("Fix", "Could not summon")
end
end
elseif command=="float" then
local raw=(args or ""):match("^%s*(.-)%s*$")
local rawLower=raw:lower()
if rawLower=="off" or rawLower=="stop" or rawLower=="0" then
U.notify("Float", "Use unfloat to stop floating")
return
end
local target=nil
local liftMode=false
local speed=nil
if raw=="" then
if U.floatConnection then
U.notify(string.format("Float on %g studs/sec", U.floatSpeed), true)
return
end
target=actor
if not target or target==player then
target=player
liftMode=true
end
else
local first, rest=raw:match("^(%S+)%s*(.-)%s*$")
local parsedSpeed=tonumber(first)
if parsedSpeed ~=nil then
if parsedSpeed ~=parsedSpeed or parsedSpeed <=0 or parsedSpeed==math.huge then
U.notify("Float", "Usage: float [speed] [player]")
return
end
speed=parsedSpeed
rest=(rest or ""):match("^%s*(.-)%s*$") or ""
if rest=="" then
if U.floatConnection then
U.floatSpeed=speed
U.notify(string.format("Float speed %g studs/sec", speed), true)
return
end
target=actor
if not target or target==player then
target=player
liftMode=true
else
liftMode=false
end
else
if rest:lower()=="me" or rest:lower()=="self" then
target=selfTarget
else
target=U.matchPlayerQuery(rest)
end
if not target then
U.notify("Float", "No player matching "..rest)
return
end
liftMode=(target==player)
end
else
if rawLower=="me" or rawLower=="self" then
target=selfTarget
else
target=U.matchPlayerQuery(raw)
end
if not target then
U.notify("Float", "No player matching "..raw)
return
end
liftMode=(target==player)
end
end
if liftMode then
if speed ~=nil then
U.floatSpeed=speed
end
if startFloatLift(target) then
U.notify("Float "..target.DisplayName..string.format(" %g studs/sec", U.floatSpeed), true)
else
U.notify("Float", "Character not ready")
end
return
end
if speed ~=nil then
U.floatSpeed=speed
end
startFloat(target)
if U.floatConnection then
U.notify("Float under "..target.DisplayName..string.format(" %g studs/sec", U.floatSpeed), true)
end
elseif command=="unfloat" then
if U.floatConnection then
local resumeStand=U.floatResumeStand
local resumeMode=U.floatResumeMode
stopFloat()
U.notify("Float", "Off")
if U.restoreStandBase then
U.restoreStandBase(resumeStand, resumeMode)
end
else
U.notify("Float", "Not floating")
end
elseif command=="annoy" then
local raw=(args or ""):match("^%s*(.-)%s*$")
local rawLower=raw:lower()
if U.annoyConnection then
local resumeStand=U.annoyResumeStand
local resumeMode=U.annoyResumeMode
stopAnnoy()
U.notify("Annoy", "Off")
if U.restoreStandBase then
U.restoreStandBase(resumeStand, resumeMode)
end
elseif raw=="" or rawLower=="off" or rawLower=="stop" then
if raw=="" then
U.notify("Annoy", "Usage: annoy <player>")
else
U.notify("Annoy", "Not annoying")
end
else
local target=U.matchPlayerQuery(raw)
if not target then
U.notify("Annoy", "No player matching " .. raw)
return
end
if startAnnoy(target) then
U.notify("Annoy " .. target.DisplayName, true)
else
U.notify("Annoy", "Character not ready")
end
end
elseif command=="spin" then
local raw=(args or ""):match("^%s*(.-)%s*$")
if raw=="" then
if U.spinEnabled then
U.spinEnabled=false
U.spinAngle=0
U.notify("Spin", "Off")
else
U.spinEnabled=true
U.notify(string.format("Spin on %g turns/sec", U.spinSpeed), true)
end
elseif raw:lower()=="off" or raw:lower()=="stop" then
U.spinEnabled=false
U.spinAngle=0
U.notify("Spin", "Off")
else
local speed=tonumber(raw)
if not speed or speed ~=speed or speed==math.huge or speed < 0 then
U.notify("Spin", "Usage: spin [speed]")
return
end
if speed==0 then
U.spinEnabled=false
U.spinAngle=0
U.notify("Spin", "Off")
else
U.spinSpeed=speed
U.spinEnabled=true
U.notify(string.format("Spin speed %g turns/sec", speed), true)
end
end
elseif command=="promote" then
local raw=(args or ""):match("^%s*(.-)%s*$")
if raw=="" then
U.notify("Promote", "Usage: promote <player>")
return
end
local target=U.matchPlayerQuery(raw)
if not target then
U.notify("Promote", "No player matching " .. raw)
return
end
if target.Name:lower()==(U.standUsername or ""):lower() then
U.notifyAction("Promote", target.DisplayName .. " already has access", true)
return
end
if U.promotedPlayers[target.UserId] then
U.notifyAction("Promote", target.DisplayName .. " is already promoted", true)
return
end
U.promotedPlayers[target.UserId]=target.Name
saveSettings()
U.notifyAction("Promote", target.DisplayName .. " can now run stand commands", true)
elseif command=="revoke" then
U.runRevokeCommand(args or "")
elseif command=="say" then
local message=(args or ""):match("^%s*(.-)%s*$")
if message=="" then
U.notify("Say", "Usage: say <message>")
return
end
if #message > 200 then
U.notify("Say", "Message too long (max 200 characters)")
return
end
U.lastSaidMessage=message
U.lastSaidAt=os.clock()
if U.sendChatMessage(message) then
U.notify("Say", "Sent", true)
else
U.lastSaidMessage=nil
U.lastSaidAt=nil
U.notify("Say", "Could not send message")
end
elseif command=="dance" then
local raw=(args or ""):match("^%s*(.-)%s*$"):lower()
local enable
if raw=="" then
enable=not U.danceEnabled
elseif raw=="on" or raw=="start" then
enable=true
elseif raw=="off" or raw=="stop" then
enable=false
else
U.notify("Dance", "Usage: dance")
return
end
local wasEnabled=U.danceEnabled
U.danceEnabled=enable
U.danceNextAt=0
if wasEnabled and not enable then
local character=player.Character
local humanoid=character and character:FindFirstChildOfClass("Humanoid")
local root=character and character:FindFirstChild("HumanoidRootPart")
if humanoid and root and humanoid.Health > 0 then
doForceJump(humanoid, root, Enum.HumanoidStateType.Running)
end
end
U.notify("Dance", enable and "On" or "Off")
elseif command=="prisonlifecommands" then
U.runPrisonLifeCommandsCommand(args or "")
elseif command=="armory" then
U.runArmoryCommand()
elseif command=="equip" then
U.runEquipCommand(args or "")
elseif command=="rejoin" then
U.chatRejoin()
elseif command=="reset" then
U.chatReset()
elseif command=="prefix" then
local sub, value=args:match("^(%S+)%s*(.-)%s*$")
sub=sub and sub:lower()
if sub=="set" and value and #value >=1 and #value <=2 and not value:match("%s") then
if stand then
U.standPrefix=value
U.refreshStandUI()
saveSettings()
U.notify("Stand prefix " .. value, true)
else
U.chatPrefix=value
U.prefixButton.Text=value
saveSettings()
U.notify("Prefix " .. value, true)
end
else
if stand then
U.notify("Stand prefix " .. tostring(U.standPrefix), true)
else
U.notify("Prefix " .. tostring(U.chatPrefix), true)
end
end
elseif command=="help" then
if stand then
U.showChatHelp(U.standPrefix)
else
U.showChatHelp()
end
end
end
U.standOwnerOnlyCommands={
summon=true,
fsummon=true,
follow=true,
vanish=true,
fvanish=true,
fix=true,
promote=true,
revoke=true,
}
U.standSenderAccess=function(sender)
if not sender or type(sender.Name) ~="string" then
return false, false
end
local username=U.standUsername
if type(username) ~="string" or username=="" then
return false, false
end
if sender.Name:lower()==username:lower() then
return true, true
end
if type(U.promotedPlayers)=="table" and sender.UserId ~=nil and U.promotedPlayers[sender.UserId] then
return true, false
end
return false, false
end
U.checkStandCommandAccess=function(command, stand, isOwner)
if not stand or isOwner then
return true
end
if U.standOwnerOnlyCommands[command] then
U.notifyAction("Stand", "Owner only", false)
return false
end
return true
end
U.runChatCommand=function(command, args, stand, sender, isOwner)
if not U.checkStandCommandAccess(command, stand, isOwner) then return end
local actor=sender or player
if command=="protect" then U.runProtectCommand(args or "", actor) return end
if command=="sentry" then U.runSentryCommand(args or "", actor) return end
if command=="sky" then U.runSkyCommand(args or "") return end
if command=="slam" then U.runSlamCommand(args or "", stand, actor) return end
if command=="toss" then U.runTossCommand(args or "", stand, actor) return end
if command~="fannoy" then
U.runChatCommandCore(command, args, stand, actor)
return
end
local raw=(args or ""):match("^%s*(.-)%s*$")
local rawLower=raw:lower()
local stopping=raw=="" or rawLower=="off" or rawLower=="stop"
if U.annoyConnection and (U.annoyExact or stopping) then
local resumeStand=U.annoyResumeStand
local resumeMode=U.annoyResumeMode
stopAnnoy()
U.notify("Fannoy", "Off")
if U.restoreStandBase then
U.restoreStandBase(resumeStand, resumeMode)
end
return
end
if stopping then
if raw=="" then
U.notify("Fannoy", "Usage: fannoy <player>")
else
U.notify("Fannoy", "Not annoying")
end
return
end
local target=U.matchPlayerQuery(raw)
if not target then
U.notify("Fannoy", "No player matching " .. raw)
return
end
local savedResumeStand=nil
local savedResumeMode=nil
if U.annoyConnection then
savedResumeStand=U.annoyResumeStand
savedResumeMode=U.annoyResumeMode
stopAnnoy()
end
if startAnnoy(target, true, savedResumeStand, savedResumeMode) then
U.notify("Fannoy " .. target.DisplayName, true)
else
if savedResumeStand and U.restoreStandBase then
U.restoreStandBase(savedResumeStand, savedResumeMode)
end
U.notify("Fannoy", "Character not ready")
end
end
U.handleStandMessage=function(sender, message)
if not sender or type(message) ~="string" then
return
end
local allowed, isOwner=U.standSenderAccess(sender)
if not allowed then
return
end
local prefix=U.standPrefix
if type(prefix) ~="string" or prefix=="" then
return
end
local trimmed=message:match("^%s*(.-)%s*$")
if trimmed:sub(1, #prefix) ~=prefix then
return
end
local now=os.clock()
local key=tostring(sender.UserId) .. "|" .. trimmed
local last=U.standRecentMessages[key]
if last and now - last < 0.35 then
return
end
for oldKey, oldTime in pairs(U.standRecentMessages) do
if now - oldTime > 1 then
U.standRecentMessages[oldKey]=nil
end
end
U.standRecentMessages[key]=now
local command, args=trimmed:sub(#prefix + 1):match("^%s*(%S+)%s*(.-)%s*$")
if not command then
return
end
U.runChatCommand(command:lower(), args or "", true, sender, isOwner)
end
player.Chatted:Connect(function(message)
local trimmed=message:match("^%s*(.-)%s*$")
if U.lastSaidMessage and U.lastSaidMessage==trimmed and os.clock()-(U.lastSaidAt or 0)<1 then
U.lastSaidMessage=nil
U.lastSaidAt=nil
return
end
local plainCommand, plainArgs=trimmed:match("^(%S+)%s*(.-)%s*$")
if false and plainCommand and plainCommand:lower()=="goto" then
U.chatGoto(plainArgs)
return
end
if false and plainCommand and plainCommand:lower()=="fling" then
U.chatFling(plainArgs)
return
end
if false and plainCommand and plainCommand:lower()=="reset" then
U.chatReset()
return
end
if plainCommand and plainCommand:lower()=="prisonlifecommands" then
U.runChatCommand("prisonlifecommands", plainArgs or "", false)
return
end
local prefix=U.chatPrefix
if type(prefix) ~="string" or prefix=="" then
return
end
if trimmed:sub(1, #prefix) ~=prefix then
return
end
local command, args=trimmed:sub(#prefix + 1):match("^%s*(%S+)%s*(.-)%s*$")
if not command then
return
end
U.runChatCommand(command:lower(), args or "", false)
end)
local function bindStandPlayer(target)
if U.standConnections[target] then
return
end
U.standConnections[target]=target.Chatted:Connect(function(message)
U.handleStandMessage(target, message)
end)
end
local function bindStandPlayerEvents()
for _, targetPlayer in ipairs(Players:GetPlayers()) do
bindStandPlayer(targetPlayer)
end
Players.PlayerAdded:Connect(bindStandPlayer)
Players.PlayerRemoving:Connect(function(targetPlayer)
local connection=U.standConnections[targetPlayer]
if connection then
connection:Disconnect()
end
U.standConnections[targetPlayer]=nil
end)
end
local standTextChatConnected=false
pcall(function()
local textChatService=game:GetService("TextChatService")
if textChatService and textChatService.ChatVersion==Enum.ChatVersion.TextChatService then
textChatService.MessageReceived:Connect(function(textChatMessage)
if not textChatMessage then
return
end
local source=textChatMessage.TextSource
if not source then
return
end
local sender=Players:GetPlayerByUserId(source.UserId)
if sender then
U.handleStandMessage(sender, textChatMessage.Text)
end
end)
standTextChatConnected=true
end
end)
if not standTextChatConnected then
bindStandPlayerEvents()
end
refreshUI()
setUIVisible(true)
if false then end
if false then end
if false then end
if false then end
if false then end
if false then end
U._obfpad1=true
U._obfpad2=true

U.protectStep=function(now)
	if U.skyActive or U.flingActive or U.flingRoot ~=nil or U.flingCleanup ~=nil then
		return
	end
	local center=U.protectActor or U.findStandPlayer()
	local centerChar=center and center.Character
	local centerRoot=centerChar and centerChar:FindFirstChild("HumanoidRootPart")
	if not centerRoot then
		return
	end
	for _, other in ipairs(Players:GetPlayers()) do
		if other ~=player and other ~=center then
			local readyAt=U.protectCooldowns[other]
			if not readyAt or now >=readyAt then
				local character=other.Character
				local root=character and character:FindFirstChild("HumanoidRootPart")
				local humanoid=character and character:FindFirstChildOfClass("Humanoid")
				if root and humanoid and humanoid.Health > 0 and (root.Position - centerRoot.Position).Magnitude <=U.protectDistance then
					U.protectCooldowns[other]=now + 2.5
					flingTarget(other)
					break
				end
			end
		end
	end
end
U.runProtectCommand=function(args, actor)
	local raw=(args or ""):match("^%s*(.-)%s*$")
	local rawLower=raw:lower()
	if rawLower=="off" or rawLower=="stop" then
		if U.protectEnabled then
			U.protectEnabled=false
			U.protectCooldowns={}
			U.protectActor=nil
			U.notify("Protect", "Off")
		else
			U.notify("Protect", "Not active")
		end
		return
	end
	if raw=="" then
		if U.protectEnabled then
			U.protectEnabled=false
			U.protectCooldowns={}
			U.protectActor=nil
			U.notify("Protect", "Off")
			return
		end
	else
		local distance=tonumber(raw)
		if not distance or distance ~=distance or distance==math.huge or distance <=0 then
			U.notify("Protect", "Usage: protect [studs|off]")
			return
		end
		U.protectDistance=distance
	end
	local resolvedStand=U.findStandPlayer()
	local center=actor or resolvedStand
	if not center or (center==player and not resolvedStand) then
		U.notify("Protect", "Stand user not in server")
		return
	end
	U.protectActor=center
	if U.protectEnabled then
		U.notify(string.format("Protect %g studs", U.protectDistance), true)
	else
		U.protectEnabled=true
		U.protectCooldowns={}
		U.notify(string.format("Protect %g studs", U.protectDistance), true)
	end
end
U.sentryEnabled=false
U.sentryCooldown=2.5
U.sentryMeleeRange=20
U.sentryShotPad=3
U.sentryGunOriginRadius=15
U.sentryMeleeDelay=0.12
U.sentryUser=nil
U.sentryActor=nil
U.sentryCharConnection=nil
U.sentryHealthConnection=nil
U.sentryReplicateConnection=nil
U.sentryLastHealth=nil
U.sentryLastGunHit=-math.huge
U.sentryPending={}
U.sentryQueued={}
U.sentryCooldowns={}
U.sentryIsPoint=function(value)
if value==nil then
return false
end
local ok,x,y,z=pcall(function()
return value.X,value.Y,value.Z
end)
return ok and type(x)=="number" and type(y)=="number" and type(z)=="number"
end
U.sentryDisconnectHealth=function()
if U.sentryHealthConnection then
pcall(function()
U.sentryHealthConnection:Disconnect()
end)
U.sentryHealthConnection=nil
end
end
U.sentryDisconnectUser=function()
if U.sentryCharConnection then
pcall(function()
U.sentryCharConnection:Disconnect()
end)
U.sentryCharConnection=nil
end
U.sentryDisconnectHealth()
U.sentryUser=nil
U.sentryLastHealth=nil
end
U.sentryBindHealth=function(user,character)
U.sentryDisconnectHealth()
if not U.sentryEnabled or U.sentryUser~=user or not character then
return
end
local humanoid=character:FindFirstChildOfClass("Humanoid")
if not humanoid then
return
end
U.sentryLastHealth=tonumber(humanoid.Health) or 0
local signal=humanoid.HealthChanged
if signal and signal.Connect then
U.sentryHealthConnection=signal:Connect(function(newHealth)
if not U.sentryEnabled or U.sentryUser~=user or user.Character~=character then
return
end
local health=tonumber(newHealth)
if health==nil then
pcall(function()
health=tonumber(humanoid.Health)
end)
end
if health==nil then
return
end
local last=U.sentryLastHealth or health
U.sentryLastHealth=health
if health<last-0.01 then
U.sentryOnDamage(user,character,humanoid,last-health)
end
end)
end
end
U.sentryBindUser=function(user)
if U.sentryUser==user then
return
end
U.sentryDisconnectUser()
U.sentryUser=user
if not user or not U.sentryEnabled then
return
end
local added=user.CharacterAdded
if added and added.Connect then
U.sentryCharConnection=added:Connect(function(character)
if not U.sentryEnabled or U.sentryUser~=user then
return
end
U.sentryBindHealth(user,character)
end)
end
U.sentryBindHealth(user,user.Character)
end
U.sentryBindReplicate=function()
if U.sentryReplicateConnection then
return
end
local okReplicated,replicated=pcall(function()
return game:GetService("ReplicatedStorage")
end)
if not okReplicated or not replicated then
return
end
local gunRemotes=replicated:FindFirstChild("GunRemotes")
local event=gunRemotes and gunRemotes:FindFirstChild("ReplicateEvent")
local signal=event and event.OnClientEvent
if signal and signal.Connect then
U.sentryReplicateConnection=signal:Connect(function(list)
U.sentryOnReplicate(list,os.clock())
end)
end
end
U.sentryEnqueue=function(other,reason,now)
if not U.sentryEnabled or not other or other==player or other==U.sentryUser or not other.Parent then
return
end
now=now or os.clock()
local readyAt=U.sentryCooldowns[other]
if readyAt and now<readyAt then
return
end
if U.sentryQueued[other] then
return
end
U.sentryCooldowns[other]=now+U.sentryCooldown
U.sentryQueued[other]=true
U.sentryPending[#U.sentryPending+1]=other
end
U.sentryPartNearPoint=function(character,point,pad)
local ok,descendants=pcall(function()
return character:GetDescendants()
end)
if not ok or type(descendants)~="table" then
local root=character:FindFirstChild("HumanoidRootPart")
local pos=root and root.Position
return pos~=nil and U.sentryIsPoint(pos) and (pos-point).Magnitude<=pad
end
for _,part in ipairs(descendants) do
local okBase,isBase=pcall(function()
return part:IsA("BasePart")
end)
if okBase and isBase then
local pos=part.Position
if U.sentryIsPoint(pos) then
local radius=pad
local size=part.Size
if size and tonumber(size.X) and tonumber(size.Y) and tonumber(size.Z) then
local half=math.max(size.X,size.Y,size.Z)*0.5
if half+0.8>radius then
radius=half+0.8
end
end
if (pos-point).Magnitude<=radius then
return true
end
end
end
end
return false
end
U.sentryFindShooter=function(origin)
local best=nil
local bestDistance=math.huge
for _,other in ipairs(Players:GetPlayers()) do
local character=other.Character
local head=character and (character:FindFirstChild("Head") or character:FindFirstChild("HumanoidRootPart"))
local pos=head and head.Position
if U.sentryIsPoint(pos) then
local distance=(pos-origin).Magnitude
if distance<=U.sentryGunOriginRadius and distance<bestDistance then
best=other
bestDistance=distance
end
end
end
if not best or best==player or best==U.sentryUser then
return nil
end
return best
end
U.sentryOnReplicate=function(list,now)
if not U.sentryEnabled or type(list)~="table" then
return
end
local user=U.sentryActor or U.findStandPlayer()
if not user or user==player then
return
end
local character=user.Character
if not character then
return
end
local humanoid=character:FindFirstChildOfClass("Humanoid")
if humanoid and (tonumber(humanoid.Health) or 0)<=0 then
return
end
for _,entry in ipairs(list) do
if type(entry)=="table" then
local origin=entry[1]
local hit=entry[2]
if U.sentryIsPoint(origin) and U.sentryIsPoint(hit) then
if U.sentryPartNearPoint(character,hit,U.sentryShotPad) then
U.sentryLastGunHit=now or os.clock()
local shooter=U.sentryFindShooter(origin)
if shooter then
U.sentryEnqueue(shooter,"gun",U.sentryLastGunHit)
end
end
end
end
end
end
U.sentryOnDamage=function(user,character,humanoid,amount)
if not U.sentryEnabled or U.sentryUser~=user then
return
end
task.delay(U.sentryMeleeDelay,function()
if not U.sentryEnabled or U.sentryUser~=user then
return
end
if U.sentryLastGunHit and os.clock()-U.sentryLastGunHit<0.45 then
return
end
if user.Character~=character then
return
end
local root=character:FindFirstChild("HumanoidRootPart")
if not root or not U.sentryIsPoint(root.Position) then
return
end
local best=nil
local bestDistance=math.huge
local now=os.clock()
for _,other in ipairs(Players:GetPlayers()) do
if other~=player and other~=user then
local ochar=other.Character
local oroot=ochar and ochar:FindFirstChild("HumanoidRootPart")
local ohum=ochar and ochar:FindFirstChildOfClass("Humanoid")
if oroot and ohum and (tonumber(ohum.Health) or 0)>0 then
local pos=oroot.Position
if U.sentryIsPoint(pos) then
local distance=(pos-root.Position).Magnitude
local readyAt=U.sentryCooldowns[other]
local eligible=(not readyAt or now>=readyAt) and not U.sentryQueued[other]
if eligible and distance<=U.sentryMeleeRange and distance<bestDistance then
best=other
bestDistance=distance
end
end
end
end
end
if best then
U.sentryEnqueue(best,"melee",now)
end
end)
end
U.sentryStep=function(now)
if not U.sentryEnabled then
return
end
U.sentryBindReplicate()
local stand=U.sentryActor or U.findStandPlayer()
if not stand or stand==player then
U.sentryBindUser(nil)
return
end
U.sentryBindUser(stand)
local character=stand.Character
local humanoid=character and character:FindFirstChildOfClass("Humanoid")
if humanoid then
local health=tonumber(humanoid.Health) or 0
if U.sentryLastHealth==nil then
U.sentryLastHealth=health
elseif health<U.sentryLastHealth-0.01 then
local last=U.sentryLastHealth
U.sentryLastHealth=health
U.sentryOnDamage(stand,character,humanoid,last-health)
elseif health>U.sentryLastHealth then
U.sentryLastHealth=health
end
end
if U.killActive or U.killStop then
return
end
local myChar=player.Character
local myHum=myChar and myChar:FindFirstChildOfClass("Humanoid")
if not myChar or not myHum or (tonumber(myHum.Health) or 0)<=0 then
return
end
while #U.sentryPending>0 do
local attacker=table.remove(U.sentryPending,1)
if attacker then
U.sentryQueued[attacker]=nil
if attacker.Parent and attacker~=player and attacker~=stand then
local achar=attacker.Character
local aroot=achar and achar:FindFirstChild("HumanoidRootPart")
local ahum=achar and achar:FindFirstChildOfClass("Humanoid")
if aroot and ahum and (tonumber(ahum.Health) or 0)>0 then
local ok,err=pcall(U.runKillCommand,attacker.Name)
if not ok then
warn("[Asterion] sentry kill failed:",err)
end
if U.killActive or U.killStop then
return
end
end
end
end
end
end
U.sentryStop=function()
U.sentryEnabled=false
U.sentryActor=nil
U.sentryDisconnectUser()
if U.sentryReplicateConnection then
pcall(function()
U.sentryReplicateConnection:Disconnect()
end)
U.sentryReplicateConnection=nil
end
U.sentryPending={}
U.sentryQueued={}
U.sentryCooldowns={}
U.sentryLastHealth=nil
U.sentryLastGunHit=-math.huge
end
U.runSentryCommand=function(args, actor)
local raw=(args or ""):match("^%s*(.-)%s*$")
local lower=raw:lower()
if lower=="off" or lower=="stop" then
if U.sentryEnabled then
U.sentryStop()
U.notify("Sentry","Off")
else
U.notify("Sentry","Not active")
end
return
end
if lower=="on" or lower=="" then
if U.sentryEnabled then
if lower=="on" then
U.notify("Sentry","Already active",true)
else
U.sentryStop()
U.notify("Sentry","Off")
end
return
end
local resolvedStand=U.findStandPlayer()
local stand=actor or resolvedStand
if not stand or (stand==player and not resolvedStand) then
U.notify("Sentry","Stand user not in server")
return
end
U.sentryActor=stand
U.sentryEnabled=true
U.sentryUser=nil
U.sentryLastHealth=nil
U.sentryLastGunHit=-math.huge
U.sentryPending={}
U.sentryQueued={}
U.sentryCooldowns={}
U.sentryBindReplicate()
U.sentryBindUser(stand)
U.notify("Sentry","On",true)
return
end
U.notify("Sentry","Usage: sentry [on|off]")
end
U.skyActive=false
U.skyConnection=nil
U.skyStop=nil
U.skyResumeStand=false
U.skyResumeMode="summon"
U.skyHomeCFrame=nil
U.skyStartTime=0
U.skySkyCFrame=nil
U.skyGrabOffset=CFrame.new()
U.skyMyChar=nil
U.skyTarget=nil
U.skyTargetChar=nil
U.skyTargetRoot=nil
U.skyWeld=nil
U.skySavedAnchored=false
U.finishSky=function(restoreMode)
	if not U.skyActive and not U.skyConnection then
		return
	end
	local connection=U.skyConnection
	local myChar=U.skyMyChar
	local target=U.skyTarget
	local targetChar=U.skyTargetChar
	local weld=U.skyWeld
	local savedAnchored=U.skySavedAnchored
	local homeCFrame=U.skyHomeCFrame
	local resumeStand=U.skyResumeStand
	local resumeMode=U.skyResumeMode
	U.skyActive=false
	U.skyConnection=nil
	U.skyStop=nil
	U.skyWeld=nil
	U.skyMyChar=nil
	U.skyTarget=nil
	U.skyTargetChar=nil
	U.skyTargetRoot=nil
	U.skyHomeCFrame=nil
	U.skySkyCFrame=nil
	U.skyGrabOffset=CFrame.new()
	if connection then
		pcall(function()
			connection:Disconnect()
		end)
	end
	if weld then
		pcall(function()
			weld:Destroy()
		end)
	end
	if target and target.Parent~=nil then
		local currentTargetChar=target.Character
		local currentTargetRoot=currentTargetChar==targetChar and currentTargetChar and currentTargetChar:FindFirstChild("HumanoidRootPart")
		if currentTargetRoot then
			pcall(function()
				currentTargetRoot.Anchored=savedAnchored
				currentTargetRoot.AssemblyLinearVelocity=Vector3.zero
				currentTargetRoot.AssemblyAngularVelocity=Vector3.zero
			end)
		end
	end
	if restoreMode~=false then
		local restored=false
		if resumeStand and U.restoreStandBase then
			restored=U.restoreStandBase(resumeStand,resumeMode)
		end
		if not restored then
			local currentChar=player.Character
			local currentRoot=currentChar==myChar and currentChar and currentChar:FindFirstChild("HumanoidRootPart")
			if currentRoot and homeCFrame then
				pcall(function()
					currentRoot.Anchored=false
					currentRoot.CFrame=homeCFrame
					currentRoot.AssemblyLinearVelocity=Vector3.zero
					currentRoot.AssemblyAngularVelocity=Vector3.zero
				end)
			end
		end
		U.notify("Sky","Done")
	end
end
U.stepSky=function()
	if not U.skyActive then
		return
	end
	if os.clock()-U.skyStartTime>=5 then
		U.finishSky(true)
		return
	end
	local myChar=U.skyMyChar
	local target=U.skyTarget
	local targetChar=U.skyTargetChar
	local skyCFrame=U.skySkyCFrame
	local grabOffset=U.skyGrabOffset
	local currentChar=player.Character
	local currentRoot=currentChar==myChar and currentChar and currentChar:FindFirstChild("HumanoidRootPart")
	local currentTargetChar=target and target.Character
	local currentTargetRoot=currentTargetChar==targetChar and currentTargetChar and currentTargetChar:FindFirstChild("HumanoidRootPart")
	if not currentRoot or not currentTargetRoot or target.Parent==nil then
		U.finishSky(true)
		return
	end
	currentRoot.Anchored=false
	currentRoot.CFrame=skyCFrame
	currentRoot.AssemblyLinearVelocity=Vector3.zero
	currentRoot.AssemblyAngularVelocity=Vector3.zero
	currentTargetRoot.Anchored=false
	currentTargetRoot.CFrame=skyCFrame*grabOffset
	currentTargetRoot.AssemblyLinearVelocity=Vector3.zero
	currentTargetRoot.AssemblyAngularVelocity=Vector3.zero
end
U.runSkyCommand=function(args)
	if not U.inFlingGame then
		U.notify("Sky","Only available in Fling Things and People")
		return
	end
	local raw=(args or ""):match("^%s*(.-)%s*$")
	local rawLower=raw:lower()
	if U.skyConnection and (rawLower=="off" or rawLower=="stop") then
		U.finishSky(true)
		U.notify("Sky","Off")
		return
	end
	if U.skyConnection then
		U.notify("Sky","Already active")
		return
	end
	if raw=="" then
		U.notify("Sky","Usage: sky <player>")
		return
	end
	local target=U.matchPlayerQuery(raw)
	if not target then
		U.notify("Sky","No player matching "..raw)
		return
	end
	local myChar=player.Character
	local myRoot=myChar and myChar:FindFirstChild("HumanoidRootPart")
	local targetChar=target.Character
	local targetRoot=targetChar and targetChar:FindFirstChild("HumanoidRootPart")
	local targetHumanoid=targetChar and targetChar:FindFirstChildOfClass("Humanoid")
	if not myChar or not myRoot or not targetChar or not targetRoot or not targetHumanoid or targetHumanoid.Health<=0 or target.Parent==nil then
		U.notify("Sky","Character not ready")
		return
	end
	local resumeStand,resumeMode=false,U.standBaseMode or "summon"
	if U.currentStandBaseState then
		resumeStand,resumeMode=U.currentStandBaseState()
	end
	local homeCFrame=myRoot.CFrame
	local savedAnchored=targetRoot.Anchored
	U.stopAllStandTasks()
	myRoot.Anchored=false
	myRoot.AssemblyLinearVelocity=Vector3.zero
	myRoot.AssemblyAngularVelocity=Vector3.zero
	local aboveCFrame=targetRoot.CFrame+Vector3.new(0,2,0)
	myRoot.CFrame=aboveCFrame
	if myChar.PivotTo then
		pcall(function()
			myChar:PivotTo(aboveCFrame)
		end)
	end
	local grabOffset=myRoot.CFrame:ToObjectSpace(targetRoot.CFrame)
	targetRoot.Anchored=false
	targetRoot.AssemblyLinearVelocity=Vector3.zero
	targetRoot.AssemblyAngularVelocity=Vector3.zero
	local weld=Instance.new("WeldConstraint")
	weld.Name="AsterionSkyGrab"
	weld.Part0=myRoot
	weld.Part1=targetRoot
	weld.Parent=myRoot
	local skyCFrame=myRoot.CFrame+Vector3.new(0,20000,0)
	myRoot.CFrame=skyCFrame
	targetRoot.CFrame=skyCFrame*grabOffset
	U.skyMyChar=myChar
	U.skyTarget=target
	U.skyTargetChar=targetChar
	U.skyTargetRoot=targetRoot
	U.skyWeld=weld
	U.skySavedAnchored=savedAnchored
	U.skyHomeCFrame=homeCFrame
	U.skyResumeStand=resumeStand
	U.skyResumeMode=resumeMode
	U.skySkyCFrame=skyCFrame
	U.skyGrabOffset=grabOffset
	U.skyStartTime=os.clock()
	U.skyConnection=RunService.Heartbeat:Connect(U.stepSky)
	U.skyStop=U.finishSky
	U.skyActive=true
	U.notify("Sky "..target.DisplayName,true)
end
U.runSlamCommand=function(args, stand, actor)
	if not U.inFlingGame then
		U.notify("Slam","Only available in Fling Things and People")
		return
	end
	local raw=(args or ""):match("^%s*(.-)%s*$")
	local heldTarget,heldChar,heldPart=nil,nil,nil
	if U.getFlingHeldTarget then
		heldTarget,heldChar,heldPart=U.getFlingHeldTarget()
	end
	local target=nil
	if raw=="" then
		target=heldTarget
		if not target then
			U.notify("Slam","Hold a player first or use slam <player>")
			return
		end
	else
		target=U.matchPlayerQuery(raw)
		if not target then
			U.notify("Slam","No player matching "..raw)
			return
		end
	end
	if stand then
		local standUser=U.findStandPlayer()
		if standUser and target==standUser then
			U.notify("Slam","Cannot slam the stand user")
			return
		end
		if actor and target==actor then
			U.notify("Slam","Cannot slam yourself")
			return
		end
	end
	local targetChar=target.Character
	local targetRoot=targetChar and targetChar:FindFirstChild("HumanoidRootPart")
	local targetHumanoid=targetChar and targetChar:FindFirstChildOfClass("Humanoid")
	if not targetChar or not targetRoot or not targetHumanoid or targetHumanoid.Health<=0 then
		U.notify("Slam","Character not ready")
		return
	end
	local effectPart=targetRoot
	if heldTarget==target and heldPart and heldPart:IsA("BasePart") then
		effectPart=heldPart
	end
	local filter={targetChar}
	if player.Character and player.Character~=targetChar then
		table.insert(filter, player.Character)
	end
	local params=RaycastParams.new()
	params.FilterType=Enum.RaycastFilterType.Exclude
	params.FilterDescendantsInstances=filter
	local hit=workspace:Raycast(targetRoot.Position, Vector3.new(0,-500,0), params)
	local slamSpeed=200
	if hit then
		local cframe=CFrame.new(targetRoot.Position.X, hit.Position.Y+3, targetRoot.Position.Z) * targetRoot.CFrame.Rotation
		if targetChar.PivotTo then
			pcall(function()
				targetChar:PivotTo(cframe)
			end)
		end
		targetRoot.Anchored=false
		targetRoot.CFrame=cframe
	else
		targetRoot.Anchored=false
	end
	local slamVelocity=Vector3.new(0,-slamSpeed,0)
	targetRoot.Anchored=false
	targetRoot.AssemblyLinearVelocity=slamVelocity
	targetRoot.AssemblyAngularVelocity=Vector3.zero
	if effectPart~=targetRoot then
		effectPart.Anchored=false
		effectPart.AssemblyLinearVelocity=slamVelocity
		effectPart.AssemblyAngularVelocity=Vector3.zero
	end
	local velocity=Instance.new("BodyVelocity")
	velocity.Name="AsterionSlam"
	velocity.MaxForce=Vector3.new(math.huge,math.huge,math.huge)
	velocity.Velocity=slamVelocity
	velocity.Parent=effectPart
	Debris:AddItem(velocity,0.35)
	U.notify("Slam "..target.DisplayName,true)
end
U.runTossCommand=function(args, stand, actor)
	if not U.inFlingGame then
		U.notify("Toss","Only available in Fling Things and People")
		return
	end
	local raw=(args or ""):match("^%s*(.-)%s*$")
	local query=raw
	local power=nil
	if raw~="" then
		local namePart,powerPart=raw:match("^(.-)%s+([%d%.]+)$")
		if namePart and powerPart then
			local parsed=tonumber(powerPart)
			if parsed then
				query=namePart:match("^%s*(.-)%s*$") or ""
				power=parsed
			end
		else
			local parsed=tonumber(raw)
			if parsed then
				query=""
				power=parsed
			end
		end
	end
	if power~=nil then
		if power~=power or power==math.huge or power<50 or power>2000 then
			U.notify("Toss","Usage: toss [player] [50-2000]")
			return
		end
		power=math.floor(power+0.5)
	end
	local heldTarget,heldChar,heldPart=nil,nil,nil
	if U.getFlingHeldTarget then
		heldTarget,heldChar,heldPart=U.getFlingHeldTarget()
	end
	local target=nil
	if query=="" then
		target=heldTarget
		if not target then
			U.notify("Toss","Hold a player first or use toss <player> [power]")
			return
		end
	else
		target=U.matchPlayerQuery(query)
		if not target then
			U.notify("Toss","No player matching "..query)
			return
		end
	end
	local anchor=stand and (actor or U.findStandPlayer()) or player
	if not anchor then
		U.notify("Toss","Stand user not in server")
		return
	end
	if target==player or target==anchor then
		local standUser=U.findStandPlayer()
		U.notify("Toss",(target==standUser) and "Cannot toss the stand user" or "Cannot toss yourself")
		return
	end
	local targetChar=target.Character
	local targetRoot=targetChar and targetChar:FindFirstChild("HumanoidRootPart")
	local targetHumanoid=targetChar and targetChar:FindFirstChildOfClass("Humanoid")
	if not targetChar or not targetRoot or not targetHumanoid or targetHumanoid.Health<=0 then
		U.notify("Toss","Character not ready")
		return
	end
	local anchorChar=anchor.Character
	local anchorRoot=anchorChar and anchorChar:FindFirstChild("HumanoidRootPart")
	local look=nil
	if anchorRoot then
		look=anchorRoot.CFrame.LookVector
	else
		local camera=workspace.CurrentCamera
		look=camera and camera.CFrame.LookVector
	end
	if not look or look.Magnitude<0.001 then
		look=Vector3.new(0,0,-1)
	end
	local launch=look+Vector3.new(0,0.35,0)
	if launch.Magnitude<0.001 then
		launch=Vector3.new(0,1,0)
	end
	launch=launch.Unit
	if power==nil then
		power=tonumber(U.throwStrength) or 200
	end
	power=math.clamp(math.floor(power+0.5),50,2000)
	local velocityVector=launch*power
	local effectPart=targetRoot
	if heldTarget==target and heldPart and heldPart:IsA("BasePart") then
		effectPart=heldPart
	end
	targetRoot.Anchored=false
	targetRoot.AssemblyLinearVelocity=velocityVector
	targetRoot.AssemblyAngularVelocity=Vector3.zero
	if effectPart~=targetRoot then
		effectPart.Anchored=false
		effectPart.AssemblyLinearVelocity=velocityVector
		effectPart.AssemblyAngularVelocity=Vector3.zero
	end
	local velocity=Instance.new("BodyVelocity")
	velocity.Name="AsterionToss"
	velocity.MaxForce=Vector3.new(math.huge,math.huge,math.huge)
	velocity.Velocity=velocityVector
	velocity.Parent=effectPart
	Debris:AddItem(velocity,1)
	U.notify("Toss "..target.DisplayName.." "..tostring(power),true)
end
