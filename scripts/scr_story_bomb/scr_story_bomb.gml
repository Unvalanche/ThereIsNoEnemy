function story_bomb_create(_player, _on_landed = undefined) {
    if (!instance_exists(_player)) {
        show_error("DropBombBehindPlayer: required player is missing", true);
        return noone;
    }
    if (instance_exists(obj_story_bomb)) {
        show_error("DropBombBehindPlayer: a story bomb already exists", true);
        return noone;
    }
    // Start just above the visible view so ceilings outside the camera cannot catch the bomb.
    // Draw behind the existing actor without changing its Sprite or depth.
    return instance_create_depth(_player.x - 20, camera_get_view_y(view_camera[0]) - 32, _player.depth + 1,
        obj_story_bomb, { on_landed: _on_landed });
}
