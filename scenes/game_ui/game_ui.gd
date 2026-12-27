extends Control

@onready var health_bar: HealthBar = $MarginContainer/HealthBar
@onready var music: AudioStreamPlayer2D = $Music
@onready var boost_sound: AudioStreamPlayer2D = $BoostSound
@onready var score_label: Label = $MarginContainer/ScoreLabel
@onready var color_rect: ColorRect = $ColorRect
@onready var game_over: AudioStreamPlayer2D = $GameOver

var _scores: int = 0


func _ready() -> void:
	get_tree().paused = false
	SignalHub.player_take_damage.connect(on_player_take_damage)
	SignalHub.player_take_boost.connect(on_player_take_boost)
	SignalHub.point_scored.connect(on_point_scored)
	
	
func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		get_tree().reload_current_scene()

	
func on_player_take_damage(damage: int) -> void:
	health_bar.take_damage(damage)


func on_player_take_boost(boost: int) -> void:
	boost_sound.play()
	health_bar.inc_value(boost)


func on_point_scored(points: int) -> void:
	_scores += points
	score_label.text = "%05d" % _scores
	

func _on_health_bar_died() -> void:
	music.stop()
	get_tree().paused = true
	game_over.play()
	color_rect.show()
