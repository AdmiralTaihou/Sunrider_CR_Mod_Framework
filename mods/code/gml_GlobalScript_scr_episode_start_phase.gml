function scr_episode_start_phase(argument0) //gml_Script_scr_episode_start_phase
{
    // Back-compat wrapper: intro/outro/story all load current mod_story_path.
    return scr_episode_start_story(global.mod_story_path);
}
