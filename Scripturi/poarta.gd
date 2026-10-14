extends StaticBody3D

func dispare():
	var tween = create_tween()
	# Shrink the object to Vector3.ZERO
	tween.tween_property(self, "scale", Vector3.ZERO, 0.4)\
		.set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_BACK)
	# Disable the collision shape once the animation is complete to prevent further interactions
	tween.tween_callback(func(): visible = false; $CollisionShape3D.disabled = true)
