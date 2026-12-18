# Clair Obscur: Expedition 33 - Controller Prompt Swap

A [UE4SS](https://github.com/UE4SS-RE/RE-UE4SS) mod for **Clair Obscur: Expedition 33** that shows **PS5** button prompts with any controller, or **Xbox** prompts with a DualSense.

Useful if the game shows Xbox prompts with your PlayStation controller, for example through Steam Input. The mod sets the controller type the game uses for its prompts, so the button icons and the controller picture in Settings both change. It runs again whenever the game detects a controller, and no game files are modified.

## Requirements
- Clair Obscur: Expedition 33 (Steam)

UE4SS v4.0.0 is included in the download, so you don't need to install it separately.

## Installation

Download the zip from [Releases](https://github.com/evilbananas/ClairObscurExpedition33-ControllerPromptSwap/releases) and extract it into the top-level game folder, the one containing `Expedition33_Steam.exe`.

You should end up with:
```
Sandfall\Binaries\Win64\
├── ue4ss\
│   ├── Mods\ControllerPromptSwap\
│   ├── UE4SS.dll
│   ├── UE4SS-settings.ini
│   └── UE4SS_LICENSE.txt
└── dwmapi.dll
```

> If already using UE4SS, extract only the `ue4ss\Mods\ControllerPromptSwap` folder into your existing UE4SS `Mods` folder.

To show Xbox prompts instead, edit this line at the top of `ue4ss\Mods\ControllerPromptSwap\Scripts\main.lua`:
```lua
local ICONS = "PS5" -- or "Xbox"
```

## Uninstall
- **Remove the mod:** delete the `Sandfall\Binaries\Win64\ue4ss\Mods\ControllerPromptSwap` folder.
- **Remove UE4SS:** delete `dwmapi.dll` and the `ue4ss` folder from `Sandfall\Binaries\Win64\`.

## Credits
- [UE4SS](https://github.com/UE4SS-RE/RE-UE4SS) v4.0.0 by the UE4SS-RE team, included under the MIT License (see `UE4SS_LICENSE.txt`)

## License
[MIT](LICENSE)
