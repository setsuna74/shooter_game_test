extends Area2D

@export var speed = 2000
var direction:Vector2 = Vector2.ZERO

func _process(delta: float) -> void:
	position += direction*delta*speed


func _on_body_entered(body: Node2D) -> void:
	if "hit" in body:
		body.hit()
	queue_free()


func _on_timer_timeout() -> void:
	queue_free()
