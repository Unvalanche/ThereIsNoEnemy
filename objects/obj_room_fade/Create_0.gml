phase = "out";
elapsed = 0;
opacity = 0;
show_death_report = false;
garble_word = function(_length) {
    var _glyphs = "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789#%?&@";
    var _word = "";
    repeat (_length) {
        _word += string_char_at(_glyphs, irandom_range(1, string_length(_glyphs)));
    }
    return _word;
};

refresh_report = function() {
    report_name = garble_word(4) + " " + garble_word(6);
    report_occupation = garble_word(7);
    for (var _i = 0; _i < array_length(cause_words); _i++) {
        if (_i != illusion_slot) cause_words[_i] = garble_word(cause_lengths[_i]);
    }
};

begin_report = function() {
    // Keep word lengths and the red word's place stable until the next death.
    cause_lengths = array_create(19);
    cause_words = array_create(array_length(cause_lengths), "");
    illusion_slot = irandom(array_length(cause_words) - 1);
    for (var _i = 0; _i < array_length(cause_words); _i++) {
        cause_lengths[_i] = irandom_range(3, 8);
    }
    cause_words[illusion_slot] = "ILLUSION";
    cause_lengths[illusion_slot] = string_length(cause_words[illusion_slot]);
    refresh_report();
};
