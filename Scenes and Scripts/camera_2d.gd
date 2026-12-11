extends Camera2D

#BG Changes
@onready var background: Panel = $"../Background"
@onready var background_2: Sprite2D = $"../Background2"
@onready var sfx: AnimationPlayer = $"../sfx"
@onready var texture_rect: TextureRect = $"../TextureRect"
@onready var flip: Sprite2D = $"../FLIP"
@onready var flip_2: Sprite2D = $"../FLIP2"
@onready var particles: ColorRect = $"../NoteClear/CanvasLayer/Particles"
@onready var crt: Panel = $"../CRT"
@onready var texture_rect_2: TextureRect = $"../TextureRect2"


#Timers
@onready var normal_zoom_1: Timer = $"../Events/NormalZoom1"
@onready var first_drop: Timer = $"../Events/FirstDrop"
@onready var first_drop_double_zoom: Timer = $"../Events/FirstDropDoubleZoom"
@onready var second_drop: Timer = $"../Events/SecondDrop"
@onready var drop_zoom_out: Timer = $"../Events/DropZoomOut"
@onready var drop_zoom_in: Timer = $"../Events/DropZoomIn"
@onready var backto_normal: Timer = $"../Events/BacktoNormal"
@onready var doot_doot_doot: Timer = $"../Events/DootDootDoot"
@onready var doot_back: Timer = $"../Events/DootBack"
@onready var bam: Timer = $"../Events/Bam"
@onready var flick_again: Timer = $"../Events/FlickAgain"
@onready var drop_in: Timer = $"../Events/DropIn"
@onready var drop_in_doub_zoom: Timer = $"../Events/DropInDoubZoom"
@onready var zoom_again_out: Timer = $"../Events/ZoomAgainOut"
@onready var wewaawoo: Timer = $"../Events/Wewaawoo"
@onready var wouu_end: Timer = $"../Events/WouuEnd"
@onready var final_stretch: Timer = $"../Events/FinalStretch"
@onready var doozy_start: Timer = $"../Events/DoozyStart"
@onready var doozy_2: Timer = $"../Events/Doozy2"
@onready var doozy_3: Timer = $"../Events/Doozy3"
@onready var doozy_4: Timer = $"../Events/Doozy4"
@onready var doozy_5: Timer = $"../Events/Doozy5"
@onready var closing_time: Timer = $"../Events/ClosingTime"
@onready var closing_time_2: Timer = $"../Events/ClosingTime2"
@onready var closing_time_3: Timer = $"../Events/ClosingTime3"
@onready var closing_time_4: Timer = $"../Events/ClosingTime4"
@onready var results: Timer = $"../Events/Results"

	
func _ready() -> void:
	events()
	
#is this efficient.....probably not. Do I know how to fix it? NOPE!
func events():
	await first_drop.timeout
	set_zoom(Vector2(1.3, 1.3))
	print("EBETN")
	await first_drop_double_zoom.timeout
	set_zoom(Vector2(1.5, 1.5))
	print("ZOOM")
	await normal_zoom_1.timeout
	set_zoom(Vector2(1, 1))
	background.vanish_bg()
	print("Event")
	await second_drop.timeout
	sfx.play("Flicker")
	set_zoom(Vector2(2, 2))
	await drop_zoom_out.timeout
	set_zoom(Vector2(1, 1))
	await drop_zoom_in.timeout
	set_zoom(Vector2(2, 2))
	scale.x = -1
	await backto_normal.timeout
	set_zoom(Vector2(1, 1))
	background.appear_bg()
	sfx.play("FlipFlicker1")
	await doot_doot_doot.timeout
	set_zoom(Vector2(2, 2))
	await doot_back.timeout
	scale.x = 1
	set_zoom(Vector2(1, 1))
	background.vanish_bg()
	background_2.scroll_start()
	texture_rect.queue_free()
	print("MOVEEE")
	await bam.timeout
	set_zoom(Vector2(1, 1))
	particles.appear_bg()
	background.appear_bg()
	await flick_again.timeout
	sfx.play("Flicker2")
	scale.x = -1
	await drop_in.timeout
	set_zoom(Vector2(1.1, 1.1))
	print("AEF")
	await drop_in_doub_zoom.timeout
	set_zoom(Vector2(1.5, 1.5))
	await zoom_again_out.timeout
	set_zoom(Vector2(1, 1))
	scale.x = 1
	texture_rect_2.queue_free()
	await wewaawoo.timeout
	background_2.scroll_back_stop()
	background.rotate_bg()
	print("Weeou")
	await wouu_end.timeout
	background.rotate_back()
	background.vanish_bg()
	await final_stretch.timeout
	print("Finals")
	sfx.play("Flicker3")
	scale.x = -1
	await doozy_start.timeout
	scale.x = 1
	background.appear_bg()
	print("1")
	await doozy_2.timeout
	scale.x = -1
	background.vanish_bg()
	print("2")
	await doozy_3.timeout
	scale.x = 1
	background.appear_bg()
	print("3")
	await doozy_4.timeout
	scale.x = -1
	print("4")
	background.vanish_bg()
	await doozy_5.timeout
	scale.x = 1
	background.appear_bg()
	print("5")
	await closing_time.timeout
	scale.x = -1
	await closing_time_2.timeout
	scale.x = 1
	set_zoom(Vector2(1.5, 1.5))
	await closing_time_3.timeout
	set_zoom(Vector2(1, 1))
	await closing_time_4.timeout
	particles.vanish_bg()
	sfx.play("Fade")
	await results.timeout
	print("END")
	get_tree().change_scene_to_file("res://Count to 11 Assets/start_menu.tscn")
