extends Node3D

@export var MIN_DEBRIS_COUNT = 1
@export var MAX_DEBRIS_COUNT = 3

@onready var debris_particles: GPUParticles3D = %debris_particles

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	debris_particles.amount = randi_range(MIN_DEBRIS_COUNT, MAX_DEBRIS_COUNT)
	debris_particles.emitting = true
	debris_particles.finished.connect(queue_free)
