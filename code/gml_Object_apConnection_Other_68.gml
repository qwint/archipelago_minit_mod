//handle websocket messages
if (ds_map_find_value(async_load, "id") == UberCont.socket_id)
{
//    if ds_map_find_value(async_load, "type") == network_type_non_blocking_connect
//I think they are saying this is only for the async connect/disconnect attempt?

    buff = ds_map_find_value(async_load, "buffer");
    if (buff > -1)
    {
        size = ds_map_find_value(async_load, "size");
        data = json_parse(buffer_read(buff, buffer_string));
        if (!variable_struct_exists(data, "type"))
        {
            ap_show_debug_message("unknown data packet: " + string(data));
            data.type = "unknown";
        }
        if (data.type == "items")
        {
            if (data.Coins != UberCont.coins)
            {
                UberCont.coins = data.Coins;
                UberCont.showcoins = 480;
            }
            UberCont.hpups = data.Hearts;
            if (instance_exists(Player))
            {
                Player.maxhealth = data.Hearts + 2;
                Player.my_health = data.Hearts + 2;
            }
            UberCont.tents = data.Tentacles
            // if exists in data:
            if (variable_struct_exists(data, "swordsF"))
            {
                apProgSwords(data.swordsF, 1);
            }
            if (variable_struct_exists(data, "swordsR"))
            {
                apProgSwords(data.swordsR, 0);
            }
            for (var i = 0; i < array_length(data.Items); i++)
            {
                code = apTranslate(string(data.Items[i]));
                if (code[0] == 0)
                {
                    if (!UberCont.item_got[code[1]])
                    {
                        apReceiveItem(code[0], code[1]);
                    }
                    else if (code[1] != -1)
                    {
                        apReceiveItem(code[0], code[1]);
                        ap_show_debug_message("unknown item code received");
                    }
                }
            }
        }
        if (data.type == "location_response")
        {
            if (variable_struct_exists(data, "Player"))
            {
                if (variable_struct_exists(data, "Code"))
                {
                    with (instance_create_depth(Player.x - 8, Player.y - 24, -1101, fanfare))
                    {
                        player = other.data.Player;
                        item = other.data.Item;
                        code = other.data.Code;
                        send = 1;
                    }
                }
                else
                {
                    with (instance_create_depth(Player.x - 8, Player.y - 24, -1101, fanfare))
                    {
                        player = other.data.Player;
                        item = other.data.Item;
                        code = -1;
                        send = -1;
                    }

                }
            }
            else if (variable_struct_exists(data, "Location"))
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
        if (data.type == "death")
        {
            // assume the client is right to kill us
            // TODO: remove UberCont.deathlink
            // TODO: see if Player.deathlinked is meaningful
            if (instance_exists(Player))
            {
                Player.deathlinked = 1;
                Player.my_health = 0;
            }
        }
        if (data.type == "entrance_connections")
        {
            if (!data.enabled)
            {
                UberCont.entranceRandomized = "not randomize";
            }
            else
            {
                UberCont.entrances = data.Entrances;
                UberCont.entranceRandomized = "randomized";
            }
        }
        if (data.type == "knockback")
        {
            KnockbackPlayer(data.x, data.y)
        }
        // clean up object
        //detete(data);
    }
}
