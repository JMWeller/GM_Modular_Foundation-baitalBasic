function struct_overwrite(_reciever, _giver){
	with _reciever {
		
		struct_foreach(_giver, function(_name, _value) {
			if struct_exists(other, _name) {
				var _static = undefined;
				if is_struct(struct_get(other, _name)) {
					_static = static_get(struct_get(other, _name));	
				}
				
				struct_set(other, _name, _value );
				
				if !is_undefined(_static) { // sets the static because im fucking sick of doing it 
					static_set(_value, _static);	
				}
			}
		});
	};
}