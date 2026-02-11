class_name Magnet
extends CharacterBody2D

@export_group("Movement")
@export var speed: float = 400.0
@export var acceleration: float = 2000.0
@export var friction: float = 1500.0

@export_group("Sway")
@export var sway_speed: float = 5.0
@export var sway_damp: float = 2.0
@export var sway_sensitivity: float = 0.05

var held_items: Array[RigidBody2D] = []
var current_stack_height: float = 0.0

func _physics_process(delta: float) -> void:
	move(delta)
	handle_sway(delta)
	handle_input()

func move(delta: float) -> void:
	var direction := Input.get_axis("move_left", "move_right")
	
	if direction:
		velocity.x = move_toward(velocity.x, direction * speed, acceleration * delta)
	else:
		velocity.x = move_toward(velocity.x, 0, friction * delta)

	move_and_slide()

func handle_sway(delta: float) -> void:
	if held_items.is_empty():
		$ChainPivot.rotation = move_toward($ChainPivot.rotation, 0, sway_speed * delta)
		return

	var target_angle = -velocity.x * sway_sensitivity
	
	var weight_factor = 1.0 + (held_items.size() * 0.2)
	
	var lerp_speed = sway_speed / weight_factor
	$ChainPivot.rotation_degrees = lerp($ChainPivot.rotation_degrees, target_angle, lerp_speed * delta)

func handle_input() -> void:
	if Input.is_action_just_pressed("magnet_activate"):
		pass

	if Input.is_action_pressed("magnet_activate"):
		attempt_catch()
	elif Input.is_action_just_released("magnet_activate"):
		drop_all_objects()

func attempt_catch() -> void:
	var bodies = $SuctionArea.get_overlapping_bodies()
	for body in bodies:
		if body is Ingredient:
			if not held_items.has(body) and len(held_items) < 3 and not body.is_placed:
				add_to_stack(body)
				$CPUParticles2D.emitting = true

func add_to_stack(body: RigidBody2D) -> void:
	body.freeze = true
	body.collision_layer = 0
	body.collision_mask = 0
	
	held_items.append(body)
	
	body.get_parent().remove_child(body)
	$ChainPivot.add_child(body)
	
	var offset_y = 0.0
	if body.has_method("get_half_height"):
		offset_y = body.get_half_height()
	
	body.position = Vector2(0, current_stack_height + offset_y)
	body.rotation = 0
	
	current_stack_height += offset_y * 2.0

func drop_all_objects() -> void:
	if held_items.is_empty(): return
	
	for body in held_items:
		var global_pos = body.global_position
		
		body.get_parent().remove_child(body)
		get_tree().current_scene.add_child(body)
		body.global_position = global_pos
		
		body.global_rotation = $ChainPivot.global_rotation 
		
		var angle = ($ChainPivot.rotation - body.rotation) * 10.0
		body.angular_velocity = angle
		
		var swing_velocity = Vector2.RIGHT.rotated($ChainPivot.rotation) * velocity.x
		body.linear_velocity = swing_velocity
		
		body.freeze = false
		body.collision_layer = 4
		body.collision_mask = 5
	
	held_items.clear()
	current_stack_height = 0.0
	$ChainPivot.rotation = 0
