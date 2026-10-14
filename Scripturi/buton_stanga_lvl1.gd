extends Area3D
signal buton_apasat
var apasat = false
func _ready():
	body_entered.connect(_on_body_entered)
func _on_body_entered(body):
	if body.name == "Sfera" and not apasat:
		apasat = true
		# Change material color to green on activation
		var mat = StandardMaterial3D.new()
		mat.albedo_color = Color(0, 1, 0)
		if has_node("../Sphere"):
			get_node("../Sphere").set_surface_override_material(0, mat)
		if has_node("AudioStreamPlayer3D"):
			$AudioStreamPlayer3D.play()
		emit_signal("buton_apasat")
