function ER_Enter()
{
    var dun = string_copy(argument0, 1, 3);
    switch (dun)
    {
        case "dun":
            GameCont.mapdun = 1;
            GameCont.maphom = 0;
            break;
        case "hom":
            GameCont.mapdun = 0;
            GameCont.maphom = 1;
            break;
        case "rom":
            GameCont.mapdun = 0;
            GameCont.maphom = 0;
            break;
    }
    if (argument0 == "dun10_10" || argument0 == "dun9_6" || argument0 == "dun8_15" || argument0 == "dun14_8" || argument0 == "hom12_7")
    {
        GameCont.mapdun = 1;
        GameCont.maphom = 1;
    }
    coords = string_copy(argument0, 4, string_length(argument0) - 3);
    if (string_char_at(coords, 2) == "_")
    {
        GameCont.mapx = real(string_copy(coords, 1, 1));
        GameCont.mapy = real(string_copy(coords, 3, string_length(argument0) - 2));
    }
    else
    {
        GameCont.mapx = real(string_copy(coords, 1, 2));
        GameCont.mapy = real(string_copy(coords, 4, string_length(argument0) - 3));
    }
    map = asset_get_index(argument0);
    if (room_exists(map))
    {
        room_goto(map);
    }
    else if (GameCont.mapx >= 12)
    {
        GameCont.quest_oasis += 1;
        if (GameCont.quest_oasis > 4 && GameCont.mapx >= 13 && !(GameCont.mapx == 14 && GameCont.mapy < 7))
        {
            GameCont.quest_oasis = -100;
            room_goto(45);
        }
        else
        {
            room_goto(44);
        }
    }
    else
    {
        room_goto(98);
    }
    Player.x = argument1 + 8;
    Player.y = argument2 + 8;
}