function scr_mission_apply_meta_to_controller(argument0) //gml_Script_scr_mission_apply_meta_to_controller
{
    var meta = argument0
    with (obj_battle_test)
    {
        enemy_faction = string(ds_map_find_value(meta, "enemy_faction"))
        faction_count = real(ds_map_find_value(meta, "faction_count"))
        mission_name = string(ds_map_find_value(meta, "name"))
        mission_music_player_name = string(ds_map_find_value(meta, "music_player"))
        mission_music_enemy_name = string(ds_map_find_value(meta, "music_enemy"))
        mission_background = string(ds_map_find_value(meta, "background"))
        player_music = scr_mission_resolve_audio(mission_music_player_name)
        enemy_music = scr_mission_resolve_audio(mission_music_enemy_name)
        nextroom = mainmenu
    }
    return;
}
