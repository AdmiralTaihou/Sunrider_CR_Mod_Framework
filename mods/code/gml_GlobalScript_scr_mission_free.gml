function scr_mission_free(argument0) //gml_Script_scr_mission_free
{
    var data = argument0
    if (!ds_exists(data, 1))
        return;
    var units = ds_map_find_value(data, "units")
    if (ds_exists(units, 2))
    {
        var n = ds_list_size(units)
        for (var i = 0; i < n; i++)
        {
            var u = ds_list_find_value(units, i)
            if (ds_exists(u, 1))
                ds_map_destroy(u)
        }
        ds_list_destroy(units)
    }
    ds_map_destroy(data)
    return;
}
