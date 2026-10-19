vert_speed += 0.1;
hori_speed = 0;
if (grabbed_corpse != noone && !instance_exists(grabbed_corpse)) release_corpse();
if (control_enabled && keyboard_check_pressed(ord("E"))) {
    if (grabbed_corpse != noone) {
        release_corpse();
    } else {
        var _nearest_distance = infinity;
        for (var _i = 0; _i < instance_number(obj_corpse); _i++) {
            var _corpse = instance_find(obj_corpse, _i);
            if (!corpse_in_range(_corpse)) continue;
            var _distance = point_distance((bbox_left + bbox_right) / 2, bbox_bottom,
                (_corpse.bbox_left + _corpse.bbox_right) / 2, _corpse.bbox_bottom);
            if (_distance < _nearest_distance) {
                _nearest_distance = _distance;
                grabbed_corpse = _corpse;
            }
        }
    }
}

if (control_enabled) {
    var _move_speed = grabbed_corpse != noone ? walk_speed * 0.9
        : (keyboard_check(vk_shift) ? running_speed : walk_speed);
    if (keyboard_check(ord("A"))) hori_speed = -_move_speed;
    if (keyboard_check(ord("D"))) hori_speed = _move_speed;
}

// Ground contact must not consume an upward impulse or replace it with a jump.
if vert_speed >= 0 && place_meeting(x, y+1, obj_solid)
{
	vert_speed = 0;
	if control_enabled && grabbed_corpse == noone
        && (keyboard_check_pressed(vk_space) || keyboard_check_pressed(ord("W")))
	{
		vert_speed = -jump_power;
	}
}

// Input remains active while the external horizontal impulse fades out.
hori_speed += knockback_hori_speed;
knockback_hori_speed = sign(knockback_hori_speed) * max(0, abs(knockback_hori_speed) - 0.1);
var _previous_x = x;
move_and_collide(hori_speed, vert_speed, obj_solid)
if (instance_exists(grabbed_corpse)) {
    var _actual_dx = x - _previous_x;
    // Each frame stands alone: blocked motion is discarded, with no vertical correction.
    with (grabbed_corpse) move_and_collide(_actual_dx, 0, obj_solid, 4, 0, 0, -1, 0);
}

if place_meeting(x, y, obj_flag)
{
	room_goto_next()
}

var _checkpoint = instance_place(x, y, obj_checkpoint);
if (_checkpoint != noone && !_checkpoint.activated) {
    _checkpoint.activated = true;
    checkpoint_x = _checkpoint.x;
    checkpoint_y = _checkpoint.y;
}

// Control lock makes the player immune; touching a hazard after unlock still kills.
if (control_enabled && place_meeting(x, y, obj_spike)) respawn();
