function UIButton(_id = undefined) : UIText(_id = undefined) constructor {
	
	id = _id;
	
	callback = function(){};
	callback_arguments = [];
	
	press_lock = false;
	disabled = false;
	
	static on_hover = function() {
	
		if disabled {
			image_index = 3;
			exit;
		}
		
		image_index = 0;
		if press_lock {
			text_y_offset = 2;
			image_index = 2;
			if !global.ui_pressing {
				method_call(callback, callback_arguments);
				press_lock = false;
			}
		}
		else {	
			text_y_offset = -1;
			image_index = 1;
			if global.ui_pressed {
				press_lock = true;	
			}		
		}
	
	};
	static on_hover_end = function() {
		image_index = 0;
		text_y_offset = 0;
		
		if disabled {
			image_index = 3;
		}
		
		press_lock = false;
	};
	
	static setup = function(_text, _is_localized = true, _localization_array = {}, _is_centered = true, _callback = function(){}) {
		
		set_text(_text, _is_localized, _localization_array);
		is_text_centered = _is_centered;
		callback = _callback;
		autosize(GUI_GAP_DEFAULT);
	}
}