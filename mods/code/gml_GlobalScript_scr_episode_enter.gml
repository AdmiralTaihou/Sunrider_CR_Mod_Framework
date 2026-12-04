function scr_episode_enter(argument0) //gml_Script_scr_episode_enter
{
    var modid = argument0
    scr_episode_ensure_globals()
    global.mod_episode_id = string(modid)
    global.mod_episode_root = (((working_directory + "Mods\\") + global.mod_episode_id) + "\\")
    if (!scr_mod_parse_info(global.mod_episode_root))
    {
        global.mod_episode_phase = ""
        return 0;
    }
    global.mod_episode_phase = "story"
    global.mod_episode_armed = 0
    global.mod_episode_pending = 0
    global.mod_resume_story = ""
    global.design_mode = 0
    global.preload_done = 0
    global.saveloading = 0
    global.loading = 0
    global.gameplay = 0
    audio_stop_all()
    room_goto(battletest)
    return 1;
}
