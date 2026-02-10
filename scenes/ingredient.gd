class_name Ingredient
extends RigidBody2D

@export var data: IngredientData

var belt_speed: float = 100.0 
var is_on_belt: bool = true

func get_half_height() -> float:
	if $Sprite2D and $Sprite2D.texture:
		return ($Sprite2D.texture.get_height() * scale.y) / 2.0
	return 10.0

func _ready() -> void:
	freeze = true 
	freeze_mode = RigidBody2D.FREEZE_MODE_KINEMATIC
	
	if data:
		initialize_ingredient()
		
func _physics_process(delta: float) -> void:
	if is_on_belt:
		position.x -= belt_speed * delta
		
		if position.x < -100:
			queue_free()

func initialize_ingredient() -> void:
	$Sprite2D.texture = data.texture
	
	mass = data.mass
	
	var phys_mat = PhysicsMaterial.new()
	phys_mat.friction = data.friction
	phys_mat.bounce = data.bounce
	physics_material_override = phys_mat
	
	if data.collision_shape:
		$CollisionShape2D.shape = data.collision_shape
