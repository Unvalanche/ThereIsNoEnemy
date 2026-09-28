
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

if place_meeting(x, y+1, obj_solid)
{
	vert_speed = 0
	if keyboard_check(vk_space)
	{
		vert_speed = -2
	}
}

move_and_collide(hori_speed, vert_speed, obj_solid)

if place_meeting(x, y, obj_flag)
{
	room_goto_next()
}

if place_meeting(x, y, obj_spike)
{
	room_restart()
}


