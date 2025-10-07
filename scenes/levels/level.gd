extends Node2D
class_name LevelParent

@export var laser_scene:PackedScene
@export var grenade_scene:PackedScene
@export var player:CharacterBody2D
@export var item_scene:PackedScene

func _ready() -> void:
	for container in get_tree().get_nodes_in_group("Container"):
		container.open.connect(_on_container_open)
	for scout in get_tree().get_nodes_in_group("scouts"):
		scout.laser.connect(_on_scout_laser)

func _on_scout_laser(pos,dir):
	create_laser(pos,dir)

func _on_container_open(pos,dir):
	var item = item_scene.instantiate()
	item.global_position = pos
	item.direction = dir
	$Items.call_deferred("add_child",item)

func _on_player_laser(pos:Vector2,dir:Vector2) -> void:
	create_laser(pos,dir)

func _on_player_grenade(pos:Vector2,dir:Vector2) -> void:
	var grenade:RigidBody2D = grenade_scene.instantiate()
	grenade.global_position = pos
	grenade.rotation = dir.angle()
	grenade.linear_velocity = dir*grenade.speed
	$Projectiles.add_child(grenade)

func _on_house_player_entered() -> void:
	var tween = get_tree().create_tween()
	tween.tween_property($Player/Camera2D,"zoom",Vector2(0.7,0.7),1)

func _on_house_player_leaved() -> void:
	var tween = get_tree().create_tween()
	tween.tween_property($Player/Camera2D,"zoom",Vector2(0.4,0.4),1)

func create_laser(pos,dir):
	var laser:Area2D = laser_scene.instantiate()
	laser.global_position = pos
	laser.rotation = dir.angle()+PI/2
	laser.direction = dir
	$Projectiles.add_child(laser)
