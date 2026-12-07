player = noone;
bubble = noone;
bomb = noone;
speech_hold_seconds = global.cfg.speech_hold_seconds;
locked_player = noone;
command_wait = undefined;
delay_handle = undefined;
wait_serial = 0;
// Options are open exactly while this layer is visible.
options_layer = "ui_dialogue_options";
option_highlight = 0;
choice_seconds_left = 0;

story_cancel = function() {
    // Keep the source instance reference so room teardown cannot unlock the next player.
    if (instance_exists(locked_player)) locked_player.set_control_enabled(true);
    locked_player = noone;
    story_command_cancel_wait();
    if (!ChatterboxIsStopped(vm)) ChatterboxStop(vm);
    // UI layers outlive the room; leave no options behind.
    choice_seconds_left = 0;
    layer_set_visible(options_layer, false);
    if (instance_exists(bubble)) {
        bubble.cancel();
        instance_destroy(bubble);
    }
    bubble = noone;
    if (instance_exists(bomb)) instance_destroy(bomb);
    bomb = noone;
};

show_options = function() {
    var _count = ChatterboxGetOptionCount(vm);
    var _root = layer_get_flexpanel_node(options_layer);
    for (var _i = 0; _i < 3; _i++) {
        var _panel = flexpanel_node_get_child(_root, "dialogue_option_" + string(_i));
        flexpanel_node_style_set_display(_panel, _i < _count ? flexpanel_display.flex : flexpanel_display.none);
    }
    option_highlight = 0;
    if (story_file == "hospital.chatter" && ChatterboxGetCurrent(vm) == "Dialogue") {
        choice_seconds_left = global.cfg.hospital_choice_seconds;
    }
    layer_set_visible(options_layer, true);
};

highlight_option = function(_index) {
    if (!layer_get_visible(options_layer) || _index == option_highlight) return;
    option_highlight = _index;
    audio_play_sound(snd_ui_sound, 90, false);
};

// Keys, number keys and clicks all answer through here.
select_option = function(_index) {
    if (!layer_get_visible(options_layer) || _index >= ChatterboxGetOptionCount(vm)) return;
    audio_play_sound(snd_ui_sound, 90, false);
    layer_set_visible(options_layer, false);
    choice_seconds_left = 0;
    instance_destroy(bubble);
    bubble = noone;
    ChatterboxSelect(vm, _index);
};

// story_file is set on the room instance, e.g. "battlefield.chatter".
var _path = "storyfiles/" + story_file;
if (story_file == "" || !file_exists(_path)) {
    show_error("obj_storycontroller: story_file \"" + story_file + "\" not found in datafiles/storyfiles", true);
}
chatterbox_commands_register();
ChatterboxLoadFromFile(_path, story_file);
vm = ChatterboxCreate(story_file, true, id);
