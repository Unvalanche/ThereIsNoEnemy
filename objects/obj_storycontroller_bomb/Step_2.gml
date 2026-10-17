if (!instance_exists(player)) exit;
var _reached = "";
if (!cinematic_started) {
    for (var _i = 0; _i < array_length(nodes); _i++) {
        if (!fired[_i] && player.x >= thresholds[_i]) {
            fired[_i] = true;
            _reached = nodes[_i];
        }
    }
}
if (_reached != "") {
    bomb_story_cancel();
    cinematic_started = _reached == "Ending";
    ChatterboxJump(vm, _reached);
} else if (instance_exists(bubble)) {
    if (mouse_check_button_pressed(mb_left)) bubble.confirm();
    if (bubble.state != "completed") exit;
    instance_destroy(bubble);
    bubble = noone;
    ChatterboxContinue(vm);
}

// Command waits have no speech and cannot consume mouse input.
if (!is_undefined(command_wait) || ChatterboxIsStopped(vm)) exit;
if (!instance_exists(bubble) && ChatterboxGetContentCount(vm) > 0) {
    var _text = ChatterboxGetContentSpeech(vm, 0);
    if (_text != "") {
        bubble = instance_create_depth(player.x, player.y, -10000,
            obj_scribble_bubble, { speech_text: _text, actor: player,
                hold_seconds: speech_hold_seconds });
    }
}
