function DBGVisualizerEnableDisable(){
	if(!is_debug_overlay_open()) return;

	if(dbg_view_exists(__d_visualizer_view))
		DBGVisualizerDestroy()
	else 
		DBGVisualizerView();
}