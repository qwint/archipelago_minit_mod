event_inherited();
if (my_health <= 0)
{
    snd_play(29);
    UberCont.showtent = 480;
    apSendLocation(type, num);
}
