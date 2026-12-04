function scr_episode_lock_ui_camera() //gml_Script_scr_episode_lock_ui_camera
{
    // Research / shipmap UIs draw in room space (Draw_0) at 1920x1080.
    // Battle camera zoom_level=2 makes them tiny in the corner while
    // chkbutton still uses full GUI coords - lock 1:1 UI framing.
    if (!instance_exists(obj_camera))
        return;
    with (obj_camera)
    {
        freecam = 0
        camera_target = -1000
        zoom_level = 1
        zoom_adjust = 1
        x = 960
        y = 540
        global.camera_xx = (x - ((view_wport[0] * zoom_level) / 2))
        global.camera_yy = (y - ((view_hport[0] * zoom_level) / 2))
        global.camera_xzoom = (view_wport[0] * zoom_level)
        global.camera_yzoom = (view_hport[0] * zoom_level)
        camera_set_view_size(view_camera[0], global.camera_xzoom, global.camera_yzoom)
        camera_set_view_pos(view_camera[0], global.camera_xx, global.camera_yy)
    }
    return;
}
