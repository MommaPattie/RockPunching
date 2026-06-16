extends Resource
class_name projectileData

@export var speed         : float
@export var range         : float     #meters
@export var damage        : float
@export var crit_chance   : float
@export var crit_modifier : float

func create_attack() -> Attack:
	var attack := Attack.new()
	attack.damage = damage
	attack.crit_chance = crit_chance
	attack.crit_modifier = crit_modifier
	
	return attack
