extends RefCounted
## Builds a deterministic inventory/pickup reward plan without mutating live inventory.
## Product quantity and item ID are inputs; this script does not define mining balance.

const INVENTORY_MODEL_SCRIPT: Script = preload("res://scripts/inventory_model.gd")


func plan_reward(
	operation_id: String,
	item_id: String,
	product_quantity: Variant,
	current_inventory_snapshot: Variant,
	slot_count: int,
	stack_limits: Dictionary,
	voxel_position: Vector3i
) -> Dictionary:
	if operation_id.strip_edges().is_empty():
		return _failure("invalid_operation_id", "A deterministic operation ID is required.")
	var quantity: int = _to_positive_integer(product_quantity)
	if quantity < 1:
		return _failure("invalid_quantity", "Product quantity must be a positive whole number.")
	if not current_inventory_snapshot is Dictionary:
		return _failure("invalid_inventory_snapshot", "A valid inventory snapshot is required.")
	if slot_count <= 0:
		return _failure("invalid_slot_count", "Slot count must be greater than zero.")

	var staged_inventory: RefCounted = INVENTORY_MODEL_SCRIPT.new()
	var configure_result: Dictionary = staged_inventory.call("configure", slot_count, stack_limits)
	if not bool(configure_result.get("ok", false)):
		return _failure("inventory_configuration_failed", str(configure_result.get("message", "Unknown configuration error.")))

	var source_snapshot: Dictionary = current_inventory_snapshot
	var restore_result: Dictionary = staged_inventory.call("restore_snapshot", source_snapshot)
	if not bool(restore_result.get("ok", false)):
		return _failure("inventory_snapshot_rejected", str(restore_result.get("message", "Invalid inventory snapshot.")))

	# Apply the reward to a private copy. The live inventory is never touched here.
	var add_result: Dictionary = staged_inventory.call("try_add_batch", item_id, quantity)
	if not bool(add_result.get("ok", false)):
		return _failure("reward_rejected", str(add_result.get("message", add_result.get("error", "Reward could not be planned."))))

	var accepted: int = int(add_result.get("accepted", -1))
	var overflow: int = int(add_result.get("remainder", -1))
	if accepted < 0 or overflow < 0 or accepted + overflow != quantity:
		return _failure("invalid_reward_plan", "Accepted and overflow quantities do not match the requested product quantity.")

	var planned_pickup: Dictionary = {}
	if overflow > 0:
		planned_pickup = {
			"pickup_id": operation_id + "/overflow",
			"source_operation_id": operation_id,
			"item_id": item_id,
			"quantity": overflow,
			"voxel_position": [
				voxel_position.x,
				voxel_position.y,
				voxel_position.z
			]
		}

	return {
		"ok": true,
		"operation_id": operation_id,
		"item_id": item_id,
		"requested_quantity": quantity,
		"accepted_quantity": accepted,
		"overflow_quantity": overflow,
		"inventory_before": source_snapshot.duplicate(true),
		"inventory_after": staged_inventory.call("to_snapshot"),
		"inventory_configuration": {
			"slot_count": slot_count,
			"stack_limits": stack_limits.duplicate(true)
		},
		"pickup": planned_pickup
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


func _failure(error_code: String, message: String) -> Dictionary:
	return {
		"ok": false,
		"error": error_code,
		"message": message
	}
