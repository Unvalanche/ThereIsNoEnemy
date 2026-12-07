// Draw runs after every Step, so this frame's declarations are complete; clearing them makes undeclared hints vanish.
var _margin = global.cfg.key_hint_margin;
var _scale = global.cfg.key_hint_text_scale;
var _x = display_get_gui_width() - _margin;
var _y = display_get_gui_height() - _margin;
// Bottom-up, so the last hint in the table sits lowest.
for (var _i = KeyHint.count - 1; _i >= 0; _i--) {
    if (!global.key_hint_shown[_i]) continue;
    global.key_hint_shown[_i] = false;
    draw_key_hint_at(_i, _x, _y);
    _y -= string_height(global.key_hint_text[_i]) * _scale;
}
