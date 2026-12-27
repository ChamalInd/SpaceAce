class_name Explosion
extends Poolable

@onready var cpu_particles_2d: CPUParticles2D = $CPUParticles2D
@onready var sound_effect: AudioStreamPlayer2D = $SoundEffect


func activate() -> void:
	super()
	cpu_particles_2d.restart()
	sound_effect.play()
