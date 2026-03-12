function DBGCustomFunctionsCreate(){
	__d_custom = undefined;
	
	__d_custom_refs = [];
	__d_custom_names = [];
	DBGCustomFunctions();

	var _ids = variable_instance_get_names(id);
	for(var i = 0; i < array_length(_ids); i++){
		if(string_pos("__dcustom_", _ids[i]) <= 0 )
			continue;
		
		var _ref = ref_create(id, _ids[i]);
		array_push(__d_custom_refs, _ref);
		array_push(__d_custom_names, string_replace(_ids[i], "__dcustom_", ""));
	}
}