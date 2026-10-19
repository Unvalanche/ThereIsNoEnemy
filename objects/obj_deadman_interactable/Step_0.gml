// 尸体和箱子自身的 Step 事件代码
vert_speed += 0.2;

// 逐像素精确落地，绝不悬空 0.2 像素，也绝不嵌进地板！
if (place_meeting(x, y + vert_speed, obj_solid))
{
	while (!place_meeting(x, y + sign(vert_speed), obj_solid))
	{
		y += sign(vert_speed);
	}
	vert_speed = 0;
}
y += vert_speed;