// End Step observes this frame's movement before resolving old dialogue.
var _reached = "";
// The controller has no mask, so the trigger is queried with the player's mask.
var _trigger = noone;
with (player) _trigger = instance_place(x, y, obj_story_trigger);
if (_trigger != noone && !_trigger.activated) {
    _trigger.activated = true;
    _reached = _trigger.node;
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
