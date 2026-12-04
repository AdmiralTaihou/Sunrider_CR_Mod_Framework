// Non-interactive installer for SR4 Battle Designer / Mod Framework
// Usage:
//   UndertaleModCli load data.win -s ApplySR4BattleDesigner.csx -o data.win -f
//
// Imports ONLY original framework GML from mods/code.
// Stock Sunrider events are patched surgically (append / find-replace) — we do not
// redistribute decompiled game scripts.

using System;
using System.IO;
using System.Threading.Tasks;
using System.Linq;
using UndertaleModLib.Util;

EnsureDataLoaded();

string projectRoot = Environment.GetEnvironmentVariable("SR4_BD_ROOT");
if (string.IsNullOrWhiteSpace(projectRoot))
{
    projectRoot = Path.GetFullPath(Path.Combine(Path.GetDirectoryName(ScriptPath) ?? ".", ".."));
}

string importFolder = Path.Combine(projectRoot, "mods", "code");
if (!Directory.Exists(importFolder))
    throw new Exception("Missing mods/code at: " + importFolder);

// Skip anything that used to be a full stock dump (kept out of the repo).
string[] skipExact = new[]
{
    "gml_GlobalScript_ai_general",
    "gml_Object_obj_mainmenu_Draw_0",
    "gml_Object_obj_mainmenu_Step_0",
    "gml_Object_obj_mainmenu_Mouse_56",
    "gml_Object_obj_victory_Alarm_3",
    "gml_Object_obj_battlestations_Alarm_0",
    "gml_Object_obj_battlestations_Alarm_1"
};

string[] dirFiles = Directory.GetFiles(importFolder, "*.gml")
    .Where(f => !skipExact.Contains(Path.GetFileNameWithoutExtension(f)))
    .OrderBy(f => f)
    .ToArray();

if (dirFiles.Length == 0)
    throw new Exception("No .gml files in " + importFolder);

ScriptMessage("Importing " + dirFiles.Length + " original GML files from " + importFolder);

SetProgressBar(null, "Files", 0, dirFiles.Length);
StartProgressBarUpdater();

await Task.Run(() =>
{
    UndertaleModLib.Compiler.CodeImportGroup importGroup = new(Data)
    {
        AutoCreateAssets = true,
        ThrowOnNoOpFindReplace = true,
        MainThreadAction = MainThreadAction
    };

    foreach (string file in dirFiles)
    {
        IncrementProgress();
        string code = File.ReadAllText(file);
        string codeName = Path.GetFileNameWithoutExtension(file);
        importGroup.QueueReplace(codeName, code);
    }

    // --- Surgical patches to stock code (our deltas only) ---

    // Main menu: F10 / Ctrl+Alt+B designer, F11 active mod
    importGroup.QueueAppend("gml_Object_obj_mainmenu_Step_0", @"
if (keyboard_check_pressed(121) || (keyboard_check(17) && keyboard_check(18) && keyboard_check_pressed(66)))
    scr_battle_designer_enter()
if keyboard_check_pressed(122)
    scr_episode_enter(scr_mod_active_id())
");

    // Main menu: click boxes for designer + mod demo (prepended before stock buttons)
    importGroup.QueueFindReplace("gml_Object_obj_mainmenu_Mouse_56",
@"for (var ii = 0; ii < 4; ii += 1)
{
    if (chkbutton(727 + (268 * ii), 954, 968 + (268 * ii), 1004))",
@"if (chkbutton(16, 16, 560, 100))
{
    if (!instance_exists(obj_menu))
    {
        if (!instance_exists(obj_options))
        {
            if (!instance_exists(obj_quitwarning))
            {
                audio_play_sound(sou_beep2, 1, false);
                scr_battle_designer_enter();
                return;
            }
        }
    }
}
if (chkbutton(16, 116, 560, 200))
{
    if (!instance_exists(obj_menu))
    {
        if (!instance_exists(obj_options))
        {
            if (!instance_exists(obj_quitwarning))
            {
                audio_play_sound(sou_beep2, 1, false);
                scr_episode_enter(scr_mod_active_id());
                return;
            }
        }
    }
}
for (var ii = 0; ii < 4; ii += 1)
{
    if (chkbutton(727 + (268 * ii), 954, 968 + (268 * ii), 1004))");

    // Version badge: mark patched build
    importGroup.QueueFindReplace("gml_Object_obj_mainmenu_Draw_0",
        @"draw_text_transformed_color(1900, 1050, ""V "" + string(global.version_num), 0.5, 0.5, 0, c_white, c_white, c_white, c_white, 1);",
        @"draw_text_transformed_color(1900, 1050, ((""V "" + string(global.version_num)) + "" +BD""), 0.5, 0.5, 0, c_yellow, c_yellow, c_yellow, c_yellow, 1);");
    importGroup.QueueFindReplace("gml_Object_obj_mainmenu_Draw_0",
        @"draw_text_transformed_color(1900, 1050, ""V "" + string(global.version_num) + "" Debug"", 0.5, 0.5, 0, c_white, c_white, c_white, c_white, 1);",
        @"draw_text_transformed_color(1900, 1050, ((""V "" + string(global.version_num)) + "" +BD Debug""), 0.5, 0.5, 0, c_yellow, c_yellow, c_yellow, c_yellow, 1);");

    // Victory: resume mod story instead of nextroom when in victory phase
    importGroup.QueueFindReplace("gml_Object_obj_victory_Alarm_3",
@"    global.creds += round(((bounty_reward - repair_costs) + bonus) - penalty);
    with (obj_battle_controller)
    {
        room_goto(nextroom);
    }",
@"    global.creds += round(((bounty_reward - repair_costs) + bonus) - penalty);
    scr_episode_ensure_globals();
    if (global.mod_episode_phase == ""victory"")
    {
        instance_destroy();
        scr_episode_begin_outro();
        return;
    }
    with (obj_battle_controller)
    {
        room_goto(nextroom);
    }");

    // Battlestations: hand off into mod battle after prep menu
    importGroup.QueueFindReplace("gml_Object_obj_battlestations_Alarm_0",
        "room_goto(gotoroom);",
@"scr_episode_ensure_globals();
if (global.mod_episode_phase == ""prep"")
{
    global.loading = false;
    global.loadscreen = """";
    global.mod_episode_phase = ""battle"";
    global.design_mode = false;
    scr_episode_begin_battle();
    instance_destroy();
    return;
}
room_goto(gotoroom);");

    importGroup.QueueFindReplace("gml_Object_obj_battlestations_Alarm_1",
        "obj_research.visible = true;",
@"scr_episode_ensure_globals();
if (global.mod_episode_phase == ""prep"")
    scr_episode_lock_ui_camera();
obj_research.visible = true;");

    // AI harden: skip destroyed entries in enemy_units list
    importGroup.QueueFindReplace("gml_GlobalScript_ai_general",
@"                        var chk_en = ds_list_find_value(obj_camera.enemy_units, dd);
                        if (chk_en.en < chk_en.maxen)",
@"                        var chk_en = ds_list_find_value(obj_camera.enemy_units, dd);
                        if (!instance_exists(chk_en))
                        {
                        }
                        else if (chk_en.en < chk_en.maxen)");

    SetProgressBar(null, "Performing final import...", dirFiles.Length, dirFiles.Length);
    importGroup.Import();
});

await StopProgressBarUpdater();
HideProgressBar();

bool hasBattleTest = Data.Rooms.ByName("battletest") != null;
bool hasObj = Data.GameObjects.ByName("obj_battle_test") != null;
var mm = GetDecompiledText(Data.Code.ByName("gml_Object_obj_mainmenu_Step_0"));
ScriptMessage("Apply complete. Room battletest=" + hasBattleTest + ", obj_battle_test=" + hasObj
    + ", designer_hotkey=" + mm.Contains("scr_battle_designer_enter")
    + ", mod_hotkey=" + mm.Contains("scr_mod_active_id"));
