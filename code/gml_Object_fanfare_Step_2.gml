with (455)
{
    x = xprevious;
    y = yprevious;
}
with (0)
{
    spr = spr_attack;
    anm = 1;
    step = 0;
    speed = 0;
    can_shoot = 0;
    charge = 0;
    x = other.x + 8;
    y = other.y + 24;
}
if (ready == 1 && key_release(UberCont.key_attk))
{
    scrBlackFade();
    instance_destroy();
    with (0)
    {
        can_shoot = 1;
    }
    GameCont.shake += 4;
    with (197)
    {
        instance_destroy();
    }
    if (!instance_exists(424))
    {
        scrMusicContinueFade(1000);
    }
    snd_play(706);
}
