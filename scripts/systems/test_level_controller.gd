extends Node2D

@onready var player = $Player
@onready var camera = $Player/Camera2D

func _ready():
	print("✓ Game initialized")
	GameManager.set_game_state(GameManager.GameState.PLAYING)
	GameManager.add_score(0, 1.0)
	
	# Spawn obstacles
	spawn_obstacles()

func spawn_obstacles():
	for i in range(5):
		var obs = preload("res://scenes/obstacles/obstacle_basic.tscn").instantiate()
		obs.position = Vector2(400 + (i * 300), 150)
		$ObstacleContainer.add_child(obs)

func _process(delta):
	if Input.is_action_just_pressed("ui_select"):
		GameManager.add_score(50, 1.0)
		print("Score: ", GameManager.score, " | Combo: ", GameManager.combo)
