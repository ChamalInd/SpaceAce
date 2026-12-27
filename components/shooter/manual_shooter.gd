extends Node2D

@export var projectile_scene: PackedScene
@export var input_shoot: String = "shoot"
@export var launch_sound: AudioStream


@onready var sound: AudioStreamPlayer2D = $Sound


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed(input_shoot):
		sound.stream = launch_sound
		sound.play()
		SignalHub.emit_spawn_scene(global_position, projectile_scene)
