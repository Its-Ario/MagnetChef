class_name GameManager
extends Node2D

var score: int = 0
var lives: int = 5
var is_game_active: bool = true

@onready var score_label: Label = $HUD/ScoreLabel
@onready var lives_label: Label = $HUD/LivesLabel
@onready var game_over_screen: Control = $HUD/GameOverScreen
@onready var label: Label = $HUD/GameOverScreen/Label
@onready var restart_button: Button = $HUD/GameOverScreen/RestartButton

func _ready() -> void:
	update_ui()
	game_over_screen.visible = false
	
	restart_button.pressed.connect(restart_game)
	
	restart_button.process_mode = Node.PROCESS_MODE_ALWAYS

func _on_death_zone_body_entered(body: Node2D) -> void:
	if not is_game_active: return
	
	if body is Ingredient:
		if not body.has_scored:
			lose_life()
		
		body.queue_free()

func add_score(amount: int) -> void:
	if not is_game_active: return
	
	score += amount
	update_ui()

func lose_life() -> void:
	lives -= 1
	update_ui()
	print("Lives: ", lives)
	
	if lives <= 0:
		lose_game()

func update_ui() -> void:
	score_label.text = "SCORE:" +  str(score)
	lives_label.text = "LIVES:" + str(lives)

func lose_game() -> void:
	is_game_active = false
	game_over_screen.visible = true
	label.visible = true
	
	get_tree().paused = true

func restart_game() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()


func _on_trash_body_entered(body: Node2D) -> void:
	if body is Ingredient:
		body.queue_free()
