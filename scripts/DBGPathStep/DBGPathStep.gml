function DBGPathStep(){
	if(!dbg_view_exists(__d_path_view)) return;
	
	if(!DBG_PRESSED_MOUSE_MIDDLE) return;
	if(__d_path_drop_down == "") return;	
	
	var _asset = asset_get_index(__d_path_drop_down);
	if(asset_get_type(_asset) != asset_path) return;
	
	var _path = instance_create_depth(mouse_x, mouse_y, DBG_DEPTH, __obj_debugger_path);
	_path.path = _asset;
	
	with(_path)
		__DBGInspectorExec();
	
	DBGPathView();
}