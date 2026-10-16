function apSendLocation()
{
    global.checkedLocations = ds_list_create();
    if (instance_exists("argument1"))
    {
        apLocation = apRevTranslate(argument0, argument1);
        switch (argument0)
        {
            case 0:
                UberCont.item_sent[argument1] = 1;
                break;
            case 2:
                UberCont.coin_sent[argument1] = 1;
                break;
            case 1:
                UberCont.heart_sent[argument1] = 1;
                break;
            case 5:
                UberCont.tentacle_sent[argument1] = 1;
                break;
        }
    }
    else
    {
        apLocation = apRevTranslate(argument0);
    }
    ds_list_add(global.checkedLocations, apLocation);
    ap_show_debug_message("checkedLocations: " + string(global.checkedLocations));
    sendHttp("Location", global.checkedLocations);
}