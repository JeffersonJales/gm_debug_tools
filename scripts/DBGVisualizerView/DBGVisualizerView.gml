function DBGVisualizerView(){
	DBGVisualizerDestroy();
	
	__d_visualizer_view = dbg_view("DS Visualizer", true, 0, 0, 300, 300);
	
	dbg_text_input(ref_create(id, "__d_visualizer_id"), "ID", "r");
	dbg_drop_down(ref_create(id, "__d_visualizer_select"), __d_visualizer_types, "DS Type");
	
	if(__DBGVisualizerDsExists())
		__DBGVisualizerDsCreate();
}