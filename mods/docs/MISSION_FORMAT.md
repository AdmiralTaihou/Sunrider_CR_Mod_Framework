# Mission file format (`.mission`)

Plain text under `Mods/<ModName>/battles/` or designer `Mods/battles/`.

```
# comment
version=1
name=Pirate Skirmish
enemy_faction=pirate
faction_count=2
music_player=mus_suigeneris
music_enemy=mus_goreandsand
background=
unit=obj_maray,1200,800,0
unit=obj_pirategrunt,2400,850,180
```

## Fields

| Key | Meaning |
|-----|---------|
| `version` | Format version (`1`) |
| `name` | Display name |
| `enemy_faction` | Faction string used by battle controller (e.g. `pirate`) |
| `faction_count` | Usually `2` |
| `music_player` | BGM asset while player turn / default (vanilla `mus_…` — [ASSETS.md](ASSETS.md)) |
| `music_enemy` | BGM asset for enemy phase (stock battles swap on turns) |
| `background` | Optional gameplay background sprite name; empty = room default |
| `unit` | `object,x,y,dir` — see [UNITS.md](UNITS.md) |

## Win / lose (current runtime)

- **Win:** no living non-invincible enemy `obj_unit` left → victory tally → resume story / menu.
- **Lose:** `obj_maray` destroyed → bad end.

Custom win conditions are not exposed in the file format yet.

## Designing missions

1. Open **BATTLE DESIGNER** in-game (F10).
2. Place units; **M** / **N** for player / enemy BGM; **S** quick-save.
3. **E** exports `Mods/battles/export.mission` + `export_CALL.txt` (story wiring).
4. Copy/rename the `.mission` into your mod’s `battles/` folder.
5. Wire dialogue with `stop` → `mod battle battles/yourfile.mission` → `mod goto story/after.txt`.

Details: [DESIGNING_BATTLES.md](DESIGNING_BATTLES.md).

Saved / exported designer files go to AppData `Mods/battles/` (`working_directory`).
