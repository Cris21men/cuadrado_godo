extends Node2D

@onready var particles = $GPUParticles2D

func _ready():
	# Activar partículas
	particles.emitting = true
	# Autodestruir después de 2 segundos
	await get_tree().create_timer(0.3).timeout
	queue_free()
