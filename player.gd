extends CharacterBody2D

@export var speed = 300.0
var is_dying = false

func _ready():
	position = Vector2(get_viewport().size.x / 2, get_viewport().size.y - 100)
	add_to_group("player")

func _physics_process(delta):
	if is_dying:
		return  # No moverse si está muriendo
		
	var direction = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = direction * speed
	move_and_slide()
	
	var screen_size = get_viewport().size
	position.x = clamp(position.x, 25, screen_size.x - 25)
	position.y = clamp(position.y, 25, screen_size.y - 25)

func die():
	if is_dying:
		return
	is_dying = true
	
	# Crear tween para encoger el jugador
	var tween = create_tween()
	tween.tween_property(self, "scale", Vector2.ZERO, 0.1) # tiempo de reducción de cuardrado 
	
	# Después de encogerse, crear explosión
	await tween.finished
	
	# Llamar a Main para crear explosión
	get_tree().call_group("main", "create_explosion", global_position)
	get_tree().call_group("main", "game_over")
