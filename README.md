# Schedule I co-op | Night shift

**Target build** - Windows Steam, default IL2CPP branch, Schedule I 0.4.7f12. Match Lucas's game version before joining.

The [pinned manifest](night-shift.json) lists the packages, publisher download sources and SHA-256 checksums. Install entries marked `baseline`. The first group test should use the same versions on both machines.

| Area | Packages |
| --- | --- |
| Runtime | MelonLoader 0.7.3, SteamNetworkLib 1.6.0, S1API Forked 3.2.5, Sideload 1.38.2, Personnel 2.9.4, MapExpansions 1.8.6, ModSettings 0.2.0 |
| Staff | Actually Working Employees 1.5.1, Wages App 2.8.6, DealerPlus 2.3.4 |
| World | Based 1.7.1, Time Never Stops 1.5.2, Backpacks 1.0.13, WeaponsPlus 1.2.1, Coordinated Police 0.9.0 |
| Co-op and phone | Bigger Lobbies 2.2.0, Player Nameplates 1.0.0, MessagesPlus 1.0.1, MiniMapPlus 1.1.5 |

Keep TML Heat, Loose Ends, Raid Doorway, BreachFloor, K9 Patrol, Phone Scroll, eMployee, Auto Packager and Nightlife - Afterglow disabled for this pack. The stock Coordinated Police DLL disables itself during play on 0.4.7f12. The root pack pins a locally patched DLL for the next launch. Backup waves and guest sync still need testing.

## Install the root pack

[Download setup ZIP](https://github.com/vipe3/schedule-i-coop/archive/refs/heads/main.zip) and extract it. Open PowerShell in the folder containing this README. Use the root scripts throughout. The `no-nexus` folder targets a different lobby. The setup ZIP contains instructions, checksums and tools. The complete game-ready ZIP is built locally because some authors restrict redistribution.

1. In Steam, open Schedule I > Properties > Installed Files > Browse. Copy that folder path. Check the game version above and confirm the default IL2CPP build with `GameAssembly.dll`. Stop on a different build and check with the host.
2. Close the game and wait for Steam sync. Back up `%USERPROFILE%\AppData\LocalLow\TVGS\Schedule I\Saves`, the game's UserData and any existing loader and mod files outside the game folder. Save your current Vortex profile if applicable.
3. If you already have a complete game-ready ZIP matching this manifest, skip to **Verify and install**. Otherwise follow the build steps. Keep the game closed until installation and verification finish.

### Build a complete ZIP

Put these seven original ZIP files in a new folder named `NightShiftSources` in Downloads. An existing download cache also works. If you have a bundle containing seven ZIPs, extract only its outer layer. Filenames can vary. The script recognises each archive by SHA-256. Fresh Nexus downloads may require signing in.

| Files page | Required version |
| --- | --- |
| [Wages App](https://www.nexusmods.com/schedule1/mods/305?tab=files) | 2.8.6 |
| [DealerPlus](https://www.nexusmods.com/schedule1/mods/1637?tab=files) | 2.3.4 main file for 0.4.7 |
| [Backpacks](https://www.nexusmods.com/schedule1/mods/3195?tab=files) | 1.0.13 |
| [WeaponsPlus](https://www.nexusmods.com/schedule1/mods/3292?tab=files) | 1.2.1 |
| [Player Nameplates](https://www.nexusmods.com/schedule1/mods/3403?tab=files) | 1.0.0 |
| [MessagesPlus](https://www.nexusmods.com/schedule1/mods/3160?tab=files) | 1.0.1 |
| [MiniMapPlus](https://www.nexusmods.com/schedule1/mods/3168?tab=files) | 1.1.5 |

Review the scripts before running them. Use a fresh output name for each build.

```powershell
$downloads = Join-Path $HOME Downloads
$pack = Join-Path $downloads 'Night-Shift-0.4.7f12.zip'
.\Build-Pack.ps1 -ArchiveDirectory "$downloads\NightShiftSources" -OutputZip $pack
```

The builder fetches up to 12 remaining archives from publisher links, checks archive hashes, stages the IL2CPP files and patches Coordinated Police to skip a broken cosmetic update. It verifies the result before creating the ZIP. It leaves the cache and staging folder outside your game. If a file is missing or mismatched, get the exact release and retry. Never substitute a newer version to clear an error.

### Verify and install

Extract the complete ZIP into an empty staging folder. Set the paths below to the extracted folder and the Steam folder you found earlier.

```powershell
$stage = "$HOME\Downloads\Night-Shift-0.4.7f12"
$game = 'C:\Program Files (x86)\Steam\steamapps\common\Schedule I'
.\Verify-Pack.ps1 -GameDirectory $stage
```

- Require **22 pinned files match**. The check covers required files only. Inspect extra DLLs separately and use a clean profile. A folder containing seven ZIPs is still source material.
- For manual installs, copy the contents of the verified staging folder directly beside `Schedule I.exe`. You should see `version.dll`, `MelonLoader`, `Mods`, `Plugins` and `UserLibs` there. Avoid an extra nested folder.
- If Vortex manages this game, switch to a clean profile and disable old deployments first. Check where Vortex deploys each file. If it cannot preserve the root layout, keep deployment off and use the manual method. Avoid mixing two active installs.
- Run `.\Verify-Pack.ps1 -GameDirectory $game` and require all 22 matches again. Apply the settings below. If the config is absent, launch to the menu once to generate it, quit, then merge the settings.

### Daily summary at 7 AM

With the game closed, merge these values into `UserData/DropDaDeuce-TimeNeverStops/TimeNeverStops.cfg`. Preserve unrelated settings.

```ini
[TimeNeverStops]
EnableDailySummaryApp = false
EnableDailySummaryAwake = true
EnableSilentSleep = true
TimeMultiplierOnlyMode = false
```

## Check the lobby

1. Launch through Steam. Check the timestamp of `MelonLoader/Latest.log` and look for load failures, duplicate mods or missing dependencies. Confirm WeaponsPlus 1.2.1 (`HylandArmory.dll`), `WoodStudios.Backpacks.dll` and `WoodStudios.Backpacks.Look.dll`. Backpacks can display 1.0.8 internally for archive 1.0.13. Use the file checksums.
2. Join the host on a spare save. Test opening a backpack, storing a cheap item and reconnecting. Check both screens for version warnings. Check the host log for Coordinated Police errors during a response. A file check alone cannot confirm gameplay.
3. If anything differs, quit, check the active Steam path and profile, rerun verification on both PCs and compare the same Git revision. For rollback, close the game, restore the previous profile and backed-up files, and load the untouched save. Keep new test saves separate.

## Paste into Codex

> Set up Schedule I from https://github.com/vipe3/schedule-i-coop using the ROOT README and night-shift.json only. Record the commit. Verify Steam 0.4.7f12 IL2CPP. Find my complete ZIP or cached originals, use Build-Pack.ps1 if needed and list exact missing links. Never substitute versions or switch to no-nexus. Wait for game exit, back up saves and mods, verify staging, deploy to the active profile and merge the documented settings. Require 22/22 hashes in the game folder and flag extra mods. Check a fresh launch log for WeaponsPlus, both Backpacks DLLs and police errors. Report any pending co-op tests separately.
