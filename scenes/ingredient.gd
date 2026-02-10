class_name Ingredient
extends RigidBody2D

@export var data: IngredientData

func get_half_height() -> float:
	if $Sprite2D and $Sprite2D.texture:
		return ($Sprite2D.texture.get_height() * scale.y) / 2.0
	return 10.0

func _ready() -> void:
	if data:
		initialize_ingredient()

func initialize_ingredient() -> void:
	$Sprite2D.texture = data.texture
	
	mass = data.mass
	
	var phys_mat = PhysicsMaterial.new()
	phys_mat.friction = data.friction
	phys_mat.bounce = data.bounce
	physics_material_override = phys_mat
	
	if data.collision_shape:
		$CollisionShape2D.shape = data.collision_shape
