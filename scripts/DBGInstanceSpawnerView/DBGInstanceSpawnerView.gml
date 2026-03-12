function DBGInstanceSpawnerView(){
	DBGInstanceSpawnerDestroy();
	
	__d_spawner = dbg_view("Instance Creator", true, 300, 100, 300, 200);
	
	dbg_watch(ref_create(id, "__d_spawner_name"), "Obj name");
	dbg_sprite(ref_create(id, "__d_spawner_sprite"), ref_create(id, "__d_spawner_img_index"), "Sprite");
	dbg_watch(ref_create(id, "__d_spawner_visible"), "Visible");
	dbg_watch(ref_create(id, "__d_spawner_physics"), "Physics");
	dbg_watch(ref_create(id, "__d_spawner_persistent"), "Persistent");
	dbg_watch(ref_create(id, "__d_spawner_solid"), "Solid");
	
	instance_create_depth(mouse_x, mouse_y, DBG_DEPTH, __obj_debug_spawner);
	__DBGInstanceSpawnerSet();
}