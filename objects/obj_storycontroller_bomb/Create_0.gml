player = noone;
bubble = noone;
bomb = noone;
speech_hold_seconds = 3;
nodes = ["Opening", "Bombs", "Dialogue", "Ending"];
thresholds = [0, 80, 180, 220];
fired = array_create(array_length(nodes), false);
cinematic_started = false;
locked_player = noone;
command_wait = undefined;
delay_handle = undefined;
wait_serial = 0;
bomb_story_cancel = function() {
    // Keep the source instance reference so room teardown cannot unlock the next player.
    if (instance_exists(locked_player)) locked_player.set_control_enabled(true);
    locked_player = noone;
    bomb_command_cancel_wait();
    if (!ChatterboxIsStopped(vm)) ChatterboxStop(vm);
    if (instance_exists(bubble)) {
        bubble.cancel();
        instance_destroy(bubble);
    }
    bubble = noone;
    if (instance_exists(bomb)) instance_destroy(bomb);
    bomb = noone;
};
chatterbox_commands_register();
ChatterboxLoadFromFile("storyfiles/bomb_hospital.chatter", "bomb_hospital");
vm = ChatterboxCreate("bomb_hospital", true, id);
