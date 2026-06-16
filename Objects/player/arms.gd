extends Node3D


@onready var state_machine = $AnimationTree.get("parameters/playback")
var next_is_left := true

func punch() -> void:
	if next_is_left:
		state_machine.travel("jab_L")
	else:
		state_machine.travel("jab_R")
	next_is_left = not next_is_left
