window_set_size(1280, 720)

walk_speed = 3;       
running_speed = 5;    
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

control_enabled = true;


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
