// Room Keep: a listed Room comes back exactly as the player left it. Memory only, not a save file.
// Keyed by room-editor instance id, which is the same every time the Room is entered.
global.room_keep = {};

function room_keep_listed() {
    return array_contains([BlockOut_BattleFieldNStreet_001], room);
}

/// @description Call at Room End. Records corpses, boxes, covers, armed tripwires, checkpoints and story triggers.
function room_keep_save() {
    if (!room_keep_listed()) return;
    var _keep = {};
    // Blown-away corpses are deactivated and exploded tripwires disarmed: leaving them out keeps them gone.
    with (obj_deadman_interactable) _keep[$ string(id)] = { x: x, y: y };
    with (obj_box_interactable) _keep[$ string(id)] = { x: x, y: y };
    with (obj_cover) _keep[$ string(id)] = { x: x, y: y };
    with (obj_tripwire) if (armed) _keep[$ string(id)] = { x: x, y: y };
    with (obj_checkpoint) _keep[$ string(id)] = { activated: activated };
    with (obj_story_trigger) _keep[$ string(id)] = { activated: activated };
    global.room_keep[$ room_get_name(room)] = _keep;
}

/// @description Call at Room Start, after all room instances exist. Does nothing on a Room's first visit.
function room_keep_restore() {
    var _keep = global.room_keep[$ room_get_name(room)];
    if (is_undefined(_keep)) return;
    with (obj_deadman_interactable) room_keep_apply(_keep);
    with (obj_box_interactable) room_keep_apply(_keep);
    with (obj_cover) room_keep_apply(_keep);
    with (obj_tripwire) room_keep_apply(_keep);
    with (obj_checkpoint) room_keep_apply(_keep);
    with (obj_story_trigger) room_keep_apply(_keep);
}

// Runs in the instance. Anything not recorded was gone when the player left.
function room_keep_apply(_keep) {
    var _rec = _keep[$ string(id)];
    if (is_undefined(_rec)) {
        // The survivor of a blown-away pair carries on alone; clearing its link also keeps Room Start from reporting it.
        if (variable_instance_exists(id, "linked") && instance_exists(linked)) linked.linked = noone;
        instance_destroy();
        return;
    }
    // Respawn resets to xstart/ystart, so the kept state becomes this visit's starting state.
    if (struct_exists(_rec, "x")) { x = _rec.x; y = _rec.y; xstart = x; ystart = y; }
    if (struct_exists(_rec, "activated")) activated = _rec.activated;
}
