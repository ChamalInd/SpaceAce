extends Poolable

@onready var sound: AudioStreamPlayer2D = $Sound
@onready var pieces: Node2D = $Pieces
@onready var timer: Timer = $Timer

var _pieces_list: Array[AsteroidPiece] = []


func _ready() -> void:
	for item in pieces.get_children():
		if item is not AsteroidPiece: continue
		_pieces_list.append(item)
		item.reset()
		
	
func deactivate() -> void:
	for p in _pieces_list:
		p.reset()
	super()


func activate() -> void:
	super()
	timer.start()
	sound.play()


func _on_timer_timeout() -> void:
	deactivate()
