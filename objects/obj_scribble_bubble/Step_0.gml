if (state != "revealing" && state != "waiting") exit;
if (!instance_exists(actor)) { cancel(); exit; }

body.pre_update_typist(typist);
if (state == "revealing" && typist.get_state() >= 1) state = "waiting";
