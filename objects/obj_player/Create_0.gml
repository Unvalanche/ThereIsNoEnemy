window_set_size(1280, 720)
var _D_coldown = global.cfg.player_death_coldown;
walk_speed = global.cfg.player_walk_speed;       
running_speed = global.cfg.player_running_speed;    
jump_power = global.cfg.player_jump_power;       
death_coldown =  game_get_speed(gamespeed_fps) *  _D_coldown;

hori_speed = 0;           
vert_speed = global.cfg.player_vert_speed;           
knockback_hori_speed = 0; 

state = "idle";       
facing = 1;
grounded = false;

coyote_timer = 0;
coyote_frame = global.cfg.player_coyote_frame;

jump_buffer_timer = 0;
jump_buffer_frame = global.cfg.player_jump_buffer_frame;


dragging_target = noone; 
pushing_target = noone;  

knockback = function(_horizontal_speed, _vertical_speed) {
    knockback_hori_speed = _horizontal_speed;
    hori_speed = _horizontal_speed;
    vert_speed = _vertical_speed;
};

// Story control lock: entering releases the current grab; unlocking always returns to idle.
set_control_enabled = function(_enabled) {
    if (!_enabled)
    {
        state = "control_locked";
        dragging_target = noone;
        pushing_target = noone;
    }
    else if (state == "control_locked")
    {
        state = "idle";
    }
};

// The room start position is the first checkpoint; leaving the room discards it.
checkpoint_x = x;
checkpoint_y = y;
// Death and the elevator share this black fade: the player keeps falling but cannot act, die,
// take checkpoints or story triggers until the fade-in ends.
black_fade = function(_fade_out, _black_hold, _fade_in, _on_black) {
    if (state == "dying") return;
    state = "dying";
    knockback_hori_speed = 0;
    dragging_target = noone;
    pushing_target = noone;
    instance_create_depth(0, 0, -15000, obj_room_fade, {
        target_room: noone, fade_out: _fade_out, black_hold: _black_hold, fade_in: _fade_in,
        on_black: _on_black, on_done: respawn_finish });
};
respawn = function() {
    black_fade(global.cfg.respawn_fade_out, global.cfg.respawn_black_hold,
        global.cfg.respawn_fade_in, respawn_at_checkpoint);
};
elevator_target = noone;
ride_elevator = function(_target) {
    if (!instance_exists(_target) || _target.object_index != obj_elevator) {
        show_error("obj_elevator: target must be another obj_elevator in this Room", true);
        return;
    }
    elevator_target = _target;
    black_fade(global.cfg.elevator_fade_out, global.cfg.elevator_black_hold,
        global.cfg.elevator_fade_in, elevator_arrive);
};
// Arriving inside the target does not ride it; the player must leave it first.
elevator_arrive = function() {
    x = elevator_target.x;
    y = elevator_target.y;
    vert_speed = 0;
    elevator_target.armed = false;
};
// Runs at full black: releases the grab and resets pushables and tripwires; the story state is kept.
respawn_at_checkpoint = function() {
    x = checkpoint_x;
    y = checkpoint_y;
    vert_speed = 0;
    knockback_hori_speed = 0;
    dragging_target = noone;
    pushing_target = noone;
    instance_activate_object(obj_deadman_interactable);
    with (obj_deadman_interactable) { x = xstart; y = ystart; vert_speed = 0; }
    with (obj_box_interactable_small) { x = xstart; y = ystart; vert_speed = 0; }
    with (obj_tripwire) { armed = true; visible = true; }
};
// A story control lock taken during the fade is kept.
respawn_finish = function() {
    if (state == "dying") state = "idle";
};
