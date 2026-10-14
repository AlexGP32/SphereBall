extends Area3D
@export var forta_sus = 60.0 
@export var forta_inainte = 0.0 
@onready var sunet_boing = $AudioStreamPlayer3D

func _ready():
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	if body.name == "Sfera":		
		if sunet_boing:
			sunet_boing.play()		
		# Reset the body's linear velocity to prevent compounded bounce forces
		body.linear_velocity = Vector3.ZERO		
		body.apply_central_impulse(Vector3(forta_inainte, forta_sus, 0))
