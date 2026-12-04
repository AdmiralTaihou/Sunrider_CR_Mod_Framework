function scr_battle_palette_faction_color(argument0) //gml_Script_scr_battle_palette_faction_color
{
    var fac = string(argument0)
    if (fac == "PLAYER")
        return c_lime
    if (fac == "PIRATE")
        return c_orange
    if (fac == "PACT")
        return c_red
    if (fac == "ALLIANCE")
        return c_aqua
    if (fac == "DENARI")
        return c_fuchsia
    if (fac == "ANCIENT")
        return c_yellow
    if (fac == "BOSS")
        return make_color_rgb(255, 120, 120)
    return c_white
}
