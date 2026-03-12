function DBGInspectorStart(){
	DBGInspectorDestroy();
	
	__d_instance_search_view = dbg_view("Instance Search", true, 10, 200, 400, 450);
	dbg_text_separator("", 1);
	dbg_text_input(ref_create(id, "__d_instance_search_text"), "Name/Id");
	dbg_text_separator("", 1);
	__DBGInspectorFilterSection(__d_instance_search_text);
}