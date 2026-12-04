function scr_battle_palette_add(argument0, argument1, argument2) //gml_Script_scr_battle_palette_add
{
    if (asset_get_index(argument0) == -1)
        return 0;
    ds_list_add(palette_names, argument0)
    ds_list_add(palette_factions, argument1)
    ds_list_add(palette_labels, argument2)
    return 1;
}
