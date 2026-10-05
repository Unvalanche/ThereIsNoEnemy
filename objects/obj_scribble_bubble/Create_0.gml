// speech_text and actor are supplied by instance_create_depth's variable struct.
state = "revealing";
body = undefined;
padding = 12;

cancel = function() {
    if (state == "revealing" || state == "waiting") state = "cancelled";
};

confirm = function() {
    if (!instance_exists(actor)) { cancel(); return; }
    if (state == "revealing") {
        typist.skip(); // Scribble applies this request on its next tick.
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
typist = scribble_typist().in(30 / 60, 0);
box_width = max(32, body.get_width() + 2 * padding);
box_height = max(32, body.get_height() + 2 * padding);
