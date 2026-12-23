function json_read(_filename){
	
	if !file_exists(_filename) {return {};}
	
	var _buffer = buffer_load(_filename);
	
	var _json = buffer_read(_buffer, buffer_string);
	
	_json = json_parse(_json);
	
	return _json;
	
}