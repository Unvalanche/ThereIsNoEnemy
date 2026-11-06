if (state == "dropping") {
    var _hits = move_and_collide(0, fall_speed, obj_solid, fall_speed, 0, -1);
    if (array_length(_hits) > 0) {
        state = "landed";
        if (!is_undefined(on_landed)) on_landed();
    } else if (y > room_height) {
        show_error("bomb_drop: landing ground disappeared during drop", true);
    }
} 

else if (state == "exploding") {
    elapsed += delta_time / 1000000;
    if (elapsed >= explosion_seconds) {
        instance_destroy();
        exit;
    }
    var _progress = elapsed < explosion_grow_seconds
        ? elapsed / explosion_grow_seconds
        : 1 - (elapsed - explosion_grow_seconds) / (explosion_seconds - explosion_grow_seconds);
    var _scale = _progress * explosion_diameter
        / max(sprite_get_width(explosion_sprite), sprite_get_height(explosion_sprite));
    image_xscale = _scale;
    image_yscale = _scale;
}
