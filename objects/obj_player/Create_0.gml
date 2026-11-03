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
// Death fades to black; the player keeps falling but cannot act or die again until the fade-in ends.
respawn = function() {
    if (state == "dying") return;
    state = "dying";
    knockback_hori_speed = 0;
    dragging_target = noone;
    pushing_target = noone;
    instance_create_depth(0, 0, -15000, obj_room_fade, {
        target_room: noone, fade_out: global.cfg.respawn_fade_out,
        black_hold: global.cfg.respawn_black_hold, fade_in: global.cfg.respawn_fade_in,
        on_black: respawn_at_checkpoint, on_done: respawn_finish });
};
// Runs at full black: releases the grab and resets pushables and tripwires; the story state is kept.
respawn_at_checkpoint = function() {
    x = checkpoint_x;
    y = checkpoint_y;
    vert_speed = 0;
    knockback_hori_speed = 0;
    dragging_target = noone;
    pushing_target = noone;
    with (obj_deadman_interactable) { x = xstart; y = ystart; vert_speed = 0; }
    with (obj_box_interactable) { x = xstart; y = ystart; vert_speed = 0; }
    with (obj_tripwire) { armed = true; visible = true; }
};
// A story control lock taken during the fade is kept.
respawn_finish = function() {
    if (state == "dying") state = "idle";
};
