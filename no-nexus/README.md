# Night Shift - no Nexus account

Use this edition on **both PCs** for a separate co-op test on Windows Steam **0.4.7f12 IL2CPP**. The [original Night Shift pack](../README.md) is still available for the existing save.

- **Backpacks 1.0.11** keeps the same three purchasable bags and uses the author's Thunderstore release. The original pack uses the newer Nexus 1.0.13 build. Both players should use the same Backpacks version. [Backpacks versions](https://thunderstore.io/c/schedule-i/p/WoodStudios/Backpacks/versions)
- **Endgame Arsenal 1.0.5** replaces WeaponsPlus. It adds an automatic pistol, M4 and scoped sniper with rank unlocks and host-synced prices. The author tested host and guest reloads, transfers and rejoining locally on the same game build. These are different items from WeaponsPlus. [Endgame Arsenal](https://thunderstore.io/c/schedule-i/p/nachorn/Endgame_Arsenal/)
- Wages App, DealerPlus, Player Nameplates, MessagesPlus and MiniMapPlus are omitted. Actually Working Employees, Based, Time Never Stops and Coordinated Police are included. Bigger Lobbies is included for hosts. Exact versions and sources are in [manifest.json](manifest.json).

## Agent handoff

> Set up the no-Nexus edition of Lucas's Schedule I Night Shift pack on my Windows Steam copy. Read the README in no-nexus and verify my game is 0.4.7f12 on the default IL2CPP branch. Close the game, back up my saves and existing mod profile, then run no-nexus/Stage-Pack.ps1 from this checkout with a new staging folder outside the game as OutputDirectory. It downloads and verifies everything without a login. Install the staged files through my existing mod manager if it manages Schedule I, or merge the staged game layout into a clean install. Use the IL2CPP files and avoid duplicate mods. Apply the Time Never Stops settings from the original README. Verify the MelonLoader log at the main menu. Tell me when I'm ready for a co-op test on a fresh or copied save once Lucas switches to the same edition.

## Stage and verify

Run in PowerShell from the repository root. Choose an output path that does not exist.

```powershell
.\no-nexus\Stage-Pack.ps1 -OutputDirectory "$env:TEMP\night-shift-no-nexus"
```

The staging script checks SHA-256 for all 14 official archives and prepares a game-relative layout with Windows x64 MelonLoader, `Mods`, `Plugins` and `UserLibs`. It stages outside the game and leaves game files and saves alone. Use a fresh or copied save to test hardware-store bags, a weapon purchase or transfer, guest rejoin and police backup before switching the main save. Keep the original profile for saves that still contain WeaponsPlus items.
