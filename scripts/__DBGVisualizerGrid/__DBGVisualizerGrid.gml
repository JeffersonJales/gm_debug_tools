function __DBGVisualizerGrid(){
	array_push(__d_visualizer_sections, dbg_section("Grid", true));
	
	var _grid = __d_visualizer_id;
	var _w = ds_grid_width(_grid);
	var _h = ds_grid_height(_grid);
	
	variable_instance_set(id, "__d_visualizer_grid_width", _w);
	dbg_watch(ref_create(id, "__d_visualizer_grid_width"), "Width");
	
	variable_instance_set(id, "__d_visualizer_grid_width", _h);
	dbg_watch(ref_create(id, "__d_visualizer_grid_width"), "Height");
	
	var _size = _w * _h;
	variable_instance_set(id, "__d_visualizer_grid_size", _size);
	dbg_watch(ref_create(id, "__d_visualizer_grid_size"), "Size");
	
	
	
	dbg_text_separator("", 2);
	
	for(var i = 0; i < _w; i++){
		array_push(__d_visualizer_sections, dbg_section(string("Line {0}", i), true));
		
		for(var f = 0; f < _h; f++){
			var _label =  string("x{0} y{1}", i, f)
			var _var_name = string("__d_visualizer_grid_x{0}_y{1}", i, f);
			variable_instance_set(id, _var_name, _grid[# i, f]);
			dbg_watch(ref_create(id, _var_name), _label);
		}
	}
}