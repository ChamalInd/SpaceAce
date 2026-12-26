class_name TestPoolable
extends Poolable

@onready var label: Label = $Label
@onready var timer: Timer = $Timer

static var scene_count: int = 1


func _ready() -> void:
	label.text = "%03d" % scene_count
	scene_count += 1
	
	
func activate() -> void:
	super()
	timer.start()
	


func _on_timer_timeout() -> void:
	deactivate()
