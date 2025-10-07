extends RigidBody2D

@export var speed:float = 750
@export var animator:AnimationPlayer

var explosion_active:bool = false
var explosion_radius:int = 400

func _process(_delta: float) -> void:
	if explosion_active:
		for target in get_tree().get_nodes_in_group("Container") + get_tree().get_nodes_in_group("Entity"):
			if "hit" in target and target.global_position.distance_to(global_position)<explosion_radius:
				target.hit()

func explode():
	animator.play("Explosion")
	explosion_active = true
