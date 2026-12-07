// obj_player is recreated every room; only size the window once so player resizes survive room changes.
if (!variable_global_exists("window_sized")) { window_set_size(1280, 720); global.window_sized = true; }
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
interaction_target = noone;  // what J would act on this frame; the target draws its own outline
inspecting_target = noone;  // read only while state == "inspecting"; obj_inspectable draws the close-up

move_sound_id = -1;
drag_pull_sound_id = -1;
current_move_sound = noone;

previous_grounded = true;



set_character_skin = function(is_battlefield)
{
	if (is_battlefield)
	{
		anim_Idle = anim_battlefield_Idle
		anim_Jump = anim_battlefield_Jump
		anim_Pull = anim_battlefield_Pull
		anim_Push = anim_battlefield_Pull
		anim_Run = anim_battlefield_Run
	}
	else
	{
		anim_Idle = anim_street_Idle
		anim_Jump = anim_street_Jump
		anim_Pull = anim_street_Push
		anim_Push = anim_street_Push
		anim_Run = anim_street_Run
	}
};

set_character_skin(true);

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
black_fade = function(_fade_out, _black_hold, _fade_in, _on_black, _death_report = false) {
    if (state == "dying") return;
    state = "dying";
    knockback_hori_speed = 0;
    dragging_target = noone;
    pushing_target = noone;
    var _fade = instance_create_depth(0, 0, -15000, obj_room_fade, {
        target_room: noone, fade_out: _fade_out, black_hold: _black_hold, fade_in: _fade_in,
        on_black: _on_black, on_done: respawn_finish });
    _fade.show_death_report = _death_report;
};
// Hazards call this every frame they touch the player; only the first call of a death counts.
death_sound_id = -1;
respawn = function(_sound = choose(snd_hurt_grunt_01, snd_hurt_grunt_02)) {
    if (state == "dying") return;
    death_sound_id = audio_play_sound(_sound, 80, false);
    black_fade(global.cfg.respawn_fade_out, global.cfg.respawn_black_hold,
        global.cfg.respawn_fade_in, respawn_at_checkpoint, true);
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
    with (obj_camera01) cut_to_follow();
};
// Runs at full black: releases the grab and resets pushables and tripwires to the last checkpoint passed; the story state is kept.
respawn_at_checkpoint = function() {
    x = checkpoint_x;
    y = checkpoint_y;
	for (var _lift = 0; _lift < 48 && place_meeting(x, y, obj_solid); _lift++) y -= 1;
    with (obj_camera01) cut_to_follow();
    vert_speed = 0;
    knockback_hori_speed = 0;
    dragging_target = noone;
    pushing_target = noone;
    instance_activate_object(obj_deadman_interactable);
    with (obj_deadman_interactable) { x = xstart; y = ystart; vert_speed = 0; }
    with (obj_box_interactable) { x = xstart; y = ystart; vert_speed = 0; }
    with (obj_tripwire) { armed = true; visible = true; }
    with (obj_flashback_point) used = checkpoint_used;
    // The water sound runs 48 s; fade the death sound out with the fade-in, respawn_finish stops it.
    audio_sound_gain(death_sound_id, 0, global.cfg.respawn_fade_in * 1000);
};

// The strip in front of the player where a grab can start; _target is an object or an instance.
grab_probe = function(_target) {
    var _probe_x2 = x + facing * 10;
    return collision_rectangle(min(x, _probe_x2), bbox_top + 4, max(x, _probe_x2), bbox_bottom - 4, _target, false, true);
};
// A pushable's pair counts only when both name each other in `linked` (checked at Room Start).
flashback_pair = function(_inst) {
    var _pair = _inst.linked;
    return instance_exists(_pair) && _pair.linked == _inst.id ? _pair : noone;
};
// Same spot on the other side; a held object hands the grab to its pair if the pair is within reach.
flashback = function() {
    var _offset = global.cfg.flashback_offset_y;
    var _grounded = place_meeting(x, y + 1, obj_solid);
	if(y <= global.cfg.flashback_offset_y)
	{
		if (!audio_is_playing(snd_flashback_returnStreet))
		{
			audio_play_sound(snd_flashback_returnStreet, 80, false)
		}
	}
	else if (!audio_is_playing(snd_flashback_toBattlefield))
	{
		audio_play_sound(snd_flashback_toBattlefield, 80, false)
	}
    y += y < _offset ? _offset : -_offset;
    // The two sides' floors can differ slightly; lift the player out of a wall it lands in.
    // shortcut: gives up after 48 px and leaves the player stuck, raise it if a level needs more.
    for (var _lift = 0; _lift < 48 && place_meeting(x, y, obj_solid); _lift++) y -= 1;
    // A grounded player lands on a lower floor too instead of falling to it; a jump keeps its height.
    if (_grounded) {
        var _drop = 0;
        while (_drop < 48 && !place_meeting(x, y + _drop + 1, obj_solid)) _drop++;
        if (_drop < 48) y += _drop;
    }
    var _held = state == "dragging" ? dragging_target : (state == "pushing" ? pushing_target : noone);
    if (!instance_exists(_held)) return;
    var _pair = flashback_pair(_held);
    if (_pair == noone || grab_probe(_pair) == noone) {
        state = "idle";
        dragging_target = noone;
        pushing_target = noone;
    }
    else if (state == "dragging") dragging_target = _pair;
    else pushing_target = _pair;
};
// The flashback point the player stood in last frame; only entering one triggers it.
flashback_point_inside = noone;
// A story control lock taken during the fade is kept.
respawn_finish = function() {
    if (state == "dying") state = "idle";
    if (death_sound_id != -1) audio_stop_sound(death_sound_id);
    death_sound_id = -1;
};
