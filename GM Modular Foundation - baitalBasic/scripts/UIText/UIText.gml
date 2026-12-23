function UIText(_id = undefined) : UIElement(_id = undefined) constructor {
	id = _id;
	
	is_draw_sprite = true;
	is_text_centered = true;
	
	text_x_offset = 0;
	text_y_offset = 0;
	
	font = f_text01;
	text = "unset";
	
	static set_text = function(_text, _localize = true, _localize_replacement_array = []) {
		
		if _localize {
			_text = get_translation(_text, _localize_replacement_array);	
		}
		
		text = _text;
		
	}
	
	draw_halign = fa_left;
	draw_valign = fa_top;
	
	
	
	static draw = function(_xoffset = 0, _yoffset = 0) {
		
		if is_draw_sprite {
			draw_sprite_stretched(sprite_index, image_index, x + _xoffset, y + _yoffset, sprite_width, sprite_height);
		}
		
		draw_set_font(font);
		
		if !is_text_centered {
			draw_set_halign(draw_halign);
			draw_set_halign(draw_valign);
			
			draw_text(x + text_x_offset, y + text_y_offset, text);
					
		}
		else {
			
			draw_set_halign(fa_center);
			draw_set_valign(fa_middle);
			
			draw_text(x + sprite_width/2, y + sprite_height/2, text);
			
		}
		
		draw_set_halign(fa_left);
		draw_set_halign(fa_top);	
	}
	
	static autosize = function(_gap = 4) {
		
		draw_set_font(font);
		var _tw = string_width(text);
		var _th = string_height(text);
		sprite_width = _tw + _gap*2;
		sprite_height = _th + _gap*2;
	}
}