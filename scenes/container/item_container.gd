extends StaticBody2D
class_name ItemContainer

@onready var current_direction:Vector2 = Vector2.DOWN.rotated(rotation)

@warning_ignore("unused_signal")
signal open(pos,dir)

var opened:bool = false

func hit():
	$LidSprite.hide()
