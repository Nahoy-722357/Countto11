extends Panel

var flicker : bool = false

func _process(_delta: float) -> void:
	if flicker == true:
		var tween = create_tween()
		tween.tween_property(self, "modulate:a", 100, 0)
		
		
func vanish_bg():
	flicker = true
	
