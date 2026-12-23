function UIElement(_id = undefined) constructor {
	
	panel = undefined;
	
	id = _id;
	
	x = 0;
	y = 0;
	
	static set_position = function(_x, _y) {
		x = _x;	
		y = _y;	
	}
	
	sprite_index = spr_ui_box_01;
	image_index = 0;
	
	sprite_width = 16;
	sprite_height = 16;
	
	static draw = function(_xoffset = 0, _yoffset = 0) {
		
		draw_sprite_stretched(sprite_index, image_index, x + _xoffset, y + _yoffset, sprite_width, sprite_height);
		
	}
	
	static step = function(){};
	
	static clean = function(){};
	
	static autosize = function() {};
}