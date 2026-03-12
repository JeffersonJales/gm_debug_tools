function __DBGVisualizerMap(){
	array_push(__d_visualizer_sections, dbg_section("Map", true));
	
	var _map = __d_visualizer_id;
	var _keys = ds_map_keys_to_array(_map);
	var _size = array_length(_keys);
	
	variable_instance_set(id, "__d_visualizer_map_size", _size);
	dbg_watch(ref_create(id, "__d_visualizer_map_size"), "Size");
	
	dbg_text_separator("", 1);
	variable_instance_set(id, "__d_visualizer_map_key_value", "Values");
	dbg_watch(ref_create(id, "__d_visualizer_map_key_value"), "Keys");

	dbg_text_separator("", 1);
	for(var i = 0; i < _size; i++){
		var _value = _map[? _keys[i]];
		var _var_name = string("__d_visualizer_map_{0}_{1}", _keys[i], _value);
		variable_instance_set(id, _var_name, _value);
		dbg_watch(ref_create(id, _var_name), string(_keys[i]));
	}
}