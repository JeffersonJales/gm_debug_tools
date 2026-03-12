function DBGVisualizerStep(){
	
	if(!dbg_view_exists(__d_visualizer_view)) return;
	
	if(
		__d_visualizer_id != __d_visualizer_id_previous || 
		__d_visualizer_select != __d_visualizer_select_previous
	){
		__d_visualizer_id_previous = __d_visualizer_id;
		__d_visualizer_select_previous = __d_visualizer_select;
		
		if(__DBGVisualizerDsExists()){
			__DBGVisualizerDsCreate();
		}
		else {
			DBGVisualizerDestroySections();	
		}
	}
}