// Call in Draw before draw_self(): outlines this instance while it is the player's interaction target.
// Fog paints the sprite one solid colour; copies offset in 8 directions leave a ring outside the sprite.
function draw_interaction_outline() {
    if (!instance_exists(obj_player) || obj_player.interaction_target != id) return;
    gpu_set_fog(true, global.cfg.interact_outline_color, 0, 0);
    for (var _d = 1; _d <= global.cfg.interact_outline_width; _d++)  // every ring, so thin parts leave no gap
        for (var _dx = -1; _dx <= 1; _dx++)
            for (var _dy = -1; _dy <= 1; _dy++)
                if (_dx != 0 || _dy != 0)
                    draw_sprite_ext(sprite_index, image_index, x + _dx * _d, y + _dy * _d, image_xscale, image_yscale, image_angle, c_white, image_alpha);
    gpu_set_fog(false, c_white, 0, 0);
}
