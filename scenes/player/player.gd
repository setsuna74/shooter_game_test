extends CharacterBody2D

signal laser(position:Vector2,direction:Vector2)
signal grenade(position:Vector2,direction:Vector2)

@export var shoot_timer:Timer
@export var grenade_timer:Timer
@export var shoot_parcicles:GPUParticles2D

@export var max_speed:int = 500
var speed:float = max_speed
var can_laser:bool = true
var can_grenade:bool = true

func _process(_delta: float) -> void:
	# 移动
	var direction = Input.get_vector("left","right","up","down")
	velocity = speed*direction
	move_and_slide()
	Globals.player_pos = global_position
	
	# 旋转
	look_at(get_global_mouse_position())
	
	# 射击
	if Input.is_action_just_pressed("primary action") and can_laser and Globals.laser_amount > 0:
		var laser_markers = $LaserPositionStation.get_children()
		var selected_laser = laser_markers[randi() % laser_markers.size()]
		var tem_direction = (get_global_mouse_position()-$ShootStartMarker.global_position).normalized() # 朝向
		Globals.laser_amount -= 1
		can_laser = false
		shoot_timer.start()
		shoot_parcicles.emitting = true
		laser.emit(selected_laser.global_position,tem_direction)

	# 投掷
	if Input.is_action_just_pressed("secondary action") and can_grenade and Globals.grenade_amount > 0:
		var pos = $LaserPositionStation.get_children()[0].global_position
		var tem_direction = (get_global_mouse_position()-$ShootStartMarker.global_position).normalized() # 朝向
		Globals.grenade_amount -= 1
		can_grenade = false
		grenade_timer.start()
		grenade.emit(pos,tem_direction)


func _on_shoot_timer_timeout() -> void:
	can_laser = true


func _on_grende_timer_timeout() -> void:
	can_grenade = true


func add_item(type:String):
	if type == "laser":
		Globals.laser_amount += 5
	elif type == "grenade":
		Globals.grenade_amount += 1
	elif type == "health":
		Globals.health += 10
	
func hit():
	Globals.health -= 10
