function scr_episode_finish() //gml_Script_scr_episode_finish
{
    scr_episode_ensure_globals()
    global.mod_episode_phase = ""
    global.mod_episode_armed = 0
    global.mod_episode_pending = 0
    global.draw_messagebox = 0
    global.gameplay = 0
    scr_episode_clear_vn_actors()
    audio_stop_all()
    room_goto(mainmenu)
    return;
}
