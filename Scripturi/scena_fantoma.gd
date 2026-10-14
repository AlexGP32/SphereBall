extends Node3D

var camera_player
var camera_fantoma  
var fantoma
var buton
var zoom_activ = false
var platforma_ending 
func _ready():
	await get_tree().process_frame
	
	camera_player = get_node("/root/Lvl2/Sfera/CameraRig/Camera3D")
	fantoma = get_node_or_null("/root/Lvl2/Ghost_enemy")
	
	var platforme = get_tree().get_nodes_in_group("ending")
	if platforme.size() > 0:
		platforma_ending = platforme[0]
	
	camera_fantoma = Camera3D.new()
	get_node("/root/Lvl2").add_child(camera_fantoma)
	camera_fantoma.global_position = camera_player.global_position
	camera_fantoma.global_rotation = camera_player.global_rotation
	camera_fantoma.current = false
	
	var butoane = get_tree().get_nodes_in_group("buton_fantoma")
	if butoane.size() > 0:
		buton = butoane[0]
		buton.buton_apasat.connect(_on_buton_apasat)
		

# Called when the button linked to the ghost enemy is pressed
func _on_buton_apasat():
	Engine.time_scale = 0.05
	zoom_activ = true
	
		# Freeze the player so they cannot move during the cutscene
	var sfera = get_node("/root/Lvl2/Sfera")
	sfera.set_process(false)
	sfera.set_physics_process(false)
	if sfera is RigidBody3D:
		sfera.freeze = true
	
	# Pause the ghost enemy's movement
	fantoma.set_process(false)
	fantoma.set_physics_process(false)
	
	
	# Switch to the cutscene camera
	camera_fantoma.global_position = camera_player.global_position
	camera_fantoma.global_rotation = camera_player.global_rotation
	camera_fantoma.current = true
	camera_player.current = false


# Ignore all user input while the zoom cutscene is active
func _input(_event):
	if zoom_activ:
		get_viewport().set_input_as_handled()

func _process(delta):
	# Handle the camera interpolation during the cutscene
	if zoom_activ and is_instance_valid(fantoma):
		var tinta_pos = fantoma.global_position + Vector3(0, 0.5, 6)
		camera_fantoma.global_position = camera_fantoma.global_position.lerp(tinta_pos, delta * 8.0)
		var look_target = fantoma.global_position + Vector3(0, 0.5, 0)
		camera_fantoma.look_at(look_target, Vector3.UP)
		if camera_fantoma.global_position.distance_to(tinta_pos) < 0.8:
			zoom_activ = false
			_distruge_fantoma()

# Handles the ghost enemy destruction animation
func _distruge_fantoma():
	Engine.time_scale = 1.0
	var audio = AudioStreamPlayer3D.new()
	fantoma.add_child(audio)
	audio.stream = load("res://Sunete/ghostdeath.mp3")
	audio.volume_db = -10.0
	audio.play()
	
	var tween = create_tween()
	tween.set_parallel(false)
	
	
	# Create a spinning animation for the ghost before destroying it
	var rot_time = 1.5
	var rotiri = 3
	tween.tween_method(
		func(t): fantoma.rotation.y = t * TAU * rotiri,
		0.0, 1.0, rot_time
	)
	
	tween.set_parallel(true)
	tween.tween_property(fantoma, "scale", Vector3(0.01, 0.01, 0.01), 1.0).set_ease(Tween.EASE_IN)
	tween.tween_method(
		func(t): fantoma.rotation.y = t * TAU * rotiri,
		0.0, 1.0, 1.0
	)
	tween.set_parallel(false)
	tween.tween_callback(fantoma.queue_free)
	
	
	# Return control to the player after the animation finishes
	await get_tree().create_timer(2.8).timeout
	camera_player.current = true
	camera_fantoma.current = false
	zoom_activ = false
	
	if is_instance_valid(platforma_ending):
		platforma_ending.apare()
	
	var sfera = get_node("/root/Lvl2/Sfera")
	sfera.set_process(true)
	sfera.set_physics_process(true)
	if sfera is RigidBody3D:
		sfera.freeze = false
