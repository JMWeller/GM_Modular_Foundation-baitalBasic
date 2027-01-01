
load_translations();
function ui_preset_title(){
	


	var _newgame = new UIButton("newgame");
	_newgame.setup("New Game");

	var _loadgame = new UIButton("loadgame");
	_loadgame.setup("Load Game");

	var _config = new UIButton("config");
	_config.setup("Settings");
	_config.callback = obj_ui_manager.start_transition;
	_config.callback_arguments = [ui_preset_settings];

	var _exit = new UIButton("exit");
	_exit.setup("Exit");
	_exit.callback = game_end;
	

	add_element(_newgame);
	add_element(_loadgame);
	add_element(_config);
	add_element(_exit);


	organize_vertical(GUI_GAP_DEFAULT,display_get_gui_height()/4 + display_get_gui_height()/3, GUI_GAP_DEFAULT);
	organize_center(display_get_gui_width()/2)

}