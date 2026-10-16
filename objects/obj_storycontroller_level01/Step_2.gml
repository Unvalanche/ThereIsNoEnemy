// End Step observes this frame's movement before resolving old dialogue.
var _reached = "";
for (var _i = 0; _i < array_length(nodes); _i++) {
    if (!fired[_i] && player.x >= thresholds[_i]) {
        fired[_i] = true;
        _reached = nodes[_i];
    }
}

if (_reached != "") {
    if (bubble != noone) {
        bubble.cancel();
        instance_destroy(bubble);
        bubble = noone;
    }
    // Jump replaces the VM's current instruction; never continue the old node.
    ChatterboxJump(vm, _reached);
} else if (bubble != noone) {
    if (mouse_check_button_pressed(mb_left)) bubble.confirm();
    if (bubble.state != "completed") exit;

    instance_destroy(bubble);
    bubble = noone;
    ChatterboxContinue(vm);
}

if (!ChatterboxIsStopped(vm)) {
    var _text = ChatterboxGetContentSpeech(vm, 0);
    bubble = instance_create_depth(player.x, player.y, -10000,
        obj_scribble_bubble, { speech_text: _text, actor: player,
            hold_seconds: speech_hold_seconds });
    // Input is resolved before creation, so a new line cannot consume it.
}
