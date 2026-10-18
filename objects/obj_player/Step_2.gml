// All normal Step movement, including the corpse's independent fall, has finished.
if (grabbed_corpse != noone) {
    if (!instance_exists(grabbed_corpse)) release_corpse();
    else if (!corpse_in_range(grabbed_corpse)) release_corpse();
}
