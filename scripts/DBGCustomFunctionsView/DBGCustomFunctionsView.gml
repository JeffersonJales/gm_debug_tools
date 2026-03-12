function DBGCustomFunctionsView(){
	DBGCustomFunctionDestroy()
	__d_custom = dbg_view("Custom Calls", true, 200, 300, 180, 300);
	
	for(var i = 0; i < array_length(__d_custom_refs); i++){
		dbg_button(__d_custom_names[i], __d_custom_refs[i]);	
	}
}