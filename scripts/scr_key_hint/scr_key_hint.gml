// Every key hint, in on-screen order from top to bottom; a new hint is one line here and one in the text table.
enum KeyHint {
    sprint,
    switch_option,
    confirm,
    skip,
    push_pull,
    inspect,
    close_inspect,
    exit_game,
    restart,
    count
}

global.key_hint_text = [
    "Shift: Sprint",
    "W/S/Up/Down: Switch option",
    "Enter: Confirm",
    "Enter: Skip",
    "Hold J: Push/Pull",
    "J: Inspect",
    "J/Enter/Click: Close",
    "J: Exit game",
    "R: Restart",
];
if (array_length(global.key_hint_text) != KeyHint.count) show_error("scr_key_hint: KeyHint and key_hint_text differ in length", true);

global.key_hint_shown = array_create(KeyHint.count, false);

// Call every frame the hint applies; it disappears on the first frame nobody calls it.
function key_hint_show(_hint) {
    global.key_hint_shown[_hint] = true;
}

function draw_key_hint_at(_hint, _x, _y) {
    var _scale = global.cfg.key_hint_text_scale;
    draw_set_font(fnt_speech_default);
    draw_set_colour(c_white);
    draw_set_halign(fa_right);
    draw_set_valign(fa_bottom);
    draw_text_transformed(_x, _y, global.key_hint_text[_hint], _scale, _scale, 0);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}
