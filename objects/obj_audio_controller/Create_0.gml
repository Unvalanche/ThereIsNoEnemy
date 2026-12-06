
street_bgm_id = -1;
warzone_bgm_id = -1;
home_bgm_id = -1;
current_bgm = noone;
bgm_priority = 100;

function play_BGM(_sound, _id)
{
	if (_id != -1 && audio_is_paused(_id))
	{
		audio_resume_sound(_id);
		return _id;
	}
	
	if (_id != -1 && audio_is_playing(_id))
	{
		return _id
	}
	
	return audio_play_sound(_sound, bgm_priority, true);
}