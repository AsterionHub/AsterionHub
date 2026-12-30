# AsterionHub

Asterion — a fully clientside Roblox script with a polished UI and a Fly toggle.

## Features

- **Asterion UI** — draggable window with title bar, status indicator, speed slider, and touch Up/Down hold buttons
- **Fly toggle** — one button turns flight on/off, with ON/OFF state colours
- **Speed slider** — 10 to 200 studs/s
- **Re-execute safe** — running the script again removes the previous UI first
- **Respawn handling** — flight re-applies after respawn and stops on death

## Usage

### Executor (loadstring)

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/AsterionScripts/AsterionHub/main/Asterion.lua"))()
```

### As a LocalScript

Paste the contents of `Asterion.lua` into a `LocalScript` under
`StarterPlayer.Players.<YourName>.StarterPlayerScripts`
(or `StarterGui` with `ResetOnSpawn` handled by the script's `ScreenGui`).

## Controls

| Input | Action |
|---|---|
| Fly button | Toggle flight on/off |
| W / A / S / D or arrow keys | Move relative to the camera |
| Space or E | Fly up |
| LeftCtrl, LeftAlt, or Q | Fly down |
| On-screen Up / Down buttons | Fly up/down (touch friendly, hold to use) |
| Speed slider | Flight speed (10–200) |
| RightShift | Show/hide the Asterion UI |
| X (top-right of the window) | Hide the UI (bring it back with RightShift) |
| Drag the title bar | Move the window |

## Notes

- Everything runs on the client via `Players.LocalPlayer` — no server script is needed.
- Flight uses `BodyGyro` + `BodyVelocity` on your own `HumanoidRootPart` and locks the humanoid with `PlatformStand` while flying; both are removed cleanly when you toggle Fly off, die, or respawn.
- Some games validate client movement on the server and may rubber-band or block flight. That behaviour is game-specific.
