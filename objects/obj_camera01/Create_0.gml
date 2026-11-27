camera_width = 640;
camera_height = 360;
follow = obj_player;
x_target = x;
y_target = y;
// Where the camera glides to: on the follow target, kept inside the flashback side that target is on.
aim_at_follow = function() {
    var _split = global.cfg.flashback_offset_y;
    var _on_street = follow.y >= _split;
    var _top = _on_street ? _split : 0;
    var _bottom = _on_street ? room_height : min(_split, room_height);
    x_target = clamp(follow.x, camera_width * 0.5, room_width - camera_width * 0.5);
    y_target = clamp(follow.y, _top + camera_height * 0.5, _bottom - camera_height * 0.5);
};
// Camera cut: call after moving the player instantly (respawn, elevator, arrival) to frame it this frame.
cut_to_follow = function() {
    if (follow == noone) return;
    aim_at_follow();
    x = x_target;
    y = y_target;
    camera_set_view_pos(view_camera[0], x - camera_width * 0.5, y - camera_height * 0.5);
};
// Debug overlay (F1): a second view renders the other flashback side into a surface drawn over the screen.
overlay_camera = -1;
overlay_surface = -1;
