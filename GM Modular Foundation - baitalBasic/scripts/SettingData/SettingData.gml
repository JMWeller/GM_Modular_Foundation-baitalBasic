function SettingData() constructor {
	
	window_ratio = "16:9";
	window_is_fullscreen = false;
	window_aa = 0;
	window_is_vsync = false;
	
	window_scale = 2;
	render_scale = 1;
	
	control_keyboard = new ControlKeyboard();
	control_gamepad = new ControlGamepad(); 
	
	language = LANGUAGES.EN;
	
	static save = function() {
		json_write(self, "settingdata.btl");
	}
	static load = function() {
		var _struct = json_read( "settingdata.btl");
		
		struct_overwrite(self, _struct);

		static_set(_struct, static_get(self));
				
		struct_overwrite(global, self);		
		
		
		with obj_camera {
			event_perform(ev_create, 0);	
		}
		
		load_translations();
	}
	
}
global.settingdata = new SettingData(); 