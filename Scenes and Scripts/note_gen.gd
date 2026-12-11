extends Node2D

@export var scene_to_instance : PackedScene

func make_note() -> void:
	add_child(scene_to_instance.instantiate())
