# Backrooms-UE4SS-Noclip-Mod-UE-5.7-

A noclip / fly mod for Backrooms: Escape Together (Unreal Engine 5.7), built on
[UE4SS](https://github.com/UE4SS-RE/RE-UE4SS). Includes a custom
`StaticConstructObject` signature I reverse-engineered in Ghidra to get UE4SS
working on UE 5.7, which the standard builds don't support.

## Controls

- **F1** – toggle noclip / fly
- **F2** – ascend
- **F3** – descend

## Install

1. Install the **experimental** UE4SS build into the game's
   `...\BET\Binaries\Win64\` folder.
2. In `ue4ss\UE4SS-settings.ini`, set the engine override:
```ini
   [EngineVersionOverride]
   MajorVersion = 5
   MinorVersion = 7
```
3. Copy `signatures\StaticConstructObject.lua` into `ue4ss\UE4SS_Signatures\`.
   (You also need an `FName_Constructor.lua` for UE 5.7 — grab one from the UE4SS
   community; it's engine-generic across 5.7 titles.)
4. Copy the `CheatMenu` folder into `ue4ss\Mods\`, then add `CheatMenu : 1` to
   `ue4ss\Mods\mods.txt`.
5. Launch and load into a level.

## About the signature

UE4SS couldn't locate `StaticConstructObject_Internal` on UE 5.7, which blocked it
from loading. I recovered it by reverse-engineering the game's shipping binary in
Ghidra — anchoring on construction code, following the call chain to the function,
and extracting its prologue as a wildcarded AOB. See `signatures\StaticConstructObject.lua`.

## Tech

Ghidra · x86-64 reverse engineering · UE4SS · Lua
