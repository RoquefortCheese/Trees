extends Sprite2D

func _process(delta: float):
	scale.x = ceil(get_viewport_rect().size.x / 256.)
	scale.y = ceil(get_viewport_rect().size.y / 128.)
