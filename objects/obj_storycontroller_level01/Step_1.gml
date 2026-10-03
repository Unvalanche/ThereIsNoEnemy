// Queue every reached threshold in order, even during an active line.
for (var _i = 0; _i < array_length(nodes); _i++) {
    if (!fired[_i] && player.x >= thresholds[_i]) {
        fired[_i] = true;
        array_push(queue, nodes[_i]);
    }
}

// Process input before the bubble's Step advances its typist.
if (bubble != noone) {
    if (mouse_check_button_pressed(mb_left)) bubble.confirm();

    if (bubble.state == "completed") {
        instance_destroy(bubble);
        bubble = noone;
        ChatterboxContinue(vm);
    }
    exit;
}

if (!ChatterboxIsStopped(vm)) {
    var _text = ChatterboxGetContentSpeech(vm, 0);
    bubble = instance_create_depth(player.x, player.y, -10000,
        obj_scribble_bubble, { speech_text: _text, actor: player });
    exit; // A new bubble never consumes the input that created it.
}

if (active_node != "") {
    active_node = "";
}

if (next_node < array_length(queue)) {
    active_node = queue[next_node++];
    ChatterboxJump(vm, active_node);
}
