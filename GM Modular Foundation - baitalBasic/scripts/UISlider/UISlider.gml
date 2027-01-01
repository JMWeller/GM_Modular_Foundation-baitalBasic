enum SLIDER_DISPLAY_TYPE {
		
	RAW,
	PERCENTAGE,
	INT,
	OUTOF
	
}

function UISlider(_id = undefined) : UIText(_id = undefined) constructor {
	id = _id;
	
	value_maximum = 1;
	value_minimum = 0;
	value_step = .01;
	value = .5;
	
	press_lock = false;
	disabled = false;
	
	changes_made = false;
	
	sprite_width = 128;
	sprite_height = 24;
	
	text = "UNSET SETTING"
	
	display_type = SLIDER_DISPLAY_TYPE.PERCENTAGE;
	
	static draw = function(_xoffset = 0, _yoffset = 0) {
		
		var _x = x + _xoffset;	
		var _y = y + _yoffset;	
		
		draw_sprite_stretched(sprite_index, 3, x + _xoffset, y + _yoffset, sprite_width, sprite_height);
		
		var _p = (value + value_minimum) / (value_maximum + value_minimum);
		var _endpoint = x + sprite_width - sprite_height;
		var _startpoint = x;
		var _distance = _endpoint - _startpoint;
		var _slider_x = _distance*_p;
		
		draw_sprite_stretched(sprite_index, 4, x + _xoffset + _slider_x, y + _yoffset, sprite_height, sprite_height);

		draw_set_halign(fa_center);
		draw_set_valign(fa_middle);
		draw_set_font(font);
		
		var _str = string(value);
		
		switch display_type {
			
			case SLIDER_DISPLAY_TYPE.INT:
				_str = string(floor(value));
			break;
			case SLIDER_DISPLAY_TYPE.PERCENTAGE:
				_str = string(round(value * 100) ) + "%";
			break;
			case SLIDER_DISPLAY_TYPE.OUTOF:
				_str = string(value) + " / " + string(value_maximum);
			break;
			
		}

		var _final_str = string(text) + ": " + _str;
		
		if changes_made {
			_final_str = "*" + _final_str;	
		}
		
		draw_set_colour(c_black);
		
		draw_text(x + sprite_width/2 + 1 , y + sprite_height/2 + 1, _final_str);
		
		draw_set_colour(c_white);
		
		draw_text(x + sprite_width/2, y + sprite_height/2, _final_str);
		
		
		draw_set_valign(fa_top);
		draw_set_halign(fa_left);
	}
	
	static step = function() {
		
		if press_lock {
			image_index = 2;
			if !global.ui_pressing {
				press_lock = false;	
				image_index = 0;
			}
			
			var _endpoint = x + sprite_width - sprite_height;
			var _startpoint = x;
			var _distance = _endpoint - _startpoint;
			
			var _d = 1 + (_startpoint + (global.ui_cx - sprite_height/2) - _endpoint)/_distance
			
			value = value_maximum*_d + value_minimum;
			
			value = floor(value / value_step) * value_step
			
			value = clamp(value, value_minimum, value_maximum);
			
		}
		
	}
	
	static on_hover = function() {
	
		if disabled {
			image_index = 3;
			press_lock = false;
			exit;
		}
		
		image_index = 1;

		if !press_lock {	
			text_y_offset = -1;
			image_index = 1;
			if global.ui_pressing {
				press_lock = true;	
				changes_made = true;
			}		
		}
	
	};
	
	static on_hover_end = function() {
		image_index = 0;
		
		if disabled {
			image_index = 3;
		}
		
	};	

	static autosize = function(_gap) {
		draw_set_font(f_text01);
		sprite_width = string_width(string_upper(text) + ": 0.0000000000") + _gap*2;
		sprite_height = string_height(string_upper(text) + ": 0.0000000000") + _gap*2;
		
	}	
	
}