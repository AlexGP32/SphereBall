extends Node3D

@export var speed: float = 5.0
@export var wind_force: float = 300
@export var wind_range: float = 21.0
@export var spin_axis: Vector3 = Vector3.UP

var player: RigidBody3D = null
var active: bool = true
var butoane_apasate = 0
var total_butoane = 0

@onready var particles = $GPUParticles3D

func _ready():
	var mesh_instance = $Plane_002
	if mesh_instance.mesh != null:
		var aabb = mesh_instance.mesh.get_aabb()
		var center = aabb.get_center()
		mesh_instance.position = -center
	var mat = mesh_instance.get_active_material(0)
	if mat:
		mat = mat.duplicate()
		mat.cull_mode = BaseMaterial3D.CULL_DISABLED
		mesh_instance.set_surface_override_material(0, mat)
	_setup_wind_particles()
	await get_tree().process_frame
	var butoane = get_tree().get_nodes_in_group("buton_ventilator")
	total_butoane = butoane.size()
	for b in butoane:
		b.buton_apasat.connect(_on_buton_apasat)

func _on_buton_apasat():
	butoane_apasate += 1
	if butoane_apasate >= total_butoane:
		_opreste()

func _setup_wind_particles():
	var quad = QuadMesh.new()
	quad.size = Vector2(0.06, 0.06)
	var mat = StandardMaterial3D.new()
	mat.albedo_color = Color(0.85, 0.95, 1.0, 0.4)
	mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	mat.billboard_mode = BaseMaterial3D.BILLBOARD_ENABLED
	mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	mat.cull_mode = BaseMaterial3D.CULL_DISABLED
	mat.emission_enabled = true
	mat.emission = Color(0.5, 0.8, 1.0)
	mat.emission_energy_multiplier = 2.0
	quad.material = mat
	particles.draw_passes = 1
	particles.draw_pass_1 = quad
	var pm = ParticleProcessMaterial.new()
	pm.emission_shape = ParticleProcessMaterial.EMISSION_SHAPE_BOX
	pm.emission_box_extents = Vector3(0.8, 0.02, 0.8)
	pm.direction = Vector3(0, -1, 0)
	pm.spread = 15.0
	pm.initial_velocity_min = 6.0
	pm.initial_velocity_max = 12.0
	pm.gravity = Vector3.ZERO
	pm.scale_min = 0.3
	pm.scale_max = 0.8
	pm.linear_accel_min = 2.0
	pm.linear_accel_max = 5.0
	var gradient = Gradient.new()
	gradient.set_color(0, Color(1, 1, 1, 0.0))
	gradient.set_color(1, Color(1, 1, 1, 0.0))
	gradient.add_point(0.05, Color(1, 1, 1, 0.8))
	gradient.add_point(0.7, Color(1, 1, 1, 0.3))
	var curve_texture = GradientTexture1D.new()
	curve_texture.gradient = gradient
	pm.color_ramp = curve_texture
	particles.process_material = pm
	particles.amount = 150
	particles.lifetime = 2.5
	particles.explosiveness = 0.0
	particles.randomness = 0.8
	particles.emitting = true

func _process(delta):
	if not active:
		return
	rotate_object_local(spin_axis.normalized(), speed * delta)
	_apply_wind(delta)

func _opreste():
	active = false
	particles.emitting = false
	speed = 0.0

func _apply_wind(_delta):
	if player == null or not active:
		return
	var to_player = player.global_position - global_position
	var distance = to_player.length()
	if distance < wind_range:
		var wind_direction = -global_transform.basis.y
		var force = wind_direction * wind_force * (1.0 - distance / wind_range)
		player.apply_force(force)
