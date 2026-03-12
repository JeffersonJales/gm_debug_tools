function DBGColorPickDestroy(){
	UtilsDbgViewDeleteExists(__dbg_color_view);
	__dbg_color_view = undefined;
}