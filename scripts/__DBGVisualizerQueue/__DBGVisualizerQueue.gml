function __DBGVisualizerQueue(){
	array_push(__d_visualizer_sections, dbg_section("Queue", true));
	
	var _queue = __d_visualizer_id;
	var _size = ds_queue_size(_queue);
	
	variable_instance_set(id, "__d_visualizer_queue_size", _size);
	dbg_watch(ref_create(id, "__d_visualizer_queue_size"), "Size");
	
	dbg_text_separator("", 1);
	
	// Copy Stack to pop
	var _copy = ds_queue_create();
	ds_queue_copy(_copy, _queue);
	
	// Queue Section
	var _item = ds_queue_dequeue(_copy);
	var _count = 0;
	while(_item != undefined){
		var _name = string("__d_visualizer_queue_item_{0}", _count); 
		variable_instance_set(id, _name, _item);
		dbg_watch(ref_create(id, _name), string("Item {0}", _count));
		_count++;
		
		_item = ds_queue_dequeue(_copy)
	}
	
	ds_queue_destroy(_copy);
}