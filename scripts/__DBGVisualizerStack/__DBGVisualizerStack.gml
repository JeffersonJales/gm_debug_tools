function __DBGVisualizerStack(){
	array_push(__d_visualizer_sections, dbg_section("Stack", true));
	
	var _stack = __d_visualizer_id;
	var _size = ds_stack_size(_stack);
	
	variable_instance_set(id, "__d_visualizer_stack_size", _size);
	dbg_watch(ref_create(id, "__d_visualizer_stack_size"), "Size");
	
	dbg_text_separator("", 1);
	
	// Copy Stack to pop
	var _copy = ds_stack_create();
	ds_stack_copy(_copy, _stack);
	
	// Queue Section
	var _item = ds_stack_pop(_copy);
	var _count = 0;
	while(_item != undefined){
		var _name = string("__d_visualizer_stack_item_{0}", _count); 
		variable_instance_set(id, _name, _item);
		dbg_watch(ref_create(id, _name), string("Item {0}", _count));
		_count++;
		
		_item = ds_stack_pop(_copy)
	}
	
	ds_stack_destroy(_copy);
}
