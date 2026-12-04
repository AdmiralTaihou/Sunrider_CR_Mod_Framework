# Modder reference

**New mod:** [STARTING.md](STARTING.md) (copy `_Template`, set `play.cfg`).  
Pack layout: [../MODDING.md](../MODDING.md).  
Vanilla **names** (not media): [ASSETS.md](ASSETS.md) · [SPEAKERS.md](SPEAKERS.md) · [SPRITES.md](SPRITES.md) · [BACKGROUNDS.md](BACKGROUNDS.md) · [MUSIC.md](MUSIC.md) · [CGS.md](CGS.md).

## Quick links

| Doc | Contents |
|-----|----------|
| [STARTING.md](STARTING.md) | Own mod — copy template, rename, point F11 |
| [HOWTO.md](HOWTO.md) | Write VN, sprites, music, call battles (ExamplePirate tour) |
| [COMMAND_GLOSSARY.md](COMMAND_GLOSSARY.md) | What `dbg` / `mus` / `cha` / `hid` / `mod …` stand for |
| [DESIGNING_BATTLES.md](DESIGNING_BATTLES.md) | In-game designer + export / story wiring |
| [STORY_COMMANDS.md](STORY_COMMANDS.md) | VN dialect + `mod battle` / `goto` / `end` |
| [SPEAKERS.md](SPEAKERS.md) | All dialogue speaker codes + nameplates |
| [SPRITES.md](SPRITES.md) | All `cha` / `por` pose keys by costume |
| [BACKGROUNDS.md](BACKGROUNDS.md) | All `dbg` background sprite names |
| [CGS.md](CGS.md) | All `dcg` CG sprite names |
| [MUSIC.md](MUSIC.md) | All `mus_` track names |
| [ASSETS.md](ASSETS.md) | What we catalog vs what must stay on your install |
| [UNITS.md](UNITS.md) | Placeable ships for editor & missions |
| [MISSION_FORMAT.md](MISSION_FORMAT.md) | `.mission` field reference |

## Mental model (Ren'Py-ish)

| You want | You write |
|----------|-----------|
| Scene background | `dbg spr_bg_maraybridge` |
| Show Ava | `cha ava_armup_neutral` |
| Ava says… | `ava Hello` |
| Play music | `mus mus_suigeneris` |
| End beat | `stop` |
| Call a battle | `mod battle battles/foo.mission` |
| After battle, next scene | next line `mod goto story/next.txt` |
| Finish mod | `mod end` |

## Limits (v1)

- **Vanilla assets only** — names must exist in the game. No custom PNGs/OGG in the mod folder yet.
- **No new Sequences** — talking-head VN + battles, not authored cinematics.
- Install the shared **prepper** once (`tools/install.ps1`); then only edit files under AppData `Mods/`.

## Sample vs starter

| Folder | Use |
|--------|-----|
| `mods/_Template/` | Copy + rename for your content |
| `mods/ExamplePirate/` | Playable tour — leave intact |
| `mods/play.cfg` | `mod=<FolderName>` for **F11** / **MOD DEMO** |
