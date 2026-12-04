# Command glossary (what the short names mean)

Story lines are **3-letter stock codes** (plus a space) from Sunrider’s VN engine, or **`mod …`** host commands from our runtime.

Read this before the tables in [STORY_COMMANDS.md](STORY_COMMANDS.md) or the tour in [HOWTO.md](HOWTO.md).

## Stock VN prefixes

| Code | Stands for (plain English) | What it does |
|------|----------------------------|--------------|
| `dbg` | **D**isplay **b**ack**g**round | Sets the full-screen VN background sprite (`dbg spr_bg_maraybridge`), or `dbg hide` to clear it. Names: [BACKGROUNDS.md](BACKGROUNDS.md). |
| `dcg` | **D**isplay **CG** | Shows a full-screen CG (`dcg spr_cg…`), or `dcg hide`. Names: [CGS.md](CGS.md). |
| `mus` | **Mus**ic | Plays looping BGM (`mus mus_suigeneris`), or `mus stop` to stop it. Names: [MUSIC.md](MUSIC.md). |
| `sou` | **Sou**nd effect | Plays a one-shot SFX asset (`sou sou_beep2`). |
| `cha` | **Cha**racter (full body) | Spawns/shows a character pose (`cha ava_armup_neutral`). See [SPRITES.md](SPRITES.md). |
| `por` | **Por**trait | Same sprite system, portrait framing (`por ava_armup_neutral`). |
| `hid` | **Hid**e character(s) | Intended to hide someone (`hid asa`). **Stock behaviour:** runs a dismiss on **all** `obj_sprite` actors — Ava disappears too. Re-`cha` anyone you still want. |
| `tag` | **Tag** / label | Marks a jump target (`tag ambush_brief`). |
| `jum` | **Jum**p | Jumps to a tag (`jum ambush_brief`). |
| `stop` | Stop / close box | Closes the message box. Use before `mod …`. |
| `fade` | Fade effect | Short fade FX (no room change). |
| `fad` | Fade to room | Fades then changes room — prefer `mod end` in mods. |
| `ccc` | Costume / clothes change | Stock costume flags (`ccc sol_uni`). |
| `voi` | **Voi**ce beep helper | Stock voice-cue plumbing (advanced; skip for v1). |
| `bat` | **Bat**tle (stock) | Stock `bat roomname` — our mods use **`mod battle`** instead. |

### Speaker lines (not a 3-letter “command”, but look similar)

| Example | Meaning |
|---------|---------|
| `ava Hello` | **Speaker code** `ava ` (Ava’s nameplate) + dialogue text. See [SPEAKERS.md](SPEAKERS.md). |
| `asa Ready.` | Same for Asaga. |
| `shi …` | Shields / related codes — always **exactly 4 characters** including the trailing space. |

## Host commands (`mod …`)

These are **not** stock Sunrider codes. Our prepper handles them after `stop`.

| Command | Stands for | What it does |
|---------|------------|--------------|
| `mod battle path` | Mod: start **battle** | Battlestations → play that `.mission` → victory tally → resume. |
| `mod goto path` | Mod: **go to** story file | Load another story script. Right under `mod battle`, it is the post-battle resume. |
| `mod end` | Mod: **end** | Return to the main menu. |

## Gotchas you will hit

1. **`hid asa` hides Ava too** — stock `hid` dismisses every character sprite on screen. After `hid`, `cha` the people you want again. Demo: [`ExamplePirate/story/10_howto_vn_basics.txt`](../ExamplePirate/story/10_howto_vn_basics.txt).
2. **`dbg` also clears characters** — changing background runs the same dismiss-all on sprites. Re-`cha` after a `dbg` cut if needed.
3. **Always `stop` before `mod …`** — otherwise the host may not see the command cleanly.
