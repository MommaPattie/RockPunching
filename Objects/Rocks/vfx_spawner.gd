extends Node3D

@export var health_component: HealthComponent
@export var HIT_FX : Array[PackedScene]


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	health_component.damaged.connect(vfx_roll)

func vfx_roll(attack: Attack) -> void:
	var hit_vfx = HIT_FX.pick_random().instantiate()
	hit_vfx.global_position = attack.position
	get_tree().root.add_child(hit_vfx)
