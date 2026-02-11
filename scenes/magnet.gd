class_name Magnet
extends CharacterBody2D

@export var speed: float = 400.0
@export var acceleration: float = 2000.0
@export var friction: float = 1500.0

var held_object: RigidBody2D = null

func _physics_process(delta: float) -> void:
	move(delta)
	handle_input()
	
	if held_object:
		held_object.rotation = 0

func move(delta: float) -> void:
	var direction := Input.get_axis("move_left", "move_right")
	if direction:
		velocity.x = move_toward(velocity.x, direction * speed, acceleration * delta)
	else:
		velocity.x = move_toward(velocity.x, 0, friction * delta)
	move_and_slide()

func handle_input() -> void:
	if Input.is_action_just_pressed("magnet_activate"):
		if held_object:
			drop_object()
		else:
			attempt_catch()

func attempt_catch() -> void:
	var bodies = $SuctionArea.get_overlapping_bodies()
	for body in bodies:
		if body is Ingredient:
			pickup_object(body)
			return

func pickup_object(body: RigidBody2D) -> void:
	held_object = body
	
	held_object.collision_layer = 0
	held_object.collision_mask = 0
	
	if "is_on_belt" in body:
		body.is_on_belt = false
	
	held_object.freeze = true
	held_object.freeze_mode = RigidBody2D.FREEZE_MODE_KINEMATIC
	
	held_object.get_parent().remove_child(held_object)
	add_child(held_object)
	
	var offset_y = 0.0
	if body.has_method("get_half_height"):
		offset_y = body.get_half_height()
	
	held_object.position = $AttachPoint.position + Vector2(0, offset_y)
	held_object.rotation = 0

func drop_object() -> void:
	if not held_object: return
	var body = held_object
	
	body.collision_layer = 4 
	body.collision_mask = 5
	
	remove_child(body)
	get_tree().current_scene.add_child(body)
	
	body.global_position = $AttachPoint.global_position + Vector2(0, body.get_half_height())
	
	body.freeze = false
	body.linear_velocity = velocity
	held_object = null
