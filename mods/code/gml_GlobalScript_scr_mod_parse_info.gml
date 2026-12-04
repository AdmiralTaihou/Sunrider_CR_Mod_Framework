function scr_mod_parse_info(argument0) //gml_Script_scr_mod_parse_info
{
    var root = argument0
    var info = (root + "mod.info")
    global.mod_episode_name = "Mod"
    global.mod_story_path = ""
    global.mod_resume_story = ""
    global.mission_path = ""
    if (!file_exists(info))
        return 0;
    var f = file_text_open_read(info)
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
                if (key == "name")
                    global.mod_episode_name = val
                if (key == "entry")
                    global.mod_story_path = scr_mod_resolve_path(val)
            }
        }
    }
    file_text_close(f)
    if (global.mod_story_path == "" || (!file_exists(global.mod_story_path)))
        return 0;
    return 1;
}
