extends StaticBody2D

signal player_enter_gate


func _on_area_2d_body_entered(_body: Node2D) -> void:
	player_enter_gate.emit()


func _on_area_2d_body_exited(_body: Node2D) -> void:
	pass
