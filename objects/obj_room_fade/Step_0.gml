elapsed += delta_time / 1000000;
switch (phase) {
    case "out":
        opacity = fade_out <= 0 ? 1 : min(1, elapsed / fade_out);
        if (opacity >= 1) { phase = "hold"; elapsed = 0; }
        break;
    case "hold":
        if (elapsed >= black_hold) {
            phase = "switch";
            room_goto(target_room);
        }
        break;
    case "in":
        opacity = fade_in <= 0 ? 0 : max(0, 1 - elapsed / fade_in);
        if (opacity <= 0) instance_destroy();
        break;
}
