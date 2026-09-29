player = inst_tutorial_player;
npc = inst_tutorial_npc;
dialogue = noone;
finished_count = 0;

on_line_done = function() {
    finished_count++;
    show_debug_message("Finished lines: " + string(finished_count));
};