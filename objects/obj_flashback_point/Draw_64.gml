if (flash <= 0) exit;
draw_set_alpha(flash);
draw_set_color(c_white);
draw_rectangle(0, 0, display_get_gui_width(), display_get_gui_height(), false);
draw_set_alpha(1);
flash = max(0, flash - delta_time / 1000000 / global.cfg.flashback_flash_seconds);
