function DBGCustomFunctionsEnableDisable(){
	if(!is_debug_overlay_open()) return;

	if(dbg_view_exists(__d_custom))
		DBGCustomFunctionDestroy()
	else 
		DBGCustomFunctionsView();
}