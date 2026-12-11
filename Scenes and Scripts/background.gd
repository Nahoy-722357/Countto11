extends Panel

var vanish : bool = false
var rotate : bool = false
var confirm : bool = false
var rotate90 : bool = false

func _process(_delta: float) -> void:
	if vanish == true:
		var tween = create_tween()
		tween.tween_property(self, "modulate:a", 0, 0)
	elif vanish == false:
		var tween = create_tween()
		tween.tween_property(self, "modulate:a", 100, 10)
	if rotate == true:
		var tween = create_tween()
		tween.tween_property(self, "rotation_degrees", 40, 1.3)
	elif rotate == false and confirm == true:
		var tween = create_tween()
		tween.tween_property(self, "rotation_degrees", 360, 0.2)
		
func vanish_bg():
	vanish = true

func appear_bg():
	vanish = false
	
func rotate_bg():
	rotate = true
	
func rotate_back():
	confirm = true
	rotate = false
