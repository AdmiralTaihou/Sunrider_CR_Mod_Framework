function scr_mission_spawn(argument0) //gml_Script_scr_mission_spawn
{
    var data = argument0
    scr_mission_clear_units()
    if (!ds_exists(data, 1))
        return 0;
    with (obj_battle_test)
    {
        enemy_faction = string(ds_map_find_value(data, "enemy_faction"))
        faction_count = real(ds_map_find_value(data, "faction_count"))
        player_music = scr_mission_resolve_audio(ds_map_find_value(data, "music_player"))
        enemy_music = scr_mission_resolve_audio(ds_map_find_value(data, "music_enemy"))
        nextroom = mainmenu
        mission_name = string(ds_map_find_value(data, "name"))
        mission_music_player_name = string(ds_map_find_value(data, "music_player"))
        mission_music_enemy_name = string(ds_map_find_value(data, "music_enemy"))
        mission_background = string(ds_map_find_value(data, "background"))
    }
    var bg = string(ds_map_find_value(data, "background"))
    if (bg != "" && instance_exists(obj_battle_back))
    {
        var bg_idx = asset_get_index(bg)
        if (bg_idx != -1)
            obj_battle_back.sprite_index = bg_idx
    }
    var units = ds_map_find_value(data, "units")
    var spawned = 0
    if (ds_exists(units, 2))
    {
        var n = ds_list_size(units)
        for (var i = 0; i < n; i++)
        {
            var u = ds_list_find_value(units, i)
            var obj_name = string(ds_map_find_value(u, "obj"))
            var obj_idx = asset_get_index(obj_name)
            if (obj_idx != -1)
            {
                var inst = instance_create_layer(real(ds_map_find_value(u, "x")), real(ds_map_find_value(u, "y")), "Instances", obj_idx)
                inst.direction = real(ds_map_find_value(u, "dir"))
                spawned += 1
            }
        }
    }
    if (instance_exists(obj_maray) && instance_exists(obj_camera))
    {
        obj_camera.x = obj_maray.x
        obj_camera.y = obj_maray.y
        obj_camera.camera_target = obj_maray
    }
    // Give Alarm_2 a frame to register units before enemy AI picks targets.
    if (instance_exists(obj_enemy_ai))
        obj_enemy_ai.alarm[1] = 90
    return spawned;
}
