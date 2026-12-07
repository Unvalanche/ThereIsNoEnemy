if (room != BlockOut_BattleFieldNStreet_001)
{
    if (warzone_bgm_id != -1)
    {
        audio_stop_sound(warzone_bgm_id);
    }

    if (street_bgm_id != -1)
    {
        audio_stop_sound(street_bgm_id);
    }

    warzone_bgm_id = -1;
    street_bgm_id = -1;
}
if(room != rm_home)
{
	if (home_bgm_id != -1)
	{
		audio_stop_sound(home_bgm_id)
		home_bgm_id = -1;
	}
}