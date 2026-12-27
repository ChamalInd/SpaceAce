class_name AsteroidPiece
extends Node2D

@export var speed: float = 150.0
@export var rotation_speed_degrees: float = 360.0
@export var textures: Array[Texture2D] = []

@onready var sprite_2d: Sprite2D = $Sprite2D

var _velocity: Vector2 = Vector2.ZERO
var _rotation_speed_degrees: float = 0.0
var _start_positoin: Vector2


func _ready() -> void:
	_start_positoin = position
	

func _physics_process(delta: float) -> void:
	position += _velocity * delta
	rotation_degrees += _rotation_speed_degrees * delta
	
	
func reset() -> void:
	position = _start_positoin
	_rotation_speed_degrees = rotation_speed_degrees * randf_range(0.6, 1.2)
	_rotation_speed_degrees *= sign(randf_range(-1, 1))
	_velocity = position.normalized() * speed * randf_range(0.6, 1.2)
	sprite_2d.texture = textures.pick_random()
