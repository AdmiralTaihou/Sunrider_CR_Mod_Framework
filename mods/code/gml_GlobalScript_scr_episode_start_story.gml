function scr_episode_start_story(argument0) //gml_Script_scr_episode_start_story
{
    var path = argument0
    scr_episode_ensure_globals()
    global.mod_episode_phase = "story"
    global.mod_episode_armed = 0
    global.mod_episode_pending = 0
    global.mod_story_path = path
    scr_mission_clear_units()
    scr_episode_bootstrap_vn()
    if (!scr_episode_load_textbank(path))
    {
        global.mod_episode_phase = ""
        audio_stop_all()
        room_goto(mainmenu)
        return 0;
    }
    global.mod_episode_armed = 1
    with (obj_camera)
        scr_vnclick()
    with (obj_battle_test)
    {
        ui_message = (("Mod: " + global.mod_episode_name) + " - click to advance")
        ui_message_timer = 120
    }
    return 1;
}
