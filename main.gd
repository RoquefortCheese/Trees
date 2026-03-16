extends Node
@export var world: PackedScene
var current
var busy = false
signal restart

func doublewait():
	busy = true
	for i in range(2):
		await get_tree().process_frame
	busy = false

func newgame():
	$Gradient.visible = true
	$Label.text = "Loading world..."
	await doublewait()
	Global.gamestate = 0
	var newworld = world.instantiate()
	add_child(newworld)
	current = newworld
	$Gradient.visible = false
	$Label.text = ""
	

func _ready():
	await newgame()
	$Music.play()

func _process(delta: float):
	if not busy and Global.gamestate != 0:
		busy = true
		if Global.gamestate == 1:
			if Global.sfx:
				$VictorySound.play()
		if Global.gamestate == -1:
			current.get_node("ShieldSprite")._process(0)
		$Label.text = {-1: "You have died.", 1: "You win!"}[Global.gamestate] + "\nPress [R] to play again."
		current.get_node("Stopwatch").visible = true
		current.get_node("KillCounter").visible = true
		current.process_mode = PROCESS_MODE_DISABLED
		await restart
		remove_child(current)
		await newgame()

func _input(event: InputEvent):
	if event.is_action_pressed("new game"):
		restart.emit()
	if event.is_action_pressed("escape"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	if event.is_action_pressed("toggle music"):
		$Music.playing = not $Music.playing
	if event.is_action_pressed("toggle sfx"):
		Global.sfx = not Global.sfx
