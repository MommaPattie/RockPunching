extends Label3D

var velocity: Vector3
var gravity := 30.0
var lifetime := 1.0
var age := 0.0

func setup(amount: int, world_pos: Vector3, launch: Vector3) -> void:
	text = str(amount)
	global_position = world_pos
	velocity = launch

func _process(delta: float) -> void:
	age += delta
	velocity.y -= gravity * delta          # arc downward like debris
	global_position += velocity * delta
	scale = Vector3.ONE * lerp(1.3, 1.0, min(age * 6.0, 1.0))  # quick pop on spawn
	modulate.a = clamp(1.0 - age / lifetime, 0.0, 1.0)         # fade out
	if age >= lifetime:
		queue_free()
