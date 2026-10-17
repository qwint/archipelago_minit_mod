if (ds_map_find_value(async_load, "id") == global.get)
{
    if (ds_map_find_value(async_load, "status") == 0)
    {
        r_str = ds_map_find_value(async_load, "result");
        if (string_pos("Items", r_str) > 0)
        {
            decode = json_decode(r_str);
            ap_show_debug_message(string(r_str));
            coins = ds_map_find_value(decode, "Coins");
            if (UberCont.coins != coins)
            {
                UberCont.coins = coins;
                UberCont.showcoin = 480;
            }
            hearts = ds_map_find_value(decode, "Hearts");
            UberCont.hpups = hearts;
            if (instance_exists(0))
            {
                Player.maxhealth = hearts + 2;
                Player.my_health = hearts + 2;
            }
            tentacles = ds_map_find_value(decode, "Tentacles");
            UberCont.tents = tentacles;
            if (string_pos("swordsF", r_str) > 0)
            {
                swordsF = ds_map_find_value(decode, "swordsF");
                apProgSwords(swordsF, 1);
            }
            if (string_pos("swordsR", r_str) > 0)
            {
                swordsR = ds_map_find_value(decode, "swordsR");
                apProgSwords(swordsR, 0);
            }
            items = ds_map_find_value(decode, "Items");
            size = ds_list_size(items);
            for (var i = 0; i < size; i++)
            {
                code = apTranslate(string(ds_list_find_value(items, i)));
                if (code[0] == 0)
                {
                    if (!UberCont.item_got[code[1]])
                    {
                        apReceiveItem(code[0], code[1]);
                    }
                }
                else if (code[1] != -1)
                {
                    apReceiveItem(code[0], code[1]);
                    ap_show_debug_message("unknown item code recieved");
                }
            }
            ds_map_destroy(decode);
            ds_list_destroy(items);
        }
    }
    else
    {
        r_str = "null";
    }
}
if (ds_map_find_value(async_load, "id") == global.post)
{
    if (ds_map_find_value(async_load, "status") == 0)
    {
        r_str = ds_map_find_value(async_load, "result");
        if (string_pos("Player", r_str) > 0)
        {
            decode = json_decode(r_str);
            ap_show_debug_message(string(r_str));
            player = ds_map_find_value(decode, "Player");
            item = ds_map_find_value(decode, "Item");
            if (string_pos("Code", r_str) > 0)
            {
                code = ds_map_find_value(decode, "Code");
                with (instance_create_depth(Player.x - 8, Player.y - 24, -1101, fanfare))
                {
                    player = other.player;
                    item = other.item;
                    code = other.code;
                    send = 1;
                }
            }
            else
            {
                with (instance_create_depth(Player.x - 8, Player.y - 24, -1101, fanfare))
                {
                    player = other.player;
                    item = other.item;
                    code = -1;
                    send = -1;
                }
            }
        }
        else if (string_pos("Location", r_str) > 0)
        {
            with (instance_create_depth(Player.x - 8, Player.y - 24, -1101, fanfare))
            {
                player = -1;
                item = -1;
                code = -1;
                send = -1;
            }
        }
    }
    else
    {
        r_str = "null";
    }
}
if (ds_map_find_value(async_load, "id") == global.get5)
{
    if (ds_map_find_value(async_load, "status") == 0)
    {
        UberCont.deathPolling = 0;
        r_str = ds_map_find_value(async_load, "result");
        if (string_pos("deathlink disabled", r_str) > 0)
        {
            UberCont.deathlink = 0;
        }
        else if (string_pos("Deathlink", r_str) > 0)
        {
            decode = json_decode(r_str);
            death = ds_map_find_value(decode, "Deathlink");
            if (death == 1)
            {
                ap_show_debug_message("deathlink triggered");
                if (instance_exists(0))
                {
                    Player.deathlinked = 1;
                    Player.my_health = 0;
                    global.get5 = -1;
                }
            }
            else if (death == 0)
            {
                ap_show_debug_message("deathlink found: " + string(r_str));
                sendHttp("Deathpoll");
            }
        }
    }
    else
    {
        r_str = "null";
    }
}
if (ds_map_find_value(async_load, "id") == global.get6)
{
    if (ds_map_find_value(async_load, "status") == 0)
    {
        r_str = ds_map_find_value(async_load, "result");
        if (string_pos("ER Disabled", r_str) > 0)
        {
            UberCont.entranceRandomized = "not randomized";
            ap_show_debug_message("entrances not randomized");
        }
        else if (string_pos("Entrances", r_str) > 0)
        {
            decode = json_decode(r_str);
            UberCont.entrances = ds_map_find_value(decode, "Entrances");
            UberCont.entranceRandomized = "randomized";
            ap_show_debug_message("randomized entrances loaded");
        }
    }
    else
    {
        r_str = "null";
    }
}
