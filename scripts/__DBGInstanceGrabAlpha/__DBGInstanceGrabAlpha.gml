function __DBGInstanceGrabAlpha(_wheel_value){
	with(__OBJ_DEBUGGER){
		__d_instance_grab.image_alpha = clamp(__d_instance_grab.image_alpha + 0.05 * _wheel_value, 0, 1);
	}
}