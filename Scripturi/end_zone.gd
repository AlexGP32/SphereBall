extends Area3D

func _ready():
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	if body.name == "Sfera":
		Engine.time_scale = 0.3
		await get_tree().create_timer(1.5, true, false, true).timeout
		Engine.time_scale = 1.0		
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)		
		GameManager.show_next_level_screen()
