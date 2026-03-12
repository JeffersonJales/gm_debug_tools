function DBGVisualizerDestroySections(){
	array_foreach(__d_visualizer_sections, UtilsDbgSectionDeleteExists);
	__d_visualizer_sections = [];
}