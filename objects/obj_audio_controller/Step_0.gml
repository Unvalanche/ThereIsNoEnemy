if(room == BlockOut_BattleFieldNStreet_001 && instance_exists(obj_player))
{
	if (obj_player.y < global.cfg.flashback_offset_y)
	{
		if(street_bgm_id != -1)
		{
			audio_pause_sound(street_bgm_id)
		}
		warzone_bgm_id = play_BGM(snd_warzone_bgm, warzone_bgm_id);
	}
	else
	{
		if (warzone_bgm_id != -1)
        {
            audio_pause_sound(warzone_bgm_id);
        }
        street_bgm_id = play_BGM(snd_street_bgm, street_bgm_id);
	}
	
}else if(room == rm_home)
{
	home_bgm_id = play_BGM(snd_home_bgm, home_bgm_id);
}