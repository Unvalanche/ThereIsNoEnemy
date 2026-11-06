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
