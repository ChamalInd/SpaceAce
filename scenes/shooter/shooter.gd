extends Node2D

@export var shoot_wait: float = 3.0
@export var shoot_variance: float = 1.0
@export var projectile_scene: PackedScene
@export var launch_sound: AudioStream

@onready var timer: Timer = $Timer
@onready var sound: AudioStreamPlayer2D = $Sound


func _ready() -> void:
	restart_timer()
	sound.stream = launch_sound


func restart_timer() -> void:
	SpaceUtils.set_start_timer(timer, shoot_wait, shoot_variance)


func _on_timer_timeout() -> void:
	SignalHub.emit_spawn_scene(global_position, projectile_scene)
	sound.play()
	restart_timer()
