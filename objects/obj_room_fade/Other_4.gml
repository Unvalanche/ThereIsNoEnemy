// Abort if something else leaves the source Room before our black-screen switch.
if (phase != "switch" || room != target_room) {
    instance_destroy();
    exit;
}
phase = "arrival";
elapsed = 0;
opacity = 1;

