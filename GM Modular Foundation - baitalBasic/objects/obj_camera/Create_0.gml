view_enabled = true;
view_set_visible(0, true)


var _window_ratio = global.settingdata.window_ratio;

var _camera_width = 640;
var _camera_height = 180;

switch _window_ratio {
	
	case "16:9":
		
		_camera_width = 640;
		_camera_height = 360;		
		
	break;
	
	case "4:3":
		
		_camera_width = 640;
		_camera_height = 480;		
		
	break;	
	
}

var _window_scale = global.settingdata.window_scale;

while (display_get_width() < _camera_width*_window_scale or display_get_height() < _camera_height * _window_scale) {
	_window_scale--;
	if _window_scale == 1 {
		break;	
	}
}

window_set_size(_camera_width * _window_scale, _camera_height * _window_scale);
window_center();

window_set_fullscreen(global.settingdata.window_is_fullscreen);
display_reset(global.settingdata.window_aa, global.settingdata.window_is_vsync);

camera_set_view_size(view_camera[0], _camera_width, _camera_height)

var _render_scale = global.settingdata.render_scale;

surface_resize(application_surface, _render_scale * _camera_width, _render_scale * _camera_height);

display_set_gui_size(_camera_width, _camera_height);