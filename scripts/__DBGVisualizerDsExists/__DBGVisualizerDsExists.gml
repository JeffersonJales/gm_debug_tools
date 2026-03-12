function __DBGVisualizerDsExists(){
	switch(__d_visualizer_select){
		case "map":			return ds_exists(__d_visualizer_id, ds_type_map);
		case "list":		return ds_exists(__d_visualizer_id, ds_type_list);
		case "grid":		return ds_exists(__d_visualizer_id, ds_type_grid);
		case "queue":		return ds_exists(__d_visualizer_id, ds_type_queue);
		case "stack":		return ds_exists(__d_visualizer_id, ds_type_stack);
		case "priority":	return ds_exists(__d_visualizer_id, ds_type_priority);
		default:			return false;
	}
}