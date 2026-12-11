extends Sprite2D

var scroll : bool = false
var scroll_speed : float = 15
var move_to : float = -152

func _process(_delta: float) -> void:
	if scroll == true:
		var tween = create_tween()
		tween.tween_property(self, "position", Vector2(move_to, position.y), scroll_speed)
	elif scroll == false:
		var tween = create_tween()
		tween.tween_property(self, "position", Vector2(475.145, 87.628), scroll_speed)
		
func scroll_start():
	scroll = true

func scroll_back_stop():
	scroll = false
	
