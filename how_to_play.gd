extends Control

func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Count to 11 Assets/start_menu.tscn")
