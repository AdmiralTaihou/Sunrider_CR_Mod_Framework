function scr_mod_handle_command(argument0) //gml_Script_scr_mod_handle_command
{
    var line = scr_mission_str_trim(string(argument0))
    if (string_copy(line, 1, 4) != "mod ")
        return 0;
    var rest = scr_mission_str_trim(string_copy(line, 5, string_length(line)))
    var sp = string_pos(" ", rest)
    var cmd = rest
    var arg = ""
    if (sp > 0)
    {
        cmd = string_copy(rest, 1, (sp - 1))
        arg = scr_mission_str_trim(string_copy(rest, (sp + 1), string_length(rest)))
    }
    if (cmd == "end" || cmd == "End" || cmd == "END")
    {
        global.cur_line += 1
        scr_episode_finish()
        return 1;
    }
    if (cmd == "goto" || cmd == "Goto" || cmd == "GOTO")
    {
        global.cur_line += 1
        var gopath = scr_mod_resolve_path(arg)
        if (!file_exists(gopath))
        {
            scr_episode_finish()
            return 1;
        }
        scr_episode_start_story(gopath)
        return 1;
    }
    if (cmd == "battle" || cmd == "Battle" || cmd == "BATTLE")
    {
        global.mission_path = scr_mod_resolve_path(arg)
        global.cur_line += 1
        global.mod_resume_story = ""
        if (instance_exists(obj_camera))
        {
            if (global.cur_line < array_length(obj_camera.textbank))
            {
                var nxt = scr_mission_str_trim(string(obj_camera.textbank[global.cur_line]))
                if (string_copy(nxt, 1, 9) == "mod goto ")
                {
                    var g = scr_mission_str_trim(string_copy(nxt, 10, string_length(nxt)))
                    global.mod_resume_story = scr_mod_resolve_path(g)
                    global.cur_line += 1
                }
            }
        }
        scr_episode_begin_prep()
        return 1;
    }
    global.cur_line += 1
    return 0;
}
