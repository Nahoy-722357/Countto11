extends Node2D

@export var scene_to_instance : PackedScene

func number_display() -> void:
	add_child(scene_to_instance.instantiate())
