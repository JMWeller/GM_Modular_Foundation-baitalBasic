

function ui_preset_settings(){
	
	var _box = new UIElement("bg");
	_box.sprite_width = 256;
	_box.sprite_height = 256;

	var _back = new UIButton("Back");
	_back.setup("Back");
	_back.callback = obj_ui_manager.start_transition;
	if room == r_title {
		_back.callback_arguments = [ui_preset_title]
	}
	
	var _audio = new UIButton("Audio");
	_audio.setup("Audio");

	var _video = new UIButton("Video");
	_video.setup("Video");

	var _gameplay = new UIButton("Gameplay");
	_gameplay.setup("Gameplay");


	add_element(_box);
	add_element(_back);
	add_element(_audio);
	add_element(_video);
	add_element(_gameplay);

	organize_vertical(GUI_GAP_DEFAULT,GUI_GAP_DEFAULT, GUI_GAP_DEFAULT, 1);
	
}