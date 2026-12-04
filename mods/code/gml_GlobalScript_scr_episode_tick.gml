function scr_episode_tick() //gml_Script_scr_episode_tick
{
    scr_episode_ensure_globals()
    if (global.mod_episode_phase != "story")
        return;
    if (global.mod_episode_armed != 1)
        return;
    scr_mod_pump()
    return;
}
