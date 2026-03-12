function DBGColorPickStep(){
	if(!DBG_PRESSED_MOUSE_MIDDLE || !dbg_view_exists(__dbg_color_view))
		return;
	
	var col = surface_getpixel_ext(application_surface, mouse_x, mouse_y);
	
	var _red = col & 255;
	var _green = (col >> 8) & 255;
	var _blue = (col >> 16) & 255;
	var _alpha = (col >> 24) & 255;
	
	array_push(__dbg_colors, make_colour_rgb(_red, _green, _blue));
	DBGColorPickView();
}
