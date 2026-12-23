function json_write(_struct, _filename){
	
	var _json = json_stringify(_struct);
	var _buffer = buffer_create(0, buffer_grow, 1);
	
	buffer_write(_buffer, buffer_string, _json);
	
	buffer_save(_buffer, _filename);
	
	buffer_delete(_buffer);
	
}