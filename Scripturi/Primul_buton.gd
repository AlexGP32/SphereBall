extends Area3D

signal buton_apasat
var apasat = false

func _ready():
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	if body is RigidBody3D and not apasat:
		apasat = true
		# Change material color to green on activation
		var mat = StandardMaterial3D.new()
		mat.albedo_color = Color(0, 1, 0)
		if has_node("../Sphere"):
			get_node("../Sphere").set_surface_override_material(0, mat)
		if has_node("AudioStreamPlayer3D"):
			$AudioStreamPlayer3D.play()
		var platforma = get_node_or_null("../../../Platforme/PlatformaMobila(lvl1)")
		if platforma and platforma.has_method("activeaza"):
			platforma.activeaza()
		emit_signal("buton_apasat") 
