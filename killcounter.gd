extends Label

func _process(delta: float):
	position.x = 24
	position.y = get_viewport_rect().size.y - size.y - 16
	text = "Kills: " + str(Global.player.kills)
	if Input.is_action_just_pressed("toggle kills"):
		visible = not visible
