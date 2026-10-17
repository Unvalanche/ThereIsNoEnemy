if (state != "revealing" && state != "waiting") exit;
if (!instance_exists(actor)) { cancel(); exit; }

revealing_at_step_start = state == "revealing";
body.pre_update_typist(typist);
if (state == "revealing" && typist.get_state() >= 1) {
    state = "waiting";
    remaining_seconds = hold_seconds;
} else if (state == "waiting") {
    remaining_seconds -= delta_time / 1000000;
    if (remaining_seconds <= 0) state = "completed";
}
