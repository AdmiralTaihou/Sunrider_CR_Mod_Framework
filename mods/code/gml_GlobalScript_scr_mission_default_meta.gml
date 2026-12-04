function scr_mission_default_meta() //gml_Script_scr_mission_default_meta
{
    var meta = ds_map_create()
    ds_map_set(meta, "version", 1)
    ds_map_set(meta, "name", "Custom Battle")
    ds_map_set(meta, "enemy_faction", "pirate")
    ds_map_set(meta, "faction_count", 2)
    ds_map_set(meta, "music_player", "mus_suigeneris")
    ds_map_set(meta, "music_enemy", "mus_goreandsand")
    ds_map_set(meta, "background", "")
    return meta;
}
