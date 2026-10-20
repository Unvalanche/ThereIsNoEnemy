window_set_size(1280, 720)

walk_speed = 2;       
running_speed = 3;    
jump_power = 5;       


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
// Respawn only moves the player; the room and story state are kept.
respawn = function() {
    x = checkpoint_x;
    y = checkpoint_y;
    vert_speed = 0;
    knockback_hori_speed = 0;
};
