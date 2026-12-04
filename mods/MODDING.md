# SR4 external mods (content) vs prepper (runtime)

Modders only edit **external files**. One shared installer patches `data.win` so the game can read them. You do **not** need UndertaleModCli unless you add brand-new assets (sprites/music not already in the game).

V1 uses **vanilla asset names** only (`spr_bg_…`, `cha ava_…`, `mus_…`, `obj_pirate_cruiser`, …).

**New mod?** Copy `_Template` — [docs/STARTING.md](docs/STARTING.md)  
**How-to + examples:** [docs/HOWTO.md](docs/HOWTO.md)  
**Asset & command encyclopedias:** [docs/README.md](docs/README.md)

## Layout

```
%LOCALAPPDATA%\Sunrider_4_The_Captains_Return\Mods\
  play.cfg                 ← mod=<FolderName> for F11 / MOD DEMO
  _Template\               ← copy + rename to start a new mod
  ExamplePirate\           ← playable tour (leave as reference)
  <YourMod>\
    mod.info
    story/
      00_start.txt
    battles/
      00_sample.mission
```

**Folder name** = mod id (what `play.cfg` and the runtime use).  
**`mod.info` `name=`** = human title on screen / in docs.  
Numeric prefixes (`00_`, `01_`) are for humans / folder sorting. **Flow is never implied by filename** — use `entry=` and `mod goto` / `mod battle`.

### `play.cfg` (active mod)

```
mod=ExamplePirate
```

Change to `mod=MyRaid` after you copy `_Template` → `MyRaid`. No code patch required for that switch.

### `mod.info`

```
name=My Raid Title
author=Community
version=1
entry=story/00_start.txt
```

### Story files (`story/*.txt`)

Stock Sunrider VN dialect (`dbg`, `mus`, `cha`/`por`/`hid`, `ava Hello`, `stop`, …) plus **mod host commands**:

| Command | Meaning |
|---------|---------|
| `mod battle battles/00_sample.mission` | Close VN → Battlestations → fight that `.mission` → victory tally → resume |
| `mod goto story/01_after.txt` | Jump to another story file (also used as **resume** if it immediately follows `mod battle`) |
| `mod end` | Return to main menu |

Always put a `stop` before `mod …` so the message box closes, then the runtime can run the command.

**Battle + resume pattern:**

```
ava All hands - battlestations.
stop
mod battle battles/00_sample.mission
mod goto story/01_after.txt
```

Details: [docs/STORY_COMMANDS.md](docs/STORY_COMMANDS.md) · Speakers: [docs/SPEAKERS.md](docs/SPEAKERS.md) · Assets: [docs/ASSETS.md](docs/ASSETS.md)  
Spell out short codes: [docs/COMMAND_GLOSSARY.md](docs/COMMAND_GLOSSARY.md) (**dbg** = display background, **mus** = music, **cha** = character, **hid** = hide).

### Battle files (`battles/*.mission`)

Same format as the Battle Designer (units, music, background). Default win: all non-invincible enemies dead. Lose: Maray destroyed.

Details: [docs/MISSION_FORMAT.md](docs/MISSION_FORMAT.md) · Units: [docs/UNITS.md](docs/UNITS.md) · Assets: [docs/ASSETS.md](docs/ASSETS.md)

## Prepper / runtime (not for content authors)

- Project: `SR4BattleDesigner/mods/code` + `tools/install.ps1`
- Patches retail `data.win` once; copies this `Mods/` tree into AppData
- Main menu **MOD DEMO** / **F11** launches the folder named in `play.cfg`
