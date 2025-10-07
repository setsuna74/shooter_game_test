extends RigidBody2D

@export var speed:float = 750
@export var animator:AnimationPlayer

func explode():
	animator.play("Explosion")
