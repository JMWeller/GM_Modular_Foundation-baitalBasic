function UISliderVertical(_id = undefined) : UIElement(_id = undefined) constructor {
	id = _id;
	
	elements = [];
	
	value = 0;
	value_maximum = 16 * 64;
	value_step = .05
	
	
	press_lock = false;
	
	sprite_width = 16;
	sprite_height = display_get_gui_height();

	static on_hover = function() {
		
		image_index = 1;

		if !press_lock {	
			text_y_offset = -1;
			image_index = 1;
			if global.ui_pressing {
				press_lock = true;	
			}		
		}
	
	};
	
	static on_hover_end = function() {
		image_index = 0;
	
	};	
	
	static step = function() {
		
		if press_lock {
			image_index = 2;
			if !global.ui_pressing {
				press_lock = false;	
				image_index = 0;
			}
			
			var _endpoint = y + sprite_height - sprite_width;
			var _startpoint = y;
			var _distance = _endpoint - _startpoint;
			
			var _last_value = value;
			
			var _d = 1 + (_startpoint + (global.ui_cy - sprite_width/2) - _endpoint)/_distance
			
			value = value_maximum*_d ;
			
			value = floor(value / value_step) * value_step
			
			value = clamp(value, 0, value_maximum);
			
			var _value_difference = _last_value - value;
			
			for (var i = 0; i < array_length(elements); ++i) {
			    elements[i].y += _value_difference;
			}
			
			
		}
		
	}	
	
static draw = function(_xoffset = 0, _yoffset = 0) {
		
		var _x = x + _xoffset;	
		var _y = y + _yoffset;	
		
		draw_sprite_stretched(sprite_index, 3, x + _xoffset, y + _yoffset, sprite_width, sprite_height);
		
		var _p = (value) / (value_maximum);
			var _endpoint = y + sprite_height - sprite_width;
			var _startpoint = y;
			var _distance = _endpoint - _startpoint;
		var _slider_y = _distance*_p;
		
		draw_sprite_stretched(sprite_index, 4, x + _xoffset, y + _yoffset + _slider_y, sprite_width, sprite_width);


	}	
	
}