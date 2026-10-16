function sendHttp()
{
    var myString = "";
    switch (argument0)
    {
        case "Item":
            ap_show_debug_message("Items requested");
            global.get = http_get(global.serverUrl + "/Items");
            break;
        case "Location":
            ap_show_debug_message("Location found!");
            if (instance_exists("argument1"))
            {
                items = string(ds_list_find_value(argument1, 0));
                size = ds_list_size(argument1);
                for (var i = 1; i < size; i++)
                {
                    items = "," + string(ds_list_find_value(argument1, i));
                }
                ap_show_debug_message("sending " + ("{'Locations':[" + items + "]}"));
                global.post = http_post_string(global.serverUrl + "/Locations", "{'Locations':[" + items + "]}");
            }
            else
            {
                ap_show_debug_message("no items were passed in to send!");
            }
            break;
        case "Datapackage":
            ap_show_debug_message("Datapackage requested");
            global.get2 = http_get(global.serverUrl + "/Datapackage");
            break;
        case "Goal":
            ap_show_debug_message("Goal complete!");
            global.get3 = http_post_string(global.serverUrl + "/Goal", argument1);
            break;
        case "Death":
            if (UberCont.deathlink)
            {
                ap_show_debug_message("Death logged");
                global.get4 = http_post_string(global.serverUrl + "/Death", "");
            }
            break;
        case "Deathpoll":
            if (UberCont.deathlink)
            {
                ap_show_debug_message("Looking for deathlinks");
                UberCont.deathPolling = 1;
                global.get5 = http_get(global.serverUrl + "/Deathpoll");
            }
            break;
        case "ErConnections":
            if (UberCont.deathlink)
            {
                ap_show_debug_message("Gathering ER connections");
                global.get6 = http_get(global.serverUrl + "/ErConnections");
            }
            break;
        default:
            break;
    }
    return myString;
}