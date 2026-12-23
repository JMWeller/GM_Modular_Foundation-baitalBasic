global.gamepad = -1;

enum GAMEPAD_CONTROL_TYPE {
	BUTTON,
	AXIS,
}

function ControlGamepad() constructor {
	
	movement_horizontal = [gp_axislh, GAMEPAD_CONTROL_TYPE.AXIS];
	movement_vertical = [gp_axislv, GAMEPAD_CONTROL_TYPE.AXIS];
	
	action_use = [gp_shoulderrb, GAMEPAD_CONTROL_TYPE.BUTTON];
	
	static check = function(_key) {
		
		switch _key[1] {
			
			case GAMEPAD_CONTROL_TYPE.BUTTON:
				return gamepad_button_check(global.gamepad, _key[0] );
			
			case GAMEPAD_CONTROL_TYPE.AXIS:
				return gamepad_axis_value(global.gamepad, _key[0] );
			
		
		}
	}
	static check_pressed = function(_key) {
		
		switch _key[1] {
			
			case GAMEPAD_CONTROL_TYPE.BUTTON:
				return gamepad_button_check_pressed(global.gamepad, _key[0] );
			
			case GAMEPAD_CONTROL_TYPE.AXIS:
				return gamepad_axis_value(global.gamepad, _key[0] );
			
		
		}
	}
	
}

global.control_gamepad = new ControlGamepad(); 