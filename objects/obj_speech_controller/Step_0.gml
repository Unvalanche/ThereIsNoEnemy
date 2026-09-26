var _move = keyboard_check(vk_right) - keyboard_check(vk_left);
player.x = clamp(
    player.x + _move * 180 * delta_time / 1000000,
    40,
    room_width - 40
);


if (keyboard_check_pressed(ord("F"))) {
    dialogue = speech_follow("Follow the moving player.", player, {
        close_mode: "click",
        chars_per_second: 30,
        max_width: 260,
        on_complete: on_line_done
    });
}

if (keyboard_check_pressed(ord("N"))) {
    dialogue = speech_follow("The NPC waits here.", npc, {
        close_mode: "auto",
        hold_seconds: 1.5,
        on_complete: on_line_done
    });
}