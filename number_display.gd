extends Node2D

@onready var label: Label = $Label
@export var anim_speed : float = 0.2
@export var move_to_y : float = 50

func _ready() -> void:
	var tween = create_tween()
	tween.set_trans(Tween.TRANS_QUINT)
	tween.set_ease(Tween.EASE_OUT)
	tween.tween_property($Label, "position:y", -50, 1.0)
	tween.tween_property($Label, "modulate:a", 0, 1)
