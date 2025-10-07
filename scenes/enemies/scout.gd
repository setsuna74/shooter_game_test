extends CharacterBody2D

var player_nearby:bool = false
var can_laser:bool = true
var use_left: = true
var health:int = 30
var can_be_harm = true

signal laser(pos,dir)

func _process(_delta: float) -> void:
	if player_nearby:
		look_at(Globals.player_pos)
		if can_laser:
			use_left = not use_left
			var marker:Marker2D = $ShootPpsition.get_child(use_left)
			var pos:Vector2 = marker.global_position
			var dir:Vector2 = (Globals.player_pos-global_position).normalized()
			laser.emit(pos,dir)
			can_laser = false
			$ShootTimer.start()

func _on_attack_area_body_entered(_body: Node2D) -> void:
	player_nearby = true


func _on_attack_area_body_exited(_body: Node2D) -> void:
	player_nearby = false


func _on_timer_timeout() -> void:
	can_laser = true
	
func hit():
	if can_be_harm:
		health -= 10
		can_be_harm = false
		$BeHarmTimer.start()
		if health <= 0:
			queue_free()


func _on_be_harm_timer_timeout() -> void:
	can_be_harm = true
