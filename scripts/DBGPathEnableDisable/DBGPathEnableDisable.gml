function DBGPathEnableDisable(){
	if(!is_debug_overlay_open()) return;

	if(dbg_view_exists(__d_path_view))
		DBGPathDestroy()
	else 
		DBGPathView();
}