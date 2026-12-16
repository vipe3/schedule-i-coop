# Schedule I co-op | Night shift

**Target build** - Windows Steam, default IL2CPP branch, Schedule I 0.4.7f12. Match Lucas's game version before joining.

The [pinned manifest](night-shift.json) lists the packages, publisher download sources and SHA-256 checksums. Install entries marked `baseline`. The first group test should use the same versions on both machines.

| Area | Packages |
| --- | --- |
| Runtime | MelonLoader 0.7.3, SteamNetworkLib 1.6.0, S1API Forked 3.2.5, Sideload 1.38.2, Personnel 2.9.4, MapExpansions 1.8.6, ModSettings 0.2.0 |
| Staff | Actually Working Employees 1.5.1, Wages App 2.8.6, DealerPlus 2.3.4 |
| World | Based 1.7.1, Time Never Stops 1.5.2, Backpacks 1.0.13, WeaponsPlus 1.2.1, Coordinated Police 0.9.0 |
| Co-op and phone | Bigger Lobbies 2.2.0, Player Nameplates 1.0.0, MessagesPlus 1.0.1, MiniMapPlus 1.1.5 |

Keep TML Heat, Loose Ends, Raid Doorway, BreachFloor, K9 Patrol, Phone Scroll, eMployee, Auto Packager and Nightlife - Afterglow disabled for this pack. Coordinated Police and ModSettings loaded on Lucas's build. Backup waves and guest sync still need testing.

## Install

1. Find Schedule I through Steam's installed files page, verify its version and backend, then close the game. Back up saves and any existing mod configuration. Keep the existing mod profile available for rollback.
2. Download only the pinned versions. For MelonLoader use the official v0.7.3 x64 archive. The Nexus URLs are mod pages. Use the pinned archive from the Files tab or an existing local copy. DealerPlus 2.3.4 uses the main 0.4.7 file. Report any missing exact downloads and continue with the verified files you can obtain.
3. Verify archive hashes and installed file hashes against the manifest. Import through Vortex if it already manages the game. For a manual setup, preserve archive `Mods`, `Plugins` and `UserLibs` paths. Put loose mod DLLs and their accompanying assets in `Mods`. Skip any Mono variants. Backpacks 1.0.13 is the Nexus archive version and its assembly may report 1.0.8. The pinned hash identifies the file.
4. Apply the Time Never Stops settings below, then launch to the main menu. Check `MelonLoader/Latest.log` for the expected versions, load errors and duplicate mods. Coordinated Police requires ModSettings and uses host settings. Check actual backup waves and joining on a spare save before testing either on the main save.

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

> Install Lucas's Schedule I Night Shift co-op pack on my Windows Steam copy. Read this README and night-shift.json. Verify my game matches the default IL2CPP build 0.4.7f12, close it and back up my saves and existing mod configuration. Install the exact baseline versions from the manifest using their original sources and SHA-256 checksums. Use my existing mod manager if it already manages Schedule I. Prefer the listed account-free downloads and any matching archives already on my PC. List Nexus files that still need a manual download. Skip retest and disabled mods, and apply the Time Never Stops settings. Launch to the main menu and verify the MelonLoader log. Tell me which mods loaded, which files are missing, and whether the setup is ready to join Lucas.
