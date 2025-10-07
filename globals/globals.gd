extends Node

signal laser_amount_changed
signal grenade_amount_changed
signal health_changed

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
		health = int(value)
		health_changed.emit()

var player_pos:Vector2
