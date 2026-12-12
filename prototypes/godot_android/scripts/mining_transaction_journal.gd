extends RefCounted
## Pure, deterministic transaction journal for one manual mineral-mining cycle.
## It prepares logical state only. A runtime adapter must persist the pending record,
## apply/save the voxel metadata, await VoxelSaveCompletionTracker, then finalize.

const DEPOSIT_MODEL_SCRIPT: Script = preload("res://scripts/mineral_deposit_state.gd")
const ITEM_CATALOG_SCRIPT: Script = preload("res://scripts/item_catalog.gd")
const INVENTORY_MODEL_SCRIPT: Script = preload("res://scripts/inventory_model.gd")
const MAX_COMPLETED_OPERATION_IDS: int = 128

var _deposit_model: Object
var _item_catalog: Object


func _init() -> void:
	_deposit_model = DEPOSIT_MODEL_SCRIPT.new()
	_item_catalog = ITEM_CATALOG_SCRIPT.new()


func build_operation_id(world_id: String, voxel_position: Array, cycle_index: int) -> String:
	if world_id.strip_edges().is_empty() or voxel_position.size() != 3 or cycle_index < 1:
		return ""
	return "%s|%s,%s,%s|cycle-%d" % [
		world_id,
		str(voxel_position[0]),
		str(voxel_position[1]),
		str(voxel_position[2]),
		cycle_index
	]


func prepare_operation(world_state_value: Variant, operation_value: Variant) -> Dictionary:
	if not world_state_value is Dictionary or not operation_value is Dictionary:
		return _failure("invalid_arguments", "World state and operation must be dictionaries.")

	var world_state: Dictionary = world_state_value
	var operation: Dictionary = operation_value
	var world_id: String = str(operation.get("world_id", ""))
	if world_id.strip_edges().is_empty():
		return _failure("invalid_world_id", "A non-empty world ID is required.")
	if str(world_state.get("world_id", "")) != world_id:
		return _failure("world_mismatch", "The operation world ID does not match the loaded world state.")

	var operation_id: String = str(operation.get("operation_id", ""))
	var position_value: Variant = operation.get("voxel_position", null)
	if not position_value is Array or position_value.size() != 3:
		return _failure("invalid_voxel_position", "A voxel position with three integer coordinates is required.")
	var voxel_position: Array = position_value
	for coordinate in voxel_position:
		if typeof(coordinate) != TYPE_INT and typeof(coordinate) != TYPE_FLOAT:
			return _failure("invalid_voxel_position", "Voxel coordinates must be numeric.")
		var coordinate_value: float = float(coordinate)
		if not is_finite(coordinate_value) or not is_equal_approx(coordinate_value, roundf(coordinate_value)):
			return _failure("invalid_voxel_position", "Voxel coordinates must be finite whole numbers.")
	var voxel_id: int = _to_positive_integer(operation.get("voxel_id", null))
	if voxel_id < 1:
		return _failure("invalid_voxel_id", "The source voxel ID must be positive.")
	var item_id_from_voxel: String = str(_item_catalog.call("get_product_for_voxel", voxel_id))
	if item_id_from_voxel.is_empty() or item_id_from_voxel != str(operation.get("item_id", "")):
		return _failure("voxel_item_mismatch", "The source voxel does not map to the requested item ID in the approved item catalogue.")

	var deposit_before_result: Dictionary = _deposit_model.call("validate_state", operation.get("deposit_before", null))
	var deposit_after_result: Dictionary = _deposit_model.call("validate_state", operation.get("deposit_after", null))
	if not bool(deposit_before_result.get("ok", false)) or not bool(deposit_after_result.get("ok", false)):
		return _failure("invalid_deposit_state", "Both the previous and next mineral reserve states must be valid.")
	var deposit_before: Dictionary = deposit_before_result["state"]
	var deposit_after: Dictionary = deposit_after_result["state"]
	if str(deposit_before["resource_id"]) != str(deposit_after["resource_id"]):
		return _failure("resource_changed", "A mining cycle cannot change the deposit resource ID.")
	if int(deposit_after["cycle_index"]) != int(deposit_before["cycle_index"]) + 1:
		return _failure("invalid_cycle_transition", "A mining operation must advance exactly one cycle.")
	if int(deposit_after["remaining"]) >= int(deposit_before["remaining"]):
		return _failure("reserve_not_consumed", "A mining cycle must reduce the remaining reserve.")
	if str(deposit_after["resource_id"]) != str(operation.get("item_id", "")):
		return _failure("item_resource_mismatch", "The reward item ID must match the mineral deposit resource ID.")

	var expected_operation_id: String = build_operation_id(
		world_id,
		voxel_position,
		int(deposit_after["cycle_index"])
	)
	if operation_id.is_empty() or operation_id != expected_operation_id:
		return _failure("invalid_operation_id", "The operation ID must be derived from world, voxel position and next cycle index.")

	var completed_value: Variant = world_state.get("completed_mining_operations", [])
	if not completed_value is Array:
		return _failure("invalid_completed_operations", "Completed operation IDs must be stored as an array.")
	var completed_ids: Array = completed_value
	if completed_ids.has(operation_id):
		return {
			"ok": true,
			"status": "already_completed",
			"state": world_state.duplicate(true)
		}

	var pending_value: Variant = world_state.get("pending_mining_operation", {})
	if not pending_value is Dictionary:
		return _failure("invalid_pending_operation", "Pending mining operation must be a dictionary.")
	var pending: Dictionary = pending_value
	if not pending.is_empty():
		if str(pending.get("operation_id", "")) != operation_id:
			return _failure("transaction_in_progress", "A different mining operation must be recovered before starting another.")
		if not _values_match(pending.get("operation", {}), operation):
			return _failure("operation_conflict", "The same operation ID was presented with different operation data.")
		return {
			"ok": true,
			"status": "already_prepared",
			"state": world_state.duplicate(true),
			"pending_operation": pending.duplicate(true)
		}

	var reward_plan_value: Variant = operation.get("reward_plan", null)
	if not reward_plan_value is Dictionary:
		return _failure("invalid_reward_plan", "A prevalidated reward plan is required.")
	var reward_plan: Dictionary = reward_plan_value
	if str(reward_plan.get("operation_id", "")) != operation_id:
		return _failure("reward_operation_mismatch", "Reward plan and mining operation IDs must match.")
	if str(reward_plan.get("item_id", "")) != str(deposit_before["resource_id"]):
		return _failure("reward_resource_mismatch", "The reward item must match the mined resource.")
	var product_quantity: int = _to_positive_integer(reward_plan.get("requested_quantity", null))
	var accepted_quantity: int = _to_non_negative_integer(reward_plan.get("accepted_quantity", null))
	var overflow_quantity: int = _to_non_negative_integer(reward_plan.get("overflow_quantity", null))
	if product_quantity < 1 or accepted_quantity < 0 or overflow_quantity < 0:
		return _failure("invalid_reward_quantity", "Reward quantities must be whole, non-negative values.")
	if accepted_quantity + overflow_quantity != product_quantity:
		return _failure("invalid_reward_quantity", "Accepted and overflow quantities must equal the requested product quantity.")

	var inventory_value: Variant = world_state.get("inventory", null)
	if not inventory_value is Dictionary:
		return _failure("missing_inventory", "World state must contain the current inventory snapshot.")
	if not _values_match(inventory_value, reward_plan.get("inventory_before", null)):
		return _failure("stale_inventory_snapshot", "The reward plan was not built from the currently saved inventory.")

	var configuration_value: Variant = reward_plan.get("inventory_configuration", null)
	if not configuration_value is Dictionary:
		return _failure("missing_inventory_configuration", "Reward plan must contain the inventory configuration used to validate its snapshots.")
	var configuration: Dictionary = configuration_value
	var configured_slots: int = _to_positive_integer(configuration.get("slot_count", null))
	var stack_limits_value: Variant = configuration.get("stack_limits", null)
	if configured_slots < 1 or not stack_limits_value is Dictionary:
		return _failure("invalid_inventory_configuration", "Reward plan inventory configuration is invalid.")
	var stack_limits: Dictionary = stack_limits_value

	var inventory_before_model: RefCounted = INVENTORY_MODEL_SCRIPT.new()
	var before_configure: Dictionary = inventory_before_model.call("configure", configured_slots, stack_limits)
	if not bool(before_configure.get("ok", false)):
		return _failure("invalid_inventory_configuration", str(before_configure.get("message", "Inventory configuration rejected.")))
	var before_restore: Dictionary = inventory_before_model.call("restore_snapshot", inventory_value)
	if not bool(before_restore.get("ok", false)):
		return _failure("invalid_inventory_before", "Current inventory snapshot failed validation.")
	var totals_before: Dictionary = inventory_before_model.call("get_item_totals")

	var after_snapshot_value: Variant = reward_plan.get("inventory_after", null)
	if not after_snapshot_value is Dictionary:
		return _failure("invalid_inventory_after", "Reward plan must contain a valid next inventory snapshot.")
	var inventory_after_model: RefCounted = INVENTORY_MODEL_SCRIPT.new()
	var after_configure: Dictionary = inventory_after_model.call("configure", configured_slots, stack_limits)
	if not bool(after_configure.get("ok", false)):
		return _failure("invalid_inventory_configuration", "Could not configure inventory validator for the next snapshot.")
	var after_restore: Dictionary = inventory_after_model.call("restore_snapshot", after_snapshot_value)
	if not bool(after_restore.get("ok", false)):
		return _failure("invalid_inventory_after", "Next inventory snapshot failed validation.")
	var totals_after: Dictionary = inventory_after_model.call("get_item_totals")
	for item_id_variant in _item_catalog.call("get_item_ids"):
		var item_id: String = str(item_id_variant)
		var actual_delta: int = int(totals_after.get(item_id, 0)) - int(totals_before.get(item_id, 0))
		var expected_delta: int = accepted_quantity if item_id == str(operation.get("item_id", "")) else 0
		if actual_delta != expected_delta:
			return _failure("invalid_inventory_delta", "Inventory snapshot does not match the accepted mining reward quantity.")

	var pickup_value: Variant = reward_plan.get("pickup", {})
	if not pickup_value is Dictionary:
		return _failure("invalid_pickup", "The reward plan pickup field must be a dictionary.")
	var pickup: Dictionary = pickup_value
	if overflow_quantity == 0:
		if not pickup.is_empty():
			return _failure("unexpected_pickup", "A reward with no overflow must not create a pickup.")
	else:
		if (
			str(pickup.get("pickup_id", "")) != operation_id + "/overflow"
			or str(pickup.get("source_operation_id", "")) != operation_id
			or str(pickup.get("item_id", "")) != str(deposit_before["resource_id"])
			or _to_positive_integer(pickup.get("quantity", null)) != overflow_quantity
			or not _values_match(pickup.get("voxel_position", []), voxel_position)
		):
			return _failure("invalid_pickup", "Overflow pickup must preserve its deterministic ID, resource, quantity and source position.")
		var pickups_value: Variant = world_state.get("pickups", [])
		if not pickups_value is Array:
			return _failure("invalid_pickups", "World pickups must be stored in an array.")
		for existing_pickup in pickups_value:
			if existing_pickup is Dictionary and str(existing_pickup.get("pickup_id", "")) == str(pickup["pickup_id"]):
				return _failure("pickup_already_exists", "An overflow pickup with this ID already exists before the operation.")

	var operation_copy: Dictionary = operation.duplicate(true)
	var pending_record := {
		"operation_id": operation_id,
		"status": "prepared",
		"operation": operation_copy
	}
	var next_world_state: Dictionary = world_state.duplicate(true)
	next_world_state["pending_mining_operation"] = pending_record

	return {
		"ok": true,
		"status": "prepared",
		"state": next_world_state,
		"pending_operation": pending_record.duplicate(true)
	}


func get_recovery_instructions(world_state_value: Variant) -> Dictionary:
	if not world_state_value is Dictionary:
		return _failure("invalid_world_state", "World state must be a dictionary.")
	var world_state: Dictionary = world_state_value
	var pending_value: Variant = world_state.get("pending_mining_operation", {})
	if not pending_value is Dictionary:
		return _failure("invalid_pending_operation", "Pending mining operation must be a dictionary.")
	var pending: Dictionary = pending_value
	if pending.is_empty():
		return {"ok": true, "status": "no_pending_operation"}

	var operation_value: Variant = pending.get("operation", null)
	if not operation_value is Dictionary:
		return _failure("invalid_pending_operation", "Pending operation payload is missing.")
	var operation: Dictionary = operation_value
	var deposit_after: Dictionary = operation.get("deposit_after", {})
	var metadata_result: Dictionary = _deposit_model.call("to_voxel_metadata", deposit_after)
	if not bool(metadata_result.get("ok", false)):
		return _failure("invalid_deposit_metadata", "Pending operation contains an invalid next deposit state.")

	var depleted: bool = int(deposit_after.get("remaining", -1)) == 0
	return {
		"ok": true,
		"status": "recovery_required",
		"operation_id": str(pending.get("operation_id", "")),
		"voxel_position": operation.get("voxel_position", []).duplicate(true),
		"target_voxel_id": 0 if depleted else int(operation.get("voxel_id", 0)),
		"voxel_metadata": metadata_result["metadata"],
		"depleted": depleted,
		"reward_plan": operation.get("reward_plan", {}).duplicate(true)
	}


func finalize_operation(world_state_value: Variant, operation_id: String) -> Dictionary:
	if not world_state_value is Dictionary or operation_id.strip_edges().is_empty():
		return _failure("invalid_arguments", "World state and a non-empty operation ID are required.")

	var world_state: Dictionary = world_state_value
	var completed_value: Variant = world_state.get("completed_mining_operations", [])
	if not completed_value is Array:
		return _failure("invalid_completed_operations", "Completed operation IDs must be stored as an array.")
	var completed_ids: Array = completed_value
	if completed_ids.has(operation_id):
		return {
			"ok": true,
			"status": "already_completed",
			"state": world_state.duplicate(true)
		}

	var pending_value: Variant = world_state.get("pending_mining_operation", {})
	if not pending_value is Dictionary:
		return _failure("invalid_pending_operation", "Pending mining operation must be a dictionary.")
	var pending: Dictionary = pending_value
	if str(pending.get("operation_id", "")) != operation_id:
		return _failure("pending_operation_not_found", "The requested mining operation is not pending.")

	var operation: Dictionary = pending.get("operation", {})
	var reward_plan: Dictionary = operation.get("reward_plan", {})
	var inventory_value: Variant = world_state.get("inventory", null)
	if not inventory_value is Dictionary:
		return _failure("missing_inventory", "World state does not contain an inventory snapshot.")
	if not _values_match(inventory_value, reward_plan.get("inventory_before", null)):
		return _failure("stale_inventory_snapshot", "Inventory changed while the mining operation was pending.")

	var inventory_after_value: Variant = reward_plan.get("inventory_after", null)
	if not inventory_after_value is Dictionary:
		return _failure("invalid_inventory_after", "Pending operation has no valid next inventory snapshot.")
	var next_world_state: Dictionary = world_state.duplicate(true)
	next_world_state["inventory"] = inventory_after_value.duplicate(true)

	var pickups_value: Variant = next_world_state.get("pickups", [])
	if not pickups_value is Array:
		return _failure("invalid_pickups", "World pickups must be stored in an array.")
	var pickups: Array = pickups_value
	var pickup: Dictionary = reward_plan.get("pickup", {})
	if not pickup.is_empty():
		var existing_index: int = -1
		for index in range(pickups.size()):
			var existing_value: Variant = pickups[index]
			if existing_value is Dictionary and str(existing_value.get("pickup_id", "")) == str(pickup.get("pickup_id", "")):
				existing_index = index
				break
		if existing_index >= 0:
			if not _values_match(pickups[existing_index], pickup):
				return _failure("pickup_conflict", "An existing pickup ID has conflicting contents.")
		else:
			pickups.append(pickup.duplicate(true))
	next_world_state["pickups"] = pickups
	next_world_state["pending_mining_operation"] = {}

	var next_completed: Array = completed_ids.duplicate(true)
	next_completed.append(operation_id)
	while next_completed.size() > MAX_COMPLETED_OPERATION_IDS:
		next_completed.pop_front()
	next_world_state["completed_mining_operations"] = next_completed

	return {
		"ok": true,
		"status": "completed",
		"state": next_world_state,
		"operation_id": operation_id
	}


func _to_positive_integer(value: Variant) -> int:
	var number: float
	if typeof(value) == TYPE_INT:
		number = float(value)
	elif typeof(value) == TYPE_FLOAT:
		number = float(value)
	else:
		return -1
	if not is_finite(number) or number < 1.0 or not is_equal_approx(number, roundf(number)):
		return -1
	return int(roundf(number))


func _to_non_negative_integer(value: Variant) -> int:
	var number: float
	if typeof(value) == TYPE_INT:
		number = float(value)
	elif typeof(value) == TYPE_FLOAT:
		number = float(value)
	else:
		return -1
	if not is_finite(number) or number < 0.0 or not is_equal_approx(number, roundf(number)):
		return -1
	return int(roundf(number))


func _values_match(actual: Variant, expected: Variant) -> bool:
	var actual_type: int = typeof(actual)
	var expected_type: int = typeof(expected)
	var actual_numeric: bool = actual_type == TYPE_INT or actual_type == TYPE_FLOAT
	var expected_numeric: bool = expected_type == TYPE_INT or expected_type == TYPE_FLOAT
	if actual_numeric and expected_numeric:
		return is_equal_approx(float(actual), float(expected))
	if actual_type != expected_type:
		return false
	if actual is Dictionary:
		var actual_dictionary: Dictionary = actual
		var expected_dictionary: Dictionary = expected
		if actual_dictionary.size() != expected_dictionary.size():
			return false
		for key in expected_dictionary.keys():
			if not actual_dictionary.has(key) or not _values_match(actual_dictionary[key], expected_dictionary[key]):
				return false
		return true
	if actual is Array:
		var actual_array: Array = actual
		var expected_array: Array = expected
		if actual_array.size() != expected_array.size():
			return false
		for index in range(expected_array.size()):
			if not _values_match(actual_array[index], expected_array[index]):
				return false
		return true
	return actual == expected


func _failure(error_code: String, message: String) -> Dictionary:
	return {
		"ok": false,
		"error": error_code,
		"message": message
	}
