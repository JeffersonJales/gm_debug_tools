function __DBGInspectorFilterSection(filter){
	dbg_set_view(__d_instance_search_view)
	
	UtilsDbgSectionDeleteExists(__d_instance_search_section)
	__d_instance_search_section = dbg_section("INSTANCES FILTERED", true);

	__d_instance_search_instances = [];
	
	// Is Empty
	if(string_length(string_trim(filter)) == 0) 
		return;
	
	// Filter By Id or Name
	var _all = UtilsInstanceFindAll(all);
	var _id = -1;
	try{_id = int64(filter)}catch(err){}
	
	for(var i = 0; i < array_length(_all); i++){
		var _inst = _all[i];
		if(!instance_exists(_inst))
			continue;
		
		if(string_pos(filter, object_get_name(_inst.object_index)) > 0 || _inst.id == _id){
			array_push(__d_instance_search_instances, _inst);
		}
	}
	
	// When clicking the instance, setup a method on it
	var _inst;
	var _count = 0;
	repeat(array_length(__d_instance_search_instances)){
		_inst = __d_instance_search_instances[_count++]
		variable_instance_set(_inst, "__d_instance_variables", method(_inst, __DBGInspectorExec));
		
		/// Creating a button on view/section
		var _title = string("{0} : {1}", object_get_name(_inst.object_index), _inst);
		dbg_button(_title, ref_create(_inst, "__d_instance_variables"), 350);
	}
}