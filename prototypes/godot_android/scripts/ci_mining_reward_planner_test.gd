extends SceneTree
## CI tests for D-073 reward allocation. All values are test fixtures, not balance.

const INVENTORY_MODEL_SCRIPT: Script = preload("res://scripts/inventory_model.gd")
const REWARD_PLANNER_SCRIPT: Script = preload("res://scripts/mining_reward_planner.gd")


func _initialize() -> void:
	call_deferred("_run_test")


func _run_test() -> void:
	var stack_limits := {
		"stone": 5,
		"coal": 5,
		"copper_ore": 5,
		"iron_ore": 5
	}
	var inventory: RefCounted = INVENTORY_MODEL_SCRIPT.new()
	var configured: Dictionary = inventory.call("configure", 2, stack_limits)
	if not bool(configured.get("ok", false)):
		_fail("Could not configure the reward-planner fixture inventory.")
		return

	var initial_stone: Dictionary = inventory.call("try_add_batch", "stone", 4)
	var initial_iron: Dictionary = inventory.call("try_add_batch", "iron_ore", 5)
	if (
		not bool(initial_stone.get("ok", false))
		or not bool(initial_iron.get("ok", false))
	):
		_fail("Could not fill the reward-planner fixture inventory.")
		return

	var before_snapshot: Dictionary = inventory.call("to_snapshot")
	var planner: RefCounted = REWARD_PLANNER_SCRIPT.new()
	var operation_id := "world-a|voxel-2-4-6|cycle-7"
	var partial_plan: Dictionary = planner.call(
		"plan_reward",
		operation_id,
		"stone",
		3,
		before_snapshot,
		2,
		stack_limits,
		Vector3i(2, 4, 6)
	)
	if not bool(partial_plan.get("ok", false)):
		_fail("A valid partial reward could not be planned: " + str(partial_plan))
		return
	if (
		int(partial_plan.get("requested_quantity", -1)) != 3
		or int(partial_plan.get("accepted_quantity", -1)) != 1
		or int(partial_plan.get("overflow_quantity", -1)) != 2
	):
		_fail("Reward planner did not split the accepted and overflow quantities exactly.")
		return
	if inventory.call("to_snapshot") != before_snapshot:
		_fail("Planning a reward must not mutate the active inventory.")

	var pickup: Dictionary = partial_plan.get("pickup", {})
	if (
		str(pickup.get("pickup_id", "")) != operation_id + "/overflow"
		or str(pickup.get("source_operation_id", "")) != operation_id
		or str(pickup.get("item_id", "")) != "stone"
		or int(pickup.get("quantity", -1)) != 2
		or pickup.get("voxel_position", []) != [2, 4, 6]
	):
		_fail("The overflow pickup record does not preserve its deterministic identity or source position.")
		return

	var planned_inventory: RefCounted = INVENTORY_MODEL_SCRIPT.new()
	var restored_config: Dictionary = planned_inventory.call("configure", 2, stack_limits)
	var restored: Dictionary = planned_inventory.call("restore_snapshot", partial_plan["inventory_after"])
	if (
		not bool(restored_config.get("ok", false))
		or not bool(restored.get("ok", false))
		or int(planned_inventory.call("get_total_count", "stone")) != 5
	):
		_fail("The planned inventory snapshot did not contain the accepted reward amount.")
		return

	var repeated_plan: Dictionary = planner.call(
		"plan_reward",
		operation_id,
		"stone",
		3,
		before_snapshot,
		2,
		stack_limits,
		Vector3i(2, 4, 6)
	)
	if (
		not bool(repeated_plan.get("ok", false))
		or str(repeated_plan.get("pickup", {}).get("pickup_id", "")) != str(pickup.get("pickup_id", ""))
	):
		_fail("The same operation input must produce the same pickup identity.")
		return

	var full_inventory_plan: Dictionary = planner.call(
		"plan_reward",
		"world-a|voxel-2-4-6|cycle-8",
		"copper_ore",
		3,
		before_snapshot,
		2,
		stack_limits,
		Vector3i(2, 4, 6)
	)
	if (
		not bool(full_inventory_plan.get("ok", false))
		or int(full_inventory_plan.get("accepted_quantity", -1)) != 0
		or int(full_inventory_plan.get("overflow_quantity", -1)) != 3
	):
		_fail("A full inventory must route the complete reward to a world pickup.")
		return

	var empty_inventory: RefCounted = INVENTORY_MODEL_SCRIPT.new()
	var empty_config: Dictionary = empty_inventory.call("configure", 2, stack_limits)
	var fully_fitting_plan: Dictionary = planner.call(
		"plan_reward",
		"world-a|voxel-9-1-2|cycle-1",
		"coal",
		3,
		empty_inventory.call("to_snapshot"),
		2,
		stack_limits,
		Vector3i(9, 1, 2)
	)
	if (
		not bool(empty_config.get("ok", false))
		or not bool(fully_fitting_plan.get("ok", false))
		or int(fully_fitting_plan.get("accepted_quantity", -1)) != 3
		or int(fully_fitting_plan.get("overflow_quantity", -1)) != 0
		or not (fully_fitting_plan.get("pickup", {}) as Dictionary).is_empty()
	):
		_fail("A fully fitting reward must not create an unnecessary pickup.")
		return

	var invalid_id: Dictionary = planner.call(
		"plan_reward",
		"",
		"stone",
		1,
		before_snapshot,
		2,
		stack_limits,
		Vector3i.ZERO
	)
	var fractional_quantity: Dictionary = planner.call(
		"plan_reward",
		"invalid-quantity",
		"stone",
		1.5,
		before_snapshot,
		2,
		stack_limits,
		Vector3i.ZERO
	)
	if bool(invalid_id.get("ok", true)) or bool(fractional_quantity.get("ok", true)):
		_fail("An empty operation ID and a fractional product quantity must be rejected.")
		return

	print("Deepstar Foundry mining reward planner test passed: partial inventory reward, stable overflow pickup and non-mutating plan.")
	quit(0)


func _fail(message: String) -> void:
	push_error("Mining reward planner test failed: " + message)
	quit(1)
