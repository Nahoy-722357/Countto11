extends Area2D

signal missed

func _on_area_entered(area: Area2D) -> void:
	var to_delete = area.get_parent()
	missed.emit()
	to_delete.queue_free()
	

	
