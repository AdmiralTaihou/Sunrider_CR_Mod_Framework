# Sunrider CR Mod Framework

Unofficial tools so **Sunrider 4: The Captain's Return** can load **external** story + battle mods from AppData — without redistributing the game.

See [NOTICE](NOTICE) · License: [MIT](LICENSE)

**Not affiliated** with Love in Space / Sekai Project. You need a legal retail copy of the game.

This project has been completely vibecoded, that is that and this is this.

## Disclaimer

Provided **as is**, with no warranty of any kind. Use at your own risk. The authors are not liable for lost saves, broken installs, bans, data loss, or any other damage from using this software. Patching `data.win` can break your game; keep Steam verify / `backup.win` in mind.

## Just want the download? (no Git)

1. Open this repo on GitHub → **Releases** (right side).
2. Download the latest **`Sunrider_CR_Mod_Framework-*.zip`**.
3. Unzip anywhere → open **`START_HERE.txt`** → run **`INSTALL.bat`**.

You still need the Steam game plus **UndertaleModCli** in `tools\UTMT_CLI\` (link is in `START_HERE.txt`). We do not bundle the game or that CLI.

Maintainers: build the zip with `tools\pack_release.ps1`, then attach it when you publish a GitHub Release.

## What this is

| Layer | What |
|-------|------|
| Prepper / runtime | Patches *your* `data.win` once; GML under `mods/code/` + surgical stock hooks |
| Content mods | `Mods/<ModName>/{mod.info,story,battles}` only |

- Start a mod: [`mods/docs/STARTING.md`](mods/docs/STARTING.md)
- Pack layout: [`mods/MODDING.md`](mods/MODDING.md)
- How-to: [`mods/docs/HOWTO.md`](mods/docs/HOWTO.md)

## Requirements

1. Sunrider 4 retail (tested on **1.2.0.6**).
2. **UndertaleModCli** — download separately and place under `tools/UTMT_CLI/` ([tools/README.md](tools/README.md)). Not included here (third-party GPL).

## Install

1. Close the game.
2. Edit `tools/install.ps1` `$GameDir` if your Steam path differs.
3. Double-click **`INSTALL.bat`** (recommended).  
   Advanced: from `tools\`, `powershell -File .\install.ps1` — if Windows blocks it, use the `.bat` instead (it only relaxes policy for that one run).
4. Launch retail Steam. Version should read yellow **`V 1.2.0.6 +BD`**.

## Main menu

- **BATTLE DESIGNER** / F10 / Ctrl+Alt+B — skirmish editor
- **MOD DEMO** / F11 — folder named in `mods/play.cfg` (default `ExamplePirate`)

## Battle designer

| Key | Action |
|-----|--------|
| 1–0 | Palette slot (current page) |
| [ ] or , . | Palette page |
| T | Place side (auto / force ally / force enemy) |
| LMB / RMB | Place / delete |
| S / L / P | Save / load / play |
| E | Export `.mission` + story-call helper |
| M / N | Player / enemy music |
| Esc | Menu |

## Repository layout

- `mods/code/` — **original** framework GML
- `mods/_Template/` — blank starter
- `mods/ExamplePirate/` — sample tour (original scripts)
- `mods/play.cfg` — which mod F11 launches
- `mods/docs/` — authoring guides (no game asset dumps)
- `tools/install.ps1` · `tools/ApplySR4BattleDesigner.csx`

## What we do **not** ship

Game binaries, audio, sprites, decompiled Sunrider scripts, or UndertaleModTool builds.
