
if (follow != noone)
{
    // Stay inside the side the player is on; cut straight there when the player changes side.
    var _split = global.cfg.flashback_offset_y;
    var _on_street = follow.y >= _split;
    var _top = _on_street ? _split : 0;
    var _bottom = _on_street ? room_height : min(_split, room_height);
    x_target = clamp(follow.x, camera_width * 0.5, room_width - camera_width * 0.5);
    y_target = clamp(follow.y, _top + camera_height * 0.5, _bottom - camera_height * 0.5);
    if ((y >= _split) != _on_street) { x = x_target; y = y_target; }
}

x += (x_target-x)/25;
y += (y_target-y)/25;

camera_set_view_pos(view_camera[0], x-(camera_width*0.5), y-(camera_height*0.5));

 	