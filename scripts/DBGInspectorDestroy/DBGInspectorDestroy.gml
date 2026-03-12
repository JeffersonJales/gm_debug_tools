function DBGInspectorDestroy(){
	UtilsDbgSectionDeleteExists(__d_instance_search_section);
	UtilsDbgViewDeleteExists(__d_instance_search_view);
	
	array_foreach(__d_instance_search_windows, function(item){
		UtilsDbgViewDeleteExists(item);
	})
	
	
	__d_instance_search_section = undefined;
	__d_instance_search_view = undefined;
	__d_instance_search_windows = [];
}