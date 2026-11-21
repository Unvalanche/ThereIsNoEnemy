// Debug overlay (F1): the other side, filmed by view 1, under the rest of the GUI.
if (!(global[$ "flashback_overlay"] ?? false) || !surface_exists(overlay_surface)) exit;
draw_surface_stretched_ext(overlay_surface, 0, 0, display_get_gui_width(), display_get_gui_height(),
    c_white, global.cfg.flashback_overlay_alpha);
draw_set_color(c_yellow);
draw_text(8, 8, "F1 overlay: " + (y >= global.cfg.flashback_offset_y ? "Battlefield" : "Street") + " side");
draw_set_color(c_white);
