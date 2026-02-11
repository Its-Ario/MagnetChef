class_name StartScreen
extends Control

func _ready() -> void:
	$ButtonContainer/StartButton.pressed.connect(on_start_pressed)
	$ButtonContainer/QuitButton.pressed.connect(on_quit_pressed)

func on_start_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main_world.tscn")

func on_quit_pressed() -> void:
	get_tree().quit()
