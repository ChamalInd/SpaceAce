extends Control

@onready var health_bar: HealthBar = $MarginContainer/HealthBar
@onready var music: AudioStreamPlayer2D = $Music
@onready var boost_sound: AudioStreamPlayer2D = $BoostSound


func _ready() -> void:
	SignalHub.player_take_damage.connect(on_player_take_damage)
	SignalHub.player_take_boost.connect(on_player_take_boost)
	
	
func on_player_take_damage(damage: int) -> void:
	health_bar.take_damage(damage)


func on_player_take_boost(boost: int) -> void:
	boost_sound.play()
	health_bar.inc_value(boost)
	

func _on_health_bar_died() -> void:
	music.stop()
	get_tree().paused = true
