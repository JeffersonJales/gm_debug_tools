function __DBGVisualizerList(){
	array_push(__d_visualizer_sections, dbg_section("List", true));
	
	
	var _list = __d_visualizer_id;
	var _size = ds_list_size(_list);
	
	variable_instance_set(id, "__d_visualizer_list_size", _size);
	dbg_watch(ref_create(id, "__d_visualizer_list_size"), "Size");
	
	dbg_text_separator("", 2);
	
	for(var i = 0; i < _size; i++){
		var _name = string("__d_visualizer_list_item_{0}", i); 
		variable_instance_set(id, _name, _list[| i]);
		dbg_watch(ref_create(id, _name), string("Item {0}", i));
	}
}