function __DBGInstanceGrabScale(_wheel_value){
	with(__OBJ_DEBUGGER){
		__d_instance_grab.image_xscale += 0.1 * _wheel_value;
		__d_instance_grab.image_yscale += 0.1 * _wheel_value;
	}
}