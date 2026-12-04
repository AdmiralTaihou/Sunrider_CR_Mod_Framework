scr_episode_ensure_globals()
global.preload_done = 0
global.saveloading = 0
global.loading = 0
if (global.mod_episode_phase == "story" || global.mod_episode_phase == "prep")
    global.gameplay = 0
else
    global.gameplay = 1
enemy_faction = "pirate"
faction_count = 2
player_music = -1000
enemy_music = -1000
nextroom = mainmenu
global.chapter = "chapter1"
if (global.saveloading == 0)
    global.event_stage = 0
if (!variable_global_exists("design_mode"))
    global.design_mode = 1
if (!variable_global_exists("mission_path"))
    global.mission_path = (working_directory + "Mods\\battles\\example_pirate.mission")
if (global.mod_episode_phase == "story" || global.mod_episode_phase == "prep")
    global.design_mode = 0
mission_name = "Custom Battle"
mission_music_player_name = "mus_suigeneris"
mission_music_enemy_name = "mus_goreandsand"
mission_background = ""
scr_battle_palette_init()
// 0 = auto from palette tag (PLAYER→ally, else enemy)
// 1 = force ally (enemy=0) — Alliance escorts, etc.
// 2 = force enemy (enemy=1)
place_side_mode = 0
music_cycle = ds_list_create()
ds_list_add(music_cycle, "mus_suigeneris")
ds_list_add(music_cycle, "mus_goreandsand")
ds_list_add(music_cycle, "mus_chase")
ds_list_add(music_cycle, "mus_bossfight1")
ds_list_add(music_cycle, "mus_akaifuusen")
ds_list_add(music_cycle, "mus_finalbattle_part1")
music_cycle_index = 0
ui_message = ""
ui_message_timer = 0
design_ready = 0
event_inherited()
alarm[2] = 30
alarm[3] = 2
