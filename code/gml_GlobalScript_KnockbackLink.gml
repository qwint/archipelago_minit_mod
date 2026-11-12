function KnockbackLink(angle, distance)
{
    var _xx = lengthdir_x(distance, angle);
    var _yy = lengthdir_y(distance, angle);
    sendHttp("Knockback", -1 * _xx * 10, -1 * _yy * 10)
}

function KnockbackPlayer(_xx, _yy)
{
    with (Player)
    {
        Player.hurt = 60
        motion_set(point_direction(0, 0, _xx, _yy), point_distance(0, 0, _xx, _yy) / 10);
    }
}
