function DBGInspectorStep(){
	if(
		dbg_view_exists(__d_instance_search_view) &&
		__d_instance_search_text_previous != __d_instance_search_text
	){
		__d_instance_search_text_previous = __d_instance_search_text;
		__DBGInspectorFilterSection(__d_instance_search_text);
	}	
}