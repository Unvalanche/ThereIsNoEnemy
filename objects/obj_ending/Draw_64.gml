// The game stops here: the screen goes black, then the text fades in and stays.
var _cfg = global.cfg;
var _black = _cfg.ending_fade_out <= 0 ? 1 : min(1, elapsed / _cfg.ending_fade_out);
var _text_alpha = clamp((elapsed - _cfg.ending_fade_out - _cfg.ending_black_hold) / max(_cfg.ending_text_fade_in, 0.001), 0, 1);
var _gui_w = display_get_gui_width();
var _gui_h = display_get_gui_height();

draw_set_alpha(_black);
draw_set_colour(c_black);
draw_rectangle(0, 0, _gui_w, _gui_h, false);

draw_set_alpha(_text_alpha);
draw_set_colour(c_white);
draw_set_font(fnt_speech_default);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_text_transformed(_gui_w / 2, _gui_h / 2, text, _cfg.ending_text_scale, _cfg.ending_text_scale, 0);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_alpha(1);
