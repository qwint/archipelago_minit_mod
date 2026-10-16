function ER_DoorThrough()
{
    var dun;
    if (GameCont.mapdun == 1 && !(instance_exists(188) && GameCont.maphom == 1) && !(instance_exists(189) && GameCont.maphom == 1))
    {
        var lev = 2;
        dun = "dun";
    }
    else if (GameCont.maphom == 1)
    {
        var lev = 1;
        dun = "hom";
    }
    else
    {
        var lev = 0;
        dun = "rom";
    }
    currentMap = string(dun) + string(GameCont.mapx) + "_" + string(GameCont.mapy);
    tileEntrance = ds_map_find_value(UberCont.entrances, currentMap);
    DoorX = argument0;
    DoorY = argument1;
    var listSize = ds_list_size(tileEntrance);
    for (i = 0; i < listSize; i++)
    {
        var item = ds_map_create();
        item = ds_list_find_value(tileEntrance, i);
        if (ds_map_find_value(item, "direction") == "door" && DoorX == ds_map_find_value(item, "x") && DoorY == ds_map_find_value(item, "y"))
        {
            var out = ds_map_create();
            out = ds_map_find_value(item, "out");
            outX = ds_map_find_value(out, "x");
            outY = ds_map_find_value(out, "y");
            if (ds_map_find_value(out, "offDir") == "x")
            {
                offPercent = (Player.x - ds_map_find_value(item, "x")) / 16;
                outX += (ds_map_find_value(out, "offNum") * offPercent);
            }
            if (ds_map_find_value(out, "offDir") == "y")
            {
                offPercent = (Player.y - ds_map_find_value(item, "y")) / 16;
                outY += (ds_map_find_value(out, "offNum") * offPercent);
            }
            ER_Enter(ds_map_find_value(out, "tile"), outX, outY);
        }
    }
}