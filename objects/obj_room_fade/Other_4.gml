// Abort if something else leaves the source Room before our black-screen switch.
if (phase != "switch" || room != target_room) {
    instance_destroy();
    exit;
}
// A story arrival point replaces the Room start position, including as the current checkpoint.
if (!is_undefined(arrive_x)) {
    with (obj_player) {
        x = other.arrive_x;
        y = other.arrive_y;
        checkpoint_x = x;
        checkpoint_y = y;
    }
    with (obj_camera01) cut_to_follow();
}
phase = "arrival";
elapsed = 0;
opacity = 1;

