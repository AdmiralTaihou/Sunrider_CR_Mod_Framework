function scr_mission_save(argument0, argument1) //gml_Script_scr_mission_save
{
    var path = argument0
    var meta = argument1
    var f = file_text_open_write(path)
    file_text_write_string(f, "# SR4 Battle Designer mission")
    file_text_writeln(f)
    file_text_write_string(f, ("version=" + string(ds_map_find_value(meta, "version"))))
    file_text_writeln(f)
    file_text_write_string(f, ("name=" + string(ds_map_find_value(meta, "name"))))
    file_text_writeln(f)
    file_text_write_string(f, ("enemy_faction=" + string(ds_map_find_value(meta, "enemy_faction"))))
    file_text_writeln(f)
    file_text_write_string(f, ("faction_count=" + string(ds_map_find_value(meta, "faction_count"))))
    file_text_writeln(f)
    file_text_write_string(f, ("music_player=" + string(ds_map_find_value(meta, "music_player"))))
    file_text_writeln(f)
    file_text_write_string(f, ("music_enemy=" + string(ds_map_find_value(meta, "music_enemy"))))
    file_text_writeln(f)
    file_text_write_string(f, ("background=" + string(ds_map_find_value(meta, "background"))))
    file_text_writeln(f)
    with (obj_unit)
    {
        var oname = object_get_name(object_index)
        var line = (((("unit=" + oname) + ",") + string(floor(x))) + ",")
        line = ((line + string(floor(y))) + ",")
        line += string(floor(direction))
        file_text_write_string(f, line)
        file_text_writeln(f)
    }
    file_text_close(f)
    return 1;
}
