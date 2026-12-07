// The instance's stretch only sets the zone; the art is tiled unscaled along the bottom so its dust lands on the floor.
if (!trigger) exit;

var _w = sprite_get_width(sprite_index);
var _h = sprite_get_height(sprite_index);
var _y = floor(bottom_edge) + 3 - _h; // the art's lowest dust pixel is row _h - 3; it goes on the zone's last row
var _frames = sprite_get_number(sprite_index);
var _i = 0;
for (var _x = floor(left_edge); _x < right_edge; _x += _w)
{
    // each tile runs one frame ahead of the one to its left, so the strip does not repeat every tile
    draw_sprite_part(sprite_index, (floor(image_index) + _i) mod _frames, 0, 0, min(_w, right_edge - _x), _h, _x, _y);
    _i++;
}
