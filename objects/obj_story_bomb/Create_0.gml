// Replace these Sprite assets; bomb origin is bottom-centre, explosion origin is centre.
bomb_sprite = spr_story_bomb;
explosion_sprite = spr_story_explosion;
sprite_index = bomb_sprite;
mask_index = bomb_sprite;
image_speed = 0;
image_index = 0;
elapsed = 0;
state = "dropping";
explosion_diameter = 160;
explosion_seconds = 0.3;
explosion_grow_seconds = 0.1;
explode = function() {
    if (state != "landed") {
        show_error("bomb_explode: story bomb has not landed", true);
        return;
    }
    state = "exploding";
    elapsed = 0;
    sprite_index = explosion_sprite;
    image_index = 0;
    image_xscale = 0;
    image_yscale = 0;
};
