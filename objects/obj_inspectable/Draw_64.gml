// Shown only while the player is inspecting this instance; the dim is in Draw End, under the UI-layer key hints.
if (!instance_exists(obj_player) || obj_player.state != "inspecting" || obj_player.inspecting_target != id) exit;

var _gui_w = display_get_gui_width();
var _gui_h = display_get_gui_height();

var _scale = global.cfg.inspect_text_scale;
var _wrap = _gui_w * global.cfg.inspect_text_width / _scale;
draw_set_font(fnt_speech_default);
var _text_h = inspect_text == "" ? 0 : 8 + string_height_ext(inspect_text, -1, _wrap) * _scale;

// Centre sprite and text as one block, placing the sprite by its size, not its origin.
var _w = sprite_get_width(sprite_index) * inspect_scale;
var _h = sprite_get_height(sprite_index) * inspect_scale;
var _top = (_gui_h - _h - _text_h) / 2;
var _x = (_gui_w - _w) / 2 + sprite_get_xoffset(sprite_index) * inspect_scale;
var _y = _top + sprite_get_yoffset(sprite_index) * inspect_scale;
draw_sprite_ext(sprite_index, image_index, _x, _y, inspect_scale, inspect_scale, 0, c_white, 1);

if (inspect_text != "") {
    draw_set_colour(c_white);
    draw_set_halign(fa_center);
    draw_set_valign(fa_top);
    draw_text_ext_transformed(_gui_w / 2, _top + _h + 8, inspect_text, -1, _wrap, _scale, _scale, 0);
    draw_set_halign(fa_left);
}
