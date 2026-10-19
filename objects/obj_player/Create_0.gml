window_set_size(1280, 720)
// ================= 1. 移动与跳跃基础参数 =================
walk_speed = 3;       // 普通步行速度（可根据你原本的数值修改）
running_speed = 5;    // 按住 Shift 的奔跑速度
jump_power = 4;       // 跳跃力度

// ================= 2. 实时速度与受击冲量 =================
hori_speed = 0;           // 当前水平速度
vert_speed = 0;           // 当前垂直速度
knockback_hori_speed = 0; // 受击产生的外部水平击退速度

// ================= 3. 状态机与朝向 =================
state = "idle";       // 初始状态："idle" | "dragging" | "pushing"
facing = 1;           // 初始朝向：1 为右，-1 为左

// ================= 4. 交互目标实例存储 =================
dragging_target = noone; // 当前正在拖拽的尸体实例
pushing_target = noone;  // 当前正在推动的箱子实例