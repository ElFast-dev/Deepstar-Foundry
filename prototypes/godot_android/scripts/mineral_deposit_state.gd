extends RefCounted
## Versioned internal-reserve state for a mineralized voxel.
## Reserve consumption is deliberately separate from the quantity of item output:
## D-021 has not approved either the numeric reserve or the reserve-to-product ratio.

const SCHEMA_VERSION: int = 1
const METADATA_NAMESPACE: String = "deepstar"
const ITEM_CATALOG_SCRIPT: Script = preload("res://scripts/item_catalog.gd")

var _catalog: Object


func _init() -> void:
	_catalog = ITEM_CATALOG_SCRIPT.new()


func create_deposit(resource_id: String, initial_reserve: Variant) -> Dictionary:
	if not _catalog.call("is_mineral_deposit_resource", resource_id):
		return _failure("invalid_resource", "The resource ID is not a supported mineral deposit.")
	var reserve: int = _to_positive_integer(initial_reserve)
	if reserve < 1:
		return _failure("invalid_reserve", "Initial reserve must be a positive whole number.")
	return {
		"ok": true,
		"state": {
			"schema_version": SCHEMA_VERSION,
			"resource_id": resource_id,
			"remaining": reserve,
			"cycle_index": 0
		}
	}


func validate_state(state_value: Variant) -> Dictionary:
	if not state_value is Dictionary:
		return _failure("invalid_state", "Mineral deposit state must be a dictionary.")

	var state: Dictionary = state_value
	var version: int = _to_positive_integer(state.get("schema_version", null))
	if version != SCHEMA_VERSION:
		return _failure("unsupported_version", "Mineral deposit state version is not supported.")

	var resource_id_value: Variant = state.get("resource_id", null)
	if typeof(resource_id_value) != TYPE_STRING:
		return _failure("invalid_resource", "Mineral deposit resource ID must be a string.")
	var resource_id: String = str(resource_id_value)
	if not _catalog.call("is_mineral_deposit_resource", resource_id):
		return _failure("invalid_resource", "Mineral deposit resource ID is not supported.")

	var remaining: int = _to_non_negative_integer(state.get("remaining", null))
	if remaining < 0:
		return _failure("invalid_reserve", "Remaining reserve must be a non-negative whole number.")

	var cycle_index: int = _to_non_negative_integer(state.get("cycle_index", null))
	if cycle_index < 0:
		return _failure("invalid_cycle_index", "Cycle index must be a non-negative whole number.")

	return {
		"ok": true,
		"state": {
			"schema_version": SCHEMA_VERSION,
			"resource_id": resource_id,
			"remaining": remaining,
			"cycle_index": cycle_index
		}
	}


func consume_cycle(state_value: Variant, reserve_cost: Variant) -> Dictionary:
	var validated: Dictionary = validate_state(state_value)
	if not bool(validated.get("ok", false)):
		return validated

	var cost: int = _to_positive_integer(reserve_cost)
	if cost < 1:
		return _failure("invalid_cycle_cost", "Cycle reserve cost must be a positive whole number.")

	var state: Dictionary = validated["state"]
	var remaining_before: int = int(state["remaining"])
	if remaining_before <= 0:
		return _failure("deposit_depleted", "This mineral deposit has no remaining reserve.")

	# The final cycle may consume only the reserve that remains.
	var consumed: int = mini(remaining_before, cost)
	var remaining_after: int = remaining_before - consumed
	var next_state := {
		"schema_version": SCHEMA_VERSION,
		"resource_id": str(state["resource_id"]),
		"remaining": remaining_after,
		"cycle_index": int(state["cycle_index"]) + 1
	}

	return {
		"ok": true,
		"consumed_reserve": consumed,
		"remaining_before": remaining_before,
		"remaining_after": remaining_after,
		"depleted": remaining_after == 0,
		"state": next_state
	}


func to_voxel_metadata(state_value: Variant) -> Dictionary:
	var validated: Dictionary = validate_state(state_value)
	if not bool(validated.get("ok", false)):
		return validated
	return {
		"ok": true,
		"metadata": {
			METADATA_NAMESPACE: (validated["state"] as Dictionary).duplicate(true)
		}
	}


func from_voxel_metadata(metadata_value: Variant) -> Dictionary:
	if not metadata_value is Dictionary:
		return _failure("invalid_metadata", "Voxel metadata must be a dictionary.")
	var metadata: Dictionary = metadata_value
	if not metadata.has(METADATA_NAMESPACE):
		return _failure("missing_metadata", "Voxel metadata does not contain the Deepstar deposit namespace.")
	return validate_state(metadata[METADATA_NAMESPACE])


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


func _failure(error_code: String, message: String) -> Dictionary:
	return {
		"ok": false,
		"error": error_code,
		"message": message
	}
