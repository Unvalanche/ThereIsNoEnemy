
vert_speed += 0.2;


if (place_meeting(x, y + vert_speed, obj_solid))
{
	while (!place_meeting(x, y + sign(vert_speed), obj_solid))
	{
		y += sign(vert_speed);
	}
	vert_speed = 0;
}
y += vert_speed;