function DBGGlobalsSearchDestroy(){
	UtilsDbgViewDeleteExists(__d_global_search_view);
	__d_global_search_view = undefined;
}