function DBGInstanceSpawnerCreate(){
	__d_spawner = undefined;
	__d_spawner_i = 0;
	__d_spawner_obj = undefined;
	__d_spawner_list = tag_get_asset_ids(DBG_SPAWNER_TAG, asset_object);
	
	__d_spawner_name = "";
	__d_spawner_sprite = -1;
	__d_spawner_img_index = 0;
	__d_spawner_visible = false;
	__d_spawner_physics = false;
	__d_spawner_persistent = false;
	__d_spawner_solid = false;
}