function DBGGlobalsSearchStart(){
	DBGGlobalsSearchDestroy();
	__d_global_search_view = dbg_view("Globals", true, 10, 200, 400, 450);
	__DBGInspectorTargetGetVariables(global,, true);
}