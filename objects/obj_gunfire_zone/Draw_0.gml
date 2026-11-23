var _current_alpha = 1;

if (trigger == true) {
    if (coldown % 20 < 10) {
        _current_alpha = 0.6; 
    } else {
        _current_alpha = 0.3;
    }
} else {
    _current_alpha = 0.2;
}

image_alpha = _current_alpha;

draw_set_color(c_red);
draw_set_alpha(_current_alpha); 

draw_rectangle(left_edge, top_edge, right_edge, bottom_edge, false);

draw_set_alpha(1); 
draw_set_color(c_white);

if(trigger = true)
{
	draw_self()	
}