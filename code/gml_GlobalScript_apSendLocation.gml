function apSendLocation(type, item="-1")
{
    global.checkedLocations = ds_list_create();
    if (item != "-1")
    {
        apLocation = apRevTranslate(type, item);
        switch (type)
        {
            case 0:
                UberCont.item_sent[item] = 1;
                break;
            case 2:
                UberCont.coin_sent[item] = 1;
                break;
            case 1:
                UberCont.heart_sent[item] = 1;
                break;
            case 5:
                UberCont.tentacle_sent[item] = 1;
                break;
        }
    }
    else
    {
        apLocation = apRevTranslate(type);
    }
    ds_list_add(global.checkedLocations, apLocation);
    ap_show_debug_message("checkedLocations: " + string(global.checkedLocations));
    sendHttp("Location", global.checkedLocations);
}
