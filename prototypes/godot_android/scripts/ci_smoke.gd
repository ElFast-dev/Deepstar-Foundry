extends SceneTree
## CI check: load Voxel Tools explicitly and verify its public classes.

const EXTENSION_RESOURCE_PATH: String = "res://addons/zylann.voxel/voxel.gdextension"

func _initialize() -> void:
	var extension_absolute_path: String = ProjectSettings.globalize_path(EXTENSION_RESOURCE_PATH)

	if not FileAccess.file_exists(EXTENSION_RESOURCE_PATH):
		push_error("Voxel Tools GDExtension descriptor not found: " + EXTENSION_RESOURCE_PATH)
		quit(1)
		return

	if not GDExtensionManager.is_extension_loaded(extension_absolute_path):
		var load_status: int = GDExtensionManager.load_extension(extension_absolute_path)
		if load_status != GDExtensionManager.LOAD_STATUS_OK:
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
			"Voxel Tools extension loaded but required classes are missing: "
			+ str(missing)
			+ " Loaded extensions="
			+ str(GDExtensionManager.get_loaded_extensions())
		)
		quit(1)
		return

	# Load all first-scene scripts/resources to catch parser and dependency errors.
	var required_resources: Array[String] = [
		"res://scripts/player.gd",
		"res://scripts/main.gd",
		"res://scenes/player.tscn",
		"res://scenes/main.tscn"
	]
	var resource_errors: Array[String] = []
	for resource_path in required_resources:
		var resource = load(resource_path)
		if resource == null:
			resource_errors.append(resource_path)

	if not resource_errors.is_empty():
		push_error("Prototype scripts or scenes failed to load: " + str(resource_errors))
		quit(1)
		return

	var main_scene := load("res://scenes/main.tscn") as PackedScene
	if main_scene == null:
		push_error("Main scene is not a PackedScene.")
		quit(1)
		return

	var main_instance := main_scene.instantiate()
	if main_instance == null:
		push_error("Main scene could not be instantiated.")
		quit(1)
		return
	main_instance.free()

	print(
		"Deepstar Foundry prototype smoke test passed. "
		+ "Voxel Tools classes are registered. Loaded extensions: "
		+ str(GDExtensionManager.get_loaded_extensions())
	)
	quit(0)
