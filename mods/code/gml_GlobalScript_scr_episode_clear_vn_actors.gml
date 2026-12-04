function scr_episode_clear_vn_actors() //gml_Script_scr_episode_clear_vn_actors
{
    with (obj_sprite)
        instance_destroy()
    if (instance_exists(obj_camera))
    {
        obj_camera.disp_cg = -1000
        obj_camera.old_cg = -1000
        obj_camera.cg_alp = 0
        obj_camera.old_cg_alp = 0
        obj_camera.old_disp = -1000
        obj_camera.old_disp_alp = 0
        obj_camera.disp_alp = 1
        obj_camera.goto_room = -1000
        obj_camera.black_alp = 0
    }
    global.disp_bg = -1000
    return;
}
