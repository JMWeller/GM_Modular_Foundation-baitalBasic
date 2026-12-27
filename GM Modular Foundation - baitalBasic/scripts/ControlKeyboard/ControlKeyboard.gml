enum KEYBOARD_CONTROL_TYPE {
	KEYBOARD,
	MOUSE,
}

function ControlKeyboard() constructor {
	
	movement_up = [ord("W"), KEYBOARD_CONTROL_TYPE.KEYBOARD];
	movement_down = [ord("S"), KEYBOARD_CONTROL_TYPE.KEYBOARD];
	movement_left = [ord("A"), KEYBOARD_CONTROL_TYPE.KEYBOARD];
	movement_right = [ord("D"), KEYBOARD_CONTROL_TYPE.KEYBOARD];
	
	action_use = [mb_left, KEYBOARD_CONTROL_TYPE.MOUSE];
	
	ui_activate = [mb_left, KEYBOARD_CONTROL_TYPE.MOUSE]
	
	static check = function(_key) {
		
		switch _key[1] {
			
			case KEYBOARD_CONTROL_TYPE.KEYBOARD:
				return keyboard_check( _key[0] );
			
			case KEYBOARD_CONTROL_TYPE.MOUSE:
				return mouse_check_button( _key[0] );
		}
	}
	static check_pressed = function(_key) {
		
		switch _key[1] {
			
			case KEYBOARD_CONTROL_TYPE.KEYBOARD:
				return keyboard_check_pressed( _key[0] );
			
			case KEYBOARD_CONTROL_TYPE.MOUSE:
				return mouse_check_button_pressed( _key[0] );
		}
	}
		
}

global.control_keyboard = new ControlKeyboard(); 
