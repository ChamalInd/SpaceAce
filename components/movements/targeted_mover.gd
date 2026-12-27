class_name TargetMover
extends Mover

@export var target_group: String = "player"

var _target: Node2D

func _ready() -> void:
	_target = get_tree().get_first_node_in_group(target_group)
	assert(_target, "TargetMover has no target")
	super()


func setup_velocity() -> void:
	_velocity = speed * _parent.global_position.direction_to(_target.global_position)
