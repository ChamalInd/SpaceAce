@tool
class_name HitBox
extends Area2D

@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var invinsibility_timer: Timer = $InvinsibilityTimer

@export var collision_shape: Shape2D:
	set(value):
		collision_shape = value
		if is_node_ready():
			apply_shape()
@export var max_collisions: int = 1
@export var damage_dealt: int = 15
@export var invincible_time: float = 0.1


signal died(collided_with: Area2D)
signal hit(damage: int)

var _collisions_left: int = 0
var _invincible: bool = false


func apply_shape() -> void:
	collision_shape_2d.shape = collision_shape


func _ready() -> void:
	reset()
	apply_shape()


func reset() -> void:
	_collisions_left = max_collisions
	
	_invincible = false
	if not is_zero_approx(invincible_time):
		invinsibility_timer.start(invincible_time)
		_invincible = true


func _on_area_entered(area: Area2D) -> void:
	if _invincible: return
	if area is HitBox: hit.emit(area.damage_dealt)
	
	_collisions_left -= 1
	if _collisions_left <= 0:
		#print(get_parent().name, " died")
		died.emit(area)


func _on_invinsibility_timer_timeout() -> void:
	_invincible = false
