function __DBGInstanceSpawnerSet(){
	if(array_length(__d_spawner_list) < 0) return;
	if(__d_spawner_i >= array_length(__d_spawner_list)) return;
	
	__d_spawner_obj = __d_spawner_list[__d_spawner_i];
	
	__d_spawner_name = object_get_name(__d_spawner_obj);
	__d_spawner_sprite = object_get_sprite(__d_spawner_obj);
	__d_spawner_visible = object_get_visible(__d_spawner_obj);
	__d_spawner_physics = object_get_physics(__d_spawner_obj);
	__d_spawner_persistent = object_get_persistent(__d_spawner_obj);
	__d_spawner_solid = object_get_solid(__d_spawner_obj);
	
	var _spr = object_get_sprite(__d_spawner_obj);
	with(__obj_debug_spawner) sprite_index = _spr;
}