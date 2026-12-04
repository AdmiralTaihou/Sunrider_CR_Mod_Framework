# Starting your own mod

**ExamplePirate** is a playable tour. Do **not** rename it into your project — copy the blank skeleton instead.

## What you get

| Piece | Role |
|-------|------|
| `Mods/_Template/` | Empty-ish starter: `mod.info`, one scene, one sample duel |
| `Mods/ExamplePirate/` | Guided tour (read / play; leave intact) |
| `Mods/play.cfg` | One line chooses which folder **F11 / MOD DEMO** launches |
| `Mods/docs/` | Commands, assets, HOWTO |

Your mod’s **folder name** is its id (`MyRaid`, `IceRun`, …). Display title lives in `mod.info` `name=`.

## Five steps

1. **Copy** `_Template` → rename the copy to your id, e.g. `MyRaid`.
2. **Edit** `MyRaid/mod.info` — `name=`, `author=`, `entry=story/00_start.txt`.
3. **Write** `story/*.txt` (and optional `battles/*.mission`). Host commands: **`mod battle`**, **`mod goto`**, **`mod end`** (always after **`stop`**).
4. **Point the menu** — in `Mods/play.cfg`:
   ```
   mod=MyRaid
   ```
5. **Copy into AppData** (or re-run `tools/install.ps1`), launch retail, **F11**.

AppData path:

`%LOCALAPPDATA%\Sunrider_4_The_Captains_Return\Mods\`

## Freedom checklist

- Any folder name under `Mods/` with a valid `mod.info` is a mod.
- Change `play.cfg` anytime — no GML edit needed for content authors.
- Keep multiple mods side by side; only one is “active” for F11 via `play.cfg`.
- Study patterns in ExamplePirate, then write your own files under your folder.

Next: [HOWTO.md](HOWTO.md) · [COMMAND_GLOSSARY.md](COMMAND_GLOSSARY.md) · [../MODDING.md](../MODDING.md)
