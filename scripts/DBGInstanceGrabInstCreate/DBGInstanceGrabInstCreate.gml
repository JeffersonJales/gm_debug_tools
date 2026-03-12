function DBGInstanceGrabInstCreate(
	wheel = __DBGInstanceGrabScale, wheel_side1 = __DBGInstanceGrabAngle, wheel_side2 = __DBGInstanceGrabAlpha,
	on_click = UtilsEmptyFunc, on_release = UtilsEmptyFunc, on_move = UtilsEmptyFunc,  
	ctrl_wheel = UtilsEmptyFunc, ctrl_wheel_side1 = UtilsEmptyFunc, ctrl_wheel_side2 = UtilsEmptyFunc,
	shift_wheel = UtilsEmptyFunc, shift_wheel_side1 = UtilsEmptyFunc, shift_wheel_side2 = UtilsEmptyFunc
	){
	
	__di_wheel = wheel;
	__di_wheel_side1 = wheel_side1;
	__di_wheel_side2 = wheel_side2;
	
	__di_on_move = on_move;
	__di_left_click = on_click;
	__di_left_release = on_release;
	
	__di_wheel_ctrl = ctrl_wheel;
	__di_wheel_side1_ctrl = ctrl_wheel_side1;
	__di_wheel_side2_ctrl = ctrl_wheel_side2;

	__di_wheel_shift = shift_wheel;
	__di_wheel_side1_shift = shift_wheel_side1;
	__di_wheel_side2_shift = shift_wheel_side2;
}