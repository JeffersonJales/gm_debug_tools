function DBGInpectorEnableDisable(){
	if(!is_debug_overlay_open()) return;

	if(dbg_view_exists(__d_instance_search_view))
		DBGInspectorDestroy()
	else 
		DBGInspectorStart()
}