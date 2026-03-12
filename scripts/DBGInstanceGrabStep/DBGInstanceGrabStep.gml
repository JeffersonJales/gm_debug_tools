function DBGInstanceGrabStep(){
	if(!is_debug_overlay_open()){
		return;
	}
	
	/// Search for instance
	if(DBG_PRESSED_MOUSE_LEFT){
		if(__d_instance_grab == noone){
			var _inst = collision_point(mouse_x, mouse_y, all, false, true);	
			__d_instance_grab = _inst;
			
			if(__DBGInstanceGrabCheckInstance(_inst))
				__d_instance_grab.__di_left_click();
		}
	}
	
	if(DBG_RELEASE_MOUSE_LEFT){
		if(__DBGInstanceGrabCheckInstance(__d_instance_grab))
			__d_instance_grab.__di_left_release();
			
		__d_instance_grab = noone;
	}
	
	// Instance not found
	if(__d_instance_grab == noone || !instance_exists(__d_instance_grab)){
		__d_instance_grab = noone;
		return;
	}
	
	var _have_data = __DBGInstanceGrabCheckInstance(__d_instance_grab)
	if(!_have_data) with(__d_instance_grab) DBGInstanceGrabInstCreate()

	// Move Instance
	var _moved = false;
	if(__d_instance_grab.phy_active){
		var _moved = 
			__d_instance_grab.phy_position_x != mouse_x ||
			__d_instance_grab.phy_position_y != mouse_y;

		__d_instance_grab.phy_position_x = mouse_x;
		__d_instance_grab.phy_position_y = mouse_y;
	}
	else {
		var _moved = 
			__d_instance_grab.x != mouse_x ||
			__d_instance_grab.y != mouse_y;
		
		__d_instance_grab.x = mouse_x;
		__d_instance_grab.y = mouse_y;
	}
	
	if(_moved)
		__d_instance_grab.__di_on_move();
	
	static _func_execute = function(_wheel_value, _on_ctrl, _on_shift, _str_func){
		if(_on_ctrl) variable_instance_get(__d_instance_grab, _str_func + "_ctrl")(_wheel_value);
		else if(_on_shift) variable_instance_get(__d_instance_grab, _str_func + "_shift")(_wheel_value);
		else variable_instance_get(__d_instance_grab, _str_func)(_wheel_value);
	}
		
	var _wheel = DBG_MOUSE_WHEEL_VALUE;
	var _on_ctrl = DBG_KEY_CTRL; 
	var _on_shift = DBG_KEY_SHIFT;
	
	if(_wheel != 0){
		if(DBG_CHECK_MOUSE_SIDE1){
			_func_execute(_wheel, _on_ctrl, _on_shift, "__di_wheel_side1");
		}
		else if(DBG_CHECK_MOUSE_SIDE2){
			_func_execute(_wheel, _on_ctrl, _on_shift, "__di_wheel_side2");
		}
		else{
			_func_execute(_wheel, _on_ctrl, _on_shift, "__di_wheel");
		}
	}
}