function __DBGInspectorExec(){
	var _title = string("{0} : {1}", object_get_name(id.object_index), id);
	var _view_inst = dbg_view(_title, true, 400, 50, 400, 400)
	with(__OBJ_DEBUGGER) array_push(__d_instance_search_windows, _view_inst);
	
	__DBGInspectorInstance(id, DBG_INSTANCE_STRUCT_DEPTH, true); 
}		