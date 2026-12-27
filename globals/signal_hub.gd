extends Node

signal spawn_scene(position: Vector2, scene: PackedScene)


func emit_spawn_scene(position: Vector2, scene: PackedScene) -> void:
	spawn_scene.emit(position, scene)
