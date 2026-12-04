function scr_episode_load_textbank(argument0) //gml_Script_scr_episode_load_textbank
{
    var path = argument0
    if (!instance_exists(obj_camera))
        return 0;
    if (!file_exists(path))
        return 0;
    with (obj_camera)
    {
        textbank = array_create(1)
        textbank[0] = ""
        var ii = 1
        var f = file_text_open_read(path)
        while (!file_text_eof(f))
        {
            var s = file_text_read_string(f)
            file_text_readln(f)
            s = scr_mission_str_trim(s)
            if (s != "" && string_copy(s, 1, 2) != "//")
            {
                textbank[ii] = s
                ii += 1
            }
        }
        file_text_close(f)
        who = ""
        what = ""
        text_count = 0
    }
    return 1;
}
