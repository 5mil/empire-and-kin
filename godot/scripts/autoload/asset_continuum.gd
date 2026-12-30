extends Node
## Godot port of Zig recipe/continuum resolver + glTF load.
## T0 procedural box always draws. T2 local .glb upgrades when present.
## Drop Kenney / Quaternius GLBs under assets/cc0/{buildings,vehicles,props,characters}.

signal resolved(recipe_id: String, tier: int)

const CC0_ROOT := "res://assets/cc0"
const GEN_ROOT := "res://assets/generated"

var _cache: Dictionary = {}  # path -> PackedScene
var _index: Dictionary = {}  # stem -> path (built once)

func _ready() -> void:
	_rebuild_index()
	print("[continuum] indexed %d glb under cc0/generated" % _index.size())

func _rebuild_index() -> void:
	_index.clear()
	for root in [CC0_ROOT, GEN_ROOT]:
		_scan_dir(root)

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
		name = dir.get_next()
	dir.list_dir_end()

func list_buildings() -> PackedStringArray:
	return _list_prefix(["building-", "low-detail-building-", "building-skyscraper-"])

func list_vehicles() -> PackedStringArray:
	var out: PackedStringArray = []
	for stem in _index.keys():
		var s: String = stem
		if s.begins_with("debris") or s in ["box", "cone", "cone-flat"]:
			continue
		if _index[s].contains("/vehicles/"):
			out.append(s)
	out.sort()
	return out

func _list_prefix(prefixes: Array) -> PackedStringArray:
	var out: PackedStringArray = []
	for stem in _index.keys():
		for p in prefixes:
			if String(stem).begins_with(p):
				out.append(stem)
				break
	out.sort()
	return out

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

func instantiate_random_building(rng: RandomNumberGenerator = null) -> Node3D:
	var list := list_buildings()
	if list.is_empty():
		return instantiate("building.fallback", Vector3(8, 12, 8), Color(0.45, 0.42, 0.38))
	var r := rng if rng else RandomNumberGenerator.new()
	if rng == null:
		r.randomize()
	var stem: String = list[r.randi() % list.size()]
	return instantiate(stem, Vector3(8, 12, 8), Color(0.45, 0.42, 0.38))

func instantiate_vehicle_stem(stem: String) -> Node3D:
	return instantiate(stem, Vector3(2.2, 1.2, 4.5), Color(0.2, 0.25, 0.35))

func _find_glb(recipe_id: String) -> String:
	var slug := recipe_id.replace(".", "_").to_lower()
	if _index.has(slug):
		return _index[slug]
	var dashed := slug.replace("_", "-")
	if _index.has(dashed):
		return _index[dashed]
	var candidates := [
		"%s/%s.glb" % [GEN_ROOT, slug],
		"%s/buildings/%s.glb" % [GEN_ROOT, slug],
		"%s/vehicles/%s.glb" % [GEN_ROOT, slug],
		"%s/characters/%s.glb" % [CC0_ROOT, slug],
		"%s/buildings/%s.glb" % [CC0_ROOT, slug],
		"%s/vehicles/%s.glb" % [CC0_ROOT, slug],
		"%s/props/%s.glb" % [CC0_ROOT, slug],
		"%s/environment/%s.glb" % [CC0_ROOT, slug],
	]
	for p in candidates:
		if ResourceLoader.exists(p):
			return p
	return ""

func _load_gltf(path: String) -> Node3D:
	if _cache.has(path):
		var packed: PackedScene = _cache[path]
		return packed.instantiate() as Node3D
	var doc := GLTFDocument.new()
	var state := GLTFState.new()
	var err := doc.append_from_file(path, state)
	if err != OK:
		push_warning("[continuum] glTF fail %s err=%s" % [path, err])
		return null
	var root := doc.generate_scene(state)
	if root == null:
		return null
	var packed := PackedScene.new()
	packed.pack(root)
	_cache[path] = packed
	return packed.instantiate() as Node3D

func skin_bind_pose_note() -> String:
	return "Use Godot Skeleton3D + AnimationPlayer on imported Quaternius/KayKit GLB."
