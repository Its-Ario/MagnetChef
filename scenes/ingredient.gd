class_name Ingredient
extends RigidBody2D

@export var data: IngredientData

#var belt_speed: float = 100.0 
#var is_on_belt: bool = true
var is_placed: bool = false
var has_scored: bool = false
var velocity_threshold: float = 5.0 

func get_half_height() -> float:
	if $Sprite2D and $Sprite2D.texture:
		return ($Sprite2D.texture.get_height() * scale.y) / 2.0
	return 10.0

func _ready() -> void:
	freeze = false 
	
	if data:
		initialize_ingredient()
		
func _physics_process(delta: float) -> void:
	check_scoring()

func initialize_ingredient() -> void:
	$Sprite2D.texture = data.texture
	
	mass = data.mass
	
	var phys_mat = PhysicsMaterial.new()
	phys_mat.friction = data.friction
	phys_mat.bounce = data.bounce
	physics_material_override = phys_mat
	
	if data.collision_shape:
		$CollisionShape2D.shape = data.collision_shape
		$CollisionShape2D.disabled = false 
		
func check_scoring() -> void:
	if linear_velocity.length() < velocity_threshold and angular_velocity < 0.1 and position.y > 0 and has_scored == false:
		confirm_score()
		var camera = get_viewport().get_camera_2d() as ShakeCamera
		if camera:
			camera.add_trauma(0.3)

func confirm_score() -> void:
	has_scored = true
	is_placed = true
	
	var game_manager = get_tree().current_scene as GameManager
	if game_manager:
		game_manager.add_score(data.score_value)
		
	#freeze = true
	#freeze_mode = RigidBody2D.FREEZE_MODE_STATIC
