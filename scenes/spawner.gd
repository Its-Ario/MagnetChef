class_name Spawner
extends Node2D

@export var ingredient_scene: PackedScene

@export var possible_ingredients: Array[IngredientData]

func _ready() -> void:
	$Timer.timeout.connect(spawn_item)

func spawn_item() -> void:
	if possible_ingredients.is_empty() or not ingredient_scene:
		return

	var new_item = ingredient_scene.instantiate() as Ingredient
	
	var random_data = possible_ingredients.pick_random()
	new_item.data = random_data
	
	get_parent().add_child(new_item)
	
	new_item.position = global_position
