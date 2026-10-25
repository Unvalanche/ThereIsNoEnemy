


if (trigger == false) 
{
	coldown -= 1;
	if (coldown <= 0)
	{
		trigger = true;
		coldown = game_get_speed(gamespeed_fps) * 3;
	}
}
else
{
	coldown -= 1;
	var player_ = collision_rectangle(left_edge, top_edge, right_edge, bottom_edge, obj_player, false, true);
	if (player_ != noone)
	{
		player_.healthy -= hurt_value;
	}
	if (coldown <= 0)
	{
		trigger = false;
		coldown = game_get_speed(gamespeed_fps) * 3;
	}
}





