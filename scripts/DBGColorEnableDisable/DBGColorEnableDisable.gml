function DBGColorEnableDisable(){
	if(!is_debug_overlay_open()) exit;

	if(dbg_view_exists(__dbg_color_view))
		DBGColorPickDestroy()
	else 
		DBGColorPickView();
}