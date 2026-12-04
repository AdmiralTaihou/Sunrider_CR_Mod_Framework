function scr_battle_designer_enter() //gml_Script_scr_battle_designer_enter
{
    global.design_mode = 1
    global.mission_path = (working_directory + "Mods\\battles\\example_pirate.mission")
    global.preload_done = 0
    global.saveloading = 0
    global.loading = 0
    global.gameplay = 1
    audio_stop_all()
    room_goto(battletest)
    return;
}
