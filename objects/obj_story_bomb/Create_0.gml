// Replace these Sprite assets; bomb origin is bottom-centre, explosion origin is centre.
bomb_sprite = spr_story_bomb;
explosion_sprite = spr_story_explosion;
sprite_index = bomb_sprite;
mask_index = bomb_sprite;
image_speed = 0;
image_index = 0;
elapsed = 0;
state = "dropping";
fall_speed = global.cfg.bomb_fall_speed;
explosion_diameter = global.cfg.bomb_explosion_diameter;
explosion_seconds = global.cfg.bomb_explosion_seconds;
explosion_grow_seconds = global.cfg.bomb_explosion_grow_seconds;
explode = function() {
    if (state != "landed") {
        show_error("bomb_explode: story bomb has not landed", true);
        return;
    }
    state = "exploding";
    elapsed = 0;
    audio_play_sound_at(snd_bomb, x, y, 0, global.audio_falloff_ref, global.audio_falloff_max, 1, false, 70);
    sprite_index = explosion_sprite;
    image_index = 0;
    image_xscale = 0;
    image_yscale = 0;
};
