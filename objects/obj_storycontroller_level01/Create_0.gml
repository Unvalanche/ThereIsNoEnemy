player = noone;
bubble = noone;
speech_hold_seconds = global.cfg.speech_hold_seconds;

ChatterboxLoadFromFile("storyfiles/level_01.chatter", "level_01");

vm = ChatterboxCreate("level_01", true, id);
