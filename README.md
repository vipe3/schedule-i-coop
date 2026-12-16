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

## Install

1. Find Schedule I through Steam's installed files page, verify its version and backend, then close the game. Back up saves and any existing mod configuration. Keep the existing mod profile available for rollback.
2. Download only the pinned versions. For MelonLoader use the official v0.7.3 x64 archive. The Nexus URLs are mod pages. Use the pinned archive from the Files tab or an existing local copy. DealerPlus 2.3.4 uses the main 0.4.7 file. Report any missing exact downloads and continue with the verified files you can obtain.
3. For Coordinated Police, verify the pinned stock archive, extract its DLL, then run the included Patch-CoordinatedPolice.ps1 with -GameDirectory pointing to the active game with MelonLoader 0.7.3, -StockDll pointing to the extracted DLL and -OutputDll pointing to a new staging file. Deploy the verified output as Mods/CoordinatedPolice.dll. The patch skips the cosmetic cone hat update that calls a missing game method.
4. Verify archive hashes and installed file hashes against the manifest. Import through Vortex if it already manages the game. For a manual setup, preserve archive `Mods`, `Plugins` and `UserLibs` paths. Put loose mod DLLs and their accompanying assets in `Mods`. Skip any Mono variants. Backpacks 1.0.13 is the Nexus archive version and its assembly may report 1.0.8. The pinned hash identifies the file.
5. Apply the Time Never Stops settings below, then launch to the main menu. Check `MelonLoader/Latest.log` for the expected versions, load errors and duplicate mods. Coordinated Police requires ModSettings and uses host settings. Check actual backup waves and joining on a spare save before testing either on the main save.

### Downloads that may need Nexus access

The public repo and the GitHub and Thunderstore sources can be used without a Nexus account. Wages App, DealerPlus, Backpacks, WeaponsPlus, Player Nameplates, MessagesPlus and MiniMapPlus have Nexus sources in the current manifest. If access is required, use the correct archive you already have or flag it for manual download. The repo contains the manifest and instructions.

### Daily summary at 7 AM

With the game closed, merge these values into `UserData/DropDaDeuce-TimeNeverStops/TimeNeverStops.cfg`. Preserve unrelated settings.

```ini
[TimeNeverStops]
EnableDailySummaryApp = false
EnableDailySummaryAwake = true
EnableSilentSleep = true
TimeMultiplierOnlyMode = false
```

## Paste into your agent

> Set up my Windows Steam copy of Schedule I for Lucas's current co-op lobby using https://github.com/vipe3/schedule-i-coop. Fetch main and use the ROOT night-shift.json. The no-nexus subfolder is a different lobby edition. Verify 0.4.7f12 IL2CPP and find my active Steam install and mod-manager profile. If I am playing, stage downloads now and wait for me to quit before deployment. Preserve my saves and back up files you replace. Check every baseline file against its SHA-256. Use the pinned publisher archives or exact matching local downloads. Apply the documented police patch and Time Never Stops settings. List any manual downloads with their links and required versions. Keep partial installs marked incomplete. After launch, verify the DLLs loaded in a fresh MelonLoader/Latest.log, especially Weapons Plus 1.2.1 (HylandArmory.dll) and BOTH Wood Studios DLLs. Check the log again after joining Lucas for missing-mod warnings, weapon-part sync warnings and police runtime errors. Report what passed, failed or still needs a lobby test.
