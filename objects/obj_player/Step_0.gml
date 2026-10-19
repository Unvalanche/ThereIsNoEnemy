// ================= 1. 基础重力与输入获取 =================
vert_speed += 0.2;
hori_speed = 0;

var _input_vector = 0;
if (keyboard_check(ord("A")) && keyboard_check(vk_shift))
{
	_input_vector = -running_speed;
} 
else if (keyboard_check(ord("A")))
{
	_input_vector = -walk_speed;
}

if (keyboard_check(ord("D")) && keyboard_check(vk_shift))
{
	_input_vector = running_speed;
}
else if (keyboard_check(ord("D")))
{
	_input_vector = walk_speed;
}

var _move_dir = sign(_input_vector);


// ================= 2. 状态机逻辑 =================
switch (state)
{
	case "idle":
		hori_speed = _input_vector;
		if (_input_vector != 0)
		{
			facing = sign(_input_vector);
			image_xscale = facing;
		}

		// 地面与跳跃
		if (vert_speed >= 0 && place_meeting(x, y + 1, obj_solid))
		{
			vert_speed = 0;
			if (keyboard_check_pressed(vk_space) || keyboard_check_pressed(ord("W")))
			{
				vert_speed = -jump_power;
			}
		}

		// 按下 F 键检测尸体或箱子
		if (keyboard_check_pressed(ord("F")))
		{
			var _probe_dist = 20;
			var _probe_x1 = x;
			var _probe_x2 = x + (facing * _probe_dist);
			
			var _left   = min(_probe_x1, _probe_x2);
			var _right  = max(_probe_x1, _probe_x2);
			var _top    = bbox_top + 4;
			var _bottom = bbox_bottom - 4;
			
			var _corpse = collision_rectangle(_left, _top, _right, _bottom, obj_deadman_interactable, false, true);
			var _box    = collision_rectangle(_left, _top, _right, _bottom, obj_box_interactable, false, true);
			
			if (_corpse != noone)
			{
				state = "dragging";
				dragging_target = _corpse;
			}
			else if (_box != noone)
			{
				state = "pushing";
				pushing_target = _box;				
			}
		}
		break;


	case "dragging":
		if (vert_speed >= 0 && place_meeting(x, y + 1, obj_solid))
		{
			vert_speed = 0;
		}

		if (!keyboard_check(ord("F")) || !instance_exists(dragging_target) || abs(knockback_hori_speed) > 0.5 || vert_speed < 0)
		{
			state = "idle";
			dragging_target = noone;
			break;
		}

		hori_speed = _move_dir * (walk_speed * 0.5);
		image_xscale = facing;
		break;


	case "pushing":
		if (vert_speed >= 0 && place_meeting(x, y + 1, obj_solid))
		{
			vert_speed = 0;
		}

		if (!keyboard_check(ord("F")) || !instance_exists(pushing_target) || abs(knockback_hori_speed) > 0.5 || vert_speed < 0)
		{
			state = "idle";
			pushing_target = noone;
			break;
		}

		hori_speed = _move_dir * (walk_speed * 0.5);
		image_xscale = facing;
		break;
}


// ================= 3. 受击击退叠加与衰减 =================
hori_speed += knockback_hori_speed;
knockback_hori_speed = sign(knockback_hori_speed) * max(0, abs(knockback_hori_speed) - 0.1);


// ================= 4. 支持 obj_solid 子类的双向同步推拉 =================
var _held_obj = noone;
if (state == "dragging" && instance_exists(dragging_target)) _held_obj = dragging_target;
if (state == "pushing"  && instance_exists(pushing_target))  _held_obj = pushing_target;

if (_held_obj != noone)
{
	var _move_sign = sign(hori_speed);
	var _total_dist = abs(hori_speed);
	
	while (_total_dist > 0 && _move_sign != 0)
	{
		var _step = min(1, _total_dist) * _move_sign;
		_total_dist -= 1;

		// 1. 测玩家前方有没有真墙（把箱子/尸体临时挪走，防止推动时玩家撞到箱子本身）
		var _saved_obj_y = _held_obj.y;
		_held_obj.y -= 100000;
		var _player_blocked = place_meeting(x + _step, y, obj_solid);
		_held_obj.y = _saved_obj_y;

		// 2. 测箱子/尸体前方有没有真墙（把玩家也临时挪走，且在 y - 1 处微抬检测，彻底防止小数地面摩擦卡死！）
		var _saved_player_y = y;
		y -= 100000;
		var _obj_blocked = false;
		with (_held_obj)
		{
			_obj_blocked = place_meeting(x + _step, round(y) - 1, obj_solid);
		}
		y = _saved_player_y;

		// 只要双方前面都没撞墙，一起平滑移动
		if (!_player_blocked && !_obj_blocked)
		{
			x += _step;
			_held_obj.x += _step;
		}
		else
		{
			hori_speed = 0;
			break;
		}
	}
}
else
{
	// 平时没有抓东西时的普通水平移动
	if (place_meeting(x + hori_speed, y, obj_solid))
	{
		while (!place_meeting(x + sign(hori_speed), y, obj_solid))
		{
			x += sign(hori_speed);
		}
		hori_speed = 0;
	}
	x += hori_speed;
}


// ================= 5. 垂直移动与碰撞 =================
if (_held_obj != noone) _held_obj.y -= 100000;

if (place_meeting(x, y + vert_speed, obj_solid))
{
	while (!place_meeting(x, y + sign(vert_speed), obj_solid))
	{
		y += sign(vert_speed);
	}
	vert_speed = 0;
}
y += vert_speed;

if (_held_obj != noone) _held_obj.y += 100000;


// ================= 6. 过关与尖刺重开检测 =================
if (place_meeting(x, y, obj_flag))
{
	room_goto_next();
}

if (place_meeting(x, y, obj_spike))
{
	room_restart();
}
