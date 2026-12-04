function scr_mod_pump() //gml_Script_scr_mod_pump
{
    scr_episode_ensure_globals()
    if (global.mod_episode_phase != "story")
        return;
    if (global.mod_episode_armed != 1)
        return;
    if (!instance_exists(obj_camera))
        return;
    if (global.draw_messagebox != 0)
        return;
    while (global.cur_line < array_length(obj_camera.textbank))
    {
        var line = scr_mission_str_trim(string(obj_camera.textbank[global.cur_line]))
        if (string_copy(line, 1, 4) != "mod ")
            return;
        scr_mod_handle_command(line)
        if (global.mod_episode_phase != "story")
            return;
        if (global.mod_episode_armed != 1)
            return;
    }
    return;
}
