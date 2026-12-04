alarm[2] = 30
scr_episode_ensure_globals()
if (global.mod_episode_phase == "story" || global.mod_episode_phase == "prep" || global.mod_episode_phase == "victory")
    return;
if (global.design_mode == 1)
    return;
if (global.draw_messagebox != 0)
    return;
var wincheck = 1
with (obj_unit)
{
    if (enemy == 1)
    {
        if (invincible == 0)
            wincheck = 0
    }
}
if (wincheck == 1)
{
    if (global.mod_episode_phase == "battle")
    {
        if ((!instance_exists(obj_victory)) && (!instance_exists(obj_badend)))
        {
            global.mod_episode_phase = "victory"
            instance_create_depth(0, 0, 0, obj_victory)
            return;
        }
    }
    else if (!instance_exists(obj_victory))
        instance_create_depth(0, 0, 0, obj_victory)
    return;
}
if (!instance_exists(obj_maray))
{
    if (global.mod_episode_phase == "battle")
    {
        global.mod_episode_phase = ""
        global.mod_episode_armed = 0
    }
    if (!instance_exists(obj_badend))
        instance_create_depth(0, 0, 0, obj_badend)
}
