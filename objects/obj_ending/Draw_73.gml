// Black out the world here, not in Draw GUI: UI layers (key hints) draw before Draw GUI and would be covered too.
var _cfg = global.cfg;
var _cam = view_camera[0];
var _left = camera_get_view_x(_cam);
var _top = camera_get_view_y(_cam);
draw_set_alpha(_cfg.ending_fade_out <= 0 ? 1 : min(1, elapsed / _cfg.ending_fade_out));
draw_set_colour(c_black);
draw_rectangle(_left, _top, _left + camera_get_view_width(_cam), _top + camera_get_view_height(_cam), false);
draw_set_alpha(1);
