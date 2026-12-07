var _offset = global.cfg.gunfire_zone_offset
var _cooldown = global.cfg.gunfire_zone_cooldown

gunfire_id = -1;
emitter = audio_emitter_create();
audio_emitter_falloff(emitter, global.audio_falloff_ref, global.audio_falloff_max, 1);
left_edge = bbox_left - _offset;
right_edge = bbox_right + _offset;
top_edge = bbox_top - _offset;
bottom_edge = bbox_bottom;

trigger = false;
damage = true;

coldown = game_get_speed(gamespeed_fps) * _cooldown;
