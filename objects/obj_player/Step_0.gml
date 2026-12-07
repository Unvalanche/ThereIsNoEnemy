
if (input_pressed(global.keybinds.toggle_debug_log))
{
	show_debug_log(!is_debug_overlay_open());
}

// Positional sounds are heard from the player (see the audio setup in scr_config).
audio_listener_position(x, y, -global.cfg.audio_listener_depth);

// Console typing must not also move or jump the player.
var _input_enabled = !is_keyboard_used_debug_overlay();

// The report can stay open indefinitely, including after a fall into water.
if (state == "dying" && instance_exists(obj_room_fade) && obj_room_fade.phase == "report") exit;

vert_speed += 0.3;
hori_speed = 0;


var _input_vector = 0;
var _speed = input_held(global.keybinds.run) ? running_speed : walk_speed;
// The battlefield side is the upper half of the level; the street side below has no sprint hint.
if (room == BlockOut_BattleFieldNStreet_001 && y < global.cfg.flashback_offset_y) key_hint_show(KeyHint.sprint);
// Same split picks the skin; Hospital and Home use the street skin.
set_character_skin(room == BlockOut_BattleFieldNStreet_001 && y < global.cfg.flashback_offset_y);

if (_input_enabled && input_held(global.keybinds.move_left))
{
	_input_vector = -_speed;
}

if (_input_enabled && input_held(global.keybinds.move_right))
{
	_input_vector = _speed;
}

var _move_dir = sign(_input_vector);

if (_input_enabled && input_pressed(global.keybinds.jump))
{
	jump_buffer_timer = jump_buffer_frame;
	
}
else
{
	jump_buffer_timer = max(0, jump_buffer_timer - 1)
}



interaction_target = noone;
switch (state)
{
	case "idle":
		hori_speed = _input_vector;
		if (_input_vector != 0)
		{
			facing = sign(_input_vector);
			image_xscale = facing;
		}
		
		if (hori_speed == 0)
		{
			sprite_index = anim_Idle;
			image_index = 0;
		}
		else
		{
			sprite_index = anim_Run;
			image_speed = 0.5;
		}
	
		if (jump_buffer_timer > 0 && coyote_timer > 0)
		{
				vert_speed = -jump_power;
				state = "jumping";
				image_index = 0;
				jump_buffer_timer = 0;
				coyote_timer = 0;
			
		}


		var _corpse = grab_probe(obj_deadman_interactable);
		var _box    = grab_probe(obj_box_interactable);
		var _prop   = grab_probe(obj_inspectable);

		if (_input_enabled && (_corpse != noone || _box != noone)) key_hint_show(KeyHint.push_pull);
		if (_input_enabled && _prop != noone) key_hint_show(KeyHint.inspect);
		if (_input_enabled) interaction_target = _prop != noone ? _prop : (_corpse != noone ? _corpse : _box);

		if (_input_enabled && input_pressed(global.keybinds.grab))
		{
			interaction_target = noone;  // grabbed this frame, so no outline
			// Props never share a scene with corpses or boxes, so J has no conflict to resolve.
			if (_prop != noone && _prop.object_index == obj_mirror)
			{
				// The ending: locked for good, since nothing in the apartment unlocks the player.
				set_control_enabled(false);
				instance_create_depth(0, 0, 0, obj_ending);
			}
			else if (_prop != noone)
			{
				state = "inspecting";
				inspecting_target = _prop;
				audio_play_sound(_prop.inspect_open_sound, 80, false);
			}
			else if (_corpse != noone)
			{
				state = "dragging";
				dragging_target = _corpse;
			}
			else if (_box != noone)
			{
				state = "pushing";
				pushing_target = _box;				
			}
		}
		break;
			
	case "jumping":
		
		sprite_index = anim_Jump;
        image_speed = 0.5;

        hori_speed = _input_vector;
        if (_input_vector != 0)
        {
            facing = sign(_input_vector);
            image_xscale = facing;
        }

        if (vert_speed >= 0 && grounded)
        {
            state = "idle";
        }
        break;


	case "dragging":

		if (!input_held(global.keybinds.grab) || !instance_exists(dragging_target) || abs(knockback_hori_speed) > 0.5 || vert_speed < 0)
		{
			state = "idle";
			dragging_target = noone;
			break;
		}
		key_hint_show(KeyHint.push_pull);

		hori_speed = _move_dir * (walk_speed * 0.5);
		image_xscale = facing;
		if (hori_speed != 0)
        {
            sprite_index = anim_Pull;
            image_speed = 0.5;
        }
        else
        {
            sprite_index = anim_Pull;
            image_speed = 0;
        }
		break;


	case "pushing":
	
		if (!input_held(global.keybinds.grab) || !instance_exists(pushing_target) || abs(knockback_hori_speed) > 0.5 || vert_speed < 0)
		{
			state = "idle";
			pushing_target = noone;
			break;
		}
		key_hint_show(KeyHint.push_pull);

		hori_speed = _move_dir * (walk_speed * 0.5);
		image_xscale = facing;
		 if (hori_speed != 0)
        {
            sprite_index = anim_Pull;
            image_speed = 0.5;
        }
        else
        {
            sprite_index = anim_Pull;
            image_speed = 0;
        }
		break;


	case "inspecting":
		// The opening J press was last frame, so it cannot close the view straight away.
		if (!instance_exists(inspecting_target) || (_input_enabled && input_pressed(global.keybinds.close_inspect)))
		{
			if (instance_exists(inspecting_target)) audio_play_sound(inspecting_target.inspect_close_sound, 80, false);
			state = "idle";
			inspecting_target = noone;
			break;
		}
		key_hint_show(KeyHint.close_inspect);
		sprite_index = anim_Idle;
		image_index = 0;
		break;


	case "control_locked":
	case "dying":
		// No movement, jump or grab; gravity and knockback below still apply.
		sprite_index = anim_Idle;
		image_index = 0;
		if (vert_speed >= 0 && place_meeting(x, y + 1, obj_solid))
		{
			vert_speed = 0;
		}
		break;
		
	
}



hori_speed += knockback_hori_speed;
knockback_hori_speed = sign(knockback_hori_speed) * max(0, abs(knockback_hori_speed) - 0.1);


var _held_obj = noone;
if (state == "dragging" && instance_exists(dragging_target)) _held_obj = dragging_target;
if (state == "pushing"  && instance_exists(pushing_target))  _held_obj = pushing_target;

if (_held_obj != noone)
{
	var _move_sign = sign(hori_speed);
	var _total_dist = abs(hori_speed);
	// The pair on the other side copies each step unless its own wall stops it; the two may drift apart.
	var _pair = flashback_pair(_held_obj);
	
	while (_total_dist > 0 && _move_sign != 0)
	{
		var _step = min(1, _total_dist) * _move_sign;
		_total_dist -= 1;


		var _saved_obj_y = _held_obj.y;
		_held_obj.y -= 100000;
		var _player_blocked = place_meeting(x + _step, y, obj_solid);
		_held_obj.y = _saved_obj_y;


		var _saved_player_y = y;
		y -= 100000;
		var _obj_blocked = false;
		with (_held_obj)
		{
			_obj_blocked = place_meeting(x + _step, round(y) - 2, obj_solid);
		}
		y = _saved_player_y;


		if (!_player_blocked && !_obj_blocked)
		{
			x += _step;
			_held_obj.x += _step;
			with (_pair) if (!place_meeting(x + _step, round(y) - 2, obj_solid)) x += _step;
		}
		else
		{
			hori_speed = 0;
			break;
		}
	}
}
else
{

	if (place_meeting(x + hori_speed, y, obj_solid))
	{
		while (!place_meeting(x + sign(hori_speed), y, obj_solid))
		{
			x += sign(hori_speed);
		}
		hori_speed = 0;
	}
	x += hori_speed;
}

if(hori_speed != 0 && _held_obj != noone && state!="control_locked")
{
	if (drag_pull_sound_id == -1 || !audio_is_playing(drag_pull_sound_id))
	{
		drag_pull_sound_id = audio_play_sound(snd_drag_pull_something, 80, true)
	}
}
else if (drag_pull_sound_id != -1)
{
	audio_stop_sound(drag_pull_sound_id);
	drag_pull_sound_id = -1;
}

var _target_sound = noone;
if (state != "control_locked" && grounded && hori_speed != 0)
{
	if (room == BlockOut_BattleFieldNStreet_001)
	{
		if(y < global.cfg.flashback_offset_y)
		{
			_target_sound = snd_walk_on_grass;
		}
		else
		{
			_target_sound = snd_walk_on_sideway;
		}
	}
	else
	{
		_target_sound = snd_walk_on_sideway;
	}
}

if (current_move_sound != _target_sound)
{
	if(move_sound_id != -1)
	{
		audio_stop_sound(move_sound_id);
		move_sound_id = -1;
	}
	current_move_sound = _target_sound;
}

if (_target_sound!= noone)
{
	if (move_sound_id == -1 || !audio_is_playing(move_sound_id))
	{
		move_sound_id = audio_play_sound(_target_sound,80,false)
	}
}

if (!previous_grounded && grounded)
{
	if (room == BlockOut_BattleFieldNStreet_001)
	{
		if(y < global.cfg.flashback_offset_y)
		{
			audio_play_sound(snd_land_grass, 80, false)
		}
		else
		{
			audio_play_sound(snd_land_tile,80,false)
		}
	}
	else
	{
		audio_play_sound(snd_land_tile,80,false)
	}
}
previous_grounded = grounded;

if (_held_obj != noone) _held_obj.y -= 100000;

grounded = false;

if (place_meeting(x, y + vert_speed, obj_solid))
{
	while (!place_meeting(x, y + sign(vert_speed), obj_solid))
	{
		y += sign(vert_speed);
	}
	if (vert_speed>0)
	{
		var _foot = collision_rectangle(bbox_left+1, bbox_top, bbox_right-1, bbox_bottom+1, obj_solid, false, true)
		if (_foot != noone) {grounded = true}
	}
	vert_speed = 0;
}
y += vert_speed;

if (_held_obj != noone) _held_obj.y += 100000;

if (grounded)
{
	coyote_timer = coyote_frame;
}else
{
	coyote_timer = max(0, coyote_timer-1);
}



// An elevator works once per entry; entering it while dying, locked or during a fade also uses up the entry.
var _elevator = instance_place(x, y, obj_elevator);
with (obj_elevator) if (id != _elevator) armed = true;
if (_elevator != noone && _elevator.armed) {
    _elevator.armed = false;
    if (state != "dying" && state != "control_locked" && !instance_exists(obj_room_fade)) ride_elevator(_elevator.target);
}

// A dying player falling through the level must not finish it, take checkpoints or die again.
if (state == "dying") exit;

// A flashback point works once; while locked it is neither triggered nor used up.
var _flashback_point = instance_place(x, y, obj_flashback_point);
if (_flashback_point != noone && _flashback_point != flashback_point_inside
    && !_flashback_point.used && state != "control_locked" && global.current_chapter == 3)
{
    _flashback_point.used = true;
    _flashback_point.flash = 1;
    flashback();
    // Arriving inside another point must not bounce the player straight back.
    _flashback_point = instance_place(x, y, obj_flashback_point);
}
flashback_point_inside = _flashback_point;

if (place_meeting(x, y, obj_flag))
{
	room_goto_next();
}

var _checkpoint = instance_place(x, y, obj_checkpoint);
if (_checkpoint != noone && !_checkpoint.activated) {
    _checkpoint.activated = true;
    // The player's origin is at its feet, so respawn at the checkpoint's bottom-center.
    checkpoint_x = (_checkpoint.bbox_left + _checkpoint.bbox_right + 1) / 2;
    checkpoint_y = _checkpoint.bbox_bottom + 1;
    // Respawn resets to xstart/ystart, so this moment becomes the respawn state.
    var _alive = [];
    with (obj_deadman_interactable) { xstart = x; ystart = y; array_push(_alive, id); }
    with (obj_box_interactable) { xstart = x; ystart = y; }
    // Corpses still deactivated were blown away before this checkpoint; they and exploded tripwires stay gone.
    instance_activate_object(obj_deadman_interactable);
    with (obj_deadman_interactable) if (!array_contains(_alive, id)) instance_destroy();
    with (obj_tripwire) if (!armed) instance_destroy();
    // Not destroyed: a point used this very frame must still draw its flash.
    with (obj_flashback_point) checkpoint_used = used;
}

// Control lock makes the player immune; touching a hazard after unlock still kills.
if (state != "control_locked")
{
	if (place_meeting(x, y, obj_water)) respawn(snd_death_water);
	else if (place_meeting(x, y, obj_spike)) respawn();
}
