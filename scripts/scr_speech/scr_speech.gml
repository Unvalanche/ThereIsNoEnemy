/// @description One overhead line at a time. All positions and sizes are room units.
function speech_is_active(_handle) {
    if (is_undefined(_handle) || is_struct(_handle) || is_string(_handle)) return false;
    if (!instance_exists(_handle)) return false;
    return _handle.object_index == obj_speech_bubble && !_handle.finished;
}

function speech_cancel(_handle) {
    if (!speech_is_active(_handle)) return false;
    _handle.finished = true;
    instance_destroy(_handle);
    return true;
}

function __speech_number(_value) {
    return is_real(_value) && !is_nan(_value) && !is_infinity(_value);
}

/// @param {String} text
/// @param {Real} x Room coordinate of the tail tip.
/// @param {Real} y Room coordinate of the tail tip.
/// @param {Struct} [options] close_mode, hold_seconds, chars_per_second, max_width,
/// font, on_complete, offset_x, offset_y (offsets used only by speech_follow).
/// @returns {Id.Instance} Handle, or noone for invalid arguments.
function speech_show(_text, _x, _y, _options = {}) {
    return __speech_create(_text, _x, _y, noone, _options);
}

/// @description Follow an instance; default tail offset is (0, -48).
function speech_follow(_text, _target, _options = {}) {
    if (is_struct(_target) || is_string(_target) || is_undefined(_target)) return noone;
    if (!instance_exists(_target)) return noone;
    return __speech_create(_text, _target.x, _target.y, _target, _options);
}

function __speech_create(_text, _x, _y, _target, _options) {
    if (!is_string(_text) || !__speech_number(_x) || !__speech_number(_y)
        || !is_struct(_options)) return noone;
    var _config = { close_mode: "auto", hold_seconds: 1.5, chars_per_second: 48,
        max_width: 320, font: -1, on_complete: undefined, offset_x: 0, offset_y: -48 };
    var _keys = variable_struct_get_names(_options);
    for (var _i = 0; _i < array_length(_keys); _i++) {
        var _key = _keys[_i];
        if (!variable_struct_exists(_config, _key)) return noone;
        variable_struct_set(_config, _key, variable_struct_get(_options, _key));
    }
    if (_config.close_mode != "auto" && _config.close_mode != "click") return noone;
    if (!__speech_number(_config.hold_seconds) || _config.hold_seconds < 0
        || !__speech_number(_config.chars_per_second) || _config.chars_per_second <= 0
        || !__speech_number(_config.max_width) || _config.max_width < 64
        || !__speech_number(_config.offset_x) || !__speech_number(_config.offset_y)) return noone;
    if (!is_undefined(_config.on_complete) && !is_callable(_config.on_complete)) return noone;
    if (is_struct(_config.font) || is_array(_config.font) || is_string(_config.font)
        || is_undefined(_config.font)) return noone;
    if (_config.font != -1 && !font_exists(_config.font)) return noone;

    // Validate everything before cancelling the caller's existing dialogue.
    with (obj_speech_bubble) { finished = true; instance_destroy(); }
    return instance_create_depth(_x, _y, -10000, obj_speech_bubble, {
        speech_text: _text, config: _config, target: _target
    });
}

/// @description Pre-wrap the entire line once, so revealed words never jump rows.
function __speech_wrap(_text, _width) {
    _text = string_replace_all(string_replace_all(_text, "\r\n", "\n"), "\r", "\n");
    _text = string_replace_all(_text, "\t", "    ");
    var _result = "";
    var _line = "";
    for (var _i = 1; _i <= string_length(_text); _i++) {
        var _char = string_char_at(_text, _i);
        if (_char == "\n") {
            _result += _line + "\n";
            _line = "";
            continue;
        }
        while (_line != "" && string_width(_line + _char) > _width) {
            var _space = string_last_pos(" ", _line);
            if (_space > 1) {
                _result += string_copy(_line, 1, _space - 1) + "\n";
                _line = string_delete(_line, 1, _space);
            } else {
                _result += _line + "\n";
                _line = "";
            }
        }
        _line += _char;
    }
    return _result + _line;
}

function __speech_anchor(_bubble) {
    if (_bubble.target == noone) return true;
    if (!instance_exists(_bubble.target)) {
        speech_cancel(_bubble);
        return false;
    }
    _bubble.x = _bubble.target.x + _bubble.config.offset_x;
    _bubble.y = _bubble.target.y + _bubble.config.offset_y;
    return true;
}

function __speech_complete(_bubble) {
    if (!speech_is_active(_bubble)) return;
    var _callback = _bubble.config.on_complete;
    // Destroy before dispatch: a callback may immediately create the next line.
    _bubble.finished = true;
    instance_destroy(_bubble);
    if (is_undefined(_callback)) return;
    if (is_method(_callback)) {
        var _owner = method_get_self(_callback);
        if (!is_undefined(_owner) && !is_struct(_owner) && !instance_exists(_owner)) return;
    }
    _callback();
}

/// @description Shared frame logic; seconds and input are injected by runtime smoke tests.
function __speech_update(_bubble, _seconds, _pressed) {
    if (!speech_is_active(_bubble) || !__speech_anchor(_bubble)) return;
    var _remaining = max(0, _seconds);
    var _length = string_length(_bubble.wrapped_text);
    var _revealing = _bubble.reveal_chars < _length;
    if (_pressed && _bubble.input_ready) {
        if (_revealing) {
            _bubble.reveal_chars = _length;
            _bubble.hold_elapsed = 0;
            return;
        }
        if (_bubble.config.close_mode == "click") {
            __speech_complete(_bubble);
            return;
        }
    }
    if (_revealing) {
        var _until_full = (_length - _bubble.reveal_chars) / _bubble.config.chars_per_second;
        _bubble.reveal_chars = min(_length, _bubble.reveal_chars
            + _remaining * _bubble.config.chars_per_second);
        _remaining = max(0, _remaining - _until_full);
    }
    if (_bubble.reveal_chars >= _length && _bubble.config.close_mode == "auto") {
        _bubble.hold_elapsed += _remaining;
        if (_bubble.hold_elapsed >= _bubble.config.hold_seconds) __speech_complete(_bubble);
    }
}


