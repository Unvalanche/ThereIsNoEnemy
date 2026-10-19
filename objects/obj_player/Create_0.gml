window_set_size(1280, 720)
hori_speed = 0
vert_speed = 0
walk_speed = 1
running_speed = 2
jump_power = 2
knockback_hori_speed = 0;
knockback = function(_horizontal_speed, _vertical_speed) {
    knockback_hori_speed = _horizontal_speed;
    hori_speed = _horizontal_speed;
    vert_speed = _vertical_speed;
};

control_enabled = true;
grabbed_corpse = noone;
corpse_in_range = function(_corpse) {
    var _gap = max(0, _corpse.bbox_left - bbox_right, bbox_left - _corpse.bbox_right);
    return _gap <= 8 && abs(bbox_bottom - _corpse.bbox_bottom) <= 8;
};
release_corpse = function() {
    grabbed_corpse = noone;
};
set_control_enabled = function(_enabled) {
    if (!_enabled) release_corpse();
    control_enabled = _enabled;
};

// The room start position is the first checkpoint; leaving the room discards it.
checkpoint_x = x;
checkpoint_y = y;
// Respawn only moves the player; the room and story state are kept.
respawn = function() {
    release_corpse();
    x = checkpoint_x;
    y = checkpoint_y;
    vert_speed = 0;
    knockback_hori_speed = 0;
};
