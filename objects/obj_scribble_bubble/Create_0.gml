// speech_text and actor are supplied by instance_create_depth's variable struct.
state = "revealing";
revealing_at_step_start = true;
body = undefined;
padding = 12;
if (!variable_instance_exists(id, "hold_seconds")) hold_seconds = global.cfg.speech_hold_seconds;
remaining_seconds = hold_seconds;

cancel = function() {
    if (state == "revealing" || state == "waiting") state = "cancelled";
};

confirm = function() {
    if (!instance_exists(actor)) { cancel(); return; }
    if (state == "revealing" || revealing_at_step_start) {
        // A press on the natural completion frame still belongs to revealing.
        if (state == "revealing") typist.skip();
        return;
    }
    if (state == "waiting") state = "completed";
};

var _font = font_get_name(fnt_speech_default);
if (!scribble_font_exists(_font)) {
    show_error("Speech demo: Scribble font is unavailable: " + _font, true);
    exit;
}

body = scribble(speech_text, id).starting_format(_font, c_white)
    .align(fa_left, fa_top).wrap(260);
typist = scribble_typist().in(30 / 60, 0)
    .sound_per_char([snd_dialogue_tick_01, snd_dialogue_tick_02], 0.95, 1.05, " ");
box_width = max(32, body.get_width() + 2 * padding);
box_height = max(32, body.get_height() + 2 * padding);
