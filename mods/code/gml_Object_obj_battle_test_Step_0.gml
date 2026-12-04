event_inherited()
if (ui_message_timer > 0)
    ui_message_timer -= 1
scr_episode_ensure_globals()
if (global.mod_episode_phase == "story")
{
    if keyboard_check_pressed(vk_escape)
    {
        scr_episode_finish()
        return;
    }
    scr_episode_tick()
    return;
}
if (global.mod_episode_phase == "prep")
{
    scr_episode_hide_battle_cursor()
    if keyboard_check_pressed(vk_escape)
    {
        if instance_exists(obj_battlestations)
        {
            with (obj_battlestations)
                instance_destroy()
        }
        if (instance_exists(obj_research))
            obj_research.visible = false
        if (instance_exists(obj_options))
        {
            with (obj_options)
                instance_destroy()
        }
        scr_episode_finish()
        return;
    }
    return;
}
if (global.design_mode != 1)
    return;
if (!design_ready)
    return;
var _mx = mouse_x
var _my = mouse_y
if (global.opt_controller_enable == 1 && instance_exists(obj_controller_mouse))
{
    _mx = obj_controller_mouse.game_xx
    _my = obj_controller_mouse.game_yy
}
if keyboard_check_pressed(vk_escape)
{
    audio_stop_all()
    room_goto(mainmenu)
    return;
}
if (keyboard_check_pressed(ord("[")) || keyboard_check_pressed(ord(",")))
{
    // [ or ,  — previous palette page
    palette_page -= 1
    if (palette_page < 0)
        palette_page = (scr_battle_palette_page_count() - 1)
    palette_index = (palette_page * palette_page_size)
    ui_message = ("Palette page " + string((palette_page + 1)) + "/" + string(scr_battle_palette_page_count()))
    ui_message_timer = 60
}
if (keyboard_check_pressed(ord("]")) || keyboard_check_pressed(ord(".")))
{
    // ] or .  — next palette page
    palette_page += 1
    if (palette_page >= scr_battle_palette_page_count())
        palette_page = 0
    palette_index = (palette_page * palette_page_size)
    ui_message = ("Palette page " + string((palette_page + 1)) + "/" + string(scr_battle_palette_page_count()))
    ui_message_timer = 60
}
var keyn = -1
if keyboard_check_pressed(ord("1"))
    keyn = 0
if keyboard_check_pressed(ord("2"))
    keyn = 1
if keyboard_check_pressed(ord("3"))
    keyn = 2
if keyboard_check_pressed(ord("4"))
    keyn = 3
if keyboard_check_pressed(ord("5"))
    keyn = 4
if keyboard_check_pressed(ord("6"))
    keyn = 5
if keyboard_check_pressed(ord("7"))
    keyn = 6
if keyboard_check_pressed(ord("8"))
    keyn = 7
if keyboard_check_pressed(ord("9"))
    keyn = 8
if keyboard_check_pressed(ord("0"))
    keyn = 9
if (keyn >= 0)
{
    var pick = ((palette_page * palette_page_size) + keyn)
    if (pick < ds_list_size(palette_names))
    {
        palette_index = pick
        ui_message = ((string(ds_list_find_value(palette_labels, palette_index)) + "  [") + string(ds_list_find_value(palette_factions, palette_index)) + "]")
        ui_message_timer = 90
    }
}
if keyboard_check_pressed(ord("T"))
{
    // T = side (Team): auto / force ally / force enemy
    place_side_mode = ((place_side_mode + 1) % 3)
    if (place_side_mode == 0)
        ui_message = "Place side: AUTO (PLAYER=ally, others=enemy)"
    else if (place_side_mode == 1)
        ui_message = "Place side: FORCE ALLY (Alliance can fight with you)"
    else
        ui_message = "Place side: FORCE ENEMY"
    ui_message_timer = 120
}
if keyboard_check_pressed(ord("M"))
{
    music_cycle_index = ((music_cycle_index + 1) % ds_list_size(music_cycle))
    mission_music_player_name = ds_list_find_value(music_cycle, music_cycle_index)
    player_music = scr_mission_resolve_audio(mission_music_player_name)
    ui_message = ("Player music: " + mission_music_player_name)
    ui_message_timer = 90
}
if keyboard_check_pressed(ord("N"))
{
    var ei = 0
    while (ei < ds_list_size(music_cycle))
    {
        if (ds_list_find_value(music_cycle, ei) == mission_music_enemy_name)
            break
        else
            ei += 1
    }
    ei = ((ei + 1) % ds_list_size(music_cycle))
    mission_music_enemy_name = ds_list_find_value(music_cycle, ei)
    enemy_music = scr_mission_resolve_audio(mission_music_enemy_name)
    ui_message = ("Enemy music: " + mission_music_enemy_name)
    ui_message_timer = 90
}
if keyboard_check_pressed(ord("E"))
{
    // Export = same readable .mission format as Load, plus a story-call helper file.
    var export_path = (working_directory + "Mods\\battles\\export.mission")
    var meta_e = scr_mission_default_meta()
    ds_map_set(meta_e, "name", mission_name)
    ds_map_set(meta_e, "enemy_faction", enemy_faction)
    ds_map_set(meta_e, "faction_count", faction_count)
    ds_map_set(meta_e, "music_player", mission_music_player_name)
    ds_map_set(meta_e, "music_enemy", mission_music_enemy_name)
    ds_map_set(meta_e, "background", mission_background)
    var battle_rel = scr_mission_export(export_path, meta_e)
    ds_map_destroy(meta_e)
    global.mission_path = export_path
    ui_message = ("Exported " + string(battle_rel) + " + _CALL.txt")
    ui_message_timer = 180
}
if keyboard_check_pressed(ord("S"))
{
    var meta = scr_mission_default_meta()
    ds_map_set(meta, "name", mission_name)
    ds_map_set(meta, "enemy_faction", enemy_faction)
    ds_map_set(meta, "faction_count", faction_count)
    ds_map_set(meta, "music_player", mission_music_player_name)
    ds_map_set(meta, "music_enemy", mission_music_enemy_name)
    ds_map_set(meta, "background", mission_background)
    scr_mission_save(global.mission_path, meta)
    ds_map_destroy(meta)
    ui_message = "Saved mission"
    ui_message_timer = 120
}
if keyboard_check_pressed(ord("L"))
{
    if file_exists(global.mission_path)
    {
        var data = scr_mission_parse(global.mission_path)
        scr_mission_spawn(data)
        scr_mission_free(data)
        ui_message = "Loaded mission"
        ui_message_timer = 120
    }
    else
    {
        ui_message = "Mission file missing"
        ui_message_timer = 120
    }
}
if keyboard_check_pressed(ord("P"))
{
    var has_player = 0
    with (obj_unit)
    {
        if (enemy == 0)
            has_player = 1
    }
    if (has_player == 0)
    {
        ui_message = "Place at least one player ship (e.g. obj_maray)"
        ui_message_timer = 150
    }
    else
    {
        // Always save current field layout first, then respawn from file.
        var meta2 = scr_mission_default_meta()
        ds_map_set(meta2, "name", mission_name)
        ds_map_set(meta2, "enemy_faction", enemy_faction)
        ds_map_set(meta2, "faction_count", faction_count)
        ds_map_set(meta2, "music_player", mission_music_player_name)
        ds_map_set(meta2, "music_enemy", mission_music_enemy_name)
        ds_map_set(meta2, "background", mission_background)
        scr_mission_save(global.mission_path, meta2)
        ds_map_destroy(meta2)
        global.design_mode = 0
        global.cur_turn = 0
        global.selected_unit = -1000
        if (instance_exists(obj_enemy_ai))
        {
            obj_enemy_ai.alarm[0] = -1
            obj_enemy_ai.alarm[1] = 90
        }
        var data2 = scr_mission_parse(global.mission_path)
        scr_mission_spawn(data2)
        scr_mission_free(data2)
        if (player_music != -1000)
        {
            audio_stop_all()
            global.bgm = audio_play_sound(player_music, 1, true)
        }
        ui_message = "Saved + play - destroy all enemies"
        ui_message_timer = 150
    }
}
if (_mx < 380 && _my < 700)
{
}
else if mouse_check_button_pressed(mb_left)
{
    var objn = ds_list_find_value(palette_names, palette_index)
    var fac = ds_list_find_value(palette_factions, palette_index)
    var obj_idx = asset_get_index(objn)
    if (obj_idx != -1)
    {
        var inst = instance_create_layer(_mx, _my, "Instances", obj_idx)
        var as_ally = 0
        if (place_side_mode == 1)
            as_ally = 1
        else if (place_side_mode == 2)
            as_ally = 0
        else if (fac == "PLAYER")
            as_ally = 1
        if (as_ally == 1)
        {
            inst.direction = 0
            inst.enemy = 0
            if (variable_instance_exists(inst, "faction"))
                inst.faction = 0
        }
        else
        {
            inst.direction = 180
            inst.enemy = 1
            if (variable_instance_exists(inst, "faction"))
                inst.faction = 1
        }
        var side_txt = "enemy"
        if (as_ally == 1)
            side_txt = "ALLY"
        ui_message = (((("Placed " + string(ds_list_find_value(palette_labels, palette_index))) + " [") + string(fac)) + (" → " + side_txt + "]"))
        ui_message_timer = 60
    }
}
else if mouse_check_button_pressed(mb_right)
{
    if instance_exists(obj_unit)
    {
        var nearest = instance_nearest(_mx, _my, obj_unit)
        if (point_distance(_mx, _my, nearest.x, nearest.y) < 250)
        {
            // Safe design-mode remove: clear list slots first, skip bounty Destroy path.
            var prev_loading2 = global.loading
            global.loading = 1
            if (instance_exists(obj_camera))
            {
                var ix = ds_list_find_index(obj_camera.enemy_units, nearest.id)
                if (ix != -1)
                    ds_list_delete(obj_camera.enemy_units, ix)
                ix = ds_list_find_index(obj_camera.player_units, nearest.id)
                if (ix != -1)
                    ds_list_delete(obj_camera.player_units, ix)
            }
            with (nearest)
            {
                alarm[0] = -1
                ai_stage = 4
                cur_target = -1000
                cur_weap = -1000
                instance_destroy()
            }
            global.loading = prev_loading2
            ui_message = "Removed unit"
            ui_message_timer = 60
        }
    }
}
