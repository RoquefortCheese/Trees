extends Sprite2D

func _process(delta: float):
	position.x = get_viewport_rect().end.x - scale.x * (Global.player.shield * 3 + 1)
