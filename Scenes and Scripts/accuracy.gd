extends Label

func floataway():
	var tween = create_tween()
	tween.set_parallel(true)
	tween.set_trans(Tween.TRANS_QUINT)
	tween.set_ease(Tween.EASE_OUT)
	tween.tween_property(self, "position:y", position.y - 30, 1.0)
	tween.tween_property(self, "modulate:a", 0.0, 1.0)

	tween.chain().tween_callback(queue_free)
