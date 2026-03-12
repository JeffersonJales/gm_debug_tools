/// @desc Start Systems
DBGGlobalsSearchCreate();
DBGInspectorCreate();
DBGInstanceGrabCreate();
DBGColorPickCreate();
DBGPathCreate();
DBGInstanceSpawnerCreate();
DBGCustomFunctionsCreate();
DBGVisualizerCreate();

global.gustavo = 1
global.jefferson = {
	jales : "ola",
	ribeiro : "não"
}

list = ds_list_create();
ds_list_add(list, 1, 2, 3, 4, "CU");

grid = ds_grid_create(3, 3);
ds_grid_set_region(grid, 0, 0, 2, 2, 1);

map = ds_map_create();
map[? "eu"] = 1
map[? 1] = "Teste"
map[? 30] = "inguau"

stack = ds_stack_create();
ds_stack_push(stack, 1, 2, 10, 30, "meu deus");

queue = ds_queue_create();
ds_queue_enqueue(queue, 1, 2, 10, 30, "meu deus");

priority = ds_priority_create();
ds_priority_add(priority, 10, 10)
ds_priority_add(priority, grid, 10)
ds_priority_add(priority, "MEU EUS", 10)

ds_priority_add(priority, 30, 20)
ds_priority_add(priority, 40, 20)
ds_priority_add(priority, 40, 20)

ds_priority_add(priority, "M", 30)
ds_priority_add(priority, "D", 30)
ds_priority_add(priority, "E", 30)

ds_priority_add(priority, "A", 1)
ds_priority_add(priority, "B", 1)
ds_priority_add(priority, "C", 1)