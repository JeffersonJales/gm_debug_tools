function DBGGlobalInspectorEnableDisable(){
	if(!is_debug_overlay_open()) return;

	if(dbg_view_exists(__d_global_search_view))
		DBGGlobalsSearchDestroy()
	else 
		DBGGlobalsSearchStart();
}