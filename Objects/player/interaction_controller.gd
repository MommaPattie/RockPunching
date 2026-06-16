extends Node


@onready var interact_raycast: RayCast3D = %InteractRaycast
@onready var damage_number_spawner: DamageLabelSpawner = %DamageNumberSpawner

var stored_target_object: PhysicsBody3D

func _physics_process(delta: float) -> void:
	_handle_highlighting()


func _handle_highlighting() -> void:
	var collider = interact_raycast.get_collider()

	if collider != stored_target_object:
		if stored_target_object != null and stored_target_object.has_method("hide_outline"):
			stored_target_object.hide_outline()
		stored_target_object = collider

	if stored_target_object != null and stored_target_object.has_method("show_outline"):
		stored_target_object.show_outline()
