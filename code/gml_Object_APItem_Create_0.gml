if (num != -1 || item != -1)
{
    switch (type)
    {
        case 0:
            if (UberCont.item_sent[item] == 1)
            {
                instance_destroy();
            }
            break;
        case 2:
            if (UberCont.coin_sent[num] == 1)
            {
                instance_destroy();
            }
            break;
        case 1:
            if (UberCont.heart_sent[num] == 1)
            {
                instance_destroy();
            }
            break;
        case 5:
            if (UberCont.tentacle_sent[num] == 1)
            {
                instance_destroy();
            }
            break;
    }
}

