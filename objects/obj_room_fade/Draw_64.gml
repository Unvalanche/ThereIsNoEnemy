draw_set_alpha(opacity);
draw_set_color(c_black);
draw_rectangle(0, 0, display_get_gui_width(), display_get_gui_height(), false);
draw_set_alpha(1);
draw_set_color(c_white);
// Room Start can be followed by Step before the first Draw. Keep that first
// destination frame fully covered, then begin fading on the next frame.
if (phase == "arrival") {
    phase = "in";
    elapsed = 0;
}
