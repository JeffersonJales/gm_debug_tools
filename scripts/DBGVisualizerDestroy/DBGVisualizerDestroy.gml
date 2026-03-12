function DBGVisualizerDestroy(){
	DBGVisualizerDestroySections();
	UtilsDbgViewDeleteExists(__d_visualizer_view);
	__d_visualizer_view = undefined;
}