// Room Start runs after all room instances have been created.
player = instance_find(obj_player, 0);
// Every story Room has exactly one controller, so it also brings back a Room Keep.
room_keep_restore();
