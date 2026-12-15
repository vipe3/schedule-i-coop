# Schedule I co-op | Night shift

Windows Steam • default IL2CPP branch • 0.4.7f12 • Steam build 25796331

**Everyone** installs Time Never Stops 1.5.2, its three dependencies below and [eMployee 3.2.4](https://www.nexusmods.com/schedule1/mods/1625?tab=files&file_id=11778). **Host only** adds Auto Packager 1.3.1. This combination still needs a co-op test. Vanilla guests can get stuck at 4 am.

The four Thunderstore downloads are account-free. Each player needs the original eMployee archive from Nexus. Vortex is optional. No mod files are redistributed here.

## Paste this into Codex

> Install or check the shared Night shift core from this README on my Windows Steam copy of Schedule I. Follow the pinned versions and SHA-256 checks below. Treat me as a guest unless I say I host. Include eMployee. If a required archive is missing, give me the exact link and stop before changing files. Preserve existing saves, configurations and unrelated mods. Report what changed and what still needs testing.

## Get the Nexus files first

- Everyone needs [eMployee 3.2.4, file 11778](https://www.nexusmods.com/schedule1/mods/1625?tab=files&file_id=11778). Use Manual download while signed in or supply your existing ZIP. The 3.3.2 beta targets game 0.4.8 and is incompatible. Nexus links this [scan](https://www.virustotal.com/gui/file/d1dd4a883d0013bf06b68a39e5285e80e224ce7c7229a4bd2a1540c6db129dea) for the stable archive. Expected SHA-256 is `d1dd4a883d0013bf06b68a39e5285e80e224ce7c7229a4bd2a1540c6db129dea`.
- Host only needs [Auto Packager 1.3.1, file 11124](https://www.nexusmods.com/schedule1/mods/3258?tab=files&file_id=11124). ZIP SHA-256 is `3f2db5b81b73db0dcd69b4dc8ea3a8b212e746b5beaa4c34c390ee5a7119725d`.
- Reuse matching installed versions. Verify new ZIPs against the hashes above. Stop on mismatch. Never share login details or private download links.

## Install or update

1. Locate app 3164500 via Steam libraryfolders.vdf and appmanifest_3164500.acf. Verify the build above, GameAssembly.dll, x64 and a closed game. Stop on mismatch. Check the MelonLoader prerequisites including .NET 6 x64. If Vortex manages a file, reuse the exact installed version or flag a mismatch for Vortex. Never overwrite managed files or install a second loader.
2. Fetch the four ZIPs directly from Thunderstore. Replace PACKAGE in https://gcdn.thunderstore.io/live/repository/packages/PACKAGE.zip with the exact ID below. Verify all SHA-256 hashes before changing anything. Stop on any mismatch. Do not use latest versions.

| Package ID | ZIP SHA-256 |
| --- | --- |
| LavaGang-MelonLoader-0.7.3 | ed2ebd00106ebc8f5e07def04a02f26bece12613deafb87379d3199db22c9b35 |
| ifBars-SteamNetworkLib_Il2Cpp-1.6.0 | cc53963b1fbe6091a84259316a12c37139751b9ce50a77425d792109eab1e3fe |
| ifBars-S1API_Forked-3.2.4 | c9093e0d361a105395bd35974958db43e5f229dad22eb9637befa029e8e4edd5 |
| DropDaDeuce-TimeNeverStops_IL2Cpp-1.5.2 | b9bb61ade4c052eade68a758c826ef66ad9f4f95f700373ed6a475dcd94412f3 |

3. Stage separately. Skip package metadata, icons and docs. For a clean install put MelonLoader runtime files at game root following its archive layout. Preserve SteamNetworkLib's UserLibs folder and S1API's Mods and Plugins folders. Place TimeNeverStops_IL2Cpp.dll in Mods. Stage the required Nexus mods using the archive folder structure under the game root, placing standalone mod DLLs in Mods. Compare files, skip identical copies, stop for duplicate or unknown installs. Back up replaced files outside the game and record added paths for rollback.
4. Back up the save before testing. If Wages App is active, disable it reversibly through its manager before enabling eMployee to avoid overlapping payroll and locker rules. Record its previous state for rollback. Leave unrelated mods alone.
5. Launch through Steam to the main menu. Check MelonLoader/Latest.log for the loader version, Time Never Stops, S1API, eMployee 3.2.4, Auto Packager on the host and any network or startup errors. Report failures and any unverified dependencies. Leave saves unopened. To roll back, close the game, remove only files added by this install and restore the backup.
6. Host and one guest should test on a spare save. Check both clocks past 4 am, the morning summary, the overnight save and a rejoin. After an update, share the tested Git commit link with everyone and repeat the same check. Never update just one player.

## Motel test for the host

Open the [eMployee phone app](https://www.nexusmods.com/schedule1/mods/1625), enable Motel Room under Options and check Worker Limits. Start with one hire. Enable the bed/locker bypass if desired. Confirm both players see the same worker, check that payroll charges once, then save and rejoin to check persistence. The bypass removes the locker requirement. It does not assign several workers to one locker.

[Time Never Stops and multiplayer requirements](https://thunderstore.io/c/schedule-i/p/DropDaDeuce/TimeNeverStops_IL2Cpp/) • [MelonLoader](https://github.com/LavaGang/MelonLoader/releases/tag/v0.7.3)
