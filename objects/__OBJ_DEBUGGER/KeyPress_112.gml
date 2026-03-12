/// @desc Enable Debug
var _open = is_debug_overlay_open();

if(!_open){
	DBGColorPickDestroy();	
	DBGInspectorDestroy();	
	DBGGlobalsSearchDestroy();	
	DBGPathDestroy();
	DBGInstanceSpawnerDestroy();
	DBGCustomFunctionDestroy();
	DBGVisualizerDestroy();
}

show_debug_overlay(!_open)
