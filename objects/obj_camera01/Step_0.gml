
if (follow != noone)
{
    // Stay inside the side the player is on; cut straight there when the player changes side.
    var _split = global.cfg.flashback_offset_y;
    var _on_street = follow.y >= _split;
    var _top = _on_street ? _split : 0;
    var _bottom = _on_street ? room_height : min(_split, room_height);
    x_target = clamp(follow.x, camera_width * 0.5, room_width - camera_width * 0.5);
    y_target = clamp(follow.y, _top + camera_height * 0.5, _bottom - camera_height * 0.5);
    if ((y >= _split) != _on_street) { x = x_target; y = y_target; }
}

x += (x_target-x)/25;
y += (y_target-y)/25;

camera_set_view_pos(view_camera[0], x-(camera_width*0.5), y-(camera_height*0.5));

 	
// Debug overlay (F1): view 1 films the same spot on the other side; Draw GUI Begin lays it over the screen.
if (input_pressed(global.keybinds.toggle_flashback_overlay))
    global.flashback_overlay = !(global[$ "flashback_overlay"] ?? false);
var _overlay = global[$ "flashback_overlay"] ?? false;
view_set_visible(1, _overlay);
if (_overlay)
{
    var _offset = global.cfg.flashback_offset_y;
    var _w = camera_get_view_width(view_camera[0]);
    var _h = camera_get_view_height(view_camera[0]);
    if (overlay_camera == -1) overlay_camera = camera_create_view(0, 0, _w, _h);
    camera_set_view_size(overlay_camera, _w, _h);
    camera_set_view_pos(overlay_camera, camera_get_view_x(view_camera[0]),
        camera_get_view_y(view_camera[0]) + (y >= _offset ? -_offset : _offset));
    if (!surface_exists(overlay_surface)) overlay_surface = surface_create(_w, _h);
    // Nothing clears a view surface between frames, so moved or removed things would leave trails.
    surface_set_target(overlay_surface);
    draw_clear_alpha(c_black, 0);
    surface_reset_target();
    view_set_camera(1, overlay_camera);
    // Rooms leave view 1 at their own port size; the surface needs a port that matches it.
    view_set_xport(1, 0);
    view_set_yport(1, 0);
    view_set_wport(1, _w);
    view_set_hport(1, _h);
    view_set_surface_id(1, overlay_surface);
}
