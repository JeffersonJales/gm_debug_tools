function DBGPathView(){
	DBGPathDestroy();
	
	__d_path_view = dbg_view("Path", true, 100, 100, 350, 300);
	
	var _paths = asset_get_ids(asset_path);
	var _path_names = array_map(_paths, function(item){ return path_get_name(item); });
	dbg_drop_down(ref_create(id, "__d_path_drop_down"), _path_names,"Path List");
	
	if(__d_path_drop_down == "" && array_length(_path_names) > 0){
		__d_path_drop_down = _path_names[0]
	}
	
	var _path_holders = UtilsInstanceFindAll(__obj_debugger_path);
	for(var i = 0; i < array_length(_path_holders); i++){
		var _inst = _path_holders[i]
		var _name = string("Delete: {0} : {1}", path_get_name(_inst.path), i);
		dbg_button(_name, ref_create(_inst, "destroy"), 300);
	}
}