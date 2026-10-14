extends CanvasLayer

func _ready():
	# Pause the game and show the cursor when this menu appears
	Engine.time_scale = 0.0
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	$ColorRect/VBoxContainer/Button.pressed.connect(_on_continua)

func _on_continua():
	visible = false
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	# Wait for rendering frames to clear input before resuming time
	await get_tree().process_frame
	await get_tree().process_frame
	Engine.time_scale = 1.0
