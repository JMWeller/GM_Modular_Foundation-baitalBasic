function UIPanel() : UIElement() constructor {
	
	elements = [];
	
	static add_element = function(_element) {
		if array_contains(elements, _element) {exit;}
		_element.panel = self;
		array_push(elements, _element);
	}
	
	static find_element = function(_id) {
		var _element_amount = array_length(elements);
		for (var i = 0; i < _element_amount; ++i) {

		    if elements[i].id == _id {
							
				return elements[i];	
			}
		}
		return undefined;
	}
	
	static delete_element = function(_id) {

		for (var i = 0; i < array_length(elements); i++) {
		    if array_get(elements, i).id == _id {
				var _el = elements[i];
				elements[i].clean();
				array_delete(elements, i, 1);
				delete _el;	
			}
		}
	}
	
	static clean = function() {
		while (array_length(elements) > 0) {
			elements[0].clean();
			array_delete(elements, 0, 1);
			delete elements[0];	
		}
	}
	
	static draw = function(_xoffset = 0, _yoffset = 0) {
		
		var _element_amount = array_length(elements);

		var _x = x + _xoffset;
		var _y = y + _yoffset;
		
		/*
		for (var i = _element_amount; i > 0; i--) {
			elements[i].draw(_x, _y);
		}
		*/

		draw_sprite_stretched(sprite_index, image_index, _x, _y, sprite_width, sprite_height);

		for (var i = 0; i < _element_amount; ++i) {
			elements[i].draw(_x, _y);
		}
		
	}
	
	// utility
	
	static utility_children_layout_horizontal = function(_start_x, _common_y, _gap, _range_start = 0, _range_end = array_length(elements)) {
		
		var _element_amount = array_length(elements);
		
		var _x = _start_x;
		var _y = _common_y;
		
		for (var i = _range_start; i < _range_end; ++i) {
			var _element = elements[i];
			var _w = _element.sprite_width;
			_element.set_position(_x, _y);
			_x += _w + _gap;
		}
		
	}
	
	
}