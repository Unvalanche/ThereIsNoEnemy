// Every player action and what triggers it; whether an action is pressed or held is decided by the calling code.
// mb_left equals vk_anykey (1), so mouse buttons live in their own array.
// Actions marked [hint] are shown in scr_key_hint: change its text when changing their keys.
global.keybinds = {
    move_left:  { keys: [ord("A"), vk_left] },
    move_right: { keys: [ord("D"), vk_right] },
    run:        { keys: [vk_shift] },                                   // [hint] sprint
    jump:       { keys: [vk_space, ord("W"), vk_up] },
    grab:       { keys: [ord("J")] },                                   // [hint] push_pull, inspect
    close_inspect: { keys: [ord("J"), vk_enter], mouse: [mb_left] },    // [hint] close_inspect
    exit_game:     { keys: [ord("J")] },                                // [hint] exit_game; only on the ending screen
    restart:       { keys: [ord("R")] },                                // [hint] restart from the death report

    advance:         { keys: [vk_enter] },             // [hint] skip; skips typing and moves to the next line
    confirm_option:  { keys: [vk_enter] },                               // [hint] confirm
    option_up:       { keys: [ord("W"), vk_up] },                        // [hint] switch_option
    option_down:     { keys: [ord("S"), vk_down] },                      // [hint] switch_option
    select_option_1: { keys: [ord("1")] },
    select_option_2: { keys: [ord("2")] },
    select_option_3: { keys: [ord("3")] },

    // debug only
    toggle_debug_log: { keys: [vk_f2] },
    toggle_flashback_overlay: { keys: [vk_f1] },  // shows the other flashback side over this one
};

function input_pressed(_bind) {
    for (var _i = 0; _i < array_length(_bind.keys); _i++) if (keyboard_check_pressed(_bind.keys[_i])) return true;
    var _mouse = _bind[$ "mouse"] ?? [];
    for (var _i = 0; _i < array_length(_mouse); _i++) if (mouse_check_button_pressed(_mouse[_i])) return true;
    return false;
}

function input_held(_bind) {
    for (var _i = 0; _i < array_length(_bind.keys); _i++) if (keyboard_check(_bind.keys[_i])) return true;
    var _mouse = _bind[$ "mouse"] ?? [];
    for (var _i = 0; _i < array_length(_mouse); _i++) if (mouse_check_button(_mouse[_i])) return true;
    return false;
}
