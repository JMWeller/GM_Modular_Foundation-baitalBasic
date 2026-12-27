function UIText(_id = undefined) : UIElement(_id = undefined) constructor {
	
	id = _id;
	
	text = "";
	
	text_x_offset = 0;
	text_y_offset = 0;
	
	static set_text = function(_text, _is_localized = true, _replacement_array = []) {
		var _t = _text;
		if _is_localized {
			_t = get_translation(_text, _replacement_array);	
		}
		text = _t;
	}
	
	text_color = c_white;
	font = f_text01;
	
	is_drawing_sprite = true;
	is_text_centered = true;
	
	static draw = function(_xoffset = 0, _yoffset = 0) {
		
		draw_sprite_stretched(sprite_index, image_index, x + _xoffset, y + _yoffset, sprite_width, sprite_height);
		
		draw_set_font(font)
		draw_set_colour(text_color);
		
		var _x = x + text_x_offset;
		var _y = y + text_y_offset;
		
		if is_text_centered {
			
			draw_set_halign(fa_center);	
			draw_set_valign(fa_middle);	
			
			_x += sprite_width/2;
			_y += sprite_height/2;
			
		}
		
		draw_text(_x, _y, text);	
		
		draw_set_halign(fa_left);	
		draw_set_valign(fa_top);	
		
		draw_set_colour(c_white);
		
	}	
	
	static autosize = function(_gap) {
		draw_set_font(f_text01);
		sprite_width = string_width(text) + _gap*2;
		sprite_height = string_height(text) + _gap*2;
		
	}
	

}