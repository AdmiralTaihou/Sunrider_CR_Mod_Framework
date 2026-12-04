# Story script commands

Story files live in `Mods/<ModName>/story/*.txt` (UTF-8 plaintext, one command/line).

**What do `dbg` / `mus` / `hid` stand for?** → [COMMAND_GLOSSARY.md](COMMAND_GLOSSARY.md) (read that first).

Always end a spoken beat with `stop` before a `mod …` host command.

## Host commands (mod runtime)

| Line | Stands for | Effect |
|------|------------|--------|
| `mod battle battles/foo.mission` | start **battle** | Battlestations → fight → victory tally → resume |
| `mod goto story/bar.txt` | **go to** story | Load another story file. If immediately under `mod battle`, that is the post-battle resume. |
| `mod end` | **end** mod | Return to main menu |

## Stock VN dialect (via `scr_vnclick`)

| Prefix | Stands for | Example | Effect |
|--------|------------|---------|--------|
| `tag ` | tag / label | `tag ambush_brief` | Jump target |
| `jum ` | jump | `jum ambush_brief` | Jump to tag |
| `dbg ` | **d**isplay **b**ack**g**round | `dbg spr_bg_maraybridge` | Set VN background (also dismisses sprites); [BACKGROUNDS.md](BACKGROUNDS.md) |
| `dbg hide` | | | Clear background |
| `dcg ` | **d**isplay **CG** | `dcg spr_cg_cera` | Show CG; [CGS.md](CGS.md) |
| `dcg hide` | | | Hide CG |
| `mus ` | **mus**ic | `mus mus_suigeneris` | Play looping BGM; [MUSIC.md](MUSIC.md) |
| `mus stop` | | | Stop BGM |
| `sou ` | **sou**nd | `sou sou_beep2` | Play SFX |
| `cha ` | **cha**racter | `cha ava_armup_neutral` | Show full character sprite |
| `por ` | **por**trait | `por ava_armup_neutral` | Show as portrait |
| `hid ` | **hid**e | `hid asa` | Dismisses **all** on-screen characters (stock). Re-`cha` survivors. |
| `fade` | fade FX | `fade` | Short fade |
| `fad ` | fade to room | `fad mainmenu` | Prefer `mod end` in mods |
| `stop` | stop / close box | `stop` | Close message box |
| `ccc ` | costume change | `ccc sol_uni` | Stock costumes only |
| Speaker | nameplate code | `ava Hello` | Dialogue ([SPEAKERS.md](SPEAKERS.md)) |

### Dialogue line shape

```
ava Hello, Captain.
shi (Thinking...)
```

- First **4 characters** = speaker code (3 letters + space).
- Rest of line = text (no quotes).

### Character sprites

```
cha ava_armup_neutral
ava Reporting.
cha asa_armup_talk
asa Joining in.
hid asa
cha ava_armup_neutral
ava hid cleared everyone - cha brought Ava back.
```

Full pose key list: [SPRITES.md](SPRITES.md).

### Backgrounds & music

- Backgrounds / music / CGs: [BACKGROUNDS.md](BACKGROUNDS.md) · [MUSIC.md](MUSIC.md) · [CGS.md](CGS.md)

## Minimal story example

```
tag start
dbg spr_bg_maraybridge
mus mus_suigeneris
cha ava_armup_neutral
ava Sensors are hot.
stop
mod battle battles/00_pirate_skirmish.mission
mod goto story/01_after_fight.txt
```
