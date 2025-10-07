extends LevelParent

func _on_gate_player_enter_gate() -> void:
	var tween = create_tween()
	tween.tween_property($Player,"speed",0,0.5)
	TransitionLayer.change_scene("res://scenes/levels/inside.tscn")
	# 也可只用change_scene_to_packed使用打包场景
