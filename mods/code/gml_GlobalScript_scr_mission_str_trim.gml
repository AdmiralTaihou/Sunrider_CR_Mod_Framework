function scr_mission_str_trim(argument0) //gml_Script_scr_mission_str_trim
{
    var s = string(argument0)
    while (string_length(s) > 0 && (string_char_at(s, 1) == " " || string_char_at(s, 1) == "\t"))
        s = string_delete(s, 1, 1)
    while (string_length(s) > 0 && (string_char_at(s, string_length(s)) == " " || string_char_at(s, string_length(s)) == "\t"))
        s = string_delete(s, string_length(s), 1)
    return s;
}
