extends Label
var time = 0

func _process(delta: float):
	position.x = get_viewport_rect().size.x - size.x - 24
	position.y = get_viewport_rect().size.y - size.y - 16
	time += delta
	text = "%.3f" % time
	if Input.is_action_just_pressed("toggle timer"):
		visible = not visible
