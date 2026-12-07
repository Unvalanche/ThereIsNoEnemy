elapsed += delta_time / 1000000;
switch (phase) {
    case "out":
        opacity = fade_out <= 0 ? 1 : min(1, elapsed / fade_out);
        if (opacity >= 1) { phase = "hold"; elapsed = 0; }
        break;
    case "report":
        if (!is_keyboard_used_debug_overlay() && input_pressed(global.keybinds.restart)) {
            on_black();
            phase = "in";
            elapsed = 0;
        } else if (elapsed >= 0.15) {
            refresh_report();
            elapsed = 0;
        }
        break;
    case "hold":
        if (elapsed < black_hold) break;
        if (show_death_report) {
            begin_report();
            phase = "report";
            elapsed = 0;
        } else if (target_room == noone) {
            on_black();
            phase = "in";
            elapsed = 0;
        } else {
            phase = "switch";
            room_goto(target_room);
        }
        break;
    case "in":
        opacity = fade_in <= 0 ? 0 : max(0, 1 - elapsed / fade_in);
        if (opacity <= 0) {
            if (target_room == noone) on_done();
            instance_destroy();
        }
        break;
}
