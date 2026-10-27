player = noone;
bubble = noone;
speech_hold_seconds = global.cfg.speech_hold_seconds;
// Options are open exactly while this layer is visible.
options_layer = "ui_dialogue_options";
option_highlight = 0;

ChatterboxLoadFromFile("storyfiles/branch_demo.chatter", "branch_demo");

vm = ChatterboxCreate("branch_demo", true, id);

show_options = function() {
    var _count = ChatterboxGetOptionCount(vm);
    var _root = layer_get_flexpanel_node(options_layer);
    for (var _i = 0; _i < 3; _i++) {
        var _panel = flexpanel_node_get_child(_root, "dialogue_option_" + string(_i));
        flexpanel_node_style_set_display(_panel, _i < _count ? flexpanel_display.flex : flexpanel_display.none);
    }
    option_highlight = 0;
    layer_set_visible(options_layer, true);
};

highlight_option = function(_index) {
    if (layer_get_visible(options_layer)) option_highlight = _index;
};

// Keys, number keys and clicks all answer through here.
select_option = function(_index) {
    if (!layer_get_visible(options_layer) || _index >= ChatterboxGetOptionCount(vm)) return;
    layer_set_visible(options_layer, false);
    instance_destroy(bubble);
    bubble = noone;
    ChatterboxSelect(vm, _index);
};
