if global.gamepad == -1 {
	global.ui_cx = device_mouse_x_to_gui(0);
	global.ui_cy = device_mouse_y_to_gui(0);
	
	with global.control_keyboard {
		
		global.ui_pressing = check(ui_activate);
		global.ui_pressed = check_pressed(ui_activate);
		
	}
	
}
else {
		
}

if array_length(elements) > 0 {
	var _new_hovered_element = get_topmost_element();
	
	if _new_hovered_element != global.ui_hovered_element {
		
		if !is_undefined(global.ui_hovered_element) {
			global.ui_hovered_element.on_hover_end();	
		}
		
		global.ui_hovered_element = _new_hovered_element;
	}
	
	if !is_undefined(global.ui_hovered_element) {
		global.ui_hovered_element.on_hover();	
	}
}