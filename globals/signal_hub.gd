extends Node

signal spawn_scene(position: Vector2, scene: PackedScene)
signal player_take_damage(damage: int)
signal player_take_boost(boost: int)


func emit_spawn_scene(position: Vector2, scene: PackedScene) -> void:
	spawn_scene.emit(position, scene)


func emit_player_take_damage(damage: int) -> void:
	player_take_damage.emit(damage)


func emit_player_take_boost(boost: int) -> void:
	player_take_boost.emit(boost)
