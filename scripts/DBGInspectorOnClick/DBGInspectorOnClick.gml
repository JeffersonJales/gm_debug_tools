/// Open inspector, wrap it on click event
function DBGInspectorOnClick(){
	if(!dbg_view_exists(__d_instance_search_view)) return;

	var _inst = collision_point(mouse_x, mouse_y, all, false, true);
	with(_inst)
		__DBGInspectorExec()
}