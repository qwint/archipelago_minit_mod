function apProgSwords()
{
    if (argument0 > 3)
    {
        count = 3;
    }
    else
    {
        count = argument0;
    }
    if (argument1)
    {
        switch (count)
        {
            case 3:
                UberCont.item_got[15] = 1;
                UberCont.item_got[1] = 1;
                apReceiveItem(0, 13);
                break;
            case 2:
                UberCont.item_got[1] = 1;
                apReceiveItem(0, 1);
                break;
            case 1:
                apReceiveItem(0, 15);
                break;
        }
        UberCont.swordsF = count;
    }
    else
    {
        switch (count)
        {
            case 3:
                UberCont.item_got[13] = 1;
                UberCont.item_got[1] = 1;
                apReceiveItem(0, 15);
                break;
            case 2:
                UberCont.item_got[1] = 1;
                apReceiveItem(0, 1);
                break;
            case 1:
                apReceiveItem(0, 13);
                break;
        }
        UberCont.swordsR = count;
    }
}