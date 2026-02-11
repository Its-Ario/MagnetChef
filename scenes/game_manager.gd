class_name GameManager
extends Node2D

var score: int = 0
var lives: int = 3

func _ready() -> void:
	print("Game Start! Score: 0 Lives: 3")

func _on_death_zone_body_entered(body: Node2D) -> void:
	if body is Ingredient:
		lose_life()
		body.queue_free()

func lose_life() -> void:
	lives -= 1
	print("Ouch! Lives remaining: ", lives)
	
	if lives <= 0:
		game_over()

func add_score(amount: int) -> void:
	score += amount
	print("Nice! Score: ", score)

func game_over() -> void:
	print("GAME OVER")
	get_tree().call_deferred("reload_current_scene")
