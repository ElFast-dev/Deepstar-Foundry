extends RefCounted
## Workaround for godot_voxel v1.7x (GDExtension): only the first Variant voxel-metadata
## entry in a block is decoded on load. Keep one root metadata entry per 16x16x16 block,
## at its origin voxel, and store all deposit states in a table keyed by local voxel position.
## All mineral-deposit metadata access must go through read() and write().
## `target` can be a VoxelTool or a VoxelBuffer.

const KEY: String = "deepstar_deposits"


static func _origin(pos: Vector3i) -> Vector3i:
	# Bit masking rounds down to the 16-voxel block origin, including negative coordinates.
	return Vector3i(pos.x & ~15, pos.y & ~15, pos.z & ~15)


static func _root_metadata(target: Object, origin: Vector3i) -> Dictionary:
	var root: Variant = target.call("get_voxel_metadata", origin)
	if root is Dictionary:
		return root.duplicate(true)
	return {}


static func read(target: Object, pos: Vector3i) -> Variant:
	var origin := _origin(pos)
	var root := _root_metadata(target, origin)
	var table: Variant = root.get(KEY, null)
	if table is Dictionary:
		return (table as Dictionary).get(pos - origin)
	return null


static func write(target: Object, pos: Vector3i, value: Dictionary) -> void:
	var origin := _origin(pos)
	var root := _root_metadata(target, origin)
	var existing_table: Variant = root.get(KEY, null)
	var table: Dictionary = {}
	if existing_table is Dictionary:
		table = existing_table.duplicate(true)
	table[pos - origin] = value.duplicate(true)
	root[KEY] = table
	target.call("set_voxel_metadata", origin, root)
