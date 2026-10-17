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
