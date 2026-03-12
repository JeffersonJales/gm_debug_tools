/// @desc Start
travelers = [];
image_blend = UtilsRandomRGB();

path = -1;
path_spd = 1;
path_action = path_action_restart;
path_absolute = false;
path_Scale = 1
path_Orientation = 0;

pa_stop = path_action_stop;			// 0
pa_restart = path_action_restart;	// 1
pa_continue = path_action_continue;	// 2
pa_reverse = path_action_reverse;	// 3

add_traveler = function(){
	var i = instance_create_depth(x, y, DBG_DEPTH - 1, __obj_debugger_path_traveller);
	var _path = path;
	var _path_spd = path_spd;
	var _path_action = path_action;
	var _path_absolute = path_absolute;
	array_push(travelers, i);

	with(i){
		path_start(_path, _path_spd, _path_action, _path_absolute);
	}
	
	i.path_scale = path_Scale;
	i.path_orientation = path_Orientation
}
reset_travelers = function(){
	array_foreach(travelers, instance_destroy);
}
destroy = function(){
	instance_destroy();		
}