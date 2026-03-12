function __DBGInspectorTargetGetVariables(instace_or_struct, _depth = DBG_INSTANCE_STRUCT_DEPTH, disable_methods = false){
	if(_depth < 0)
		return;
	
	var _is_instance = !is_struct(instace_or_struct);
	
	var _keys = _is_instance ? 
		variable_instance_get_names(instace_or_struct) : 
		variable_struct_get_names(instace_or_struct);
		
	var _get_value = _is_instance ?
		variable_instance_get : 
		variable_struct_get;
	
	var _set_value = _is_instance ? 
		variable_instance_set : 
		variable_struct_set;
	
	var _structs = array_create(0);
	
	for(var i = 0; i < array_length(_keys); i++){
		var _is_private = 
			string_pos("__", _keys[i]) == 1 || _keys[i] == "ret" 
		
		if(_is_private){
			continue;
		}
		
		var _var_name = _keys[i];
		var _value = _get_value(instace_or_struct, _var_name);
		var _ref = ref_create(instace_or_struct, _var_name);
		var _typeof = typeof(_value);
		switch(_typeof){
			case "number":
					//dbg_colour(_ref, _var_name)
					dbg_text_input(_ref, _var_name, "r"); 
				break;
				
			case "string": 
				dbg_text_input(_ref, _var_name, "s"); 
				break;
					
			case "bool":
				dbg_checkbox(_ref, _var_name); 
				break;
					
			case "method":
				if(!disable_methods)
					dbg_button(string("{0}()",_var_name), _ref); 
				
				break;
				
			default:
				if(is_struct(_value))
					array_push(_structs, _var_name);
				else 
					dbg_watch(_ref);
				
				break;
		}
	}
	
	if(_depth - 1 >= 0){
		var _count = 0;
		repeat(array_length(_structs)){
			__DBGInspectorStruct(_get_value(instace_or_struct, _structs[_count]), _depth - 1,  _structs[_count]);
			_count++;
		}
	}
	else {
		var _count = 0;
		repeat(array_length(_structs)){
			dbg_watch(ref_create(instace_or_struct, _structs[_count]));
			_count++;
		}
	}
}
