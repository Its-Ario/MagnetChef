class_name ShakeCamera
extends Camera2D

# !BY AI!

@export var shake_decay: float = 0.5
@export var max_offset: Vector2 = Vector2(50, 50)
@export var max_roll: float = 0.1

var trauma: float = 0.0
var trauma_power: int = 2

func _ready() -> void:
	randomize()

func add_trauma(amount: float) -> void:
	trauma = min(trauma + amount, 1.0)

func _process(delta: float) -> void:
	if trauma:
		trauma = max(trauma - shake_decay * delta, 0)
		shake()

func shake() -> void:
	var amount = pow(trauma, trauma_power)
	offset.x = max_offset.x * amount * randf_range(-1, 1)
	offset.y = max_offset.y * amount * randf_range(-1, 1)
	rotation = max_roll * amount * randf_range(-1, 1)
