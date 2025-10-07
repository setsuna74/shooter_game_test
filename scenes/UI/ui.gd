extends CanvasLayer

@export var laser_label:Label
@export var grenade_label:Label
@export var laser_picture:TextureRect
@export var grenade_picture:TextureRect
@export var health_bar:TextureProgressBar

# 颜色
var green:Color = Color("6bbfa3")
var red:Color = Color(0.8,0,0,1) # RGBA方法

func _ready() -> void:
	# UI初始化
	update_laser_text()
	update_grenade_text()
	health_bar.value = Globals.health
	
	# 信号绑定
	Globals.health_changed.connect(update_health_text)
	Globals.laser_amount_changed.connect(update_laser_text)
	Globals.grenade_amount_changed.connect(update_grenade_text)

func update_laser_text():
	laser_label.text = str(Globals.laser_amount)
	update_color(Globals.laser_amount,laser_label,laser_picture)

func update_grenade_text():
	grenade_label.text = str(Globals.grenade_amount)
	update_color(Globals.grenade_amount,grenade_label,grenade_picture)

# 根据数量设置颜色
func update_color(amount:int,label:Label,icon:TextureRect):
	if amount <= 0:
		label.modulate = red
		icon.modulate = red
	else:
		label.modulate = green
		icon.modulate = green

func update_health_text():
	var tween = create_tween()
	tween.tween_property(health_bar,"value",Globals.health,1)
