vert_speed += 0.1;
if (place_meeting(x, y + 1, obj_solid)) vert_speed = 0;

move_and_collide(0, vert_speed, obj_solid, 4, 0, 0, 0, -1);
