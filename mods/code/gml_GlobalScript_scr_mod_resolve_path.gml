function scr_mod_resolve_path(argument0) //gml_Script_scr_mod_resolve_path
{
    var rel = scr_mission_str_trim(string(argument0))
    rel = string_replace_all(rel, "/", "\\")
    if (rel == "")
        return ""
    if (string_pos(":", rel) > 0)
        return rel
    if (string_copy(rel, 1, 5) == "Mods\\")
        return (working_directory + rel)
    return (global.mod_episode_root + rel)
}
