class_name IngredientData
extends Resource

@export_group("Visuals")
@export var texture: Texture2D
@export var collision_shape: Shape2D 

@export_group("Physics")
@export var mass: float = 1.0
@export var friction: float = 0.5
@export var bounce: float = 0.0

@export_group("Logic")
@export var score_value: int = 10
@export var display_name: String = "Ingredient"
