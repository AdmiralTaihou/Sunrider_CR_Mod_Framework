function scr_mission_parse(argument0) //gml_Script_scr_mission_parse
{
    var path = argument0
    var data = ds_map_create()
    ds_map_set(data, "version", 1)
    ds_map_set(data, "name", "Custom Battle")
    ds_map_set(data, "enemy_faction", "pirate")
    ds_map_set(data, "faction_count", 2)
    ds_map_set(data, "music_player", "mus_suigeneris")
    ds_map_set(data, "music_enemy", "mus_goreandsand")
    ds_map_set(data, "background", "")
    var units = ds_list_create()
    ds_map_set(data, "units", units)
    if (!file_exists(path))
        return data;
    var f = file_text_open_read(path)
    while (!file_text_eof(f))
    {
        var line = file_text_read_string(f)
        file_text_readln(f)
        line = string_replace_all(line, chr(13), "")
        line = scr_mission_str_trim(line)
        if (!(line == "" || string_char_at(line, 1) == "#"))
        {
            if (string_copy(line, 1, 5) == "unit=")
            {
                var payload = string_delete(line, 1, 5)
                var c1 = string_pos(",", payload)
                if (c1 > 0)
                {
                    var objn = scr_mission_str_trim(string_copy(payload, 1, (c1 - 1)))
                    var rest = string_delete(payload, 1, c1)
                    var c2 = string_pos(",", rest)
                    if (c2 > 0)
                    {
                        var ux = real(scr_mission_str_trim(string_copy(rest, 1, (c2 - 1))))
                        rest = string_delete(rest, 1, c2)
                        var c3 = string_pos(",", rest)
                        var uy = 0
                        var ud = 0
                        if (c3 > 0)
                        {
                            uy = real(scr_mission_str_trim(string_copy(rest, 1, (c3 - 1))))
                            ud = real(scr_mission_str_trim(string_delete(rest, 1, c3)))
                        }
                        else
                            uy = real(scr_mission_str_trim(rest))
                        var u = ds_map_create()
                        ds_map_set(u, "obj", objn)
                        ds_map_set(u, "x", ux)
                        ds_map_set(u, "y", uy)
                        ds_map_set(u, "dir", ud)
                        ds_list_add(units, u)
                    }
                }
            }
            else
            {
                var eq = string_pos("=", line)
                if (eq > 0)
                {
                    var key = scr_mission_str_trim(string_copy(line, 1, (eq - 1)))
                    var val = scr_mission_str_trim(string_delete(line, 1, eq))
                    if (key == "faction_count" || key == "version")
                        ds_map_set(data, key, real(val))
                    else
                        ds_map_set(data, key, val)
                }
            }
        }
    }
    file_text_close(f)
    return data;
}
