function scr_episode_begin_outro() //gml_Script_scr_episode_begin_outro
{
    // After victory tally: resume queued story or end mod.
    scr_episode_ensure_globals()
    if (instance_exists(obj_victory))
    {
        with (obj_victory)
            instance_destroy()
    }
    if (instance_exists(obj_badend))
    {
        with (obj_badend)
            instance_destroy()
    }
    if (instance_exists(obj_enemy_ai))
    {
        obj_enemy_ai.alarm[0] = -1
        obj_enemy_ai.alarm[1] = -1
    }
    audio_stop_all()
    var resume = global.mod_resume_story
    global.mod_resume_story = ""
    if (resume != "" && file_exists(resume))
    {
        scr_episode_start_story(resume)
        return;
    }
    scr_episode_finish()
    return;
}
