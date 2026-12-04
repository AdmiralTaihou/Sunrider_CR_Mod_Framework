function scr_mod_active_id() //gml_Script_scr_mod_active_id
{
    var fallback = "ExamplePirate"
    var path = (working_directory + "Mods\\play.cfg")
    if (!file_exists(path))
        return fallback
    var f = file_text_open_read(path)
    var modid = fallback
    while (!file_text_eof(f))
    {
        var line = file_text_read_string(f)
        file_text_readln(f)
        line = scr_mission_str_trim(line)
        if (line == "" || string_char_at(line, 1) == "#")
        {
        }
        else
        {
            var eq = string_pos("=", line)
            if (eq > 0)
            {
                var key = scr_mission_str_trim(string_copy(line, 1, (eq - 1)))
                var val = scr_mission_str_trim(string_copy(line, (eq + 1), (string_length(line) - eq)))
                if (key == "mod" && val != "")
                    modid = val
            }
        }
    }
    file_text_close(f)
    return modid
}
