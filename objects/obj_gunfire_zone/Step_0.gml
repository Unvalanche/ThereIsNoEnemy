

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
		if (obj_player.y < global.cfg.flashback_offset_y)
		{
			gunfire_id = audio_play_sound(snd_danger_zone_shot_fire, 80, true)
		}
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

	    if (_player.state != "control_locked" && damage == true)
	    {
			if (!audio_is_playing(snd_respawn_breath))
			{
				audio_play_sound(snd_respawn_breath, 80, false, 8.0);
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

var _cam = view_camera[0];

var _cam_left = camera_get_view_x(_cam);
var _cam_top = camera_get_view_y(_cam);
var _cam_right = _cam_left + camera_get_view_width(_cam);
var _cam_bottom = _cam_top + camera_get_view_height(_cam);

var _in_camera = (right_edge > _cam_left && left_edge < _cam_right && bottom_edge > _cam_top && top_edge < _cam_bottom );

if (trigger && _in_camera)
{
    if (gunfire_id == -1 || !audio_is_playing(gunfire_id))
    {
        gunfire_id = audio_play_sound(snd_danger_zone_shot_fire, 80, true);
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







