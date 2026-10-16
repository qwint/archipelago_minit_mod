ap_show_debug_message("start listen event");
var n_id = ds_map_find_value(async_load, "id");
if (n_id == server_socket)
{
    ap_show_debug_message("socket even found");
    var t = ds_map_find_value(async_load, "type");
    socketlist = ds_list_create();
    if (t == 1)
    {
        ap_show_debug_message("connection message found");
        var sock = ds_map_find_value(async_load, "socket");
        ds_list_add(socketlist, sock);
    }
    if (t == 3)
    {
        ap_show_debug_message("data message found");
        var t_buffer = ds_map_find_value(async_load, "buffer");
        var cmd_type = buffer_read(t_buffer, 11);
        show_message(cmd_type);
    }
}
