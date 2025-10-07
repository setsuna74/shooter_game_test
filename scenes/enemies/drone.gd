extends CharacterBody2D

func _process(_delta: float) -> void:
	var direction:Vector2 = Vector2.RIGHT
	velocity = 100*direction
	move_and_slide()

func hit():
	print("无人机被命中了")
