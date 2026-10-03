// Begin Step reads input before the bubble advances its typist in Step.
if (keyboard_check_pressed(ord("R"))) {
    if (instance_exists(dialogue)) dialogue.cancel();
    room_restart();
    exit;
}

if (instance_exists(player)) {
    var _move = keyboard_check(vk_right) - keyboard_check(vk_left);
    player.x = clamp(player.x + _move * 180 * delta_time / 1000000,
        40, room_width - 40);
}

if (instance_exists(dialogue)) {
    if (!instance_exists(player) || keyboard_check_pressed(ord("C"))) {
        dialogue.cancel();
    } else if (mouse_check_button_pressed(mb_left)) {
        dialogue.confirm();
    }

    if (dialogue.state == "completed" || dialogue.state == "cancelled") {
        if (dialogue.state == "completed") finished_count++;
        instance_destroy(dialogue);
        dialogue = noone;
    }
    exit; // Active-frame F never replaces a line, even if it just ended.
}

// Creation is last: simultaneous F + click cannot confirm the new bubble.
if (keyboard_check_pressed(ord("F")) && instance_exists(player)) {
    dialogue = instance_create_depth(player.x, player.y, -10000,
        obj_scribble_bubble, { speech_text: demo_text, actor: player });
}
