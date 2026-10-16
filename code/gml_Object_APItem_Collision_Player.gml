instance_destroy();
if (num != -1)
{
    apSendLocation(type, num);
}
else if (item != -1)
{
    if (type == 0 && item == 15 && room == 128)
    {
        instance_create(x, y, EndBoss);
    }
    else
    {
        apSendLocation(type, item);
    }
}
else if (type == 9)
{
    sendHttp("Item");
}
else
{
    apSendLocation(type);
}
