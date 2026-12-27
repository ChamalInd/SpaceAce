extends Node

@export var scene: PackedScene
@export var enabled: bool = true
@export var wait_timer: float = 5.0

@onready var spawn_timer: Timer = $SpawnTimer



func _ready() -> void:
	if !enabled: return
	spawn_timer.start(wait_timer)


func _on_spawn_timer_timeout() -> void:
	if !scene: return
	
	SignalHub.emit_spawn_scene(Vector2.ZERO, scene)
