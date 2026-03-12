function DBGInstanceSpawnerStep(){
	if(!dbg_view_exists(__d_spawner)) return;
	
	var _wheel = DBG_MOUSE_WHEEL_VALUE;
	if(_wheel != 0){
		var _len = array_length(__d_spawner_list)
		var _destiny = __d_spawner_i + 1 * _wheel;
		
		if(_len <= 0) return;
		
		if(_destiny < 0) 
			__d_spawner_i = _len - 1;
		else if (_destiny >= _len) 
			__d_spawner_i = 0;
		else 
			__d_spawner_i = _destiny;
			
		__DBGInstanceSpawnerSet();
	}
	
	if(!DBG_PRESSED_MOUSE_MIDDLE) return;
	
	instance_create_depth(mouse_x, mouse_y, 0, __d_spawner_list[__d_spawner_i]);
}