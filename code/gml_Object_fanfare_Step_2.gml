with (enemy)
{
    x = xprevious;
    y = yprevious;
}
with (Player)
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
    with (Player)
    {
        can_shoot = 1;
    }
    GameCont.shake += 4;
    with (SwordBreakPart)
    {
        instance_destroy();
    }
    if (!instance_exists(EndBoss))
    {
        scrMusicContinueFade(1000);
    }
    snd_play(706);
}
