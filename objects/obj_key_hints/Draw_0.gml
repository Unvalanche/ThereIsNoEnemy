// Draw runs after every Step, so this frame's declarations are complete; clearing them makes undeclared hints vanish.
var _margin = global.cfg.key_hint_margin;
var _scale = global.cfg.key_hint_text_scale;
var _x = display_get_gui_width() - _margin;
var _y = display_get_gui_height() - _margin;
draw_set_font(fnt_speech_default);
draw_set_colour(c_white);
draw_set_halign(fa_right);
draw_set_valign(fa_bottom);
// Bottom-up, so the last hint in the table sits lowest.
for (var _i = KeyHint.count - 1; _i >= 0; _i--) {
    if (!global.key_hint_shown[_i]) continue;
    global.key_hint_shown[_i] = false;
    draw_text_transformed(_x, _y, global.key_hint_text[_i], _scale, _scale, 0);
    _y -= string_height(global.key_hint_text[_i]) * _scale;
}
draw_set_halign(fa_left);
draw_set_valign(fa_top);
