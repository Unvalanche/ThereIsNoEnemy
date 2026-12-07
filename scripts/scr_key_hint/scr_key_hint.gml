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
];
if (array_length(global.key_hint_text) != KeyHint.count) show_error("scr_key_hint: KeyHint and key_hint_text differ in length", true);

global.key_hint_shown = array_create(KeyHint.count, false);

// Call every frame the hint applies; it disappears on the first frame nobody calls it.
function key_hint_show(_hint) {
    global.key_hint_shown[_hint] = true;
}
