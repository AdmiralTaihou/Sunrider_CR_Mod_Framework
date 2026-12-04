function scr_episode_ensure_globals() //gml_Script_scr_episode_ensure_globals
{
    if (!variable_global_exists("mod_episode_phase"))
        global.mod_episode_phase = ""
    if (!variable_global_exists("mod_episode_id"))
        global.mod_episode_id = ""
    if (!variable_global_exists("mod_episode_root"))
        global.mod_episode_root = ""
    if (!variable_global_exists("mod_episode_name"))
        global.mod_episode_name = ""
    if (!variable_global_exists("mod_story_path"))
        global.mod_story_path = ""
    if (!variable_global_exists("mod_resume_story"))
        global.mod_resume_story = ""
    if (!variable_global_exists("mod_episode_armed"))
        global.mod_episode_armed = 0
    if (!variable_global_exists("mod_episode_pending"))
        global.mod_episode_pending = 0
    return;
}
