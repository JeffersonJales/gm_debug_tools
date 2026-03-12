function __DBGInspectorInstance(instance, _depth = DBG_INSTANCE_STRUCT_DEPTH, open = true){
	if(!instance_exists(instance) && _depth <= 0){
		return;
	}
	
	var _name = string("{0} : {1}", object_get_name(instance.object_index), instance.id);
	dbg_section(_name, open)
	
	__DBGInspectorTargetGetVariables(instance, _depth);
	
	dbg_section("Build In", true);
	dbg_slider(ref_create(instance, "x"), 0, room_width,,10);
	dbg_slider(ref_create(instance, "y"), 0, room_height,,10);
	dbg_text_input(ref_create(instance, "depth"),"Depth","r");
	dbg_checkbox(ref_create(instance, "visible"));
	dbg_checkbox(ref_create(instance, "persistent"));
	dbg_checkbox(ref_create(instance, "on_ui_layer"));
	dbg_watch(ref_create(instance, "collision_space"));
	
	dbg_text_separator("Sprite Properties");
	dbg_sprite(ref_create(instance, "sprite_index"), ref_create(instance, "image_index"));
	dbg_slider(ref_create(instance, "image_alpha"), 0, 1,,0.05);
	dbg_slider(ref_create(instance, "image_angle"), 0, 359,,1);
	dbg_slider(ref_create(instance, "image_speed"), -2, 2,,0.1);
	dbg_slider(ref_create(instance, "image_index"), 0, instance.image_number - 1,, 1);
	dbg_slider(ref_create(instance, "image_xscale"), -10, 10,,0.1);
	dbg_slider(ref_create(instance, "image_yscale"), -10, 10,,0.1);
	dbg_colour(ref_create(instance, "image_blend"))
	
	dbg_section("Moviment", false);
	dbg_slider(ref_create(instance, "direction"), 0, 359,,1);
	dbg_slider(ref_create(instance, "speed"), -20, 20,,1);
	dbg_slider(ref_create(instance, "hspeed"), -20, 20,,1);
	dbg_slider(ref_create(instance, "vspeed"), -20, 20,,1);
	
	dbg_slider(ref_create(instance, "xstart"), 0, room_width,,10);
	dbg_slider(ref_create(instance, "ystart"), 0, room_height,,10);
	dbg_slider(ref_create(instance, "xprevious"), 0, room_width,,10);
	dbg_slider(ref_create(instance, "yprevious"), 0, room_height,,10);
	
	dbg_slider(ref_create(instance, "gravity"), -20, 20,,1);
	dbg_slider(ref_create(instance, "gravity_direction"), 0, 359,,1);
	dbg_slider(ref_create(instance, "friction"), -20, 20,,1);
	dbg_checkbox(ref_create(instance, "solid"));
	
	dbg_section("Physics", false);
	if(instance.phy_active){
		dbg_slider(ref_create(instance, "phy_position_x"), 0, room_width,,10);
		dbg_slider(ref_create(instance, "phy_position_y"), 0, room_height,,10);
		dbg_slider(ref_create(instance, "phy_angular_velocity"), 0, 359,,1);
		dbg_slider(ref_create(instance, "phy_angular_velocity"), 0, 359,,1);
	}
	
	dbg_section("Sequences", false);
		dbg_checkbox(ref_create(instance, "in_sequence"));
		dbg_watch(ref_create(instance, "sequence_instance"));
		dbg_checkbox(ref_create(instance, "drawn_by_sequence"));
	
	dbg_section("Timelines", false);
		dbg_watch(ref_create(instance, "timeline_index"));
		dbg_checkbox(ref_create(instance, "timeline_running"));
		dbg_watch(ref_create(instance, "timeline_position"));
		dbg_watch(ref_create(instance, "timeline_speed"));
		dbg_checkbox(ref_create(instance, "timeline_loop"));

	
	dbg_section("Paths", false);
		dbg_watch(ref_create(instance, "path_index"));
		dbg_watch(ref_create(instance, "path_position"));
		dbg_watch(ref_create(instance, "path_positionprevious"));
		dbg_watch(ref_create(instance, "path_speed"));
		dbg_watch(ref_create(instance, "path_scale"));
		dbg_watch(ref_create(instance, "path_orientation"));
		dbg_watch(ref_create(instance, "path_endaction"));
	
	
	dbg_section("Collision Mask", false);
		dbg_watch(ref_create(instance, "bbox_left"))
		dbg_watch(ref_create(instance, "bbox_top"))
		dbg_watch(ref_create(instance, "bbox_right"))
		dbg_watch(ref_create(instance, "bbox_bottom"))
		if(instance.mask_index != -1)
			dbg_sprite(ref_create(instance, "mask_index"), ref_create(instance, "image_index"))
		else
			dbg_watch(ref_create(instance, "mask_index"));

}