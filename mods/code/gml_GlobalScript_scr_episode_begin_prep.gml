function scr_episode_begin_prep() //gml_Script_scr_episode_begin_prep
{
    scr_episode_ensure_globals()
    global.mod_episode_phase = "prep"
    global.mod_episode_armed = 0
    global.mod_episode_pending = 0
    global.draw_messagebox = 0
    global.gameplay = 0
    global.design_mode = 0
    global.loading = 0
    scr_episode_lock_ui_camera()
    scr_episode_hide_battle_cursor()
    if (instance_exists(obj_research))
        obj_research.visible = false
    if (instance_exists(obj_battlestations))
    {
        with (obj_battlestations)
            instance_destroy()
    }
    var batst = instance_create_depth(0, 0, 0, obj_battlestations)
    batst.gotoroom = battletest
    with (obj_battle_test)
    {
        ui_message = "Battlestations - Research / Save / then Proceed"
        ui_message_timer = 180
    }
    return;
}
