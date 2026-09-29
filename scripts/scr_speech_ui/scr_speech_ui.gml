/// @description Presentation constants are room units, like the public speech options.
function __speech_ui_style() {
    static _style = {padding_x: 14, padding_y: 12, min_width: 108,
        hint_gap: 8, tail_overlap: 2, edge: 8};
    return _style;
}

function __speech_ui_bind() {
    var _root = layer_get_flexpanel_node("SpeechLayer");
    if (is_undefined(_root)) return undefined;
    var _panel = flexpanel_node_get_child(_root, "SpeechRoot");
    var _content = flexpanel_node_get_child(_root, "ContentPanel");
    var _body = layer_text_get_id("SpeechLayer", "BodyText");
    var _hint = layer_text_get_id("SpeechLayer", "ConfirmText");
    var _background = layer_sprite_get_id("SpeechLayer", "BodyBackground");
    var _tail = layer_sprite_get_id("SpeechLayer", "Tail");
    if (is_undefined(_panel) || is_undefined(_content)
        || _body == -1 || _hint == -1 || _background == -1 || _tail == -1) return undefined;
    return {root: _root, panel: _panel, content: _content, body: _body,
        hint: _hint, background: _background, tail: _tail};
}

function __speech_ui_release(_owner) {
    if (!variable_global_exists("__speech_ui_owner") || global.__speech_ui_owner != _owner) return;
    // Release ownership before callbacks can create a replacement.
    global.__speech_ui_owner = noone;
    var _ui = __speech_ui_bind();
    if (is_undefined(_ui)) return;
    layer_text_text(_ui.body, "");
    layer_text_text(_ui.hint, "");
    layer_set_visible("SpeechLayer", false);
}

/// @description Map room units into the Display UI layer for one unrotated camera.
function __speech_ui_transform() {
    var _gw = display_get_gui_width(), _gh = display_get_gui_height();
    var _app = application_get_position();
    var _result = {sx: _gw / room_width, sy: _gh / room_height,
        ox: 0, oy: 0, left: 0, top: 0, right: _gw, bottom: _gh,
        panel_ox: _app[0] * _gw / max(1, _app[2] - _app[0]),
        panel_oy: _app[1] * _gh / max(1, _app[3] - _app[1])};
    if (!view_enabled) return _result;
    for (var _i = 0; _i < 8; _i++) {
        if (!view_visible[_i] || view_camera[_i] == -1) continue;
        var _camera = view_camera[_i];
        // The single primary viewport defines the render extent. The backing surface
        // can retain its old resolution after runtime viewport changes.
        var _sw = view_wport[_i], _sh = view_hport[_i];
        var _gx = _gw / max(1, _sw), _gy = _gh / max(1, _sh);
        _result.left = view_xport[_i] * _gx;
        _result.top = view_yport[_i] * _gy;
        _result.right = min(_gw, _result.left + view_wport[_i] * _gx);
        _result.bottom = min(_gh, _result.top + view_hport[_i] * _gy);
        _result.sx = view_wport[_i] * _gx / camera_get_view_width(_camera);
        _result.sy = view_hport[_i] * _gy / camera_get_view_height(_camera);
        _result.ox = _result.left - camera_get_view_x(_camera) * _result.sx;
        _result.oy = _result.top - camera_get_view_y(_camera) * _result.sy;
        break;
    }
    return _result;
}

function __speech_ui_sync(_bubble) {
    if (!speech_is_active(_bubble) || !__speech_anchor(_bubble)) return;
    // UI startup may follow room Create; End Step retries without losing the line.
    var _ui = __speech_ui_bind();
    if (is_undefined(_ui)) return;
    global.__speech_ui_owner = _bubble.id;
    var _style = __speech_ui_style();
    var _tail_sprite = layer_sprite_get_sprite(_ui.tail);
    var _tail_height = sprite_get_height(_tail_sprite) - _style.tail_overlap;
    var _t = __speech_ui_transform();
    var _w = _bubble.box_width * _t.sx, _h = _bubble.box_height * _t.sy;
    var _ax = _bubble.x * _t.sx + _t.ox, _ay = _bubble.y * _t.sy + _t.oy;
    var _bx = clamp(_ax - _w / 2, _t.left + _style.edge * _t.sx,
        max(_t.left + _style.edge * _t.sx, _t.right - _w - _style.edge * _t.sx));
    var _by = clamp(_ay - _h - _tail_height * _t.sy, _t.top + _style.edge * _t.sy,
        max(_t.top + _style.edge * _t.sy, _t.bottom - _h - _style.edge * _t.sy));
    // Display panels include window letterbox space; element setters use GUI space.
    flexpanel_node_style_set_position(_ui.panel, flexpanel_edge.left, _bx + _t.panel_ox, flexpanel_unit.point);
    flexpanel_node_style_set_position(_ui.panel, flexpanel_edge.top, _by + _t.panel_oy, flexpanel_unit.point);
    flexpanel_node_style_set_width(_ui.panel, _w, flexpanel_unit.point);
    flexpanel_node_style_set_height(_ui.panel, _h, flexpanel_unit.point);
    flexpanel_node_style_set_position(_ui.content, flexpanel_edge.left,
        (_bubble.box_width - _bubble.text_width) / 2 * _t.sx, flexpanel_unit.point);
    flexpanel_node_style_set_position(_ui.content, flexpanel_edge.top,
        _style.padding_y * _t.sy, flexpanel_unit.point);
    flexpanel_node_style_set_width(_ui.content, _bubble.text_width * _t.sx, flexpanel_unit.point);
    flexpanel_node_style_set_height(_ui.content, (_bubble.box_height - 2 * _style.padding_y) * _t.sy,
        flexpanel_unit.point);
    layer_text_font(_ui.body, _bubble.ui_font);
    layer_text_wrap(_ui.body, false);
    layer_text_halign(_ui.body, fa_left);
    layer_text_valign(_ui.body, fa_top);
    layer_text_xscale(_ui.body, _t.sx);
    layer_text_yscale(_ui.body, _t.sy);
    layer_text_framew(_ui.body, _bubble.text_width);
    layer_text_frameh(_ui.body, _bubble.text_height);
    layer_text_text(_ui.body, string_copy(_bubble.wrapped_text, 1, floor(_bubble.reveal_chars)));
    layer_text_font(_ui.hint, _bubble.ui_font);
    layer_text_xscale(_ui.hint, _t.sx);
    layer_text_yscale(_ui.hint, _t.sy);
    // Layer element setters take absolute UI coordinates, unlike panel positions.
    layer_text_x(_ui.hint, _bx + (_bubble.box_width - _bubble.hint_width) / 2 * _t.sx);
    layer_text_y(_ui.hint, _by + (_style.padding_y + _bubble.text_height + _style.hint_gap) * _t.sy);
    layer_text_blend(_ui.hint, make_colour_rgb(239, 218, 177));
    layer_text_text(_ui.hint, _bubble.config.close_mode == "click"
        && _bubble.reveal_chars >= string_length(_bubble.wrapped_text) ? "[ click ]" : "");
    var _tail_width = sprite_get_width(_tail_sprite);
    layer_sprite_xscale(_ui.tail, _t.sx);
    layer_sprite_yscale(_ui.tail, _t.sy);
    layer_sprite_x(_ui.tail, _bx + clamp(_ax - _bx, 14 * _t.sx, _w - 14 * _t.sx)
        + (sprite_get_xoffset(_tail_sprite) - _tail_width / 2) * _t.sx);
    layer_sprite_y(_ui.tail, _by + _h + (sprite_get_yoffset(_tail_sprite) - _style.tail_overlap) * _t.sy);
    layer_set_visible("SpeechLayer", true);
    flexpanel_calculate_layout(_ui.root, display_get_gui_width(), display_get_gui_height());
}

function __speech_ui_demo(_text) {
    var _element = layer_text_get_id("DemoLayer", "DemoInfo");
    if (_element == -1) return;
    layer_text_font(_element, fnt_speech_default);
    layer_text_x(_element, 48);
    layer_text_y(_element, 46);
    layer_text_text(_element, _text);
    layer_set_visible("DemoLayer", true);
}

