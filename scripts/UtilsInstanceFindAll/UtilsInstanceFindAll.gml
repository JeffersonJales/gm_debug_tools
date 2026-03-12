function UtilsInstanceFindAll(obj){
	var _count = instance_number(obj);
	var _arr = array_create(_count);
	
	repeat(_count){
		_count--;
		_arr[_count] = instance_find(obj, _count);	
	}
	
	return _arr;
}