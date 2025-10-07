extends Node

signal laser_amount_changed
signal grenade_amount_changed
signal health_changed

var player_vulnerable:bool = true
var laser_amount = 20:
	get:
		return laser_amount
	set(value):
		laser_amount = int(value)
		laser_amount_changed.emit()
var grenade_amount = 5:
	get:
		return grenade_amount
	set(value):
		grenade_amount = int(value)
		grenade_amount_changed.emit()
var health = 60:
	get:
		return health
	set(value):
		if value > health:
			health = int(min(value,100))
			health_changed.emit()
		elif player_vulnerable:
			health = int(value)
			health_changed.emit()
			player_vulnerable = false
			player_invulnerable_timer()

var player_pos:Vector2

func player_invulnerable_timer():
	await get_tree().create_timer(0.5).timeout
	player_vulnerable = true
