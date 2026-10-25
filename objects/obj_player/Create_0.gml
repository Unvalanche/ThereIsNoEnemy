window_set_size(1280, 720)

healthy = 1;

walk_speed = 2;       
running_speed = 3;    
jump_power = 4;       
death_coldown = game_get_speed(gamespeed_fps) * 3

hori_speed = 0;           
vert_speed = 0;           
knockback_hori_speed = 0; 

state = "idle";       
facing = 1;           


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
// Respawn releases the grab and resets pushables and tripwires; the story state is kept.
respawn = function() {
    x = checkpoint_x;
    y = checkpoint_y;
    vert_speed = 0;
    knockback_hori_speed = 0;
    state = "idle";
    dragging_target = noone;
    pushing_target = noone;
    with (obj_deadman_interactable) { x = xstart; y = ystart; vert_speed = 0; }
    with (obj_box_interactable) { x = xstart; y = ystart; vert_speed = 0; }
    with (obj_tripwire) { armed = true; visible = true; }
};
