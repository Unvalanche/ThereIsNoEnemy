vert_speed+=0.3;

if place_meeting(x, y+1, obj_solid) && vert_speed>=0
{
	vert_speed = 0;
}
