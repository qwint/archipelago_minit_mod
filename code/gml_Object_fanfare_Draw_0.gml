draw_set_color(c_black);
draw_rectangle(0, 0, room_width, room_height, false);
draw_set_color(c_white);
with (SwordBreakPart)
{
    draw_self();
}
if (intro > 640)
{
    if (ready == 0)
    {
        ang += (20 * (alarm[0] / 120));
    }
    repeat (4)
    {
        ang += 90;
        draw_triangle(x + 8, y + 8, x + 8 + lengthdir_x(700, ang + wide), y + 8 + lengthdir_y(700, ang + wide), x + 8 + lengthdir_x(700, ang - wide), y + 8 + lengthdir_y(700, ang - wide), 0);
    }
}
else
{
    intro += 64;
    draw_sprite_ext(sprWhite10, 0, x + 8, y + 8, intro / 10, intro / 10, 45, c_white, 1);
}
if (ready == 0)
{
    if (wide > 0)
    {
        wide -= 0.6;
    }
    else
    {
        wide = 0;
    }
}
with (ExploSmoke)
{
    draw_self();
}
draw_set_color(c_black);
draw_rectangle(view_xview, view_yview, view_xview + view_wview, view_yview + widescreen, false);
draw_rectangle(view_xview, view_yview + view_hview, view_xview + view_wview, (view_yview + view_hview) - widescreen, false);
with (Player)
{
    event_perform(ev_draw, ev_draw_normal);
}
if (sin(blink) >= 0 && !(ready == 1 && UberCont.plus == 1 && type == 1))
{
    draw_sprite(sprite_index, -1, x, y);
}
if (widescreen == 40)
{
    draw_set_color(c_white);
    draw_set_halign(fa_center);
    draw_set_valign(fa_top);
    if (player == -1)
    {
        draw_text_outline_scaled(view_xview + (view_wview / 2), (view_yview + view_hview) - 32, "You found an AP Item!");
    }
    else if (code != -1)
    {
        draw_text_outline_scaled(view_xview + (view_wview / 2), (view_yview + view_hview) - 32, "You found your " + item);
    }
    else
    {
        draw_text_outline_scaled(view_xview + (view_wview / 2), (view_yview + view_hview) - 32, "You gave " + item + " to " + player);
    }
}
if (widescreen < 40)
{
    widescreen += 4;
}
if (ready == 1)
{
    blink += 0.3;
    draw_set_halign(fa_center);
    myx = view_xview + (view_wview / 2);
    myy = view_yview + view_hview;
    draw_tutorial(myx, myy - 17, scrLine(151), 584, 1);
}
