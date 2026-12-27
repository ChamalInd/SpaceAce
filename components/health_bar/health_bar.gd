class_name HealthBar
extends TextureProgressBar

@export var level_low: int = 30
@export var level_mid: int = 65
@export var start_health: int = 100
@export var max_health: int = 100

const COLOR_DANGER: Color = Color("#ED4245")
const COLOR_MIDDLE: Color = Color("#FFBD2E")
const COLOR_GOOD: Color = Color("#27C93F")

signal died

var dead: bool = false


func _ready() -> void:
	max_value = max_health
	value = start_health
	set_color()
	
	
func set_color() -> void:
	if value < level_low:
		tint_progress = COLOR_DANGER
	elif value < level_mid:
		tint_progress = COLOR_MIDDLE
	else:
		tint_progress = COLOR_GOOD


func inc_value(v: int) -> void:
	value += v
	if value <= 0 and !dead:
		died.emit()
		dead = true
	set_color()
	

func take_damage(damage: int) -> void:
	inc_value(-damage)
	
