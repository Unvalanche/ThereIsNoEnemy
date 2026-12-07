elapsed += delta_time / 1000000;

var _cfg = global.cfg;
if (elapsed >= _cfg.ending_fade_out + _cfg.ending_black_hold + _cfg.ending_text_fade_in + _cfg.ending_exit_delay) {
    key_hint_show(KeyHint.exit_game);
    if (input_pressed(global.keybinds.exit_game)) game_end();
}
