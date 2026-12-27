#macro GUI_GAP_DEFAULT 4
function UIElement(_id = undefined) constructor {
	
	manager = undefined;
	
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
	
	static autosize = function(_gap) {};
	
	static get_hovering = function(_cx, _cy, _xoffset = 0, _yoffset = 0) {
		var _x = x + _xoffset;
		var _y = y + _yoffset;
		
		return point_in_rectangle(_cx, _cy, _x, _y, _x + sprite_width, _y + sprite_height);
	}
	
	static on_hover = function() {};
	static on_hover_end = function() {};
	
	static setup = function(_sprite, _sprite_index, _width, _height) {}
}