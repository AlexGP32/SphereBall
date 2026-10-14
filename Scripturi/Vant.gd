extends Node3D

@export var speed: float = 5.0
@export var wind_force: float = 50.0
@export var wind_range: float = 2.5
@export var spin_axis: Vector3 = Vector3.UP

# Set from outside (e.g. an Area3D or the level script); the fan does nothing while it is null
var player: RigidBody3D = null
@onready var particles = $GPUParticles3D

func _ready():
	# The imported mesh has an off-center pivot, so recenter it using its AABB
	var mesh_instance = $Plane_002
	if mesh_instance.mesh != null:
		var aabb = mesh_instance.mesh.get_aabb()
		var center = aabb.get_center()
		mesh_instance.position = -center
	var mat = mesh_instance.get_active_material(0)
	if mat:
		# duplicate() so the material shared with other fans is not modified
		mat = mat.duplicate()
		mat.cull_mode = BaseMaterial3D.CULL_DISABLED
		mesh_instance.set_surface_override_material(0, mat)
	_setup_wind_particles()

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
	pm.initial_velocity_min = 3.0
	pm.initial_velocity_max = 7.0
	pm.direction = Vector3(0, -1, 0)
	pm.spread = 15.0
	pm.gravity = Vector3.ZERO
	pm.scale_min = 0.3
	pm.scale_max = 0.8
	pm.linear_accel_min = 1.0
	pm.linear_accel_max = 3.0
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
	particles.lifetime = 0.8
	particles.explosiveness = 0.0
	particles.randomness = 0.8
	particles.emitting = true

func _process(delta):
	rotate_object_local(spin_axis.normalized(), speed * delta)
	_apply_wind(delta)

func _apply_wind(_delta):
	if player == null:
		return
	var to_player = player.global_position - global_position
	var distance = to_player.length()
	if distance < wind_range:
		# Wind blows along the fan's local -Y; force fades linearly with distance
		var wind_direction = -global_transform.basis.y
		var force = wind_direction * wind_force * (1.0 - distance / wind_range)
		player.apply_force(force)
