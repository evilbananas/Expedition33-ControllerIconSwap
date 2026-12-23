# Clair Obscur: Expedition 33 - Controller Icon Swap

A [UE4SS](https://github.com/UE4SS-RE/RE-UE4SS) mod for **Clair Obscur: Expedition 33** that shows **PS5** button prompts with any controller, or **Xbox** prompts with a DualSense.

Useful if the game shows Xbox prompts with your PlayStation controller, for example through Steam Input. The mod sets the controller type the game uses for its prompts, so the button icons and the controller picture in Settings both change. It runs again whenever the game detects a controller, and no game files are modified.

## Requirements
- Clair Obscur: Expedition 33 (only tested on Steam; the Xbox app/Microsoft Store version is untested)

UE4SS v4.0.0 is included in the download, so you don't need to install it separately.

## Installation

Download the zip for the icons you want (PS5 or Xbox) from [Releases](https://github.com/evilbananas/Expedition33-ControllerIconSwap/releases) and extract it into the top-level game folder, the one containing the `Sandfall` folder.

For the Xbox app/Microsoft Store version, use a zip with `WinGDK` in its name.

You should end up with:
```
Sandfall\Binaries\Win64*\
├── ue4ss\
│   ├── Mods\ControllerIconSwap\
│   ├── UE4SS.dll
│   ├── UE4SS-settings.ini
│   └── UE4SS_LICENSE.txt
└── dwmapi.dll
```

\* `WinGDK` instead of `Win64` for the Xbox app/Microsoft Store version.

> [!NOTE]
> If already using UE4SS, extract only the `ue4ss\Mods\ControllerIconSwap` folder into your existing UE4SS `Mods` folder.

> [!TIP]
> To switch icon sets later, edit this line at the top of `ue4ss\Mods\ControllerIconSwap\Scripts\main.lua`:
> ```lua
> local ICONS = "PS5" -- or "Xbox"
> ```

## Uninstall
For the Xbox app/Microsoft Store version, use `WinGDK` instead of `Win64` in these paths.

- **Remove the mod:** delete the `Sandfall\Binaries\Win64\ue4ss\Mods\ControllerIconSwap` folder.
- **Remove UE4SS:** delete `dwmapi.dll` and the `ue4ss` folder from `Sandfall\Binaries\Win64\`.

## Credits
- [UE4SS](https://github.com/UE4SS-RE/RE-UE4SS) v4.0.0 by the UE4SS-RE team, included under the MIT License (see `UE4SS_LICENSE.txt`)

## License
[MIT](LICENSE)
