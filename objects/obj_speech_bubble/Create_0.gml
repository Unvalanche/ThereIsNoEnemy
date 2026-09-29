// Instances are normally created by speech_show / speech_follow.
if (!variable_instance_exists(id, "config")) { instance_destroy(); exit; }
finished = false;
input_ready = false;
reveal_chars = 0;
hold_elapsed = 0;
var _old_font = draw_get_font();
ui_font = config.font == -1 ? fnt_speech_default : config.font;
draw_set_font(ui_font);
wrapped_text = __speech_wrap(speech_text, config.max_width);
line_height = string_height("M");
var _style = __speech_ui_style();
text_width = string_width(wrapped_text);
text_height = max(line_height, string_height(wrapped_text));
hint_width = string_width("[ click ]");
box_width = max(_style.min_width, text_width + 2 * _style.padding_x);
box_height = text_height + 2 * _style.padding_y;
if (config.close_mode == "click") {
    box_height += line_height + _style.hint_gap;
    text_width = max(text_width, string_width("[ click ]"));
    box_width = max(box_width, text_width + 2 * _style.padding_x);
}
draw_set_font(_old_font);
__speech_anchor(id);
__speech_ui_sync(id);
