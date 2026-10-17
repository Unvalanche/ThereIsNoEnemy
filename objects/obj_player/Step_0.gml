vert_speed += 0.1
hori_speed = 0
if keyboard_check(ord("A")) && keyboard_check(vk_shift)
{
	hori_speed = -2
}else if keyboard_check(ord("A"))
{
	hori_speed = -1
}

if keyboard_check(ord("D")) && keyboard_check(vk_shift)
{
	hori_speed = 2
}else if keyboard_check(ord("D"))
{
	hori_speed = 1
}

// Ground contact must not consume an upward impulse or replace it with a jump.
if vert_speed >= 0 && place_meeting(x, y+1, obj_solid)
{
	vert_speed = 0
	if keyboard_check(vk_space)
	{
		vert_speed = -2
	}
}

// Input remains active while the external horizontal impulse fades out.
hori_speed += knockback_hori_speed;
knockback_hori_speed = sign(knockback_hori_speed) * max(0, abs(knockback_hori_speed) - 0.1);
move_and_collide(hori_speed, vert_speed, obj_solid)

if place_meeting(x, y, obj_flag)
{
	room_goto_next()
}

if place_meeting(x, y, obj_spike)
{
	room_restart()
}


