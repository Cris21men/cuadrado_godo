extends Node2D

@export var triangle_scene: PackedScene
@export var explosion_scene: PackedScene
@onready var spawn_timer = $SpawnTimer
@onready var score_label = $CanvasLayer/ScoreLabel
@onready var background_music = $BackgroundMusic
@onready var explosion_sound = $ExplosionSound

var score = 0
var spawn_interval = 0.5
var game_running = true

func _ready():
	spawn_timer.wait_time = spawn_interval
	spawn_timer.timeout.connect(_spawn_triangle)
	spawn_timer.start()
	_update_score_display()
	add_to_group("main")
	# Iniciar música de fondo cuando empieza el juego
	background_music.play()

func _spawn_triangle():
	if not game_running:
		return
		
	if triangle_scene:
		var triangle = triangle_scene.instantiate()
		var screen_width = get_viewport().size.x
		var screen_height = get_viewport().size.y
		
		var side = randi() % 4
		match side:
			0:  # Arriba
				triangle.position = Vector2(randi_range(25, screen_width - 25), -30)
				triangle.direction = Vector2(0, 1)
			1:  # Derecha
				triangle.position = Vector2(screen_width + 30, randi_range(25, screen_height - 25))
				triangle.direction = Vector2(-1, 0)
			2:  # Abajo
				triangle.position = Vector2(randi_range(25, screen_width - 25), screen_height + 30)
				triangle.direction = Vector2(0, -1)
			3:  # Izquierda
				triangle.position = Vector2(-30, randi_range(25, screen_height - 25))
				triangle.direction = Vector2(1, 0)
		
		add_child(triangle)
		score += 10
		_update_score_display()

func _update_score_display():
	score_label.text = "Score: " + str(score)

func create_explosion(pos):
	if explosion_scene:
		# Detener música de fondo cuando hay colisión
		background_music.stop()
		
		# Reproducir sonido de explosión
		explosion_sound.play()
		
		# Crear la explosión visual
		var explosion = explosion_scene.instantiate()
		explosion.global_position = pos
		add_child(explosion)

func game_over():
	game_running = false
	spawn_timer.stop()
	score_label.text = "GAME OVER - Score: " + str(score) + " - Press R to restart"
	print("Game Over! Final score:", score)

func _input(event):
	if event is InputEventKey and event.pressed:
		if event.keycode == KEY_R and not game_running:
			get_tree().reload_current_scene()
