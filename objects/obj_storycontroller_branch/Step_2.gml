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
    layer_set_visible(options_layer, false);
    if (bubble != noone) {
        bubble.cancel();
        instance_destroy(bubble);
        bubble = noone;
    }
    // Jump replaces the VM's current instruction; never continue the old node.
    ChatterboxJump(vm, _reached);
} else if (bubble != noone && ChatterboxGetOptionCount(vm) > 0) {
    // The question stays open; skipping its typing never answers it.
    if (bubble.state != "waiting") {
        if (mouse_check_button_pressed(mb_left) || keyboard_check_pressed(vk_enter)) bubble.confirm();
        exit;
    }
    // Options appear one frame after the question is complete, before any answer counts.
    if (!layer_get_visible(options_layer)) { show_options(); exit; }

    var _count = ChatterboxGetOptionCount(vm);
    var _picked = -1;
    for (var _i = 0; _i < _count; _i++) {
        var _key = ord(string(_i + 1));
        if (keyboard_check_pressed(_key)) { _picked = _i; break; }
    }
    if (keyboard_check_pressed(vk_enter)) _picked = option_highlight;
    if (_picked < 0) {
        if (keyboard_check_pressed(vk_down)) option_highlight = (option_highlight + 1) mod _count;
        if (keyboard_check_pressed(vk_up)) option_highlight = (option_highlight - 1 + _count) mod _count;
        exit;
    }
    select_option(_picked);
} else if (bubble != noone) {
    if (mouse_check_button_pressed(mb_left)) bubble.confirm();
    if (bubble.state != "completed") exit;

    instance_destroy(bubble);
    bubble = noone;
    ChatterboxContinue(vm);
}

if (!ChatterboxIsStopped(vm)) {
    var _text = ChatterboxGetContentSpeech(vm, 0);
    // Lines without a speaker belong to the player.
    var _speaker = ChatterboxGetContentSpeaker(vm, 0);
    var _actor = player;
    if (_speaker != "") {
        _actor = noone;
        with (obj_npc) if (speaker == _speaker) _actor = id;
        // A bubble without an actor cancels itself and would stall the dialogue.
        if (_actor == noone) {
            show_debug_message("Branch story: no obj_npc with speaker \"" + _speaker + "\"; using player");
            _actor = player;
        }
    }
    bubble = instance_create_depth(player.x, player.y, -10000,
        obj_scribble_bubble, { speech_text: _text, actor: _actor,
            hold_seconds: ChatterboxGetOptionCount(vm) > 0 ? infinity : speech_hold_seconds });
    // Input is resolved before creation, so a new line cannot consume it.
}
