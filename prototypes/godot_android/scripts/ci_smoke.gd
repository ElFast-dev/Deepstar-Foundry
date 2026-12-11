extends SceneTree
## CI check: confirm Voxel Tools is loaded once and exposes its public classes.

const EXTENSION_RESOURCE_PATH: String = "res://addons/zylann.voxel/voxel.gdextension"
const EXTENSION_PATH_SUFFIX: String = "/addons/zylann.voxel/voxel.gdextension"


func _initialize() -> void:
	if not FileAccess.file_exists(EXTENSION_RESOURCE_PATH):
		push_error("Voxel Tools GDExtension descriptor not found: " + EXTENSION_RESOURCE_PATH)
		quit(1)
		return

	if not _is_voxel_extension_loaded():
		# In editor/CI, use the canonical absolute path. If Godot loaded the
		# extension automatically, the suffix check above avoids a duplicate load.
		var path_to_load: String = ProjectSettings.globalize_path(EXTENSION_RESOURCE_PATH)
		var load_status: int = GDExtensionManager.load_extension(path_to_load)
		if load_status != GDExtensionManager.LOAD_STATUS_OK and load_status != GDExtensionManager.LOAD_STATUS_ALREADY_LOADED:
			push_error(
				"Failed to load Voxel Tools GDExtension. Status="
				+ str(load_status)
				+ " Loaded extensions="
				+ str(GDExtensionManager.get_loaded_extensions())
			)
			quit(1)
			return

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
	for class_id in required_classes:
		if not ClassDB.class_exists(class_id):
			missing.append(class_id)

	if not missing.is_empty():
		push_error(
			"Voxel Tools extension is unavailable or missing required classes: "
			+ str(missing)
			+ " Loaded extensions="
			+ str(GDExtensionManager.get_loaded_extensions())
		)
		quit(1)
		return

	print(
		"Deepstar Foundry prototype smoke test passed. "
		+ "Voxel Tools classes are registered. Loaded extensions: "
		+ str(GDExtensionManager.get_loaded_extensions())
	)
	quit(0)


func _is_voxel_extension_loaded() -> bool:
	for loaded_path in GDExtensionManager.get_loaded_extensions():
		if loaded_path == EXTENSION_RESOURCE_PATH or loaded_path.ends_with(EXTENSION_PATH_SUFFIX):
			return true
	return false
