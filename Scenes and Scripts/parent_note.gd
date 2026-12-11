extends Node2D

class_name Note

@export var note_speed : float = 1
@export var move_to : float = 300
@onready var main_note: Note = $"."
var can_score : bool = true

func _ready() -> void:
	var tween = create_tween()
	tween.tween_property(self, "position", Vector2(position.x, move_to), note_speed)
