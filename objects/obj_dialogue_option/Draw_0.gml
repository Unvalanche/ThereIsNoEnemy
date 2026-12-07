// Options live in the room's story controller; this box only shows its slot.
var _controller = instance_find(obj_storycontroller, 0);
if (_controller == noone || slot >= ChatterboxGetOptionCount(_controller.vm)) exit;

var _padding = global.cfg.dialogue_option_padding;
var _scale = global.cfg.dialogue_option_text_scale;
image_index = slot == _controller.option_highlight;
draw_sprite_stretched(sprite_index, image_index, x, y, sprite_width, sprite_height);
scribble(ChatterboxGetOption(_controller.vm, slot))
    .starting_format(font_get_name(fnt_speech_default), c_white)
    // Scribble scales glyphs before layout, so the wrap width is already in GUI pixels.
    .scale(_scale)
    .align(fa_left, fa_top).wrap(sprite_width - 2 * _padding)
    .draw(x + _padding, y + _padding);

if (slot == 0 && _controller.choice_seconds_left > 0) {
    var _seconds = _controller.choice_seconds_left;
    var _fraction = clamp(_seconds / global.cfg.hospital_choice_seconds, 0, 1);
    var _urgency = clamp(1 - _seconds / 5, 0, 1);
    var _fill = merge_colour(make_colour_rgb(239, 219, 180), make_colour_rgb(235, 66, 60), _urgency);
    var _left = x + _padding;
    var _width = sprite_width - 2 * _padding;
    var _top = y - 16;
    var _bottom = y - 8;
    var _track = make_colour_rgb(49, 43, 39);
    draw_rectangle_colour(_left - 1, _top - 1, _left + _width + 1, _bottom + 1,
        _track, _track, _track, _track, false);
    draw_rectangle_colour(_left, _top, _left + _width * _fraction, _bottom,
        _fill, _fill, _fill, _fill, false);
}
