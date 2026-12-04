function scr_episode_begin_battle() //gml_Script_scr_episode_begin_battle
{
    scr_episode_ensure_globals()
    global.mod_episode_phase = "battle"
    global.mod_episode_armed = 0
    global.mod_episode_pending = 0
    global.draw_messagebox = 0
    global.gameplay = 1
    global.design_mode = 0
    global.cur_turn = 0
    global.selected_unit = -1000
    scr_episode_clear_vn_actors()
    if (instance_exists(obj_battlestations))
    {
        with (obj_battlestations)
            instance_destroy()
    }
    if (instance_exists(obj_camera))
    {
        obj_camera.freecam = 1
        obj_camera.zoom_adjust = 2
        obj_camera.zoom_level = 2
    }
    if (instance_exists(obj_research))
        obj_research.visible = false
    if (instance_exists(obj_enemy_ai))
    {
        obj_enemy_ai.alarm[0] = -1
        obj_enemy_ai.alarm[1] = 90
    }
    if file_exists(global.mission_path)
    {
        var data = scr_mission_parse(global.mission_path)
        scr_mission_spawn(data)
        scr_mission_free(data)
    }
    with (obj_battle_test)
    {
        nextroom = mainmenu
        if (player_music != -1000)
        {
            audio_stop_all()
            global.bgm = audio_play_sound(player_music, 1, true)
        }
        ui_message = ("Episode battle: " + global.mod_episode_name)
        ui_message_timer = 150
    }
    return;
}
