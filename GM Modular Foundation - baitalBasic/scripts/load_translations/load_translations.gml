enum LANGUAGES {
	EN ,
	ES	 
}

global.translation_language = LANGUAGES.EN;
global.translations = undefined;

function load_translations(_filename = "translations.csv"){
	
	if !is_undefined(global.translations) {
		ds_map_destroy(global.translations);	
	}
	
	var _t_grid = load_csv(_filename);
	
	global.translations = ds_map_create();
	
	for (var i = 0; i < ds_grid_height(_t_grid); ++i) {
		
		var _key = ds_grid_get(_t_grid, 0, i);
		var _value = ds_grid_get(_t_grid, global.translation_language + 1, i);
		
		ds_map_add(global.translations, _key, _value);
	}
	
	ds_grid_destroy(_t_grid);
	
}

function get_translation(_key = "error", _replacement_array = ["jimmy", "bob"]) {
	
	// replacement array works like "this is a translation, wow you are so cool {r0}, im just stupid {r1}."
	// the indexi in the array replace these
	
	if !ds_map_exists(global.translations, _key) or !ds_exists(global.translations, ds_type_map) {return _key};
	
	var _text = ds_map_find_value(global.translations, _key);
	
	if array_length(_replacement_array) > 0 {
		
		var i = 0;
		var _length = array_length(_replacement_array);
		while i < _length {
			var _to_replace_string = "{r" + string(i) + "}"; // {r0} then {r1}...	

			_text = string_replace(_text, _to_replace_string, string(_replacement_array[i]) );
			i++;
		}
		
		
		
	}
	return _text;
}