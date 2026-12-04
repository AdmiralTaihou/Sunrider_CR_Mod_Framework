# Using vanilla assets (no redistributed catalogs)

This framework does **not** ship Sunrider artwork, audio, or full asset name dumps.

V1 mods reference **names that already exist in your installed game** (sprites, music, unit objects, speaker codes).

## How to find names on your machine

Use UndertaleModTool / UndertaleModCli against **your** `data.win` (never share extracts of the game):

| Need | Where to look in UTMT |
|------|------------------------|
| Backgrounds for `dbg` | Sprites named like `spr_bg_…` |
| Character poses for `cha` / `por` | Sprite / pose keys the VN uses (often from init data) |
| Music for `mus` / mission BGM | Sounds named like `mus_…` |
| Units for `.mission` | Objects that parent `obj_unit` (see curated list in [UNITS.md](UNITS.md)) |
| Speakers | Full list: [SPEAKERS.md](SPEAKERS.md) |
| Character poses | Full `cha` / `por` keys: [SPRITES.md](SPRITES.md) |

ExamplePirate and `_Template` only use a small set of well-known names (`spr_bg_maraybridge`, `mus_suigeneris`, `cha ava_…`, `obj_maray`, …).

## Do not upload

Game files, ripped PNGs/OGGs, or bulk dumps of every sprite/sound name from `data.win`.
