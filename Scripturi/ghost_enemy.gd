extends Area3D
@export var speed: float = 2
@export var float_speed: float = 2.0
@export var float_amount: float = 0.3
var player: Node3D = null
var time: float = 0.0
var start_y: float = 0.0
@onready var anim_player = $Ghost_enemy/AnimationPlayer
@onready var audio = $AudioStreamPlayer3D
func _ready():
	call_deferred("_init_ghost")
func _init_ghost():
	start_y = global_position.y
	# Find the player using groups
	var players = get_tree().get_nodes_in_group("player")
	if players.size() > 0:
		player = players[0]
	body_entered.connect(_on_body_entered)

func _process(delta):
	time += delta
	if is_instance_valid(player):
		var direction = player.global_position - global_position
		var target_y = player.global_position.y + 1.5
		# Smoothly follow the player's height
		start_y = lerp(start_y, target_y, delta * 2.0)  
		global_position.y = start_y + sin(time * float_speed) * float_amount
		direction.y = 0
		if direction.length() > 0.1:
			# Move towards the player on the X and Z axes
			global_position.x += direction.normalized().x * speed * delta
			global_position.z += direction.normalized().z * speed * delta
			# Rotate the enemy to face the player
			var target_rotation = atan2(direction.x, direction.z)
			rotation.y = lerp_angle(rotation.y, target_rotation, delta * 5.0)
			if !audio.playing:
				audio.play()
		else:
			audio.stop()
func _on_body_entered(body):
	if body.name == "Sfera":
		# Trigger game over sequence with a slow motion effect
		Engine.time_scale = 0.2
		await get_tree().create_timer(1.0, true, false, true).timeout
		Engine.time_scale = 1.0
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
		GameManager.show_game_over_screen()
