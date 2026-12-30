extends Node
## glTF continuum: T0 boxes, T2 Kenney GLB when present under assets/cc0.

signal resolved(recipe_id: String, tier: int)

const CC0_ROOT := "res://assets/cc0"
const GEN_ROOT := "res://assets/generated"

const PREFERRED_CARS := [
	"sedan", "sedan-sports", "taxi", "police", "suv", "hatchback-sports",
	"van", "delivery", "truck", "ambulance"
]

var _cache: Dictionary = {}
var _index: Dictionary = {}
var _buildings: PackedStringArray = []
var _vehicles: PackedStringArray = []
var _trees: PackedStringArray = []
var _characters: PackedStringArray = []
var _roads: PackedStringArray = []

func _ready() -> void:
	_rebuild_index()
	print("[continuum] indexed %d glb (bld=%d veh=%d trees=%d chars=%d roads=%d)" % [
		_index.size(), _buildings.size(), _vehicles.size(), _trees.size(),
		_characters.size(), _roads.size()
	])

func _rebuild_index() -> void:
	_index.clear()
	_buildings = PackedStringArray()
	_vehicles = PackedStringArray()
	_trees = PackedStringArray()
	_characters = PackedStringArray()
	_roads = PackedStringArray()
	for root in [CC0_ROOT, GEN_ROOT]:
		_scan_dir(root)
	_buildings.sort()
	_vehicles.sort()
	_trees.sort()
	_characters.sort()
	_roads.sort()

func _scan_dir(path: String) -> void:
	var dir := DirAccess.open(path)
	if dir == null:
		return
	dir.list_dir_begin()
	var name := dir.get_next()
	while name != "":
		if name.begins_with("."):
			name = dir.get_next()
			continue
		var full := path.path_join(name)
		if dir.current_is_dir():
			_scan_dir(full)
		elif name.to_lower().ends_with(".glb"):
			var stem := name.get_basename().to_lower()
			_index[stem] = full
			var low := path.to_lower()
			if low.contains("/buildings/") or stem.begins_with("building-") or stem.begins_with("low-detail-building-"):
				if not _buildings.has(stem):
					_buildings.append(stem)
			elif low.contains("/vehicles/"):
				if not stem.begins_with("debris") and not stem.begins_with("wheel") and stem not in ["box", "cone", "cone-flat"]:
					if not _vehicles.has(stem):
						_vehicles.append(stem)
			elif low.contains("/characters/") or stem.begins_with("character-"):
				if stem.begins_with("character-male") or stem.begins_with("character-female") or stem == "character-worker":
					if not _characters.has(stem):
						_characters.append(stem)
			elif stem.begins_with("tree_") or stem.begins_with("tree-"):
				if not _trees.has(stem):
					_trees.append(stem)
			elif low.contains("/environment/") and stem.begins_with("road-"):
				if not _roads.has(stem):
					_roads.append(stem)
		name = dir.get_next()
	dir.list_dir_end()

func list_buildings() -> PackedStringArray:
	return _buildings

func list_vehicles() -> PackedStringArray:
	return _vehicles

func list_trees() -> PackedStringArray:
	return _trees

func list_characters() -> PackedStringArray:
	return _characters

func list_roads() -> PackedStringArray:
	return _roads

func has_mesh_assets() -> bool:
	return not _index.is_empty()

func pick_building(seed_i: int) -> String:
	return "" if _buildings.is_empty() else _buildings[seed_i % _buildings.size()]

func pick_vehicle(seed_i: int) -> String:
	if _vehicles.is_empty():
		return ""
	var preferred: PackedStringArray = []
	for p in PREFERRED_CARS:
		if _index.has(p) and _vehicles.has(p):
			preferred.append(p)
	if preferred.size() > 0:
		return preferred[seed_i % preferred.size()]
	return _vehicles[seed_i % _vehicles.size()]

func pick_player_vehicle() -> String:
	for p in ["sedan", "sedan-sports", "taxi", "suv"]:
		if _index.has(p):
			return p
	return pick_vehicle(0)

func pick_tree(seed_i: int) -> String:
	return "" if _trees.is_empty() else _trees[seed_i % _trees.size()]

func pick_character(seed_i: int) -> String:
	return "" if _characters.is_empty() else _characters[seed_i % _characters.size()]

func has_road(stem: String) -> bool:
	return _index.has(stem)

func has_stem(stem: String) -> bool:
	return _index.has(stem)

func instantiate(recipe_id: String, fallback_size: Vector3, fallback_color: Color) -> Node3D:
	var n := Node3D.new()
	n.name = recipe_id.replace(".", "_")
	var glb_path := _find_glb(recipe_id)
	if glb_path != "":
		var inst := _load_gltf(glb_path)
		if inst:
			n.add_child(inst)
			resolved.emit(recipe_id, 2)
			return n
	var mi := MeshInstance3D.new()
	var box := BoxMesh.new()
	box.size = fallback_size
	mi.mesh = box
	var mat := StandardMaterial3D.new()
	mat.albedo_color = fallback_color
	mat.roughness = 0.85
	mi.material_override = mat
	n.add_child(mi)
	resolved.emit(recipe_id, 0)
	return n

func instantiate_vehicle_stem(stem: String) -> Node3D:
	return instantiate(stem, Vector3(2.2, 1.2, 4.5), Color(0.2, 0.25, 0.35))

func fit_to_size(root: Node3D, target_size: Vector3, uniform: bool = true) -> void:
	var aabb := _combined_aabb(root)
	if aabb.size.length() < 0.001:
		return
	var sx: float = target_size.x / maxf(aabb.size.x, 0.01)
	var sy: float = target_size.y / maxf(aabb.size.y, 0.01)
	var sz: float = target_size.z / maxf(aabb.size.z, 0.01)
	var m: float
	if target_size.y >= target_size.x and target_size.y >= target_size.z:
		m = sy
	elif target_size.z >= target_size.x:
		m = sz
	else:
		m = sx
	m = clampf(m, 0.15, 80.0)
	var s := Vector3(m, m, m) if uniform else Vector3(sx, sy, sz)
	root.scale = s
	root.position.y = -aabb.position.y * s.y

func _combined_aabb(node: Node) -> AABB:
	var aabbs: Array = []
	_gather_mesh_aabbs(node, Transform3D.IDENTITY, aabbs)
	if aabbs.is_empty():
		return AABB(Vector3.ZERO, Vector3.ZERO)
	var out: AABB = aabbs[0]
	for i in range(1, aabbs.size()):
		out = out.merge(aabbs[i])
	return out

func _gather_mesh_aabbs(node: Node, xf: Transform3D, out: Array) -> void:
	if node is Node3D:
		xf = xf * (node as Node3D).transform
	if node is MeshInstance3D:
		var mi := node as MeshInstance3D
		if mi.mesh:
			var la: AABB = mi.mesh.get_aabb()
			var corners := [
				la.position,
				la.position + Vector3(la.size.x, 0, 0),
				la.position + Vector3(0, la.size.y, 0),
				la.position + Vector3(0, 0, la.size.z),
				la.position + Vector3(la.size.x, la.size.y, 0),
				la.position + Vector3(la.size.x, 0, la.size.z),
				la.position + Vector3(0, la.size.y, la.size.z),
				la.position + la.size,
			]
			var ga := AABB(xf * corners[0], Vector3.ZERO)
			for c in corners:
				ga = ga.expand(xf * c)
			out.append(ga)
	for child in node.get_children():
		_gather_mesh_aabbs(child, xf, out)

func _find_glb(recipe_id: String) -> String:
	var slug := recipe_id.replace(".", "_").to_lower()
	if _index.has(slug):
		return _index[slug]
	var dashed := slug.replace("_", "-")
	if _index.has(dashed):
		return _index[dashed]
	for p in [
		"%s/buildings/%s.glb" % [CC0_ROOT, slug],
		"%s/vehicles/%s.glb" % [CC0_ROOT, slug],
		"%s/characters/%s.glb" % [CC0_ROOT, slug],
		"%s/props/%s.glb" % [CC0_ROOT, slug],
		"%s/environment/%s.glb" % [CC0_ROOT, slug],
	]:
		if ResourceLoader.exists(p):
			return p
	return ""

func _load_gltf(path: String) -> Node3D:
	if _cache.has(path):
		return (_cache[path] as PackedScene).instantiate() as Node3D
	var doc := GLTFDocument.new()
	var state := GLTFState.new()
	if doc.append_from_file(path, state) != OK:
		push_warning("[continuum] glTF fail %s" % path)
		return null
	var root := doc.generate_scene(state)
	if root == null:
		return null
	var packed := PackedScene.new()
	packed.pack(root)
	_cache[path] = packed
	return packed.instantiate() as Node3D
