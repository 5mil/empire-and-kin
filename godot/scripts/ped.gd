extends CharacterBody3D
## Sidewalk ped — Kenney Mini Characters when available.

@export var walk_speed: float = 1.6
@export var lane_half: float = 20.0

var _dir: float = 1.0
var _origin: Vector3

func _ready() -> void:
	add_to_group("ped")
	_origin = global_position
	if randf() > 0.5:
		_dir = -1.0
	var mesh := get_node_or_null("Mesh") as MeshInstance3D
	var stem: String = AssetContinuum.pick_character(int(abs(global_position.x * 10 + global_position.z)))
	if stem != "":
		if mesh:
			mesh.visible = false
		var vis: Node3D = AssetContinuum.instantiate(stem, Vector3(0.5, 1.6, 0.5), Color(0.5, 0.4, 0.3))
		AssetContinuum.fit_to_size(vis, Vector3(0.6, 1.6, 0.6), true)
		vis.name = "KenneyChar"
		add_child(vis)
	elif mesh:
		var mat := StandardMaterial3D.new()
		mat.albedo_color = Color(randf_range(0.2, 0.8), randf_range(0.15, 0.5), randf_range(0.15, 0.5))
		mesh.material_override = mat

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y -= 20.0 * delta
	else:
		velocity.y = 0.0
	var forward := global_transform.basis.z * _dir
	velocity.x = forward.x * walk_speed
	velocity.z = forward.z * walk_speed
	move_and_slide()
	var along := global_position - _origin
	if along.length() > lane_half:
		_dir *= -1.0
		_origin = global_position
