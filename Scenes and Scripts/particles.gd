extends ColorRect

var vanish : bool = true

func _process(_delta: float) -> void:
	if vanish == true:
		var tween = create_tween()
		tween.tween_property(self, "modulate:a", 0, 0)
	elif vanish == false:
		var tween = create_tween()
		tween.tween_property(self, "modulate:a", 100, 10)
		
func vanish_bg():
	vanish = true

func appear_bg():
	vanish = false
