if (!armed) exit;

if (place_meeting(x, y, obj_player)
    || place_meeting(x, y, obj_deadman_interactable)
    || place_meeting(x, y, obj_box_interactable))
{
    // Disarm first so a lethal blast's respawn re-arms this tripwire too.
    armed = false;
    visible = false;
    // shortcut: borrows the story bomb's explosion visual; replace once a mine sprite exists.
    with (instance_create_depth(x, y, depth - 1, obj_story_bomb))
    {
        state = "landed";
        explosion_diameter = other.blast_radius * 2;
        explode();
    }
    var _player = collision_circle(x, y, blast_radius, obj_player, false, true);
    if (_player != noone && _player.state != "control_locked") _player.respawn();
    // A corpse that set off the mine is blown away; respawn_at_checkpoint brings it back unless a checkpoint was passed since.
    var _corpse = instance_place(x, y, obj_deadman_interactable);
    if (_corpse != noone) instance_deactivate_object(_corpse);
}
