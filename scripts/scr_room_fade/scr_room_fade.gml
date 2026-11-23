function room_fade_start(_room_name, _fade_out, _black_hold, _fade_in, _x = undefined, _y = undefined) {
    if (_fade_out < 0 || _black_hold < 0 || _fade_in < 0) {
        show_error("room_transition_fade: fade_out, black_hold and fade_in must be non-negative", true);
        return noone;
    }
    if (is_undefined(_x) != is_undefined(_y)
        || (!is_undefined(_x) && (!is_numeric(_x) || !is_numeric(_y)))) {
        show_error("room_transition_fade: arrival needs both x and y as numbers", true);
        return noone;
    }
    var _target = asset_get_index(_room_name);
    if (!room_exists(_target)) {
        show_error("room_transition_fade: invalid target Room " + _room_name, true);
        return noone;
    }
    if (instance_exists(obj_room_fade)) {
        show_error("room_transition_fade: a transition already exists", true);
        return noone;
    }
    // Keep the GUI overlay within GameMaker's drawable depth range.
    return instance_create_depth(0, 0, -15000, obj_room_fade, {
        target_room: _target, fade_out: _fade_out,
        black_hold: _black_hold, fade_in: _fade_in, arrive_x: _x, arrive_y: _y });
}
