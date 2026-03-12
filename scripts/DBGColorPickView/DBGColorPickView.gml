function DBGColorPickView(){
	DBGColorPickDestroy();
	
	__dbg_color_view = dbg_view("Color Pick", true, 400, 100, 300, 250);

	var _spawn_reset = array_length(__dbg_colors) > 0;
	
	if(_spawn_reset){
		dbg_button("Reset", function(){
			__dbg_colors = [];
			DBGColorPickView();
		})
		dbg_same_line()
		dbg_button("Remove First", function(){
			array_delete(__dbg_colors, 0, 1);
			DBGColorPickView();
		})
	}
	
	for(var i = 0; i < array_length(__dbg_colors); i++){
		var _color_name = string("__dcolor_{0}", i);
		variable_instance_set(id, _color_name, __dbg_colors[i]);
		dbg_colour(ref_create(id, _color_name), string("Color {0}", i), 200);
	}
	
	if(_spawn_reset){
		dbg_button("Reset", function(){
			__dbg_colors = [];
			DBGColorPickView();
		})
		dbg_same_line()
		dbg_button("Remove Last", function(){
			array_delete(__dbg_colors, array_length(__dbg_colors) - 1, 1);
			DBGColorPickView();
		})
	}
}