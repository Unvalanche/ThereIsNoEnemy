

if (trigger == false) 
{
	coldown -= 1;
	if (coldown <= 0)
	{
		trigger = true;
		sprite_index = anim_gunfire_zone;
		image_index = 0;
		image_speed = 0.5;
		coldown = game_get_speed(gamespeed_fps) * 3;
	}
}
else
{
	coldown -= 1;
	var _player = collision_rectangle(left_edge, top_edge, right_edge, bottom_edge, obj_player, false, true);

	damage = true;

	if (_player != noone)
	{
	    with (obj_cover)
	    {
	        if (_player.bbox_left >= bbox_left && _player.bbox_right <= bbox_right && _player.bbox_top >= bbox_top && _player.bbox_bottom <= bbox_bottom)
	        {
	            other.damage = false;
	            break;
	        }
	    }

	    if (_player.state != "control_locked" && _player.state != "dying" && damage == true)
	    {
			if (!audio_is_playing(snd_respawn_breath))
			{
				audio_play_sound(snd_respawn_breath, 80, false);
			}
	        _player.respawn();
	    }
	}
		if (coldown <= 0)
		{
			trigger = false;
			image_index = 8;
			image_speed = 0;
			coldown = game_get_speed(gamespeed_fps) * 3;
			if (gunfire_id != -1)
			{
				audio_stop_sound(gunfire_id);
				gunfire_id = -1;
			}
		}
}

// Gunfire comes from the zone's point nearest the player: full and centred inside the zone; distance alone fades it
// out, the other flashback side included.
if (instance_exists(obj_player))
{
    audio_emitter_position(emitter, clamp(obj_player.x, left_edge, right_edge), clamp(obj_player.y, top_edge, bottom_edge), 0);
}

if (trigger)
{
    if (gunfire_id == -1 || !audio_is_playing(gunfire_id))
    {
        gunfire_id = audio_play_sound_on(emitter, snd_danger_zone_shot_fire, true, 80);
    }
}
else
{
    if (gunfire_id != -1)
    {
        audio_stop_sound(gunfire_id);
        gunfire_id = -1;
    }
}







