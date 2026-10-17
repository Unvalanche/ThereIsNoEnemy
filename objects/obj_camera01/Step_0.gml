
if (follow != noone)
{
	x_target = follow.x;
	y_target = follow.y;
}

x += (x_target-x)/25;
y += (y_target-y)/25;

camera_set_view_pos(view_camera[0], x-(camera_width*0.5), y-(camera_height*0.5));

 	