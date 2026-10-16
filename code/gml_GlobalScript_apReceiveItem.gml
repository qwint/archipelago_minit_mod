function apReceiveItem()
{
    type = argument0;
    if (variable_instance_exists(id, "argument1"))
    {
        item = argument1;
    }
    if (type == 0)
    {
        if (item != 19)
        {
            UberCont.items += 1;
        }
        UberCont.item_got[item] = 1;
        if (item == 1)
        {
            UberCont.item_got[0] = 1;
        }
        if ((item == 1 || item == 15) && instance_exists(0))
        {
            UberCont.wepsnew = 1;
            if (Player.wep != 1)
            {
                with (instance_create(Player.x - 8, Player.y - 8, weppickup))
                {
                    wep = Player.wep;
                }
            }
            Player.wep = 1;
        }
        if (item == 13 && instance_exists(0))
        {
            UberCont.wepsnew = 1;
            if (Player.wep != 1)
            {
                with (instance_create(Player.x - 8, Player.y - 8, weppickup))
                {
                    wep = Player.wep;
                }
            }
            Player.wep = 1;
        }
        if ((item == 6 || item == 14) && instance_exists(0))
        {
            UberCont.wepsnew = 1;
            if (Player.wep != 2)
            {
                with (instance_create(Player.x - 8, Player.y - 8, weppickup))
                {
                    wep = Player.wep;
                }
            }
            Player.wep = 2;
        }
        if (item == 4)
        {
            with (22)
            {
                instance_destroy();
            }
        }
    }
    if (type == 1)
    {
        UberCont.hpup_got[item] = 1;
        if (UberCont.plus == 0 || item == 4)
        {
            Player.maxhealth += 1;
            Player.my_health += 1;
        }
        UberCont.hpups += 1;
        with (553)
        {
            image_index = 3;
        }
    }
    if (type == 2)
    {
        UberCont.coin_got[item] = 1;
        UberCont.coins += 1;
    }
    if (type == 5)
    {
        UberCont.tent_got[item] = 1;
        UberCont.tents += 1;
    }
}
