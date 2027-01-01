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

if is_transitioning_out {
	if transition_amount != 0 {
		transition_amount = lerp(transition_amount, 0, transition_speed*2);
	}
	else {
		if !is_undefined(transition_out_preset_script) {
			clear_elements();
			script_execute(transition_out_preset_script);	
			is_transitioning_out = false;
		}
		else {
			clear_elements();
			instance_destroy()
		}
	}
	exit;
}

if transition_amount != 1 {
	transition_amount = lerp(transition_amount, 1, transition_speed);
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
	
	for (var i = 0; i < array_length(elements) ; ++i) {
		elements[i].step();
	}		
	
}