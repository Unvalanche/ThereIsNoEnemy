// End Step observes this frame's movement before resolving old dialogue.
if (!instance_exists(player)) exit;
var _reached = "";
// A command wait, a control lock or a death cannot be interrupted; an ignored trigger stays unfired.
if (is_undefined(command_wait) && player.state != "control_locked" && player.state != "dying") {
    // The controller has no mask, so the trigger is queried with the player's mask.
    var _trigger = noone;
    with (player) _trigger = instance_place(x, y, obj_story_trigger);
    // A trigger whose `requires` node has not played yet is ignored and stays unfired.
    if (_trigger != noone && !_trigger.activated
        && (_trigger.requires == "" || ChatterboxGetVisited(_trigger.requires, story_file))) {
        _trigger.activated = true;
        _reached = _trigger.node;
    }
}

if (_reached != "") {
    story_cancel();
    // Jump replaces the VM's current instruction; never continue the old node.
    ChatterboxJump(vm, _reached);
} else if (instance_exists(bubble) && ChatterboxGetOptionCount(vm) > 0) {
    // The question stays open; skipping its typing never answers it.
    if (bubble.state != "waiting") {
        if (bubble.state == "revealing") key_hint_show(KeyHint.skip);
        if (input_pressed(global.keybinds.advance)) bubble.confirm();
        exit;
    }
    // Options appear one frame after the question is complete, before any answer counts.
    if (!layer_get_visible(options_layer)) { show_options(); exit; }
    key_hint_show(KeyHint.switch_option);
    key_hint_show(KeyHint.confirm);

    var _count = ChatterboxGetOptionCount(vm);
    var _picked = -1;
    var _select_binds = [global.keybinds.select_option_1, global.keybinds.select_option_2, global.keybinds.select_option_3];
    for (var _i = 0; _i < _count; _i++) {
        if (input_pressed(_select_binds[_i])) { _picked = _i; break; }
    }
    if (input_pressed(global.keybinds.confirm_option)) _picked = option_highlight;
    if (_picked < 0 && choice_seconds_left > 0) {
        choice_seconds_left = max(0, choice_seconds_left - delta_time / 1000000);
        if (choice_seconds_left == 0) _picked = 0; // Calm, regardless of the highlight.
    }
    if (_picked < 0) {
        if (input_pressed(global.keybinds.option_down)) highlight_option((option_highlight + 1) mod _count);
        if (input_pressed(global.keybinds.option_up)) highlight_option((option_highlight - 1 + _count) mod _count);
        exit;
    }
    select_option(_picked);
} else if (instance_exists(bubble)) {
    if (bubble.state == "revealing" || bubble.state == "waiting") key_hint_show(KeyHint.skip);
    if (input_pressed(global.keybinds.advance)) bubble.confirm();
    if (bubble.state != "completed") exit;

    instance_destroy(bubble);
    bubble = noone;
    ChatterboxContinue(vm);
}

// Command waits have no speech and cannot consume mouse input.
if (!is_undefined(command_wait) || ChatterboxIsStopped(vm)) exit;
if (!instance_exists(bubble) && ChatterboxGetContentCount(vm) > 0) {
    var _text = ChatterboxGetContentSpeech(vm, 0);
    // Lines without a speaker belong to the player.
    var _speaker = ChatterboxGetContentSpeaker(vm, 0);
    var _actor = player;
    if (_speaker != "") {
        _actor = noone;
        with (obj_npc) if (speaker == _speaker) _actor = id;
        with (obj_box_interactable) if (speaker == _speaker) _actor = id;
        with (obj_deadman_interactable) if (speaker == _speaker) _actor = id;
        // A bubble without an actor cancels itself and would stall the dialogue.
        if (_actor == noone) {
            show_debug_message("Story: no obj_npc with speaker \"" + _speaker + "\"; using player");
            _actor = player;
        }
    }
    if (_text != "") {
        bubble = instance_create_depth(player.x, player.y, -10000,
            obj_scribble_bubble, { speech_text: _text, actor: _actor,
                hold_seconds: ChatterboxGetOptionCount(vm) > 0 ? infinity : speech_hold_seconds });
        // Input is resolved before creation, so a new line cannot consume it.
    }
}
