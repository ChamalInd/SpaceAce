extends Node

signal spawn_scene(position: Vector2, scene: PackedScene)
signal player_take_damage(damage: int)
signal player_take_boost(boost: int)
signal point_scored(points: int)


func emit_spawn_scene(position: Vector2, scene: PackedScene) -> void:
	spawn_scene.emit(position, scene)


func emit_player_take_damage(damage: int) -> void:
	player_take_damage.emit(damage)


func emit_player_take_boost(boost: int) -> void:
	player_take_boost.emit(boost)


func emit_point_scored(points: int) -> void:
	point_scored.emit(points)
