global.cfg = {
	// player
	player_walk_speed : 2,      
	player_running_speed : 3,  
	player_jump_power : 4,
	player_death_coldown : 3,
	player_vert_speed : 0,
	player_jump_buffer_frame : 6,
	player_coyote_frame : 6,
	
	// death fade, in seconds
	respawn_fade_out : 0.4,
	respawn_black_hold : 0.3,
	respawn_fade_in : 0.4,
	
	// elevator fade, in seconds
	elevator_fade_out : 0.4,
	elevator_black_hold : 0.3,
	elevator_fade_in : 0.4,

	// flashback: the Street side sits this many pixels below the Battlefield side in the same Room
	flashback_offset_y : 2048,
	flashback_flash_seconds : 0.25,
	// debug overlay (F1): opacity of the other side drawn over this one
	flashback_overlay_alpha : 0.5,

	// speech
	speech_hold_seconds: 3,
	hospital_choice_seconds: 10,
	
	// dialogue option box; padding in GUI pixels, not scaled
	dialogue_option_padding: 12,
	
	// 2 matches the bubble text in BlockOut (640 camera in a 1280 viewport)
	dialogue_option_text_scale: 2,
	
	// key hints, bottom-right; margin in GUI pixels
	key_hint_margin: 16,
	key_hint_text_scale: 2,

	// inspectable props: dim over the scene, description width as a share of the GUI width, text scale
	inspect_dim_alpha: 0.75,
	inspect_text_width: 0.85,
	inspect_text_scale: 2,

	// ending after the mirror, in seconds: fade to black, black hold, text fade-in (the text then stays), then wait before J can exit
	ending_fade_out: 1,
	ending_black_hold: 1,
	ending_text_fade_in: 2,
	ending_exit_delay: 3,
	ending_text_scale: 2,

	// outline on the object J would act on right now; width in room pixels
	interact_outline_color: c_yellow,
	interact_outline_width: 1,

	// bomb
	bomb_fall_speed: 36,   // pixels per frame
	bomb_explosion_diameter: 160,
	bomb_explosion_seconds: 0.3,
	bomb_explosion_grow_seconds: 0.1,
	
	// gunfire_zone
	gunfire_zone_cooldown : 3,

	// audio: master gain, and one [sound, gain] per sound (a sound left out plays at 1)
	audio_master: 1,
	audio_gain: [
		[snd_bomb, 1],
		[snd_danger_zone_shot_fire, 1],
		[snd_death_water, 1],
		[snd_dialogue_tick_01, 1],
		[snd_dialogue_tick_02, 1],
		[snd_drag_pull_something, 1],
		[snd_flashback_returnStreet, 1],
		[snd_flashback_toBattlefield, 1],
		[snd_home_bgm, 1],
		[snd_hurt_grunt_01, 1],
		[snd_hurt_grunt_02, 1],
		[snd_inspect_medal_close, 1],
		[snd_inspect_medal_open, 1],
		[snd_inspect_paper_close, 1],
		[snd_inspect_paper_open, 1],
		[snd_inspect_pills_close, 1],
		[snd_inspect_pills_open, 1],
		[snd_land_grass, 1],
		[snd_land_tile, 1],
		[snd_respawn_breath, 5],
		[snd_street_bgm, 1],
		[snd_ui_sound, 1],
		[snd_walk_on_grass, 5],
		[snd_walk_on_sideway, 5],
		[snd_warzone_bgm, 1],
	],

	// positional sounds (gunfire zone, bomb), room pixels from the player: full volume within ref, silent from max
	audio_falloff_ref: 160,
	audio_falloff_max: 640,
	// how far the listener sits in front of the room: larger keeps sounds nearer the centre, smaller splits left/right more
	audio_listener_depth: 300,

};

// Gains go on the sound assets, so every play picks them up (Scribble's typing ticks included).
audio_master_gain(global.cfg.audio_master);
for (var _i = 0; _i < array_length(global.cfg.audio_gain); _i++)
{
	audio_sound_gain(global.cfg.audio_gain[_i][0], global.cfg.audio_gain[_i][1], 0);
}

// Positional sounds lie on the room plane (z 0); obj_player keeps the listener audio_listener_depth in front of it,
// so left/right follows the angle to the sound. The falloff distances are widened by that depth to stay measured along the room.
audio_falloff_set_model(audio_falloff_linear_distance_clamped);
// Room y points down, so the listener's up is -y (meant to put +x in the right ear; check by ear, flip the sign if swapped).
audio_listener_orientation(0, 0, 1, 0, -1, 0);
global.audio_falloff_ref = point_distance(0, 0, global.cfg.audio_falloff_ref, global.cfg.audio_listener_depth);
global.audio_falloff_max = point_distance(0, 0, global.cfg.audio_falloff_max, global.cfg.audio_listener_depth);
