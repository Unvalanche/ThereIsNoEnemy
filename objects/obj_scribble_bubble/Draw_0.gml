if (state != "revealing" && state != "waiting") exit;
if (!instance_exists(actor)) { cancel(); exit; }

// Read the final actor position after all Step events, in room coordinates.
var _tip_x = actor.x;
var _tip_y = actor.bbox_top - 8;
var _tail_w = sprite_get_width(spr_speech_tail);
var _tail_h = sprite_get_height(spr_speech_tail);
x = clamp(_tip_x - box_width / 2, 8, room_width - box_width - 8);
y = _tip_y - _tail_h - box_height + 1;

draw_sprite_ext(spr_speech_tail, 0, _tip_x - _tail_w / 2,
    _tip_y - _tail_h, 1, 1, 0, make_colour_rgb(233, 194, 136), 1);
draw_sprite_stretched(spr_speech_panel, 0, x, y, box_width, box_height);
body.draw(x + padding, y + padding, typist);
