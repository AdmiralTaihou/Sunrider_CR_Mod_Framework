function scr_episode_hide_battle_cursor() //gml_Script_scr_episode_hide_battle_cursor
{
    if (instance_exists(obj_controller_mouse))
    {
        with (obj_controller_mouse)
        {
            visible = false
            image_alpha = 0
            disp = 0
        }
    }
    with (obj_ping)
        instance_destroy()
    return;
}
