player = noone;
bubble = noone;
// Edit these together to match the layout of your room.
nodes = ["Opening", "Bombs", "Dialogue", "End"];
thresholds = [0, 80, 180, 280];
fired = array_create(array_length(nodes), false);
queue = [];
next_node = 0;
active_node = "";

ChatterboxLoadFromFile("storyfiles/level_01.chatter", "level_01");

vm = ChatterboxCreate("level_01", true, id);
