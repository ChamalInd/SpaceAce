extends Node

@export var test_scene: PackedScene

var _pool: Dictionary[PackedScene, ScenePool] = {}


func _ready() -> void:
	SignalHub.spawn_scene.connect(on_spawn_pool_object)


#func _unhandled_input(event: InputEvent) -> void:
#	if event.is_action_pressed("test"):
#		on_spawn_pool_object(
#			Vector2(
#				randf_range(300, 400),
#				randf_range(300, 400)
#			),
#			test_scene
#		)


func on_spawn_pool_object(position: Vector2, scene: PackedScene) -> void:
	#call_deferred("spawn_deferred", position, scene)
	spawn_deferred.call_deferred(position, scene)
	

func spawn_deferred(position: Vector2, scene: PackedScene) -> void:
	if !_pool.has(scene):
		var new_pool: ScenePool = ScenePool.new(5, scene, self)
		_pool[scene] = new_pool
	_pool[scene].activate_next(position)
