draw_set_alpha(opacity);
draw_set_color(c_black);
draw_rectangle(0, 0, display_get_gui_width(), display_get_gui_height(), false);
draw_set_alpha(1);
draw_set_color(c_white);
if (phase == "report") {
    var _w = display_get_gui_width();
    var _h = display_get_gui_height();
    var _scale = global.cfg.key_hint_text_scale;
    draw_set_font(fnt_speech_default);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    var _margin = global.cfg.key_hint_margin;
    var _label_width = string_width("Cause of death:   ");
    var _glyph_width = string_width("M");
    _scale = min(_scale, (_w - 2 * _margin) / (_label_width + 24 * _glyph_width));
    var _line = string_height("Mg") * _scale;
    var _cell = _glyph_width * _scale;
    var _column = _label_width * _scale;
    var _capacity = min(38, floor((_w - 2 * _margin - _column) / _cell));
    var _left = (_w - _column - _capacity * _cell) / 2;
    var _value_x = _left + _column;
    // Use compact, fixed slots so the changing glyph widths never shift ILLUSION.
    var _cause_cell = _cell * 0.62;
    var _word_columns = [];
    var _word_rows = [];
    var _row = 0;
    var _col = 0;
    for (var _i = 0; _i < array_length(cause_words); _i++) {
        var _length = cause_lengths[_i];
        if (_col + _length > _capacity) {
            _row++;
            _col = 0;
        }
        _word_columns[_i] = _col;
        _word_rows[_i] = _row;
        _col += _length;
        if ((_i + 1) mod 3 == 0) _col += 0.35;
    }
    var _top = (_h - (6 + _row) * _line) / 2;
    draw_text_transformed(_left, _top, "DEATH REPORT", _scale, _scale, 0);
    draw_text_transformed(_left, _top + 2 * _line, "Name:", _scale, _scale, 0);
    draw_text_transformed(_value_x, _top + 2 * _line, report_name, _scale, _scale, 0);
    draw_text_transformed(_left, _top + 3.5 * _line, "Occupation:", _scale, _scale, 0);
    draw_text_transformed(_value_x, _top + 3.5 * _line, report_occupation, _scale, _scale, 0);
    var _cause_y = _top + 5 * _line;
    draw_text_transformed(_left, _cause_y, "Cause of death:", _scale, _scale, 0);
    for (var _i = 0; _i < array_length(cause_words); _i++) {
        var _x = _value_x + _word_columns[_i] * _cause_cell;
        var _y = _cause_y + _word_rows[_i] * _line;
        var _word = cause_words[_i];
        var _scale_x = cause_lengths[_i] * _cause_cell / string_width(_word);
        if (_i == illusion_slot) {
            draw_set_colour(make_colour_rgb(244, 65, 68));
            _x += round(sin(current_time * 0.043));
            _y += round(sin(current_time * 0.031));
        }
        draw_text_transformed(_x, _y, _word, _scale_x, _scale, 0);
        draw_set_colour(c_white);
    }
    // Room UI draws before this black overlay, so draw its restart hint here.
    draw_key_hint_at(KeyHint.restart, _w - global.cfg.key_hint_margin, _h - global.cfg.key_hint_margin);
}
// Room Start can be followed by Step before the first Draw. Keep that first
// destination frame fully covered, then begin fading on the next frame.
if (phase == "arrival") {
    phase = "in";
    elapsed = 0;
}
