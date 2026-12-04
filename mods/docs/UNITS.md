# Battle units (editor + `.mission`)

Unit lines in a mission file:

```
unit=<object_name>,<x>,<y>,<direction>
```

Example:

```
unit=obj_maray,1200,800,0
unit=obj_pirate_cruiser,2800,700,200
```

- Combat side is `enemy = 0` (ally) or `enemy = 1` (hostile). Campaign fights often put **Alliance / civilian** hulls on your side — you are not limited to Maray’s ryders.
- Designer **[T]** cycles place side: **AUTO** (PLAYER→ally, others→enemy) → **FORCE ALLY** → **FORCE ENEMY**.
- Stock Alliance object Creates default to `enemy = true`; **FORCE ALLY** overrides that after spawn so escorts work.
- You need at least one player ship (usually Maray) or Play / episode battle will refuse / soft-fail.
- Coordinates are room space in `battletest`. Direction is degrees (designer: PLAYER face `0`, others `180`).

## Palette in Battle Designer

Hotbar is **paged** (more ships than keys **1–0**):

| Key | Action |
|-----|--------|
| **[** / **,** | Previous page |
| **]** / **.** | Next page |
| **1–0** | Pick slot on the current page |

Each row shows a short name plus affiliation tag, color-coded:

| Tag | Color | Who |
|-----|-------|-----|
| `PLAYER` | Lime | Maray + allied ryders |
| `PIRATE` | Orange | Pirate fleet + Cosette Calamity forms |
| `PACT` | Red | PACT ships, Wolf Brigade, Huntress, Widow |
| `ALLIANCE` | Aqua | Solar Alliance (and merc) hulls |
| `DENARI` | Fuchsia | Denari |
| `ANCIENT` | Yellow | Ancient Ryuvian ryders |
| `BOSS` | Pink | Imperium, Kowloon, etc. |

Affiliation is **who that unit type belongs to** in the campaign sense. On place, only **PLAYER vs not-PLAYER** is forced for combat (`enemy` 0/1). Mixed enemy factions in one fight still all count as the enemy side.

Cutscene / helper objects (`obj_cg_*`, `obj_chap*`, warpin helpers, temple props, weapon helpers) are **not** on the palette.

## Full combat list (by affiliation)

### PLAYER

- `obj_maray`
- `obj_highroller`, `obj_phoenix`, `obj_archangel`, `obj_dominator`, `obj_spellcaster`
- `obj_paladin_player`, `obj_paladin2`
- `obj_calamity_player`, `obj_calamity_player2`

### PIRATE

- `obj_pirategrunt`, `obj_pirate_cruiser`, `obj_pirate_tug`, `obj_pirate_station`
- `obj_calamity` … `obj_calamity5`

### PACT

- `obj_pactmook`, `obj_pactbomber`, `obj_pactsupport`
- `obj_pact_carrier`, `obj_pact_fastcarrier`
- `obj_pact_station1` … `obj_pact_station3`
- `obj_pactwolf1` (+ `_2`, `_3`), `obj_pactwolf2` (+ `_2`, `_3`), `obj_pactwolfsu9`
- `obj_huntress1` … `obj_huntress3`
- `obj_widow`, `obj_prototyperyder`

### ALLIANCE

- `obj_alliance_cruiser`, `obj_alliance_assaultcarrier`, `obj_alliance_infantry`, `obj_alliance_mishima`
- `obj_alliancecruiser_merc`, `obj_paladin`

### DENARI

- `obj_denari_infantry`, `obj_denari_carrier`

### ANCIENT / BOSS

- `obj_ancientryuvian`, `obj_ancientryuvianheavy`
- `obj_imperium`, `obj_kowloonstation`

You can still hand-edit any object name into a `.mission` if it exists in `data.win`.

## Notes

- Weapons and AI come from each object’s stock Create — no loadouts in the `.mission` yet.
- Bosses / wolf / widow can expect campaign globals; they usually spawn but may behave oddly. Test with **P**.
- Mission `enemy_faction=` is still a single label for the battle controller (e.g. `pirate` / `pact`); it does not list every hull’s affiliation.
