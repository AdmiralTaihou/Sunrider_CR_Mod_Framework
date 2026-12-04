function scr_battle_palette_page_count() //gml_Script_scr_battle_palette_page_count
{
    var n = ds_list_size(palette_names)
    if (n <= 0)
        return 1
    return ceil((n * 1.0) / palette_page_size)
}
