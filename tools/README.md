# Tools

## UndertaleModCli (required, not shipped)

This framework’s installer uses **UndertaleModCli** from [UndertaleModTool](https://github.com/UnderminersTeam/UndertaleModTool) (GPL-3.0). Binaries are **not** included in this repository.

1. Download a release build of UndertaleModTool / UndertaleModCli.
2. Place `UndertaleModCli.exe` (and its dependencies) at:

```
tools/UTMT_CLI/UndertaleModCli.exe
```

3. From the repo root, double-click **`INSTALL.bat`**.  
   (It runs `install.ps1` for you. `-ExecutionPolicy Bypass` in the bat is process-local only.)

## ApplySR4BattleDesigner.csx

Patches retail `data.win`:

- **Imports** original GML under `mods/code/` (framework scripts + designer UI).
- **Surgically patches** a few stock events (hotkeys, victory resume, AI null-guard) without redistributing full game scripts.
