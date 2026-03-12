function __DBGInspectorStruct(structData, _depth = DBG_INSTANCE_STRUCT_DEPTH, sectionName = "", open = false){
	if(_depth < 0)
		return;
	
	if(sectionName == "")
		sectionName = string("Struct : {0}", structData);
	
	dbg_section(sectionName, open);
	__DBGInspectorTargetGetVariables(structData, _depth);
}