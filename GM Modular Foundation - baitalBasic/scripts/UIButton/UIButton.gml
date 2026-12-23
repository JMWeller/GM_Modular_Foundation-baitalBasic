function UIButton(_id = undefined) : UIText(_id = undefined) constructor {
	
	id = _id;

	is_draw_sprite = true;
	is_text_centered = true;
	
	press_lock = false;
	
	callback = function(){};
	
}