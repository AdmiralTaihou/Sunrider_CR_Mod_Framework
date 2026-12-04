function scr_episode_bootstrap_vn() //gml_Script_scr_episode_bootstrap_vn
{
    scr_episode_ensure_globals()
    global.gameplay = 0
    global.design_mode = 0
    global.loading = 0
    global.saveloading = 0
    global.preload_done = 0
    global.auto = 0
    global.skip = 0
    global.draw_messagebox = 1
    global.cur_line = 1
    global.messagebox_alpha = 1
    if (instance_exists(obj_research))
        obj_research.visible = false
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
    scr_episode_clear_vn_actors()
    scr_episode_lock_ui_camera()
    if (instance_exists(obj_camera))
        obj_camera.deadtime = 20
    return;
}
