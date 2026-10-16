if (UberCont.heart_sent[6] == 0 && !instance_exists(HealthUp))
{
    snd_play(668);
    with (instance_create(x - 50, y - 50, HealthUp))
    {
        num = 6;
    }
}
