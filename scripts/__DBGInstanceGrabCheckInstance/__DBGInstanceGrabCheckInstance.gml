function __DBGInstanceGrabCheckInstance(inst = __d_instance_grab){
	return instance_exists(inst) && variable_instance_exists(inst, "__di_wheel")
}