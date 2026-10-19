
if (follow != noone)
{
    x_target = clamp(follow.x, camera_width * 0.5, room_width - camera_width * 0.5);
    y_target = clamp(follow.y, camera_height * 0.5, room_height - camera_height * 0.5);
}

x += (x_target-x)/25;
y += (y_target-y)/25;

camera_set_view_pos(view_camera[0], x-(camera_width*0.5), y-(camera_height*0.5));

 	