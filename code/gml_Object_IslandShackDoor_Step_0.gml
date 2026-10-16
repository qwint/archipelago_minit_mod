if (place_meeting(x, y + 2, 0))
{
    if (UberCont.item_got[1] == 1 || UberCont.item_got[13] == 1 || UberCont.item_got[15] == 1)
    {
        has_sword = 1;
    }
    else
    {
        has_sword = 0;
    }
    if (UberCont.item_got[4] == 1 || (UberCont.item_got[12] == 1 && has_sword && UberCont.item_got[2] == 1))
    {
        snd_play(670);
        snd_play(63);
        UberCont.quest_islandhousedoor = 1;
        with (42)
        {
            visible = 1;
        }
        instance_destroy();
    }
    else if (Player.vspeed < 0 && lockedsound == 0)
    {
        snd_play(669);
        lockedsound = 1;
    }
}
if (instance_exists(0))
{
    if (Player.speed == 0 && !audio_is_playing(669))
    {
        lockedsound = 0;
    }
}
