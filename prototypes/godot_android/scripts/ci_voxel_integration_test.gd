extends SceneTree
## Runtime integration test for Voxel Tools block generation, editing and SQLite persistence.
## This runs headless on CI and uses the same native extension as the game prototype.

const DEPOSIT_MODEL_SCRIPT: Script = preload("res://scripts/mineral_deposit_state.gd")
const EXTENSION_RESOURCE_PATH: String = "res://addons/zylann.voxel/voxel.gdextension"
const EXTENSION_PATH_SUFFIX: String = "/addons/zylann.voxel/voxel.gdextension"
const SAVE_PATH: String = "user://deepstar_ci_persistence.sqlite"
const VIEW_DISTANCE: int = 16
const AREA_TO_TEST: AABB = AABB(Vector3(-1, -2, -1), Vector3(3, 4, 3))
const GROUND_VOXEL: Vector3i = Vector3i(0, 0, 0)
const METADATA_VOXEL: Vector3i = Vector3i(1, 0, 0)
const AIR_VOXEL: Vector3i = Vector3i(0, 1, 0)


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

	# Release the extra stream reference so the transaction test can reopen SQLite
	# through a new VoxelStreamSQLite and a newly instantiated VoxelTerrain.
	stream = null
	reloaded_tool = null
	if not await _test_transaction_coordinator(
		reloaded_terrain,
		type_channel,
		library,
		mesher,
		generator
	):
		quit(1)
		return

	print("Deepstar Foundry voxel integration test passed: generation, excavation, metadata on air voxels, transactional mining, SQLite reopen and recovery.")
	quit(0)


func _test_transaction_coordinator(
	terrain: Node3D,
	type_channel: int,
	library: Resource,
	mesher: Resource,
	generator: Resource
) -> bool:
	const COORDINATOR_SCRIPT: Script = preload("res://scripts/mining_transaction_coordinator.gd")
	const INVENTORY_SCRIPT: Script = preload("res://scripts/inventory_model.gd")
	const DEPOSIT_SCRIPT: Script = preload("res://scripts/mineral_deposit_state.gd")
	const JOURNAL_SCRIPT: Script = preload("res://scripts/mining_transaction_journal.gd")
	const PLANNER_SCRIPT: Script = preload("res://scripts/mining_reward_planner.gd")
	const STORE_SCRIPT: Script = preload("res://scripts/world_state_store.gd")
	const WORLD_STATE_PATH: String = "user://deepstar_ci_mining_transaction"
	const WORLD_ID: String = "ci-mining-world"
	var stack_limits := {"stone": 10, "coal": 10, "copper_ore": 10, "iron_ore": 10}
	var voxel_tool: Object = terrain.call("get_voxel_tool")
	voxel_tool.set("channel", type_channel)

	# Ensure a failed previous run cannot contaminate the next fixture.
	for suffix in [".a", ".b"]:
		var stale_path: String = WORLD_STATE_PATH + suffix
		if FileAccess.file_exists(stale_path):
			DirAccess.remove_absolute(ProjectSettings.globalize_path(stale_path))

	voxel_tool.set("channel", type_channel)
	var coordinator: Node = COORDINATOR_SCRIPT.new()
	root.add_child(coordinator)

	# All coordinates are nonnegative so this test isolates persistence from
	# negative block-coordinate handling. Both cells share one VoxelBuffer and
	# remain distinct from the earlier excavation fixtures.
	var first_position := Vector3i(0, 0, 1)
	var depleted_position := Vector3i(1, 0, 1)
	var deposit_model: RefCounted = DEPOSIT_SCRIPT.new()
	var first_before_result: Dictionary = deposit_model.call("create_deposit", "iron_ore", 7)
	var first_before: Dictionary = first_before_result.get("state", {})
	var first_after_result: Dictionary = deposit_model.call("consume_cycle", first_before, 3)
	var first_after: Dictionary = first_after_result.get("state", {})
	var depleted_before_result: Dictionary = deposit_model.call("create_deposit", "iron_ore", 2)
	var depleted_before: Dictionary = depleted_before_result.get("state", {})
	var depleted_after_result: Dictionary = deposit_model.call("consume_cycle", depleted_before, 3)
	var depleted_after: Dictionary = depleted_after_result.get("state", {})
	if not _test_voxel_metadata_serializer(first_before, depleted_before):
		coordinator.free()
		return false
	if (
		not bool(first_before_result.get("ok", false))
		or not bool(first_after_result.get("ok", false))
		or not bool(depleted_before_result.get("ok", false))
		or not bool(depleted_after_result.get("ok", false))
	):
		push_error("Could not create deterministic test deposit states.")
		coordinator.free()
		return false

	# Seed two real iron-ore voxels and save their before-state metadata to SQLite.
	var first_source_voxel: int = int(voxel_tool.call("get_voxel", first_position))
	var depleted_source_voxel: int = int(voxel_tool.call("get_voxel", depleted_position))
	if first_source_voxel != 1 or depleted_source_voxel != 1:
		push_error(
			"The transaction fixture cells must be unmodified ground voxels. First=%d at %s; depleted=%d at %s."
			% [first_source_voxel, str(first_position), depleted_source_voxel, str(depleted_position)]
		)
		coordinator.free()
		return false
	voxel_tool.call("set_voxel", first_position, 6)
	voxel_tool.call("set_voxel_metadata", first_position, {"deepstar": first_before})
	voxel_tool.call("set_voxel", depleted_position, 6)
	voxel_tool.call("set_voxel_metadata", depleted_position, {"deepstar": depleted_before})
	var first_seed_metadata: Variant = voxel_tool.call("get_voxel_metadata", first_position)
	var depleted_seed_metadata: Variant = voxel_tool.call("get_voxel_metadata", depleted_position)
	if (
		not _metadata_matches(first_seed_metadata, {"deepstar": first_before})
		or not _metadata_matches(depleted_seed_metadata, {"deepstar": depleted_before})
	):
		push_error("Initial voxel metadata assignment failed. First=%s Depleted=%s" % [str(first_seed_metadata), str(depleted_seed_metadata)])
		coordinator.free()
		return false
	var seed_tracker: Object = terrain.call("save_modified_blocks")
	if seed_tracker == null or not await _wait_for_save(seed_tracker, 600):
		push_error("Could not save the initial real iron-ore voxel fixtures.")
		coordinator.free()
		return false
	var first_saved_metadata: Variant = voxel_tool.call("get_voxel_metadata", first_position)
	var depleted_saved_metadata: Variant = voxel_tool.call("get_voxel_metadata", depleted_position)
	if (
		not _metadata_matches(first_saved_metadata, {"deepstar": first_before})
		or not _metadata_matches(depleted_saved_metadata, {"deepstar": depleted_before})
	):
		push_error("Metadata was lost immediately after the initial SQLite save. First=%s Depleted=%s" % [str(first_saved_metadata), str(depleted_saved_metadata)])
		coordinator.free()
		return false

	# First prove that both seeded metadata entries can be read from a newly opened
	# terrain/SQLite stream before any mining transaction changes either voxel.
	terrain.free()
	voxel_tool = null
	await process_frame
	await process_frame
	var seed_reload_stream: Resource = _create_sqlite_stream()
	if seed_reload_stream == null:
		push_error("Could not reopen SQLite after saving the initial mineral metadata.")
		coordinator.free()
		return false
	var seed_reload_terrain: Node3D = _create_terrain(library, mesher, generator, seed_reload_stream)
	if seed_reload_terrain == null:
		push_error("Could not recreate VoxelTerrain for the initial metadata round-trip.")
		coordinator.free()
		return false
	root.add_child(seed_reload_terrain)
	terrain = seed_reload_terrain
	voxel_tool = terrain.call("get_voxel_tool")
	voxel_tool.set("channel", type_channel)
	if not await _wait_until_area_is_editable(voxel_tool, AREA_TO_TEST, 360):
		push_error("Initial metadata round-trip terrain did not load the fixture area.")
		coordinator.free()
		return false
	var seed_reload_first: Variant = voxel_tool.call("get_voxel_metadata", first_position)
	var seed_reload_depleted: Variant = voxel_tool.call("get_voxel_metadata", depleted_position)
	if (
		int(voxel_tool.call("get_voxel", first_position)) != 6
		or int(voxel_tool.call("get_voxel", depleted_position)) != 6
		or not _metadata_matches(seed_reload_first, {"deepstar": first_before})
		or not _metadata_matches(seed_reload_depleted, {"deepstar": depleted_before})
	):
		push_error("Initial SQLite reload did not restore both ore metadata entries. First=%s Depleted=%s" % [str(seed_reload_first), str(seed_reload_depleted)])
		coordinator.free()
		return false

	var inventory: RefCounted = INVENTORY_SCRIPT.new()
	var inventory_config: Dictionary = inventory.call("configure", 2, stack_limits)
	if not bool(inventory_config.get("ok", false)):
		push_error("Could not configure the transaction test inventory.")
		coordinator.free()
		return false
	inventory.call("try_add_batch", "iron_ore", 8)
	inventory.call("try_add_batch", "stone", 10)
	var initial_world := {
		"world_id": WORLD_ID,
		"inventory": inventory.call("to_snapshot"),
		"pickups": [],
		"pending_mining_operation": {},
		"completed_mining_operations": []
	}
	var store: RefCounted = STORE_SCRIPT.new()
	var initial_saved: Dictionary = store.call("save_snapshot", WORLD_STATE_PATH, WORLD_ID, initial_world)
	if not bool(initial_saved.get("ok", false)):
		push_error("Could not persist the initial world state: " + str(initial_saved))
		coordinator.free()
		return false

	var journal: RefCounted = JOURNAL_SCRIPT.new()
	var planner: RefCounted = PLANNER_SCRIPT.new()
	var first_position_array := [first_position.x, first_position.y, first_position.z]
	var first_operation_id: String = journal.call(
		"build_operation_id",
		WORLD_ID,
		first_position_array,
		int(first_after.get("cycle_index", 1))
	)
	var first_reward: Dictionary = planner.call(
		"plan_reward",
		first_operation_id,
		"iron_ore",
		3,
		inventory.call("to_snapshot"),
		2,
		stack_limits,
		first_position
	)
	if not bool(first_reward.get("ok", false)):
		push_error("Could not plan the first real-voxel reward: " + str(first_reward))
		coordinator.free()
		return false
	var first_operation := {
		"world_id": WORLD_ID,
		"operation_id": first_operation_id,
		"voxel_position": first_position_array,
		"voxel_id": 6,
		"item_id": "iron_ore",
		"deposit_before": first_before,
		"deposit_after": first_after,
		"reward_plan": first_reward
	}

	# Simulate interruption after durable terrain save but before reward commit; a fresh terrain/SQLite stream is opened below.
	var prepared: Dictionary = coordinator.call("prepare_pending_operation", WORLD_STATE_PATH, WORLD_ID, first_operation)
	if not bool(prepared.get("ok", false)) or str(prepared.get("status", "")) != "prepared":
		push_error("The coordinator did not persist the mining intent: " + str(prepared))
		coordinator.free()
		return false
	var applied: Dictionary = await coordinator.call("apply_pending_operation", prepared["state"], terrain)
	if not bool(applied.get("ok", false)):
		push_error("The coordinator did not persist the voxel update: " + str(applied))
		coordinator.free()
		return false

	# Distinguish an in-memory sibling metadata loss from a SQLite reload loss.
	var sibling_metadata_after_apply: Variant = voxel_tool.call("get_voxel_metadata", depleted_position)
	if not _metadata_matches(sibling_metadata_after_apply, {"deepstar": depleted_before}):
		push_error("Updating the first voxel removed sibling metadata in the live VoxelBuffer before closing Terrain. Metadata=%s" % str(sibling_metadata_after_apply))
		coordinator.free()
		return false

	# Recreate the actual VoxelTerrain and VoxelStreamSQLite after the terrain phase
	# was saved. The pending intent remains in the separate world-state snapshot.
	terrain.free()
	seed_reload_terrain = null
	voxel_tool = null
	# Release the last explicit reference so the previous SQLite stream closes
	# before a distinct VoxelStreamSQLite instance opens the same database file.
	seed_reload_stream = null
	await process_frame
	await process_frame
	var reopened_stream: Resource = _create_sqlite_stream()
	if reopened_stream == null:
		push_error("Could not reopen the SQLite stream after the simulated interruption.")
		coordinator.free()
		return false
	var reopened_terrain: Node3D = _create_terrain(library, mesher, generator, reopened_stream)
	if reopened_terrain == null:
		push_error("Could not recreate VoxelTerrain after the simulated interruption.")
		coordinator.free()
		return false
	root.add_child(reopened_terrain)
	terrain = reopened_terrain
	voxel_tool = terrain.call("get_voxel_tool")
	voxel_tool.set("channel", type_channel)
	if not await _wait_until_area_is_editable(voxel_tool, AREA_TO_TEST, 360):
		push_error("The reopened VoxelTerrain did not load the transaction fixture area.")
		coordinator.free()
		return false

	var disk_voxel_id: int = int(voxel_tool.call("get_voxel", first_position))
	var disk_metadata: Dictionary = deposit_model.call(
		"from_voxel_metadata",
		voxel_tool.call("get_voxel_metadata", first_position)
	)
	if (
		disk_voxel_id != 6
		or not bool(disk_metadata.get("ok", false))
		or int(disk_metadata.get("state", {}).get("remaining", -1)) != 4
	):
		push_error("The new VoxelTerrain did not restore the first mining metadata from SQLite.")
		coordinator.free()
		return false
	var depleted_disk_voxel_id: int = int(voxel_tool.call("get_voxel", depleted_position))
	var depleted_disk_metadata: Variant = voxel_tool.call("get_voxel_metadata", depleted_position)
	if (
		depleted_disk_voxel_id != 6
		or not _metadata_matches(depleted_disk_metadata, {"deepstar": depleted_before})
	):
		push_error("The new VoxelTerrain did not restore the second mineral metadata from SQLite. Voxel=%d Metadata=%s" % [depleted_disk_voxel_id, str(depleted_disk_metadata)])
		coordinator.free()
		return false

	coordinator.free()
	await process_frame
	coordinator = COORDINATOR_SCRIPT.new()
	root.add_child(coordinator)
	var recovered: Dictionary = await coordinator.call("recover_pending_operation", WORLD_STATE_PATH, WORLD_ID, terrain)
	if not bool(recovered.get("ok", false)) or str(recovered.get("status", "")) != "completed":
		push_error("Recovery did not finalize the pending mining operation: " + str(recovered))
		coordinator.free()
		return false

	var latest: Dictionary = store.call("load_snapshot", WORLD_STATE_PATH, WORLD_ID)
	if not bool(latest.get("ok", false)) or str(latest.get("status", "")) != "ok":
		push_error("Could not load the finalized world state.")
		coordinator.free()
		return false
	var world_state: Dictionary = latest.get("state", {})
	if not (world_state.get("pending_mining_operation", {}) as Dictionary).is_empty():
		push_error("Recovery left an unresolved mining operation.")
		coordinator.free()
		return false
	var saved_inventory: RefCounted = INVENTORY_SCRIPT.new()
	var saved_inventory_config: Dictionary = saved_inventory.call("configure", 2, stack_limits)
	var saved_inventory_restore: Dictionary = saved_inventory.call("restore_snapshot", world_state.get("inventory", {}))
	if (
		not bool(saved_inventory_config.get("ok", false))
		or not bool(saved_inventory_restore.get("ok", false))
		or int(saved_inventory.call("get_total_count", "iron_ore")) != 10
	):
		push_error("The recovered inventory does not contain exactly the accepted reward amount.")
		coordinator.free()
		return false
	var pickups: Array = world_state.get("pickups", [])
	if pickups.size() != 1 or int(pickups[0].get("quantity", -1)) != 1:
		push_error("Recovery did not persist exactly one overflow pickup.")
		coordinator.free()
		return false

	var first_voxel_id: int = int(voxel_tool.call("get_voxel", first_position))
	var first_metadata: Dictionary = deposit_model.call("from_voxel_metadata", voxel_tool.call("get_voxel_metadata", first_position))
	if (
		first_voxel_id != 6
		or not bool(first_metadata.get("ok", false))
		or int(first_metadata.get("state", {}).get("remaining", -1)) != 4
	):
		push_error("Updated reserve did not survive on the real iron voxel.")
		coordinator.free()
		return false

	var second_recovery: Dictionary = await coordinator.call("recover_pending_operation", WORLD_STATE_PATH, WORLD_ID, terrain)
	if str(second_recovery.get("status", "")) != "no_pending_operation":
		push_error("A second recovery unexpectedly repeated an already finalized reward.")
		coordinator.free()
		return false

	# The last partial cycle depletes the real voxel and preserves zero-reserve metadata.
	var depleted_position_array := [depleted_position.x, depleted_position.y, depleted_position.z]
	var depleted_operation_id: String = journal.call(
		"build_operation_id",
		WORLD_ID,
		depleted_position_array,
		int(depleted_after.get("cycle_index", 1))
	)
	var depleted_reward: Dictionary = planner.call(
		"plan_reward",
		depleted_operation_id,
		"iron_ore",
		1,
		world_state.get("inventory", {}),
		2,
		stack_limits,
		depleted_position
	)
	if not bool(depleted_reward.get("ok", false)):
		push_error("Could not plan the depleted-cycle reward: " + str(depleted_reward))
		coordinator.free()
		return false
	var depleted_operation := {
		"world_id": WORLD_ID,
		"operation_id": depleted_operation_id,
		"voxel_position": depleted_position_array,
		"voxel_id": 6,
		"item_id": "iron_ore",
		"deposit_before": depleted_before,
		"deposit_after": depleted_after,
		"reward_plan": depleted_reward
	}
	var depleted_result: Dictionary = await coordinator.call(
		"execute_operation",
		WORLD_STATE_PATH,
		WORLD_ID,
		depleted_operation,
		terrain
	)
	if not bool(depleted_result.get("ok", false)) or str(depleted_result.get("status", "")) != "completed":
		push_error("The coordinator failed the final depleted cycle: " + str(depleted_result))
		coordinator.free()
		return false

	var zero_metadata: Dictionary = deposit_model.call("from_voxel_metadata", voxel_tool.call("get_voxel_metadata", depleted_position))
	var final_snapshot: Dictionary = store.call("load_snapshot", WORLD_STATE_PATH, WORLD_ID)
	var final_state: Dictionary = final_snapshot.get("state", {})
	var final_pickups: Array = final_state.get("pickups", [])
	if (
		int(voxel_tool.call("get_voxel", depleted_position)) != 0
		or not bool(zero_metadata.get("ok", false))
		or int(zero_metadata.get("state", {}).get("remaining", -1)) != 0
		or final_pickups.size() != 2
	):
		push_error("Final depletion did not persist air, zero reserve and the second overflow pickup.")
		coordinator.free()
		return false

	coordinator.free()
	return true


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
	# Add the registered block IDs used by the gameplay item catalogue, including iron ore (6).
	for _voxel_id in range(2, 7):
		var additional_cube: Resource = ClassDB.instantiate("VoxelBlockyModelCube") as Resource
		if additional_cube == null:
			return null
		additional_cube.set("collision_aabbs", [AABB(Vector3.ZERO, Vector3.ONE)])
		library.call("add_model", additional_cube)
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
	generator.set("height", 1.0)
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


func _test_voxel_metadata_serializer(first_state: Dictionary, second_state: Dictionary) -> bool:
	if not ClassDB.class_exists("VoxelBuffer") or not ClassDB.class_exists("VoxelBlockSerializer"):
		push_error("VoxelBuffer or VoxelBlockSerializer is unavailable for the metadata codec test.")
		return false
	var source_buffer: Object = ClassDB.instantiate("VoxelBuffer")
	if source_buffer == null:
		push_error("Could not instantiate the source buffer for the metadata codec test.")
		return false
	source_buffer.call("create", 16, 16, 16)
	var first_local_position := Vector3i(0, 0, 1)
	var second_local_position := Vector3i(1, 0, 1)
	var type_channel_name: String = "channel_type".to_upper()
	var type_channel: int = ClassDB.class_get_integer_constant("VoxelBuffer", type_channel_name)
	source_buffer.call("set_voxel", 6, first_local_position.x, first_local_position.y, first_local_position.z, type_channel)
	source_buffer.call("set_voxel", 6, second_local_position.x, second_local_position.y, second_local_position.z, type_channel)
	source_buffer.call("set_voxel_metadata", first_local_position, {"deepstar": first_state})
	source_buffer.call("set_voxel_metadata", second_local_position, {"deepstar": second_state})
	var source_first: Variant = source_buffer.call("get_voxel_metadata", first_local_position)
	var source_second: Variant = source_buffer.call("get_voxel_metadata", second_local_position)
	if (
		not _metadata_matches(source_first, {"deepstar": first_state})
		or not _metadata_matches(source_second, {"deepstar": second_state})
	):
		push_error(
			"VoxelBuffer lost sibling metadata before serialization. First=%s Second=%s"
			% [str(source_first), str(source_second)]
		)
		return false
	var compression_none_name: String = "compression_none".to_upper()
	var compression_lz4_name: String = "compression_lz4".to_upper()
	var lz4_label: String = "lz4".to_upper()
	var compression_modes: Array[Dictionary] = [
		{"name": "uncompressed", "value": ClassDB.class_get_integer_constant("VoxelBlockSerializer", compression_none_name), "decompress": false},
		{"name": lz4_label, "value": ClassDB.class_get_integer_constant("VoxelBlockSerializer", compression_lz4_name), "decompress": true}
	]
	for mode in compression_modes:
		var restored_buffer: Object = ClassDB.instantiate("VoxelBuffer")
		if restored_buffer == null:
			push_error("Could not instantiate the restored buffer for the metadata codec test.")
			return false
		restored_buffer.call("create", 16, 16, 16)
		var encoded: PackedByteArray = ClassDB.class_call_static(
			"VoxelBlockSerializer",
			"serialize_to_byte_array",
			source_buffer,
			int(mode["value"])
		)
		if encoded.is_empty():
			push_error("VoxelBlockSerializer returned an empty %s metadata payload." % str(mode["name"]))
			return false
		ClassDB.class_call_static(
			"VoxelBlockSerializer",
			"deserialize_from_byte_array",
			encoded,
			restored_buffer,
			bool(mode["decompress"])
		)
		var restored_first: Variant = restored_buffer.call("get_voxel_metadata", first_local_position)
		var restored_second: Variant = restored_buffer.call("get_voxel_metadata", second_local_position)
		if (
			not _metadata_matches(restored_first, {"deepstar": first_state})
			or not _metadata_matches(restored_second, {"deepstar": second_state})
		):
			push_error(
				"VoxelBlockSerializer lost sibling metadata in %s mode before SQLite was involved. First=%s Second=%s"
				% [str(mode["name"]), str(restored_first), str(restored_second)]
			)
			return false
	print("Deepstar Foundry voxel metadata serializer test passed: sibling entries survived uncompressed and %s round-trips." % lz4_label)
	return true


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
