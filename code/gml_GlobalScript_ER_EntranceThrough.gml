function ER_EntranceThrough()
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
    playerCoor = argument0;
    entranceDirection = argument1;
    var listSize;
    if (tileEntrance)
    {
        listSize = ds_list_size(tileEntrance);
    }
    else
    {
        listSize = 0;
    }
    var eMatched = 0;
    for (i = 0; i < listSize; i++)
    {
        var item = ds_map_create();
        item = ds_list_find_value(tileEntrance, i);
        if (ds_map_find_value(item, "direction") == entranceDirection && playerCoor >= ds_map_find_value(item, "baseCoor") && playerCoor <= (ds_map_find_value(item, "baseCoor") + ds_map_find_value(item, "offset")))
        {
            var out = ds_map_create();
            out = ds_map_find_value(item, "out");
            outX = ds_map_find_value(out, "x");
            outY = ds_map_find_value(out, "y");
            if (ds_map_find_value(out, "offDir") == "x")
            {
                offPercent = (playerCoor - ds_map_find_value(item, "baseCoor")) / ds_map_find_value(item, "offset");
                outX += (ds_map_find_value(out, "offNum") * offPercent);
            }
            if (ds_map_find_value(out, "offDir") == "y")
            {
                offPercent = (playerCoor - ds_map_find_value(item, "baseCoor")) / ds_map_find_value(item, "offset");
                outY += (ds_map_find_value(out, "offNum") * offPercent);
            }
            ER_Enter(ds_map_find_value(out, "tile"), outX, outY);
            eMatched = 1;
        }
    }
    if (eMatched == 0)
    {
        switch (entranceDirection)
        {
            case "north":
                y += (room_height - 8);
                with (Shark)
                {
                    y += (room_height - 8);
                }
                with (SwordThrow)
                {
                    y += (room_height - 8);
                }
                GameCont.mapy -= 1;
                scrGotoRoom();
                break;
            case "south":
                y -= (room_height - 8);
                with (Shark)
                {
                    y -= (room_height - 8);
                }
                with (SwordThrow)
                {
                    y -= (room_height - 8);
                }
                with (BoatThirstyPlayer)
                {
                    y -= (room_height - 8);
                }
                GameCont.mapy += 1;
                scrGotoRoom();
                break;
            case "east":
                if (instance_exists(398))
                {
                    audio_stop_all();
                    game_restart();
                    exit;
                }
                x -= (room_width - 8);
                with (Shark)
                {
                    x -= (room_width - 8);
                }
                with (SwordThrow)
                {
                    x -= (room_width - 8);
                }
                GameCont.mapx += 1;
                scrGotoRoom();
                break;
            case "west":
                x += (room_width - 8);
                with (Shark)
                {
                    x += (room_width - 8);
                }
                with (SwordThrow)
                {
                    x += (room_width - 8);
                }
                GameCont.mapx -= 1;
                scrGotoRoom();
                break;
        }
    }
}
