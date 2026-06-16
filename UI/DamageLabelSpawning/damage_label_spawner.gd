class_name DamageLabelSpawner extends Node

@export var damage_number_scene: PackedScene = null
@export var health_component: HealthComponent = null

@onready var super_parent = get_owner()

func _ready() -> void:
	health_component.damaged.connect(func(attack: Attack):
		spawn_damage_number(attack.damage, attack.is_crit, attack.position, super_parent.global_position))

func spawn_damage_number(amount: int, is_crit: bool, hit_pos: Vector3, hit_normal: Vector3) -> void:
	var num : Label3D = damage_number_scene.instantiate()
	get_tree().current_scene.add_child(num)
	var launch := hit_normal * randf_range(3.0, 6.0)        # outward off the surface
	launch += Vector3(randf_range(-2, 2), randf_range(4, 7), randf_range(-2, 2))  # spread + pop up
	num.setup(amount, hit_pos, launch/5)
