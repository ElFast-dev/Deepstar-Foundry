extends Node
## Ensures the voxel extension is available before the main scene initializes.
## Godot may already have loaded it from extension_list.cfg. Never load the same
## native library twice: GDExtensionManager keys loaded extensions by path.

const EXTENSION_RESOURCE_PATH: String = "res://addons/zylann.voxel/voxel.gdextension"
const EXTENSION_PATH_SUFFIX: String = "/addons/zylann.voxel/voxel.gdextension"


func _enter_tree() -> void:
	if not FileAccess.file_exists(EXTENSION_RESOURCE_PATH):
		push_error("Voxel Tools descriptor is missing: " + EXTENSION_RESOURCE_PATH)
		get_tree().quit(1)
		return

	if not _is_voxel_extension_loaded():
		var path_to_load: String = EXTENSION_RESOURCE_PATH
		if OS.has_feature("editor"):
			path_to_load = ProjectSettings.globalize_path(EXTENSION_RESOURCE_PATH)

		var status: int = GDExtensionManager.load_extension(path_to_load)
		if status != GDExtensionManager.LOAD_STATUS_OK and status != GDExtensionManager.LOAD_STATUS_ALREADY_LOADED:
			push_error(
				"Could not load Voxel Tools before starting the world. Status="
				+ str(status)
				+ " Path="
				+ path_to_load
				+ " Loaded="
				+ str(GDExtensionManager.get_loaded_extensions())
			)
			get_tree().quit(1)
			return

	if not _validate_voxel_classes():
		get_tree().quit(1)
		return

	print("Deepstar Foundry: Voxel Tools initialized before the main scene.")


func _is_voxel_extension_loaded() -> bool:
	for loaded_path in GDExtensionManager.get_loaded_extensions():
		if loaded_path == EXTENSION_RESOURCE_PATH or loaded_path.ends_with(EXTENSION_PATH_SUFFIX):
			return true
	return false


func _validate_voxel_classes() -> bool:
	var required_classes: Array[String] = [
		"VoxelTerrain",
		"VoxelViewer",
		"VoxelGeneratorFlat",
		"VoxelBlockyLibrary",
		"VoxelBlockyModelEmpty",
		"VoxelBlockyModelCube",
		"VoxelMesherBlocky",
		"VoxelStreamSQLite"
	]
	for class_id in required_classes:
		if not ClassDB.class_exists(class_id):
			push_error("Voxel Tools did not register required class: " + class_id)
			return false
	return true
