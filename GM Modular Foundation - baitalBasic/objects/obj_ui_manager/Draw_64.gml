draw_set_alpha(transition_amount)	
for (var i = 0; i < array_length(elements) ; ++i) {
	elements[i].draw();
}
draw_set_alpha(1)	

draw_circle(global.ui_cx, global.ui_cy, 4, true)
//draw_text(10,10, global.ui_hovered_element)