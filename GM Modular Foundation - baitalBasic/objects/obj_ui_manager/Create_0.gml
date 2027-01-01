global.ui_cx = 0;
global.ui_cy = 0;

global.ui_scroll = 0;
global.ui_hovered_element = undefined;
global.ui_pressing = false;
global.ui_pressed = false;

transition_amount = 0;
transition_speed = .2;
is_transitioning_out = false;
transition_out_preset_script = undefined; // when transitioning out is complete, will the manager load a new preset?

elements = [];

find_element_struct = function(_id) {
	for (var i = 0; i < array_length(elements) ; ++i) {
		if elements[i].id == _id {
			return elements[i];
		}	
	}	
	return undefined;	
}
find_element_index = function(_id) {
	for (var i = 0; i < array_length(elements) ; ++i) {
		if elements[i].id == _id {
			return i;
		}	
	}	
	return undefined;	
}

delete_element = function(_id) {
	
	if !is_undefined(find_element_struct(_id)) {
		var _i = find_element_index(_id);
		delete elements[_i];
		array_delete(elements, _i, 1);
	}
		
}

clear_elements = function() {

	for (var i = 0; i < array_length(elements) ; ++i) {
		delete elements[i];	
	}	
	array_delete(elements, 0, array_length(elements));

}

add_element = function(_element) {
	_element.manager = id;
	array_push(elements, _element);
}

get_topmost_element = function() {
	
	for (var i = array_length(elements) - 1; i >= 0 ; i--) {
	    if elements[i].get_hovering(global.ui_cx, global.ui_cy) {
			return elements[i];	
		}
	}
	
	return undefined;
}

start_transition = function(_transition_out_preset = undefined) {
	is_transitioning_out = true;
	transition_out_preset_script = _transition_out_preset;
}

organize_vertical = function(_common_x, _start_y, _gap = GUI_GAP_DEFAULT, _start = 0, _end = array_length(elements)) {
	
	var _x = _common_x;	
	var _y = _start_y;	
	
	for (var i = _start; i < _end; ++i) {
		elements[i].set_position(_x, _y);
		_y += elements[i].sprite_height + _gap;
	}	
	
}
	
	
organize_center = function(_x, _start = 0, _end = array_length(elements)) {
	
	for (var i = _start; i < _end; ++i) {
		elements[i].set_position(_x - elements[i].sprite_width/2, elements[i].y);

	}		
}