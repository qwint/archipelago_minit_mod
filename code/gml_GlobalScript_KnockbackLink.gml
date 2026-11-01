function KnockbackLink(angle, distance)
{
    var _xx = lengthdir_x(distance, angle);
    var _yy = lengthdir_y(distance, angle);
    sendHttp("Knockback", -1 * _xx, -1 * _yy)
}

function KnockbackPlayer(_xx, _yy)
{
    with (Player)
    {
        Player.hurt = 60
        motion_set(point_direction(0, 0, _xx, _yy), distance_to_point(0, 0, _xx, _yy) * 5);
    }
}
