extends Node3D

func _ready():
	# Initially hide and disable the collectible until conditions are met
	visible = false
	$StaticBody3D/CollisionShape3D.disabled = true
	$Area3D/CollisionShape3D.disabled = true
	$Area3D.body_entered.connect(_on_body_entered)
	
# Reveals the collectible with a scaling animation
func apare():
	visible = true
	$StaticBody3D/CollisionShape3D.disabled = false
	$Area3D/CollisionShape3D.disabled = false
	scale = Vector3.ZERO
	var tween = create_tween()
	tween.tween_property(self, "scale", Vector3.ONE, 0.3)\
		.set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_BACK)

func _on_body_entered(body):
	if body.name == "Sfera":
		# Slow motion effect on level completion
		Engine.time_scale = 0.3
		await get_tree().create_timer(1.5, true, false, true).timeout
		Engine.time_scale = 1.0
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
		GameManager.show_ending_screen()
