class_name ScenePool

extends RefCounted

const DEBUG_POOL: bool = false

var _items: Array[Poolable] = []
var _packed_scene: PackedScene
var _container: Node


func log_message(message: String) -> void:
	if DEBUG_POOL:
		print("[ScenePool: %s] %s" % [ _packed_scene.resource_path, message ])


func validate_scene() -> void:
	var test = _packed_scene.instantiate()
	var is_valid = test is Poolable
	test.free()
	assert(is_valid, "Packedscene root must extend poolable: %s" % _packed_scene.resource_path)


func _init(initial_count: int, scene: PackedScene, container: Node) -> void:
	_container = container
	_packed_scene = scene
	
	validate_scene()
	
	log_message("Creating pool with %d items" % initial_count)
	
	for c in range(initial_count):
		add_new_item()


func add_new_item() -> Poolable:
	var ni: Poolable = _packed_scene.instantiate()
	_container.add_child(ni)
	_items.append(ni)
	
	log_message("add_new_items() -> New Instance: {%s} :: {%d} total" % [
		 ni.name, _items.size() 
	])
	
	return ni


func activate_next(new_position: Vector2) -> void:
	for item in _items:
		if item.is_available:
			item.global_position = new_position
			item.activate()
			return
	var nitem: Poolable = add_new_item()
	nitem.global_position = new_position
	nitem.activate()
