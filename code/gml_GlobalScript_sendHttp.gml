function sendHttp()
{
    if (instance_exists(UberCont))
    {
        soc = UberCont.socket_id;
        ap_show_debug_message("socket id: " + string(soc));
        var myString = "";
        switch (argument0)
        {
            case "Item":
                ap_show_debug_message("Items requested");
                myString = "{\"type\": \"items\"}"
                break;
            case "Location":
                ap_show_debug_message("Location found!");
                if (argument1 != undefined)
                {
                    items = string(ds_list_find_value(argument1, 0));
                    size = ds_list_size(argument1);
                    for (var i = 1; i < size; i++)
                    {
                        items = "," + string(ds_list_find_value(argument1, i));
                    }
                    myString = "{\"type\": \"locations\", \"locations\":[" + items + "]}";
                    ap_show_debug_message("sending " + myString);
                }
                else
                {
                    ap_show_debug_message("no items were passed in to send!");
                }
                break;
            case "Goal":
                ap_show_debug_message("Goal complete!");
                myString = "{\"type\": \"goal\", \"goal\": \"" + argument1 + "\"}";
                break;
            case "Death":
                if (UberCont.deathlink)
                {
                    ap_show_debug_message("Death logged");
                    myString = "{\"type\": \"death\"}";
                }
                break;
            case "ErConnections":
                if (UberCont.deathlink)
                {
                    ap_show_debug_message("Gathering ER connections");
                    myString = "{\"type\": \"er_connections\"}";
                }
                break;
            case "Knockback":
                ap_show_debug_message("Knocking back");
                myString = "{\"type\": \"knockback\", \"x\":" + string(argument1) + ", \"y\":" + string(argument2)+ "}";
                break;
            default:
                break;
        }

        if (myString != "")
        {
            buff = buffer_create(10240, buffer_fixed, 1);  // arbitrary buffer size
            buffer_seek(buff, buffer_seek_start, 0);
            buffer_write(buff, buffer_string, myString);

            buffer_seek(buff, buffer_seek_start, 0);
            network_send_raw(soc, buff, string_length(myString));

//            buffer_delete(buff);
        }
    }
}
