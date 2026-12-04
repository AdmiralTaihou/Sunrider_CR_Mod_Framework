# Using vanilla assets

This framework does **not** ship Sunrider artwork, audio, or other game binaries.

V1 mods only **name** assets that already exist in your installed `data.win`. Short identifiers (`spr_bg_…`, `mus_…`, `obj_…`, speaker codes, pose keys) are how the stock VN / battle scripts look things up — documenting those names is the same class of reference as [SPEAKERS.md](SPEAKERS.md) and [SPRITES.md](SPRITES.md).

## Name catalogs (in this repo)

| Need | Command / field | Catalog |
|------|-----------------|---------|
| Speakers | `ava Hello` | [SPEAKERS.md](SPEAKERS.md) |
| Character poses | `cha` / `por` | [SPRITES.md](SPRITES.md) |
| Scene backgrounds | `dbg` | [BACKGROUNDS.md](BACKGROUNDS.md) |
| Full-screen CGs | `dcg` | [CGS.md](CGS.md) |
| Music | `mus` · mission `music_player` / `music_enemy` | [MUSIC.md](MUSIC.md) |
| Battle units | `.mission` `unit=` · designer palette | [UNITS.md](UNITS.md) |

ExamplePirate and `_Template` use a small well-known subset (`spr_bg_maraybridge`, `mus_suigeneris`, `cha ava_…`, `obj_maray`, …).

## Do not upload

Game files (`data.win`, audiogroups), ripped PNGs/OGGs, texture sheets, or other extracted media. Names only.
