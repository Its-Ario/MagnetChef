class_name Spawner
extends Node2D

# Drag your Ingredient.tscn here in the Inspector
@export var ingredient_scene: PackedScene

# Drag your Resource files (.tres) here (Bun, Patty, Cheese)
@export var possible_ingredients: Array[IngredientData]

func _ready() -> void:
	# When timer ticks, run spawn_item
	$Timer.timeout.connect(spawn_item)

func spawn_item() -> void:
	if possible_ingredients.is_empty() or not ingredient_scene:
		return

	# 1. Create the object
	var new_item = ingredient_scene.instantiate() as Ingredient
	
	# 2. Pick a random data file
	var random_data = possible_ingredients.pick_random()
	new_item.data = random_data
	
	# 3. Add to the world
	# We add it to the PARENT of the spawner (The World)
	get_parent().add_child(new_item)
	
	# 4. Set Position to where the Spawner is
	new_item.position = global_position
