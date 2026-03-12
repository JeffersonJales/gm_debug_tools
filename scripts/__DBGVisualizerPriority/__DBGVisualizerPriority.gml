function __DBGVisualizerPriority(){
	array_push(__d_visualizer_sections, dbg_section("Priority", true));
	
	var _priority = __d_visualizer_id;
	var _size = ds_priority_size(_priority);
	
	variable_instance_set(id, "__d_visualizer_priority_size", _size);
	dbg_watch(ref_create(id, "__d_visualizer_priority_size"), "Size");
	
	dbg_text_separator("", 1);
	
	// Copy Priority
	var _copy = ds_priority_create();
	ds_priority_copy(_copy, _priority);
	
	// Priority 
	var _count = 0;
	var _count_priority = 0;
	var _last_priority_value = -1;
	while(ds_priority_size(_copy) > 0){
		var _value_max = ds_priority_find_max(_copy);
		var _priority_value = ds_priority_find_priority(_copy, _value_max);

		var _value = ds_priority_delete_max(_copy);
		
		if(_last_priority_value != _priority_value){
			array_push(__d_visualizer_sections, dbg_section(string("Priority {0}", _priority_value), true));
			_last_priority_value = _priority_value;
			_count_priority = 0;
		}
		
		var _var_name = string("__d_visualizer_priority_{0}_{1}_{2}", _priority_value, _priority_value, _count);
		variable_instance_set(id, _var_name, _value);
		dbg_watch(ref_create(id, _var_name), string("Item {0}", _count_priority++));
		_count++;
	}
	
	ds_priority_destroy(_copy);
}