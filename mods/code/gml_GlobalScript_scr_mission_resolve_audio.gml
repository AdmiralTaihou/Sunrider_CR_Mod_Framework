function scr_mission_resolve_audio(argument0) //gml_Script_scr_mission_resolve_audio
{
    var raw = string(argument0)
    if (raw == "" || raw == "-1000")
        return -1000;
    if (string_digits(raw) == raw)
        return real(raw);
    var idx = asset_get_index(raw)
    if (idx != -1)
        return idx;
    return -1000;
}
