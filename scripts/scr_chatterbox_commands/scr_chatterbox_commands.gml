// Central entry point for project-defined Chatterbox commands; add implementations and registrations here.
// Chatterbox calls commands in the VM host instance scope; obj_storycontroller initializes the required state.
// Command names follow subject_action_detail (lowercase, no underscores inside a part); keep same-subject commands together.

/// @description Call from the story controller Create event before running any nodes to register this Script's public commands.
/// Usage: chatterbox_commands_register(); Add a ChatterboxAddFunction entry here for each new command.
function chatterbox_commands_register() {
    ChatterboxAddFunction("bomb_drop", bomb_drop);
    ChatterboxAddFunction("bomb_explode", bomb_explode);

    ChatterboxAddFunction("chapter_set", story_chapter_set);

    ChatterboxAddFunction("player_setcontrol", player_setcontrol);
    ChatterboxAddFunction("player_knockback", player_knockback);

    ChatterboxAddFunction("room_transition_fade", room_transition_fade);

    ChatterboxAddFunction("story_delay", story_delay);
}

// The story chapter the player is in (1 Battlefield, 2 Hospital, 3 Street, 4 Home); flashback points work only in Chapter 3.
global.current_chapter = 1;

/// @description Enter a chapter: records it and fades to where that chapter starts.
/// Usage: <<chapter_set(2)>> as a story node's final command; the F2 debug log uses chapter_goto_1/2/3/4 below.
/// Returns the fade instance, or noone if the chapter is unknown or another transition is running.
function chapter_set(_chapter) {
    var _start;
    switch (_chapter) {
        case 1: _start = ["BlockOut_BattleFieldNStreet_001", undefined, undefined]; break;
        case 2: _start = ["rm_hospital_demo", undefined, undefined]; break;
        case 3: _start = ["BlockOut_BattleFieldNStreet_001", 3253, 2925]; break;
        case 4: _start = ["rm_home", undefined, undefined]; break;
        default:
            show_error("chapter_set: unknown chapter " + string(_chapter), false);
            return noone;
    }
    var _fade = room_fade_start(_start[0], 0.8, 0.8, 1.0, _start[1], _start[2]);
    if (instance_exists(_fade)) global.current_chapter = _chapter;
    return _fade;
}

// Debug only: the F2 debug log cannot pass arguments, so each chapter gets its own command.
function chapter_goto_1() { chapter_set(1); }
function chapter_goto_2() { chapter_set(2); }
function chapter_goto_3() { chapter_set(3); }
function chapter_goto_4() { chapter_set(4); }

// Story version: like room_transition_fade, it is terminal and stops the source VM.
function story_chapter_set(_chapter) {
    if (!instance_exists(chapter_set(_chapter))) return;
    ChatterboxStop(vm);
}

// Each effect owns a named wait; dialogue can only continue the unnamed wait.
function story_command_wait(_kind) {
    wait_serial++;
    var _wait = { owner: id, original_vm: vm, source_room: room,
        name: "story_" + _kind + "_" + string(wait_serial) };
    command_wait = _wait;
    ChatterboxWait(vm, _wait.name);
    return _wait;
}

function story_command_complete(_wait) {
    if (!instance_exists(_wait.owner) || room != _wait.source_room) return;
    var _host = _wait.owner;
    if (_host.vm != _wait.original_vm || _host.command_wait != _wait) return;
    // Identity must match before clearing the handle: stale callbacks own nothing.
    _host.delay_handle = undefined;
    _host.command_wait = undefined;
    if (ChatterboxIsStopped(_wait.original_vm)
        || !ChatterboxIsWaiting(_wait.original_vm)) return;
    ChatterboxContinue(_wait.original_vm, _wait.name);
}

function story_command_cancel_wait() {
    command_wait = undefined;
    if (!is_undefined(delay_handle)) {
        call_cancel(delay_handle);
        delay_handle = undefined;
    }
}

/// @description Drop a bomb behind the player and wait for landing without changing the current input lock.
/// Usage: <<bomb_drop()>>. Falls from just above the camera view at a fixed left offset until ground contact.
/// Requires a valid player and no existing story bomb. Call bomb_explode after landing.
function bomb_drop() {
    var _bomb = story_bomb_create(player);
    if (!instance_exists(_bomb)) return;
    bomb = _bomb;
    // Ground contact in Step completes this wait before the next story command.
    bomb.on_landed = method(story_command_wait("drop"), function() {
        story_command_complete(self);
    });
}

/// @description Call after bomb_drop completes to start the current bomb's explosion effect and automatic cleanup.
/// Usage: <<bomb_explode()>>. Continues immediately without waiting for the animation or moving the player.
function bomb_explode() {
    if (!instance_exists(bomb)) {
        show_error("bomb_explode: required story bomb is missing", true);
        return;
    }
    bomb.explode();
}

/// @description Enable player input, or release the current grab and disable input while gravity and knockback continue.
/// Usage: <<player_setcontrol(false)>>. Mouse dialogue confirmation is unaffected.
function player_setcontrol(_enabled) {
    if (!instance_exists(player)) {
        show_error("player_setcontrol: required player is missing", true);
        return;
    }
    player.set_control_enabled(_enabled);
    locked_player = _enabled ? noone : player;
}

/// @description Call to set the player's velocity without a bomb or an input lock. Continues immediately; may be followed by story_delay.
/// Usage: <<player_knockback(1.8, -2.4)>>. Horizontal speed: positive right, negative left. Vertical speed: negative up, positive down.
/// Uses player movement units. Horizontal knockback adds to normal input and decays; upward velocity survives ground contact.
function player_knockback(_horizontal_speed, _vertical_speed) {
    if (!instance_exists(player)) {
        show_error("player_knockback: required player is missing", true);
        return;
    }
    player.knockback(_horizontal_speed, _vertical_speed);
}

/// @description Use as the source node's final command to fade out, hold black, switch Room, and fade in.
/// Usage: <<room_transition_fade("rm_hospital_demo", 0.8, 0.8, 1.0)>> or <<room_transition_fade("BlockOut_BattleFieldNStreet_001", 0.8, 0.8, 1.0, 3253, 2925)>>.
/// Arguments: target Room name, fade-out seconds, black-hold seconds, fade-in seconds. All durations must be >= 0; 0 is valid.
/// Optional x, y (Room coordinates, the player's feet): the player arrives there instead of its Room start, and it becomes the current checkpoint.
/// Stops the source VM without executing subsequent node content; preserves the current player input lock.
function room_transition_fade(_room_name, _fade_out, _black_hold, _fade_in, _x = undefined, _y = undefined) {
    if (!instance_exists(room_fade_start(_room_name, _fade_out, _black_hold, _fade_in, _x, _y))) return;
    // Terminal command: no callback may resume the source VM after Room teardown.
    ChatterboxStop(vm);
}

/// @description Call to pause node progression while gameplay and player motion continue. Resumes the current story when the timer finishes.
/// Usage: <<story_delay(0.45)>>. Duration is in seconds and must be >= 0; 0 is valid. Mouse clicks cannot skip this wait.
function story_delay(_seconds) {
    if (_seconds < 0) {
        show_error("story_delay: seconds must be non-negative", true);
        return;
    }
    var _wait = story_command_wait("delay");
    delay_handle = call_later(_seconds, time_source_units_seconds,
        method(_wait, function() { story_command_complete(self); }), false);
}
