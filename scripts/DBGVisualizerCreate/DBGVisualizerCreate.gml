function DBGVisualizerCreate(){
	__d_visualizer_view = undefined;
	__d_visualizer_sections = [];
	
	__d_visualizer_id = 0;
	__d_visualizer_id_previous = 0;

	__d_visualizer_select = "list";
	__d_visualizer_select_previous = "list";
	
	__d_visualizer_types = ["list","grid","map","priority","queue","stack"];
	
	//__d_visualizer_clear = function(){
	//	if(!__DBGVisualizerDsExists()) return;
		
	//	switch(__d_visualizer_select){
	//		case "map":			ds_map_clear(__d_visualizer_id); break;
	//		case "list":		ds_list_clear(__d_visualizer_id); break;
	//		case "grid":		ds_grid_clear(__d_visualizer_id, 0); break;
	//		case "queue":		ds_queue_clear(__d_visualizer_id); break;
	//		case "stack":		ds_stack_clear(__d_visualizer_id); break;
	//		case "priority":	ds_priority_clear(__d_visualizer_id); break;
	//	}	
		
	//	__DBGVisualizerDsCreate();
	//}
}