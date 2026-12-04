design_ready = 1
scr_episode_ensure_globals()
if (global.mod_episode_phase == "story")
{
    scr_episode_start_story(global.mod_story_path)
    return;
}
scr_mission_clear_units()
if (global.design_mode == 0)
{
    if file_exists(global.mission_path)
    {
        var data = scr_mission_parse(global.mission_path)
        scr_mission_spawn(data)
        scr_mission_free(data)
        ui_message = "Loaded mission"
        ui_message_timer = 120
    }
    else
    {
        instance_create_layer(1200, 800, "Instances", obj_maray)
        instance_create_layer(2400, 850, "Instances", obj_pirategrunt)
        instance_create_layer(2600, 1100, "Instances", obj_pirategrunt)
        enemy_faction = "pirate"
        faction_count = 2
        player_music = scr_mission_resolve_audio("mus_suigeneris")
        enemy_music = scr_mission_resolve_audio("mus_goreandsand")
        nextroom = mainmenu
        if (instance_exists(obj_camera) && instance_exists(obj_maray))
        {
            obj_camera.x = obj_maray.x
            obj_camera.y = obj_maray.y
        }
        ui_message = "Fallback skirmish (no mission file)"
        ui_message_timer = 180
    }
}
else if file_exists(global.mission_path)
{
    var data2 = scr_mission_parse(global.mission_path)
    scr_mission_spawn(data2)
    scr_mission_free(data2)
    ui_message = "Design mode - place units, then Play"
    ui_message_timer = 180
}
else
{
    instance_create_layer(1200, 800, "Instances", obj_maray)
    ui_message = "Design mode - empty arena"
    ui_message_timer = 180
}
