extends Area2D

@export var speed = 300.0
@export var rotation_speed = 5.0
var direction = Vector2(0, 1)
var player_ref = null

func _ready():
	# Encontrar al jugador y calcular dirección
	player_ref = get_tree().get_first_node_in_group("player")
	if player_ref:
		direction = (player_ref.global_position - global_position).normalized()
	
func _process(delta):
	# Mover
	position += direction * speed * delta
	rotation += rotation_speed * delta
	
	# Verificar colisión por distancia
	if player_ref and is_instance_valid(player_ref):
		var distance = global_position.distance_to(player_ref.global_position)
		if distance < 30:  # Si está muy cerca (colisión)
			player_ref.die()
			queue_free()
			return
	
	# Eliminar fuera de pantalla
	if position.x < -150 or position.x > 950 or position.y < -150 or position.y > 750:
		queue_free()
