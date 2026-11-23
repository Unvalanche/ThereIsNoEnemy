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

	// ending after the mirror, in seconds: fade to black, black hold, text fade-in (the text then stays)
	ending_fade_out: 1,
	ending_black_hold: 1,
	ending_text_fade_in: 2,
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
	gunfire_zone_offset: 10,
	gunfire_zone_cooldown : 3,

};
