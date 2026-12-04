function scr_mission_clear_units() //gml_Script_scr_mission_clear_units
{
    // Wipe registration lists first so stock Destroy can't leave stale ids
    // (ds_list_delete with find_index=-1 deletes the last entry).
    if (instance_exists(obj_camera))
    {
        if (ds_exists(obj_camera.enemy_units, 2))
            ds_list_clear(obj_camera.enemy_units)
        if (ds_exists(obj_camera.player_units, 2))
            ds_list_clear(obj_camera.player_units)
        if (ds_exists(obj_camera._player_units, 2))
            ds_list_clear(obj_camera._player_units)
        obj_camera.camera_target = -1000
    }
    if (instance_exists(obj_battle_controller))
    {
        if (ds_exists(obj_battle_controller.killed_enemy_units, 2))
            ds_list_clear(obj_battle_controller.killed_enemy_units)
        if (variable_instance_exists(obj_battle_controller, "killed_player_units"))
        {
            if (ds_exists(obj_battle_controller.killed_player_units, 2))
                ds_list_clear(obj_battle_controller.killed_player_units)
        }
    }
    if (instance_exists(obj_enemy_ai))
    {
        obj_enemy_ai.alarm[0] = -1
        obj_enemy_ai.alarm[1] = -1
    }
    // Skip stock Destroy list surgery / bounty while clearing for redesign/play.
    var prev_loading = global.loading
    global.loading = 1
    with (obj_unit)
    {
        alarm[0] = -1
        ai_stage = 4
        cur_target = -1000
        cur_weap = -1000
        instance_destroy()
    }
    with (obj_missile)
        instance_destroy()
    with (obj_victory)
        instance_destroy()
    with (obj_badend)
        instance_destroy()
    global.loading = prev_loading
    // Belt-and-suspenders: lists must stay empty until Alarm_2 re-registers fresh units.
    if (instance_exists(obj_camera))
    {
        if (ds_exists(obj_camera.enemy_units, 2))
            ds_list_clear(obj_camera.enemy_units)
        if (ds_exists(obj_camera.player_units, 2))
            ds_list_clear(obj_camera.player_units)
        if (ds_exists(obj_camera._player_units, 2))
            ds_list_clear(obj_camera._player_units)
    }
    return;
}
