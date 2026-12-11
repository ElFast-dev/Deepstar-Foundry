extends Node
## Loads the native voxel extension before the main scene scripts are compiled.
## GDScript files that reference VoxelTerrain/VoxelViewer require the extension
## to be registered before the scene tree instantiates the main scene.

const EXTENSION_RESOURCE_PATH: String = "res://addons/zylann.voxel/voxel.gdextension"


func _enter_tree() -> void:
	if not FileAccess.file_exists(EXTENSION_RESOURCE_PATH):
		push_error("Voxel Tools descriptor is missing: " + EXTENSION_RESOURCE_PATH)
		get_tree().quit(1)
		return

	var absolute_path: String = ProjectSettings.globalize_path(EXTENSION_RESOURCE_PATH)
	if GDExtensionManager.is_extension_loaded(absolute_path):
		return

	var status: int = GDExtensionManager.load_extension(absolute_path)
	if status != GDExtensionManager.LOAD_STATUS_OK and status != GDExtensionManager.LOAD_STATUS_ALREADY_LOADED:
		push_error(
			"Could not load Voxel Tools before starting the world. Status="
			+ str(status)
			+ " Path="
			+ EXTENSION_RESOURCE_PATH
		)
		get_tree().quit(1)
		return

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
			get_tree().quit(1)
			return

	print("Deepstar Foundry: Voxel Tools initialized before the main scene.")
