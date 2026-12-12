extends SceneTree
## CI tests for D-021 mineral reserve state, cycle accounting and voxel metadata shape.
## All quantities here are test fixtures, not approved gameplay balance.

const DEPOSIT_MODEL_SCRIPT: Script = preload("res://scripts/mineral_deposit_state.gd")


func _initialize() -> void:
	call_deferred("_run_test")


func _run_test() -> void:
	var model: RefCounted = DEPOSIT_MODEL_SCRIPT.new()

	var created: Dictionary = model.call("create_deposit", "iron_ore", 11)
	if not bool(created.get("ok", false)):
		_fail("A valid mineral deposit could not be initialized: " + str(created))
		return
	var initial_state: Dictionary = created["state"]
	if (
		int(initial_state.get("remaining", -1)) != 11
		or int(initial_state.get("cycle_index", -1)) != 0
	):
		_fail("Initial reserve or cycle index is incorrect.")
		return

	var first_cycle: Dictionary = model.call("consume_cycle", initial_state, 4)
	if (
		not bool(first_cycle.get("ok", false))
		or int(first_cycle.get("consumed_reserve", -1)) != 4
		or int(first_cycle.get("remaining_after", -1)) != 7
		or int(first_cycle.get("state", {}).get("cycle_index", -1)) != 1
	):
		_fail("The first cycle did not consume the expected reserve.")
		return

	var second_cycle: Dictionary = model.call("consume_cycle", first_cycle["state"], 4)
	if (
		not bool(second_cycle.get("ok", false))
		or int(second_cycle.get("consumed_reserve", -1)) != 4
		or int(second_cycle.get("remaining_after", -1)) != 3
	):
		_fail("The second cycle did not reduce the remaining reserve correctly.")
		return

	var final_cycle: Dictionary = model.call("consume_cycle", second_cycle["state"], 4)
	if (
		not bool(final_cycle.get("ok", false))
		or int(final_cycle.get("consumed_reserve", -1)) != 3
		or int(final_cycle.get("remaining_after", -1)) != 0
		or int(final_cycle.get("state", {}).get("cycle_index", -1)) != 3
		or not bool(final_cycle.get("depleted", false))
	):
		_fail("The final cycle must consume only what remains and mark the deposit depleted.")
		return

	var exhausted_metadata: Dictionary = model.call("to_voxel_metadata", final_cycle["state"])
	if not bool(exhausted_metadata.get("ok", false)):
		_fail("A depleted deposit could not be converted to voxel metadata.")
		return
	var restored_exhausted: Dictionary = model.call("from_voxel_metadata", exhausted_metadata["metadata"])
	if (
		not bool(restored_exhausted.get("ok", false))
		or int(restored_exhausted.get("state", {}).get("remaining", -1)) != 0
		or int(restored_exhausted.get("state", {}).get("cycle_index", -1)) != 3
	):
		_fail("A depleted deposit must retain zero reserve and its cycle index in metadata.")
		return

	var retry: Dictionary = model.call("consume_cycle", restored_exhausted["state"], 1)
	if bool(retry.get("ok", true)) or str(retry.get("error", "")) != "deposit_depleted":
		_fail("A depleted deposit must not produce another cycle.")
		return

	var original_after_retry: Dictionary = model.call("validate_state", restored_exhausted["state"])
	if (
		not bool(original_after_retry.get("ok", false))
		or int(original_after_retry["state"].get("remaining", -1)) != 0
	):
		_fail("Rejected attempts on depleted deposits must not re-create reserve.")
		return

	var json_metadata: Variant = JSON.parse_string(JSON.stringify(exhausted_metadata["metadata"]))
	var json_restore: Dictionary = model.call("from_voxel_metadata", json_metadata)
	if (
		not bool(json_restore.get("ok", false))
		or int(json_restore.get("state", {}).get("remaining", -1)) != 0
	):
		_fail("Voxel metadata did not round-trip through JSON numeric normalization.")
		return

	var fractional_state: Dictionary = initial_state.duplicate(true)
	fractional_state["remaining"] = 2.5
	var fractional_result: Dictionary = model.call("validate_state", fractional_state)
	if bool(fractional_result.get("ok", true)):
		_fail("Fractional remaining reserve must be rejected.")
		return

	var fractional_cycle: Dictionary = model.call("consume_cycle", initial_state, 1.25)
	if bool(fractional_cycle.get("ok", true)):
		_fail("Fractional reserve cost must be rejected.")
		return

	var unknown_resource: Dictionary = model.call("create_deposit", "stone", 10)
	if bool(unknown_resource.get("ok", true)):
		_fail("Common rock must not be assigned the mineral-deposit reserve model.")
		return

	var invalid_initial: Dictionary = model.call("create_deposit", "coal", 0)
	if bool(invalid_initial.get("ok", true)):
		_fail("A deposit cannot start with zero reserve.")
		return

	var invalid_metadata: Dictionary = model.call("from_voxel_metadata", {})
	if bool(invalid_metadata.get("ok", true)):
		_fail("Missing per-voxel deposit metadata must be rejected.")
		return

	print("Deepstar Foundry mineral deposit state test passed: D-021 cycles, final reserve, depletion and metadata round trip.")
	quit(0)


func _fail(message: String) -> void:
	push_error("Mineral deposit state test failed: " + message)
	quit(1)
