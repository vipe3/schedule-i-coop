# Schedule I co-op | Night shift

Windows Steam • default IL2CPP branch • 0.4.7f12 • Steam build 25796331

This is a download recipe for a proposed co-op setup. It contains no third-party binaries. Archive hashes verified, multiplayer test pending. Everyone including the host needs the same core. A vanilla guest can get stuck at 4 am.

## Paste this into Codex

> Install or check the shared Night shift core from this README on my Windows Steam copy of Schedule I. Follow the pinned versions and SHA-256 checks below. Skip optional mods. Preserve existing saves, configurations and unrelated mods. Report what changed and what still needs testing.

## Install or update

1. Locate app 3164500 via Steam libraryfolders.vdf and appmanifest_3164500.acf. Verify the build above, GameAssembly.dll, x64 and a closed game. Stop on mismatch. Check the MelonLoader prerequisites including .NET 6 x64. If Vortex manages a file, reuse the exact installed version or flag a mismatch for Vortex. Never overwrite managed files or install a second loader.
2. Fetch the four ZIPs directly from Thunderstore. Replace PACKAGE in https://gcdn.thunderstore.io/live/repository/packages/PACKAGE.zip with the exact ID below. Verify all SHA-256 hashes before changing anything. Stop on any mismatch. Do not use latest versions.

| Package ID | ZIP SHA-256 |
| --- | --- |
| LavaGang-MelonLoader-0.7.3 | ed2ebd00106ebc8f5e07def04a02f26bece12613deafb87379d3199db22c9b35 |
| ifBars-SteamNetworkLib_Il2Cpp-1.6.0 | cc53963b1fbe6091a84259316a12c37139751b9ce50a77425d792109eab1e3fe |
| ifBars-S1API_Forked-3.2.4 | c9093e0d361a105395bd35974958db43e5f229dad22eb9637befa029e8e4edd5 |
| DropDaDeuce-TimeNeverStops_IL2Cpp-1.5.2 | b9bb61ade4c052eade68a758c826ef66ad9f4f95f700373ed6a475dcd94412f3 |

3. Stage separately. Skip package metadata, icons and docs. For a clean install put MelonLoader runtime files at game root following its archive layout. Preserve SteamNetworkLib's UserLibs folder and S1API's Mods and Plugins folders. Place TimeNeverStops_IL2Cpp.dll in Mods. Compare files, skip identical copies, stop for duplicate or unknown installs. Back up replaced files outside the game and record added paths for rollback.
4. Launch through Steam to the main menu. Check MelonLoader/Latest.log for the loader version, Time Never Stops, S1API and network errors. Report failures and any unverified dependencies. Leave saves unopened. To roll back, close the game, remove only files added by this install and restore the backup.
5. Host and one guest should test on a spare save. Check both clocks past 4 am, the morning summary, the overnight save and a rejoin. After an update, share the tested Git commit link with everyone and repeat the same check. Never update just one player.

## Optional mods

- [eMployee](https://www.nexusmods.com/schedule1/mods/1625?tab=files) enables motel hiring. Separate Nexus download for every player, same main file for 0.4.7. Agree on the exact version before switching. Disable Wages App first to avoid overlapping payroll controls.
- [Wages App](https://www.nexusmods.com/schedule1/mods/305) and [Auto Packager](https://www.nexusmods.com/schedule1/mods/3258) are host tools. Guests can skip both.

[Time Never Stops and multiplayer requirements](https://thunderstore.io/c/schedule-i/p/DropDaDeuce/TimeNeverStops_IL2Cpp/) • [MelonLoader](https://github.com/LavaGang/MelonLoader/releases/tag/v0.7.3)
