// Dim the world here, not in Draw GUI: UI layers (key hints) draw before Draw GUI and would be dimmed too.
if (!instance_exists(obj_player) || obj_player.state != "inspecting" || obj_player.inspecting_target != id) exit;

var _cam = view_camera[0];
var _left = camera_get_view_x(_cam);
var _top = camera_get_view_y(_cam);
draw_set_alpha(global.cfg.inspect_dim_alpha);
draw_set_colour(c_black);
draw_rectangle(_left, _top, _left + camera_get_view_width(_cam), _top + camera_get_view_height(_cam), false);
draw_set_alpha(1);
