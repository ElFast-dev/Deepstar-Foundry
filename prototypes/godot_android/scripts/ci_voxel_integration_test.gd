extends SceneTree
## Runtime integration test for Voxel Tools block generation, editing and SQLite persistence.
## This runs headless on CI and uses the same native extension as the game prototype.

const DEPOSIT_MODEL_SCRIPT: Script = preload("res://scripts/mineral_deposit_state.gd")
const EXTENSION_RESOURCE_PATH: String = "res://addons/zylann.voxel/voxel.gdextension"
const EXTENSION_PATH_SUFFIX: String = "/addons/zylann.voxel/voxel.gdextension"
const SAVE_PATH: String = "user://deepstar_ci_persistence.sqlite"
const VIEW_DISTANCE: int = 16
const AREA_TO_TEST: AABB = AABB(Vector3(-1, -2, -1), Vector3(3, 4, 3))
const GROUND_VOXEL: Vector3i = Vector3i(0, -1, 0)
const METADATA_VOXEL: Vector3i = Vector3i(1, -1, 0)
const AIR_VOXEL: Vector3i = Vector3i(0, 2, 0)


func _initialize() -> void:
	call_deferred("_run_test")


func _run_test() -> void:
	if not _ensure_voxel_extension():
		quit(1)
		return

	_remove_previous_test_database()

	var type_channel: int = ClassDB.class_get_integer_constant("VoxelBuffer", "CHANNEL_TYPE")
	var library: Resource = _create_block_library()
	var mesher: Resource = _create_blocky_mesher(library)
	var generator: Resource = _create_flat_generator(type_channel)
	var stream: Resource = _create_sqlite_stream()

	if library == null or mesher == null or generator == null or stream == null:
		push_error("Could not construct Voxel Tools resources for integration test.")
		quit(1)
		return

	var viewer: Node3D = _create_viewer()
	if viewer == null:
		push_error("Could not instantiate VoxelViewer.")
		quit(1)
		return
	viewer.position = Vector3(0.0, 8.0, 0.0)
	root.add_child(viewer)

	var terrain: Node3D = _create_terrain(library, mesher, generator, stream)
	if terrain == null:
		push_error("Could not instantiate the initial VoxelTerrain.")
		quit(1)
		return
	root.add_child(terrain)

	var voxel_tool: Object = terrain.call("get_voxel_tool")
	voxel_tool.set("channel", type_channel)

	if not await _wait_until_area_is_editable(voxel_tool, AREA_TO_TEST, 360):
		push_error(
			"VoxelTerrain did not load the test area. Statistics="
			+ str(terrain.call("get_statistics"))
		)
		quit(1)
		return

	var initial_ground: int = int(voxel_tool.call("get_voxel", GROUND_VOXEL))
	var initial_air: int = int(voxel_tool.call("get_voxel", AIR_VOXEL))
	if initial_ground != 1:
		push_error("Flat generator did not create ground voxel ID 1. Received: " + str(initial_ground))
		quit(1)
		return
	if initial_air != 0:
		push_error("Flat generator did not leave air voxel ID 0 above the surface. Received: " + str(initial_air))
		quit(1)
		return

	var deposit_model: RefCounted = DEPOSIT_MODEL_SCRIPT.new()
	var deposit_created: Dictionary = deposit_model.call("create_deposit", "iron_ore", 21)
	if not bool(deposit_created.get("ok", false)):
		push_error("Could not initialize the mineral deposit metadata fixture.")
		quit(1)
		return
	var deposit_cycle_one: Dictionary = deposit_model.call("consume_cycle", deposit_created["state"], 2)
	var deposit_cycle_two: Dictionary = deposit_model.call("consume_cycle", deposit_cycle_one.get("state", {}), 2)
	if not bool(deposit_cycle_one.get("ok", false)) or not bool(deposit_cycle_two.get("ok", false)):
		push_error("Could not advance the mineral deposit metadata fixture.")
		quit(1)
		return
	var metadata_result: Dictionary = deposit_model.call("to_voxel_metadata", deposit_cycle_two.get("state", {}))
	if not bool(metadata_result.get("ok", false)):
		push_error("Could not serialize the mineral deposit into voxel metadata.")
		quit(1)
		return
	var expected_metadata: Dictionary = metadata_result["metadata"]
	voxel_tool.call("set_voxel_metadata", METADATA_VOXEL, expected_metadata)
	var metadata_before_save: Variant = voxel_tool.call("get_voxel_metadata", METADATA_VOXEL)
	if not _metadata_matches(metadata_before_save, expected_metadata):
		push_error("VoxelTool did not return the metadata immediately after setting it: " + str(metadata_before_save))
		quit(1)
		return

	voxel_tool.call("set_voxel", GROUND_VOXEL, 0)
	# Depleted mineral blocks retain explicit metadata even when their visual voxel is air.
	voxel_tool.call("set_voxel", METADATA_VOXEL, 0)
	var edited_value: int = int(voxel_tool.call("get_voxel", GROUND_VOXEL))
	if edited_value != 0:
		push_error("VoxelTool failed to excavate the test voxel. Received: " + str(edited_value))
		quit(1)
		return

	var save_tracker: Object = terrain.call("save_modified_blocks")
	if save_tracker == null:
		push_error("VoxelTerrain did not return a save completion tracker.")
		quit(1)
		return

	if not await _wait_for_save(save_tracker, 600):
		push_error(
			"SQLite save did not complete. Aborted="
			+ str(save_tracker.call("is_aborted"))
			+ " Remaining="
			+ str(save_tracker.call("get_remaining_tasks"))
		)
		quit(1)
		return

	terrain.free()
	await process_frame
	await process_frame

	var reloaded_terrain: Node3D = _create_terrain(library, mesher, generator, stream)
	if reloaded_terrain == null:
		push_error("Could not instantiate the reloaded VoxelTerrain.")
		quit(1)
		return
	root.add_child(reloaded_terrain)

	var reloaded_tool: Object = reloaded_terrain.call("get_voxel_tool")
	reloaded_tool.set("channel", type_channel)

	if not await _wait_until_area_is_editable(reloaded_tool, AREA_TO_TEST, 360):
		push_error(
			"Reloaded VoxelTerrain did not load the saved area. Statistics="
			+ str(reloaded_terrain.call("get_statistics"))
		)
		quit(1)
		return

	var reloaded_value: int = int(reloaded_tool.call("get_voxel", GROUND_VOXEL))
	if reloaded_value != 0:
		push_error(
			"Excavated voxel was not restored from SQLite. Expected 0, received "
			+ str(reloaded_value)
		)
		quit(1)
		return

	var reloaded_metadata: Variant = reloaded_tool.call("get_voxel_metadata", METADATA_VOXEL)
	if not _metadata_matches(reloaded_metadata, expected_metadata):
		push_error(
			"Per-voxel metadata did not survive SQLite save/reload after the voxel became air. Received: "
			+ str(reloaded_metadata)
		)
		quit(1)
		return

	print("Deepstar Foundry voxel integration test passed: generation, excavation, SQLite persistence and metadata on air voxels.")
	quit(0)


func _ensure_voxel_extension() -> bool:
	if not FileAccess.file_exists(EXTENSION_RESOURCE_PATH):
		push_error("Voxel Tools GDExtension descriptor not found: " + EXTENSION_RESOURCE_PATH)
		return false

	if _is_voxel_extension_loaded():
		return true

	var path_to_load: String = ProjectSettings.globalize_path(EXTENSION_RESOURCE_PATH)
	var status: int = GDExtensionManager.load_extension(path_to_load)
	if status != GDExtensionManager.LOAD_STATUS_OK and status != GDExtensionManager.LOAD_STATUS_ALREADY_LOADED:
		push_error(
			"Could not load Voxel Tools for integration test. Status="
			+ str(status)
			+ " Loaded="
			+ str(GDExtensionManager.get_loaded_extensions())
		)
		return false

	return true


func _is_voxel_extension_loaded() -> bool:
	for loaded_path in GDExtensionManager.get_loaded_extensions():
		if loaded_path == EXTENSION_RESOURCE_PATH or loaded_path.ends_with(EXTENSION_PATH_SUFFIX):
			return true
	return false


func _create_block_library() -> Resource:
	var library: Resource = ClassDB.instantiate("VoxelBlockyLibrary") as Resource
	var air: Resource = ClassDB.instantiate("VoxelBlockyModelEmpty") as Resource
	var cube: Resource = ClassDB.instantiate("VoxelBlockyModelCube") as Resource
	if library == null or air == null or cube == null:
		return null

	library.call("add_model", air)
	cube.set("collision_aabbs", [AABB(Vector3.ZERO, Vector3.ONE)])
	library.call("add_model", cube)
	library.call("bake")
	return library


func _create_blocky_mesher(library: Resource) -> Resource:
	var mesher: Resource = ClassDB.instantiate("VoxelMesherBlocky") as Resource
	if mesher == null:
		return null
	mesher.set("library", library)
	return mesher


func _create_flat_generator(type_channel: int) -> Resource:
	var generator: Resource = ClassDB.instantiate("VoxelGeneratorFlat") as Resource
	if generator == null:
		return null
	generator.set("channel", type_channel)
	generator.set("height", 0.0)
	generator.set("voxel_type", 1)
	return generator


func _create_sqlite_stream() -> Resource:
	var stream: Resource = ClassDB.instantiate("VoxelStreamSQLite") as Resource
	if stream == null:
		return null
	stream.set("database_path", SAVE_PATH)
	return stream


func _create_viewer() -> Node3D:
	var viewer: Node3D = ClassDB.instantiate("VoxelViewer") as Node3D
	if viewer == null:
		return null
	viewer.set("view_distance", VIEW_DISTANCE)
	viewer.set("requires_visuals", true)
	viewer.set("requires_collisions", true)
	return viewer


func _create_terrain(library: Resource, mesher: Resource, generator: Resource, stream: Resource) -> Node3D:
	var terrain: Node3D = ClassDB.instantiate("VoxelTerrain") as Node3D
	if terrain == null:
		return null
	terrain.set("mesh_block_size", 16)
	terrain.set("max_view_distance", VIEW_DISTANCE)
	terrain.set("generate_collisions", true)
	terrain.set("use_gpu_generation", false)
	terrain.set("mesher", mesher)
	terrain.set("generator", generator)
	terrain.set("stream", stream)
	return terrain


func _wait_until_area_is_editable(tool: Object, area: AABB, max_frames: int) -> bool:
	for _frame in range(max_frames):
		if bool(tool.call("is_area_editable", area)):
			return true
		await process_frame
	return bool(tool.call("is_area_editable", area))


func _wait_for_save(tracker: Object, max_frames: int) -> bool:
	for _frame in range(max_frames):
		if bool(tracker.call("is_complete")):
			return not bool(tracker.call("is_aborted"))
		await process_frame
	if not bool(tracker.call("is_complete")):
		return false
	return not bool(tracker.call("is_aborted"))


func _remove_previous_test_database() -> void:
	var absolute_path: String = ProjectSettings.globalize_path(SAVE_PATH)
	var paths: Array[String] = [
		absolute_path,
		absolute_path + "-wal",
		absolute_path + "-shm"
	]
	for path in paths:
		if FileAccess.file_exists(path):
			DirAccess.remove_absolute(path)


func _metadata_matches(actual: Variant, expected: Dictionary) -> bool:
	if typeof(actual) != TYPE_DICTIONARY:
		return false
	var actual_dictionary: Dictionary = actual
	var actual_deepstar: Dictionary = actual_dictionary.get("deepstar", {})
	var expected_deepstar: Dictionary = expected.get("deepstar", {})
	return (
		int(actual_deepstar.get("schema_version", -1)) == int(expected_deepstar.get("schema_version", -2))
		and str(actual_deepstar.get("resource_id", "")) == str(expected_deepstar.get("resource_id", ""))
		and int(actual_deepstar.get("remaining", -1)) == int(expected_deepstar.get("remaining", -2))
		and int(actual_deepstar.get("cycle_index", -1)) == int(expected_deepstar.get("cycle_index", -2))
	)
