function UtilsDbgSectionDeleteExists(pointer){
	if(dbg_section_exists(pointer))
		dbg_section_delete(pointer);
}