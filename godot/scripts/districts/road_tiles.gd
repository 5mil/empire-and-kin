extends RefCounted
## Places Kenney City Kit road GLBs over the procedural asphalt (visual only).

static func dress(parent: Node3D, origin: Vector3, avenue_count: int, street_count: int, avenue_spacing: float, street_spacing: float, road_width: float) -> void:
	if not AssetContinuum.has_stem("road-straight"):
		return
	var tile_w: float = road_width
	var step: float = tile_w * 0.95
	var placed := 0
	for ai in range(avenue_count):
		var x: float = origin.x + ai * avenue_spacing
		var z0: float = origin.z - road_width
		var z1: float = origin.z + (street_count - 1) * street_spacing + road_width
		var z: float = z0
		while z < z1:
			var vis: Node3D = AssetContinuum.instantiate("road-straight", Vector3(tile_w, 0.2, tile_w), Color(0.15, 0.15, 0.16))
			AssetContinuum.fit_to_size(vis, Vector3(tile_w, 0.25, step), true)
			vis.position = Vector3(x, 0.06, z + step * 0.5)
			parent.add_child(vis)
			placed += 1
			z += step
	for si in range(street_count):
		var z: float = origin.z + si * street_spacing
		var x0: float = origin.x - road_width
		var x1: float = origin.x + (avenue_count - 1) * avenue_spacing + road_width
		var x: float = x0
		while x < x1:
			var vis2: Node3D = AssetContinuum.instantiate("road-straight", Vector3(tile_w, 0.2, tile_w), Color(0.15, 0.15, 0.16))
			AssetContinuum.fit_to_size(vis2, Vector3(tile_w, 0.25, step), true)
			vis2.position = Vector3(x + step * 0.5, 0.06, z)
			vis2.rotation.y = PI * 0.5
			parent.add_child(vis2)
			placed += 1
			x += step
	if AssetContinuum.has_stem("road-crossroad"):
		for ai in range(avenue_count):
			for si in range(street_count):
				var ix: float = origin.x + ai * avenue_spacing
				var iz: float = origin.z + si * street_spacing
				var cross: Node3D = AssetContinuum.instantiate("road-crossroad", Vector3(tile_w, 0.2, tile_w), Color(0.15, 0.15, 0.16))
				AssetContinuum.fit_to_size(cross, Vector3(tile_w * 1.05, 0.28, tile_w * 1.05), true)
				cross.position = Vector3(ix, 0.07, iz)
				parent.add_child(cross)
				placed += 1
	print("[hk] road tiles placed=%d" % placed)
