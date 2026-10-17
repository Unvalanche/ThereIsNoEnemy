player = noone;
bubble = noone;
speech_hold_seconds = 3;
// Edit these together to match the layout of your room.
nodes = ["Opening", "Bombs", "Dialogue", "End"];
thresholds = [0, 80, 180, 280];
fired = array_create(array_length(nodes), false);

ChatterboxLoadFromFile("storyfiles/level_01.chatter", "level_01");

vm = ChatterboxCreate("level_01", true, id);
