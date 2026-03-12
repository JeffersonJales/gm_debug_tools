function UtilsDbgViewDeleteExists(pointer){
	if(dbg_view_exists(pointer))
		dbg_view_delete(pointer);
}