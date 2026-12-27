
load_translations();
function ui_preset_title(){
	
	var _box = new UIElement("bg");
	_box.sprite_width = 256;
	_box.sprite_height = 256;

	var _newgame = new UIButton("newgame");
	_newgame.setup("New Game");
	_newgame.callback = obj_ui_manager.delete_element;
	_newgame.callback_arguments = ["loadgame"];

	var _loadgame = new UIButton("loadgame");
	_loadgame.setup("Load Game");

	var _config = new UIButton("config");
	_config.setup("Settings");

	var _exit = new UIButton("exit");
	_exit.setup("Exit");
	_exit.callback = game_end;

	add_element(_box);
	add_element(_newgame);
	add_element(_loadgame);
	add_element(_config);
	add_element(_exit);

	organize_vertical(GUI_GAP_DEFAULT,GUI_GAP_DEFAULT, GUI_GAP_DEFAULT, 1);
	
}