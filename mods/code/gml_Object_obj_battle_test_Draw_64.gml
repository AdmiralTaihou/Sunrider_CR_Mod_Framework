scr_episode_ensure_globals()
if (global.mod_episode_phase == "story")
{
    draw_set_alpha(0.8)
    draw_set_color(c_black)
    draw_rectangle(16, 16, 720, 88, false)
    draw_set_alpha(1)
    draw_set_color(c_yellow)
    draw_text(28, 28, ("MOD: " + string(global.mod_episode_name)))
    draw_set_color(c_white)
    draw_text(28, 56, "Click to advance VN  |  Esc aborts to menu")
    return;
}
if (global.mod_episode_phase == "prep")
{
    draw_set_alpha(0.8)
    draw_set_color(c_black)
    draw_rectangle(16, 16, 720, 88, false)
    draw_set_alpha(1)
    draw_set_color(c_aqua)
    draw_text(28, 28, ("MOD: " + string(global.mod_episode_name)))
    draw_set_color(c_white)
    draw_text(28, 56, "Battlestations menu  |  Esc aborts to menu")
    return;
}
if (global.design_mode != 1)
{
    if (ui_message_timer > 0)
    {
        draw_set_alpha(0.85)
        draw_set_color(c_black)
        draw_rectangle(20, 20, 900, 70, false)
        draw_set_alpha(1)
        draw_set_color(c_white)
        draw_text(30, 35, string(ui_message))
    }
    return;
}
draw_set_alpha(0.75)
draw_set_color(c_black)
draw_rectangle(8, 8, 420, 720, false)
draw_set_alpha(1)
draw_set_color(c_white)
draw_text(20, 16, "SR4 Battle Designer")
draw_text(20, 40, ("Mission: " + string(mission_name)))
draw_set_color(c_ltgray)
draw_text(20, 64, ("Page " + string((palette_page + 1)) + "/" + string(scr_battle_palette_page_count()) + "  [ ] or , ."))
draw_set_color(c_white)
draw_text(20, 92, "Palette (1-0)  color = affiliation:")
var page_start = (palette_page * palette_page_size)
var i = 0
while (i < palette_page_size)
{
    var idx = (page_start + i)
    if (idx >= ds_list_size(palette_names))
        break
    var fac = ds_list_find_value(palette_factions, idx)
    var lab = ds_list_find_value(palette_labels, idx)
    var keylab = string(((i + 1) % 10))
    if (idx == palette_index)
    {
        draw_set_color(c_white)
        draw_text(16, (116 + (i * 22)), ">")
    }
    draw_set_color(scr_battle_palette_faction_color(fac))
    if (idx == palette_index)
        draw_set_color(merge_color(scr_battle_palette_faction_color(fac), c_white, 0.45))
    draw_text(28, (116 + (i * 22)), ((((keylab + ". ") + string(lab)) + "  [") + string(fac) + "]"))
    i += 1
}
draw_set_color(c_aqua)
draw_text(20, 346, "[P] Play  [S] Save  [L] Load  [E] Export")
draw_text(20, 368, "[M]/[N] BGM   [T] Place side")
draw_text(20, 390, "[Esc] Exit   LMB place   RMB delete")
draw_set_color(c_ltgray)
draw_text(20, 418, "Lime=PLAYER  Orange=PIRATE  Red=PACT")
draw_text(20, 438, "Aqua=ALLIANCE  Fuchsia=DENARI")
draw_text(20, 458, "Yellow=ANCIENT  Pink=BOSS")
var side_label = "AUTO"
if (place_side_mode == 1)
{
    side_label = "FORCE ALLY"
    draw_set_color(c_lime)
}
else if (place_side_mode == 2)
{
    side_label = "FORCE ENEMY"
    draw_set_color(c_red)
}
else
    draw_set_color(c_white)
draw_text(20, 486, ("Place side [T]: " + side_label))
draw_set_color(c_ltgray)
draw_text(20, 512, ("Player BGM: " + string(mission_music_player_name)))
draw_text(20, 532, ("Enemy BGM: " + string(mission_music_enemy_name)))
if (palette_index < ds_list_size(palette_names))
{
    draw_set_color(scr_battle_palette_faction_color(ds_list_find_value(palette_factions, palette_index)))
    draw_text(20, 556, ("Selected: " + string(ds_list_find_value(palette_names, palette_index))))
}
if (ui_message_timer > 0)
{
    draw_set_color(c_lime)
    draw_text(20, 588, string(ui_message))
}
draw_set_color(c_white)
