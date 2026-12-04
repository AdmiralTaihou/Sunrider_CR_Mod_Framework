# How to build content (with examples)

**Starting a new mod?** Copy `_Template` and point `play.cfg` — [STARTING.md](STARTING.md).

All **sample** files below live in the **`ExamplePirate`** tour. Play it with **MOD DEMO / F11** when `play.cfg` has `mod=ExamplePirate`, or set `entry=` in that mod’s `mod.info` to one showcase file.

**Before using short codes:** see [COMMAND_GLOSSARY.md](COMMAND_GLOSSARY.md) — e.g. **`dbg` = display background**, **`mus` = music**, **`cha` = character**, **`hid` = hide** (and what that actually does).

Paths below are relative to `Mods/ExamplePirate/` unless you are editing your own copy of `_Template`.

---

## 0. Folder checklist

Your mod (any name):

```
MyRaid/                 ← folder name = id in play.cfg
  mod.info
  story/                ← VN scripts
  battles/              ← .mission files
```

```
# Mods/play.cfg
mod=MyRaid
```

```
# MyRaid/mod.info
entry=story/00_start.txt
```

Also: [STARTING.md](STARTING.md) · [../MODDING.md](../MODDING.md) · [STORY_COMMANDS.md](STORY_COMMANDS.md) · [COMMAND_GLOSSARY.md](COMMAND_GLOSSARY.md)

---

## 1. Write a VN scene

A scene is a plaintext `.txt` file. Think Ren'Py: set stage → show people → talk → `stop` (close message box).

**Example file:** [`story/10_howto_vn_basics.txt`](../ExamplePirate/story/10_howto_vn_basics.txt)

```
tag vn_basics
dbg spr_bg_maraybridge
mus mus_suigeneris
cha ava_armup_neutral
ava This is a normal bridge beat.
cha asa_armup_talk
asa And a second character can join in.
ava We close the box with stop, then the host can jump elsewhere.
stop
mod goto story/11_howto_call_battle.txt
```

### Step by step

1. **`tag name`** — **tag** = label for jumps (`jum`).
2. **`dbg spr_bg_…`** — **dbg** = **d**isplay **b**ack**g**round (vanilla `spr_bg_…` names — [ASSETS.md](ASSETS.md)).
3. **`mus mus_…`** — **mus** = **mus**ic BGM (vanilla `mus_…` names — [ASSETS.md](ASSETS.md)).
4. **`cha key`** — **cha** = show **cha**racter pose (vanilla pose keys — [ASSETS.md](ASSETS.md)).
5. **`ava Text`** — speaker code + dialogue ([SPEAKERS.md](SPEAKERS.md)).
6. **`stop`** — close the message box before any `mod …` line.

---

## 2. Change character sprites (and the `hid` trap)

You do not tween positions like Ren'Py `show ava at left` yet. Stock commands:

| Goal | Command | Meaning |
|------|---------|---------|
| Show full sprite | `cha ava_armup_neutral` | **cha** = **cha**racter |
| Show portrait-style | `por ava_armup_neutral` | **por** = **por**trait |
| Change expression/pose | another `cha …` | New pose key |
| Dismiss people | `hid asa` | **hid** = **hid**e — see warning |

### Warning: `hid` clears everyone

In stock Sunrider, **`hid asa` does not hide only Asaga**. It dismisses **all** on-screen character sprites, so Ava vanishes too.

**Do this instead:**

```
hid asa
cha ava_armup_neutral
ava Ava is back; Asaga is gone.
```

Same idea after **`dbg`** (display background): a background cut also dismisses sprites — `cha` again anyone who should remain.

Live demo of the trap + fix: [`story/10_howto_vn_basics.txt`](../ExamplePirate/story/10_howto_vn_basics.txt).

Safe pose starters: `ava_armup_neutral`, `ava_armup_shout`, `asa_armup_talk`, `shi_neu` — more on your install ([ASSETS.md](ASSETS.md)).

---

## 3. Summon music / stop music

**`mus`** = **mus**ic.

```
mus mus_suigeneris
ava Soft bridge music.
mus mus_goreandsand
ava Now something more tense.
mus stop
ava Silence.
```

- **`mus <asset>`** — play that track (looping).
- **`mus stop`** — stop BGM.

Discover tracks on your install: [ASSETS.md](ASSETS.md).  
Battle BGM uses mission fields `music_player` / `music_enemy` instead ([MISSION_FORMAT.md](MISSION_FORMAT.md)).

---

## 4. Change backgrounds mid-scene

**`dbg`** = **d**isplay **b**ack**g**round.

```
dbg spr_bg_maraybridge
ava On the bridge.
dbg spr_bg_cargohangar
cha ava_armup_neutral
ava Hangar cut - cha again because dbg cleared sprites.
```

Discover backgrounds / CGs on your install: [ASSETS.md](ASSETS.md).  
**`dcg`** = **d**isplay **CG**.

---

## 5. Call a battle from a story

**`mod battle`** = host command: start a battle from a `.mission` file.  
**`mod goto`** = host command: go to another story file (resume after battle if listed right under `mod battle`).

```
ava Enough talk. Launch.
stop
mod battle battles/10_howto_duel.mission
mod goto story/12_howto_after_duel.txt
```

Flow: `stop` → Battlestations → Proceed → fight → victory tally → resume story.

Files: [`11_howto_call_battle.txt`](../ExamplePirate/story/11_howto_call_battle.txt), [`10_howto_duel.mission`](../ExamplePirate/battles/10_howto_duel.mission), [`12_howto_after_duel.txt`](../ExamplePirate/story/12_howto_after_duel.txt).

---

## 6. Design a battle

See [DESIGNING_BATTLES.md](DESIGNING_BATTLES.md). Short version: F10 designer → place units → **S** save → copy into `battles/` → `mod battle battles/yourfile.mission`.

Examples: [`10_howto_duel.mission`](../ExamplePirate/battles/10_howto_duel.mission), [`20_pirate_skirmish.mission`](../ExamplePirate/battles/20_pirate_skirmish.mission).

---

## 7. End the mod / chain more scenes

**`mod end`** = end the mod (main menu).  
**`mod goto story/…`** = continue to another script.

```
ava That is the end of this beat.
stop
mod end
```

---

## 8. Full tour map (ExamplePirate)

| Order | File | Teaches |
|-------|------|---------|
| 1 | `story/00_hub.txt` | Entry |
| 2 | `story/10_howto_vn_basics.txt` | `dbg` / `mus` / `cha` / `hid` trap |
| 3 | `story/11_howto_call_battle.txt` | `mod battle` |
| 4 | `battles/10_howto_duel.mission` | Minimal 1v1 |
| 5 | `story/12_howto_after_duel.txt` | Post-battle VN |
| 6 | `story/20_ambush_brief.txt` | Longer brief |
| 7 | `battles/20_pirate_skirmish.mission` | Multi-unit fight |
| 8 | `story/21_after_fight.txt` | Outro + `mod end` |
