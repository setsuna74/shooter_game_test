extends Area2D

var rotation_speed:int = 4
var available_options:Array[String] = ["laser","laser","laser","grenade","health"]
var type = available_options[randi()%len(available_options)]
var direction:Vector2
var distance:int = randi_range(150,250)

func _ready() -> void:
	if type == "laser":
		$Sprite2D.modulate = Color(0.1,0.1,0.4)
	elif type == "grenade":
		$Sprite2D.modulate = Color(0.4,0.1,0.1)
	if type == "health":
		$Sprite2D.modulate = Color(0.1,0.4,0.1)
	
	# 移动
	var target_pos = position + direction*distance
	var tween = create_tween()
	tween.set_parallel(true)
	tween.tween_property(self,"position",target_pos,0.5)
	tween.tween_property(self,"scale",Vector2(1,1),0.4).from(Vector2(0,0))

func _process(delta: float) -> void:
	rotation += rotation_speed*delta

func _on_body_entered(body: Node2D) -> void:
	if "add_item" in body:
		body.add_item(type)
		queue_free()
