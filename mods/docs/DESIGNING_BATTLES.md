# How to design a battle (in-game + files)

Companion to [HOWTO.md](HOWTO.md) §6 and [MISSION_FORMAT.md](MISSION_FORMAT.md).

## In-game Battle Designer

1. Launch retail SR4 with the prepper installed.
2. Main menu → yellow **BATTLE DESIGNER** (or **F10** / **Ctrl+Alt+B**).
3. Place ships:
   - **[** / **]** (or **,** / **.**) — palette pages (all combat ships)
   - **1–0** — pick on current page; color tag = affiliation ([UNITS.md](UNITS.md))
   - **T** — place side: AUTO / FORCE ALLY / FORCE ENEMY (Alliance escorts = FORCE ALLY)
   - **LMB** — place at cursor (facing + `enemy` follow place side)
   - **RMB** — delete nearest unit
4. Audio:
   - **M** — cycle **player** BGM name
   - **N** — cycle e**n**emy BGM name
5. **S** — quick-save to the current designer path.
6. **E** — **export** a loadable `.mission` plus a story-call helper (see below).
7. **L** — load the current path back into the field.
8. **P** — save then playtest immediately.
9. **Esc** — main menu.

### Export (**E**)

Writes two files under AppData `Mods/battles/`:

| File | Purpose |
|------|---------|
| `export.mission` | Same format **L** / `mod battle` can read |
| `export_CALL.txt` | Pasteable previous → fight → posterior story snippet |

Copy `export.mission` into your mod (rename if you like):

```
Mods/YourMod/battles/my_fight.mission
```

## Linking dialogue ↔ fight (what you must supply)

The mission file only describes **the fight**. Story glue is three paths + `stop`:

| Piece | What to give | Example |
|-------|----------------|---------|
| **Battle path** | Relative to mod root | `battles/my_fight.mission` |
| **Previous scene** | Ends with `stop`, then host commands | briefing `.txt` |
| **Posterior scene** | File to resume **after a win** | `story/01_after_fight.txt` |

Pattern (also printed in `export_CALL.txt`):

```
ava All hands - battlestations.
stop
mod battle battles/my_fight.mission
mod goto story/01_after_fight.txt
```

- **`stop`** — close the message box before any `mod …` line (**stop** = end VN beat).
- **`mod battle …`** — host command: Battlestations → fight that `.mission` → victory tally.
- **`mod goto …`** — host command: jump to the next story file (used as **resume** when it follows `mod battle`).

You do **not** put previous/posterior dialogue inside the `.mission`. Only the relative battle path goes on the `mod battle` line; the after-file path goes on `mod goto`.

## Layout tips

- Put **Maray** (or another player ship) on the left (~x=1000–1400), facing `0`.
- Put enemies on the right (~x=2400–3000), facing `180`.
- Leave ~200+ units of space so ships are not overlapping on spawn.
- Start with a duel ([`ExamplePirate/battles/10_howto_duel.mission`](../ExamplePirate/battles/10_howto_duel.mission)), then add ryder + cruiser like [`20_pirate_skirmish.mission`](../ExamplePirate/battles/20_pirate_skirmish.mission).

## Mission music vs VN music

| Context | How |
|---------|-----|
| VN scene | `mus mus_suigeneris` in the story file (**mus** = music) |
| During battle | `music_player=` / `music_enemy=` in the `.mission` |

## Win / lose

- Clear all normal enemies → victory screen → resume story (`mod goto` target).
- Lose Maray → bad end.

Test both once before shipping a mod.
