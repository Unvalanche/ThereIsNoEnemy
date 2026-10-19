if (!instance_exists(player)) exit;
var _reached = "";
if (!cinematic_started) {
    // The controller has no mask, so the trigger is queried with the player's mask.
    var _trigger = noone;
    with (player) _trigger = instance_place(x, y, obj_story_trigger);
    if (_trigger != noone && !_trigger.activated) {
        _trigger.activated = true;
        _reached = _trigger.node;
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
