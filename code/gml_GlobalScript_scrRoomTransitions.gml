function scrRoomTransitions()
{
    if (UberCont.entranceRandomized == "randomized")
    {
        if (x > room_width)
        {
            ER_EntranceThrough(Player.y, "east");
        }
        if (x < 0)
        {
            ER_EntranceThrough(Player.y, "west");
        }
        if (y > room_height)
        {
            ER_EntranceThrough(Player.x, "south");
        }
        if (y < 0)
        {
            ER_EntranceThrough(Player.x, "north");
        }
    }
    else
    {
        if (x > room_width)
        {
            if (instance_exists(398))
            {
                audio_stop_all();
                game_restart();
                exit;
            }
            x -= (room_width - 8);
            with (Shark)
            {
                x -= (room_width - 8);
            }
            with (SwordThrow)
            {
                x -= (room_width - 8);
            }
            GameCont.mapx += 1;
            scrGotoRoom();
        }
        if (x < 0)
        {
            x += (room_width - 8);
            with (Shark)
            {
                x += (room_width - 8);
            }
            with (SwordThrow)
            {
                x += (room_width - 8);
            }
            GameCont.mapx -= 1;
            scrGotoRoom();
        }
        if (y > room_height)
        {
            y -= (room_height - 8);
            with (Shark)
            {
                y -= (room_height - 8);
            }
            with (SwordThrow)
            {
                y -= (room_height - 8);
            }
            with (BoatThirstyPlayer)
            {
                y -= (room_height - 8);
            }
            GameCont.mapy += 1;
            scrGotoRoom();
        }
        if (y < 0)
        {
            y += (room_height - 8);
            with (Shark)
            {
                y += (room_height - 8);
            }
            with (SwordThrow)
            {
                y += (room_height - 8);
            }
            GameCont.mapy -= 1;
            scrGotoRoom();
        }
    }
}
