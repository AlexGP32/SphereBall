extends CollisionShape3D  

func _on_body_entered(body):
	if body.name == "Sfera":
		GameManager.current_level = 1 
		GameManager.save_progress()
		_play_ending()

func _play_ending():
	# Freeze the player so they cannot move during the animation
	get_tree().get_first_node_in_group("player").freeze = true
	var tween = create_tween()
	# Apply a slow motion effect
	tween.tween_property(Engine, "time_scale", 0.3, 0.5)  
	await get_tree().create_timer(1.5).timeout
	Engine.time_scale = 1.0
	$CanvasLayer/WinPanel.visible = true
