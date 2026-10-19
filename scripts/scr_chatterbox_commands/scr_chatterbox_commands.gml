// Central entry point for project-defined Chatterbox commands; add implementations and registrations here.
// Chatterbox calls commands in the VM host instance scope; obj_storycontroller_bomb currently initializes the required state.

/// @description Call from the story controller Create event before running any nodes to register this Script's public commands.
/// Usage: chatterbox_commands_register(); Add a ChatterboxAddFunction entry here for each new command.
function chatterbox_commands_register() {
    ChatterboxAddFunction("SetPlayerControlEnabled", SetPlayerControlEnabled);
    ChatterboxAddFunction("DropBombBehindPlayer", DropBombBehindPlayer);
    ChatterboxAddFunction("ExplodeBomb", ExplodeBomb);
    ChatterboxAddFunction("KnockbackPlayer", KnockbackPlayer);
    ChatterboxAddFunction("Delay", Delay);
    ChatterboxAddFunction("TransitionToRoom", TransitionToRoom);
}

/// @description Enable player input, or release the current grab and disable input while gravity and knockback continue.
/// Usage: <<SetPlayerControlEnabled(false)>>. Mouse dialogue confirmation is unaffected.
function SetPlayerControlEnabled(_enabled) {
    if (!instance_exists(player)) {
        show_error("SetPlayerControlEnabled: required player is missing", true);
        return;
    }
    player.set_control_enabled(_enabled);
    locked_player = _enabled ? noone : player;
}

// Each effect owns a named wait; dialogue can only continue the unnamed wait.
function bomb_command_wait(_kind) {
    wait_serial++;
    var _wait = { owner: id, original_vm: vm, source_room: room,
        name: "bomb_" + _kind + "_" + string(wait_serial) };
    command_wait = _wait;
    ChatterboxWait(vm, _wait.name);
    return _wait;
}

function bomb_command_complete(_wait) {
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

/// @description Drop a bomb behind the player and wait for landing without changing the current input lock.
/// Usage: <<DropBombBehindPlayer()>>. Falls from just above the camera view at a fixed left offset until ground contact.
/// Requires a valid player and no existing story bomb. Call ExplodeBomb after landing.
function DropBombBehindPlayer() {
    var _bomb = story_bomb_create(player);
    if (!instance_exists(_bomb)) return;
    bomb = _bomb;
    // Ground contact in Step completes this wait before the next story command.
    bomb.on_landed = method(bomb_command_wait("drop"), function() {
        bomb_command_complete(self);
    });
}

/// @description Call after DropBombBehindPlayer completes to start the current bomb's explosion effect and automatic cleanup.
/// Usage: <<ExplodeBomb()>>. Continues immediately without waiting for the animation or moving the player.
function ExplodeBomb() {
    if (!instance_exists(bomb)) {
        show_error("ExplodeBomb: required story bomb is missing", true);
        return;
    }
    bomb.explode();
}

/// @description Call to set the player's velocity without a bomb or an input lock. Continues immediately; may be followed by Delay.
/// Usage: <<KnockbackPlayer(1.8, -2.4)>>. Horizontal speed: positive right, negative left. Vertical speed: negative up, positive down.
/// Uses player movement units. Horizontal knockback adds to normal input and decays; upward velocity survives ground contact.
function KnockbackPlayer(_horizontal_speed, _vertical_speed) {
    if (!instance_exists(player)) {
        show_error("KnockbackPlayer: required player is missing", true);
        return;
    }
    player.knockback(_horizontal_speed, _vertical_speed);
}

/// @description Call to pause node progression while gameplay and player motion continue. Resumes the current story when the timer finishes.
/// Usage: <<Delay(0.45)>>. Duration is in seconds and must be >= 0; 0 is valid. Mouse clicks cannot skip this wait.
function Delay(_seconds) {
    if (_seconds < 0) {
        show_error("Delay: seconds must be non-negative", true);
        return;
    }
    var _wait = bomb_command_wait("delay");
    delay_handle = call_later(_seconds, time_source_units_seconds,
        method(_wait, function() { bomb_command_complete(self); }), false);
}

/// @description Use as the source node's final command to fade out, hold black, switch Room, and fade in.
/// Usage: <<TransitionToRoom("rm_hospital_demo", 0.8, 0.8, 1.0)>>.
/// Arguments: target Room name, fade-out seconds, black-hold seconds, fade-in seconds. All durations must be >= 0; 0 is valid.
/// Stops the source VM without executing subsequent node content; preserves the current player input lock.
function TransitionToRoom(_room_name, _fade_out, _black_hold, _fade_in) {
    if (!instance_exists(room_fade_start(_room_name, _fade_out, _black_hold, _fade_in))) return;
    // Terminal command: no callback may resume the source VM after Room teardown.
    ChatterboxStop(vm);
}

function bomb_command_cancel_wait() {
    command_wait = undefined;
    if (!is_undefined(delay_handle)) {
        call_cancel(delay_handle);
        delay_handle = undefined;
    }
}

