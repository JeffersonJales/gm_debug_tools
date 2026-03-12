function DBGInstanceSpawnerDestroy(){
	UtilsDbgViewDeleteExists(__d_spawner);
	__d_spawner = undefined;
	instance_destroy(__obj_debug_spawner);
}