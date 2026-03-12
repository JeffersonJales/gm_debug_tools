function __DBGVisualizerDsCreate(){
	dbg_set_view(__d_visualizer_view);
	DBGVisualizerDestroySections();

	switch(__d_visualizer_select){
		case "map":			__DBGVisualizerMap(); break;
		case "list":		__DBGVisualizerList(); break;
		case "grid":		__DBGVisualizerGrid(); break;
		case "queue":		__DBGVisualizerQueue(); break;
		case "stack":		__DBGVisualizerStack(); break;
		case "priority":	__DBGVisualizerPriority(); break;
	}
}