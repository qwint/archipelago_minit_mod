if (code != -1)
{
    codes = apTranslate(string(code));
    switch (codes[0])
    {
        case 1:
            UberCont.hpups += 1;
            if (instance_exists(0))
            {
                Player.maxhealth += 1;
                Player.my_health += 1;
            }
            break;
        case 2:
            UberCont.coins += 1;
            UberCont.showcoin = 480;
            break;
        case 5:
            UberCont.tents += 1;
            break;
        default:
            break;
    }
    if (codes[0] == -1)
    {
        if (codes[1])
        {
            UberCont.swordsF += 1;
            count = UberCont.swordsF;
        }
        else
        {
            UberCont.swordsR += 1;
            count = UberCont.swordsR;
        }
        apProgSwords(count, codes[1]);
    }
    else if (codes[1] != -1)
    {
        apReceiveItem(codes[0], codes[1]);
    }
}
GameCont.endstop = 0;
