@tool
class_name HitBox
extends Area2D

@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D

@export var collision_shape: Shape2D:
	set(value):
		collision_shape = value
		if is_node_ready():
			apply_shape()
@export var max_collisions: int = 1
@export var damage_dealt: int = 15


signal died(collided_with: Area2D)
signal hit(damage: int)

var _collisions_left: int = 0


func apply_shape() -> void:
	collision_shape_2d.shape = collision_shape


func _ready() -> void:
	reset()
	apply_shape()


func reset() -> void:
	_collisions_left = max_collisions


func _on_area_entered(area: Area2D) -> void:
	if area is HitBox: hit.emit(area.damage_dealt)
	
	_collisions_left -= 1
	if _collisions_left <= 0:
		#print(get_parent().name, " died")
		died.emit(area)
