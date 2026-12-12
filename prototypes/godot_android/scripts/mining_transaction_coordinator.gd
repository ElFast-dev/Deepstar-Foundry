extends Node
## Runtime bridge between the pure mining journal, the world-state store and VoxelTerrain.
## Receives a precomputed extraction operation; it does not define mining balance.

const STORE_SCRIPT: Script = preload("res://scripts/world_state_store.gd")
const JOURNAL_SCRIPT: Script = preload("res://scripts/mining_transaction_journal.gd")
const DEPOSIT_SCRIPT: Script = preload("res://scripts/mineral_deposit_state.gd")
const DEPOSIT_METADATA: Script = preload("res://scripts/deposit_metadata.gd")
const MAX_SAVE_WAIT_FRAMES: int = 600

var _store: Object
var _journal: Object
var _deposit: Object


func _ready() -> void:
	_store = STORE_SCRIPT.new()
	_journal = JOURNAL_SCRIPT.new()
	_deposit = DEPOSIT_SCRIPT.new()


func prepare_pending_operation(base_path: String, world_id: String, operation: Dictionary) -> Dictionary:
	var loaded: Dictionary = _store.call("load_snapshot", base_path, world_id)
	if not bool(loaded.get("ok", false)) or str(loaded.get("status", "")) != "ok":
		return _failure("world_state_unavailable", str(loaded.get("message", "A valid saved world state is required.")))
	var prepared: Dictionary = _journal.call("prepare_operation", loaded.get("state", {}), operation)
	if not bool(prepared.get("ok", false)):
		return prepared
	var status: String = str(prepared.get("status", ""))
	if status == "already_completed" or status == "already_prepared":
		return {"ok": true, "status": status, "state": prepared.get("state", loaded.get("state", {}))}
	if status != "prepared":
		return _failure("unexpected_prepare_status", "The mining journal returned an unsupported prepare status.")
	# Persist the intent before changing any terrain voxel.
	var saved: Dictionary = _store.call("save_snapshot", base_path, world_id, prepared["state"])
	if not bool(saved.get("ok", false)):
		return _failure("pending_snapshot_failed", "Could not persist the intent; terrain was not changed. " + str(saved.get("message", saved.get("status", ""))))
	return {
		"ok": true,
		"status": "prepared",
		"state": saved.get("state", prepared["state"]),
		"generation": int(saved.get("generation", 0))
	}


func apply_pending_operation(world_state: Dictionary, terrain: Node) -> Dictionary:
	var instructions: Dictionary = _journal.call("get_recovery_instructions", world_state)
	if not bool(instructions.get("ok", false)):
		return instructions
	if str(instructions.get("status", "")) != "recovery_required":
		return _failure("no_pending_operation", "No mining operation is pending.")
	var pending: Dictionary = world_state.get("pending_mining_operation", {})
	var operation: Dictionary = pending.get("operation", {})
	var coordinates: Array = instructions.get("voxel_position", [])
	if coordinates.size() != 3:
		return _failure("invalid_voxel_position", "The pending voxel position is invalid.")
	var position := Vector3i(int(coordinates[0]), int(coordinates[1]), int(coordinates[2]))
	if terrain == null or not is_instance_valid(terrain) or not terrain.has_method("get_voxel_tool"):
		return _failure("invalid_terrain", "A valid VoxelTerrain instance is required.")
	var tool: Object = terrain.call("get_voxel_tool")
	if tool == null:
		return _failure("missing_voxel_tool", "VoxelTerrain did not return its VoxelTool.")
	tool.set("channel", ClassDB.class_get_integer_constant("VoxelBuffer", "CHANNEL_TYPE"))
	if not bool(tool.call("is_area_editable", AABB(Vector3(position), Vector3.ONE))):
		return _failure("voxel_area_not_loaded", "The source voxel is not currently editable. The intent remains pending.")
	var source_id: int = int(operation.get("voxel_id", -1))
	var target_id: int = int(instructions.get("target_voxel_id", -1))
	var current_id: int = int(tool.call("get_voxel", position))
	if current_id != source_id and current_id != target_id:
		return _failure("voxel_conflict", "The loaded voxel is neither the expected source nor the intended result.")
	# Metadata must be the exact before-state or after-state to prevent stale operations.
	var current_metadata: Variant = DEPOSIT_METADATA.read(tool, position)
	var current_deposit_result: Dictionary = _deposit.call("from_voxel_metadata", current_metadata)
	if not bool(current_deposit_result.get("ok", false)):
		return _failure("missing_deposit_metadata", "The voxel has no valid mineral metadata; refusing to infer its reserve.")
	var before_result: Dictionary = _deposit.call("validate_state", operation.get("deposit_before", null))
	var after_result: Dictionary = _deposit.call("validate_state", operation.get("deposit_after", null))
	if not bool(before_result.get("ok", false)) or not bool(after_result.get("ok", false)):
		return _failure("invalid_deposit_transition", "The pending operation contains invalid deposit states.")
	var current_deposit: Dictionary = current_deposit_result["state"]
	if not _deposit_matches(current_deposit, before_result["state"]) and not _deposit_matches(current_deposit, after_result["state"]):
		return _failure("deposit_state_conflict", "Voxel metadata differs from both the expected before-state and after-state.")
	# Absolute assignments are idempotent and can be repeated after a crash.
	DEPOSIT_METADATA.write(tool, position, instructions["voxel_metadata"])
	tool.call("set_voxel", position, target_id)
	var tracker: Object = terrain.call("save_modified_blocks")
	if tracker == null:
		return _failure("voxel_save_tracker_missing", "VoxelTerrain did not return a save completion tracker.")
	if not await _wait_for_tracker(tracker):
		return _failure("voxel_save_failed", "Voxel save was not confirmed. Aborted=%s Remaining=%s" % [str(tracker.call("is_aborted")), str(tracker.call("get_remaining_tasks"))])
	return {
		"ok": true,
		"status": "voxel_applied_and_saved",
		"operation_id": str(instructions.get("operation_id", "")),
		"voxel_position": coordinates.duplicate(true),
		"voxel_id": target_id,
		"depleted": bool(instructions.get("depleted", false))
	}


func finalize_pending_operation(base_path: String, world_id: String, world_state: Dictionary, operation_id: String) -> Dictionary:
	var finalized: Dictionary = _journal.call("finalize_operation", world_state, operation_id)
	if not bool(finalized.get("ok", false)):
		return finalized
	if str(finalized.get("status", "")) == "already_completed":
		return {"ok": true, "status": "already_completed", "state": finalized.get("state", world_state)}
	if str(finalized.get("status", "")) != "completed":
		return _failure("unexpected_finalize_status", "The mining journal returned an unsupported finalize status.")
	# If this write fails, the previous durable state still contains the pending intent.
	var saved: Dictionary = _store.call("save_snapshot", base_path, world_id, finalized["state"])
	if not bool(saved.get("ok", false)):
		return _failure("final_snapshot_failed", "Voxel save succeeded but the reward snapshot failed; the pending intent remains recoverable. " + str(saved.get("message", saved.get("status", ""))))
	return {
		"ok": true,
		"status": "completed",
		"state": saved.get("state", finalized["state"]),
		"generation": int(saved.get("generation", 0)),
		"operation_id": operation_id
	}


func execute_operation(base_path: String, world_id: String, operation: Dictionary, terrain: Node) -> Dictionary:
	var prepared: Dictionary = prepare_pending_operation(base_path, world_id, operation)
	if not bool(prepared.get("ok", false)) or str(prepared.get("status", "")) == "already_completed":
		return prepared
	var pending_state: Dictionary = prepared.get("state", {})
	var applied: Dictionary = await apply_pending_operation(pending_state, terrain)
	if not bool(applied.get("ok", false)):
		return {
			"ok": false,
			"status": "pending_recovery",
			"state": pending_state,
			"error": str(applied.get("error", "voxel_apply_failed")),
			"message": str(applied.get("message", "Voxel operation could not be applied."))
		}
	return finalize_pending_operation(base_path, world_id, pending_state, str(operation.get("operation_id", "")))


func recover_pending_operation(base_path: String, world_id: String, terrain: Node) -> Dictionary:
	var loaded: Dictionary = _store.call("load_snapshot", base_path, world_id)
	if not bool(loaded.get("ok", false)) or str(loaded.get("status", "")) != "ok":
		return _failure("world_state_unavailable", str(loaded.get("message", loaded.get("status", "Could not load world state."))))
	var world_state: Dictionary = loaded.get("state", {})
	var pending: Dictionary = world_state.get("pending_mining_operation", {})
	if pending.is_empty():
		return {"ok": true, "status": "no_pending_operation", "state": world_state}
	var operation_id: String = str(pending.get("operation_id", ""))
	if operation_id.is_empty():
		return _failure("invalid_pending_operation", "Pending operation has no ID.")
	var applied: Dictionary = await apply_pending_operation(world_state, terrain)
	if not bool(applied.get("ok", false)):
		return {
			"ok": false,
			"status": "pending_recovery",
			"state": world_state,
			"error": str(applied.get("error", "recovery_failed")),
			"message": str(applied.get("message", "Could not recover pending operation."))
		}
	return finalize_pending_operation(base_path, world_id, world_state, operation_id)


func _wait_for_tracker(tracker: Object) -> bool:
	if not is_inside_tree():
		return false
	for _frame in range(MAX_SAVE_WAIT_FRAMES):
		if bool(tracker.call("is_complete")):
			return not bool(tracker.call("is_aborted"))
		await get_tree().process_frame
	if not bool(tracker.call("is_complete")):
		return false
	return not bool(tracker.call("is_aborted"))


func _deposit_matches(left: Dictionary, right: Dictionary) -> bool:
	return (
		str(left.get("resource_id", "")) == str(right.get("resource_id", ""))
		and int(left.get("remaining", -1)) == int(right.get("remaining", -2))
		and int(left.get("cycle_index", -1)) == int(right.get("cycle_index", -2))
		and int(left.get("schema_version", -1)) == int(right.get("schema_version", -2))
	)


func _failure(error_code: String, message: String) -> Dictionary:
	return {"ok": false, "error": error_code, "message": message}
