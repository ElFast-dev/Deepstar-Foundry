extends SceneTree
## CI check: confirm Voxel Tools GDExtension registers the classes used by the prototype.

func _initialize() -> void:
	var required_classes: Array[String] = [
		"VoxelTerrain",
		"VoxelViewer",
		"VoxelGeneratorFlat",
		"VoxelBlockyLibrary",
		"VoxelBlockyModelEmpty",
		"VoxelBlockyModelCube",
		"VoxelMesherBlocky",
		"VoxelStreamSQLite",
		"VoxelSaveCompletionTracker"
	]

	var missing: Array[String] = []
	for class_name in required_classes:
		if not ClassDB.class_exists(class_name):
			missing.append(class_name)

	if not missing.is_empty():
		push_error("Voxel Tools classes missing: " + ", ".join(missing))
		quit(1)
		return

	print("Deepstar Foundry prototype smoke test passed. Voxel Tools classes are registered.")
	quit(0)
