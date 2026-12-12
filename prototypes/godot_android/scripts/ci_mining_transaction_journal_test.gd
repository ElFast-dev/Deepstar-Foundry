extends SceneTree
## CI tests for the idempotent journal state machine.
## All reserve and product quantities are test fixtures, not balance.

const INVENTORY_MODEL_SCRIPT: Script = preload("res://scripts/inventory_model.gd")
const DEPOSIT_MODEL_SCRIPT: Script = preload("res://scripts/mineral_deposit_state.gd")
const REWARD_PLANNER_SCRIPT: Script = preload("res://scripts/mining_reward_planner.gd")
const JOURNAL_SCRIPT: Script = preload("res://scripts/mining_transaction_journal.gd")


func _initialize() -> void:
	call_deferred("_run_test")


func _run_test() -> void:
	var stack_limits := {
		"stone": 10,
		"coal": 10,
		"copper_ore": 10,
		"iron_ore": 10
	}
	var inventory: RefCounted = INVENTORY_MODEL_SCRIPT.new()
	var configured: Dictionary = inventory.call("configure", 2, stack_limits)
	if not bool(configured.get("ok", false)):
		_fail("Could not configure the transaction test inventory.")
		return
	var starter_items: Dictionary = inventory.call("try_add_batch", "iron_ore", 8)
	var second_item: Dictionary = inventory.call("try_add_batch", "stone", 10)
	if not bool(starter_items.get("ok", false)) or not bool(second_item.get("ok", false)):
		_fail("Could not seed the partially occupied transaction test inventory.")
		return

	var deposit_model: RefCounted = DEPOSIT_MODEL_SCRIPT.new()
	var deposit_created: Dictionary = deposit_model.call("create_deposit", "iron_ore", 7)
	if not bool(deposit_created.get("ok", false)):
		_fail("Could not create the transaction test deposit.")
		return
	var deposit_before: Dictionary = deposit_created["state"]
	var deposit_cycle: Dictionary = deposit_model.call("consume_cycle", deposit_before, 3)
	if not bool(deposit_cycle.get("ok", false)):
		_fail("Could not calculate the next deposit state.")
		return
	var deposit_after: Dictionary = deposit_cycle["state"]

	var planner: RefCounted = REWARD_PLANNER_SCRIPT.new()
	var position := [2, 4, 6]
	var journal: RefCounted = JOURNAL_SCRIPT.new()
	var operation_id: String = journal.call("build_operation_id", "world-a", position, int(deposit_after["cycle_index"]))
	var reward_plan: Dictionary = planner.call(
		"plan_reward",
		operation_id,
		"iron_ore",
		3,
		inventory.call("to_snapshot"),
		2,
		stack_limits,
		Vector3i(position[0], position[1], position[2])
	)
	if not bool(reward_plan.get("ok", false)):
		_fail("Could not plan the transaction reward: " + str(reward_plan))
		return

	var world_state := {
		"world_id": "world-a",
		"inventory": inventory.call("to_snapshot"),
		"pickups": [],
		"pending_mining_operation": {},
		"completed_mining_operations": []
	}
	var operation := {
		"world_id": "world-a",
		"operation_id": operation_id,
		"voxel_position": position,
		"voxel_id": 6,
		"item_id": "iron_ore",
		"deposit_before": deposit_before,
		"deposit_after": deposit_after,
		"reward_plan": reward_plan
	}

	var prepared: Dictionary = journal.call("prepare_operation", world_state, operation)
	if not bool(prepared.get("ok", false)) or str(prepared.get("status", "")) != "prepared":
		_fail("A valid mining operation was not prepared: " + str(prepared))
		return
	if world_state.get("pending_mining_operation", {}) != {}:
		_fail("Preparing a transaction must not mutate the active world state.")
		return

	var duplicate_prepare: Dictionary = journal.call("prepare_operation", prepared["state"], operation)
	if not bool(duplicate_prepare.get("ok", false)) or str(duplicate_prepare.get("status", "")) != "already_prepared":
		_fail("Repeating the same prepare step must be idempotent.")
		return

	var next_deposit_cycle: Dictionary = deposit_model.call("consume_cycle", deposit_after, 9)
	if not bool(next_deposit_cycle.get("ok", false)):
		_fail("Could not build a valid competing next-cycle fixture.")
		return
	var next_operation_id: String = journal.call(
		"build_operation_id",
		"world-a",
		position,
		int(next_deposit_cycle["state"]["cycle_index"])
	)
	var competing_reward: Dictionary = planner.call(
		"plan_reward",
		next_operation_id,
		"iron_ore",
		1,
		inventory.call("to_snapshot"),
		2,
		stack_limits,
		Vector3i(position[0], position[1], position[2])
	)
	var competing_operation := {
		"world_id": "world-a",
		"operation_id": next_operation_id,
		"voxel_position": position,
		"voxel_id": 6,
		"item_id": "iron_ore",
		"deposit_before": deposit_after,
		"deposit_after": next_deposit_cycle["state"],
		"reward_plan": competing_reward
	}
	var competing: Dictionary = journal.call("prepare_operation", prepared["state"], competing_operation)
	if bool(competing.get("ok", true)) or str(competing.get("error", "")) != "transaction_in_progress":
		_fail("A valid next-cycle operation must not overtake an unresolved transaction.")
		return

	var recovery: Dictionary = journal.call("get_recovery_instructions", prepared["state"])
	if (
		not bool(recovery.get("ok", false))
		or str(recovery.get("status", "")) != "recovery_required"
		or recovery.get("voxel_position", []) != position
		or int(recovery.get("target_voxel_id", -1)) != 6
		or int(recovery.get("voxel_metadata", {}).get("deepstar", {}).get("remaining", -1)) != 4
	):
		_fail("Recovery instructions did not describe the intended next voxel state: " + str(recovery))
		return

	var finalized: Dictionary = journal.call("finalize_operation", prepared["state"], operation_id)
	if not bool(finalized.get("ok", false)) or str(finalized.get("status", "")) != "completed":
		_fail("A prepared operation could not be finalized: " + str(finalized))
		return
	var final_state: Dictionary = finalized["state"]
	var final_inventory: RefCounted = INVENTORY_MODEL_SCRIPT.new()
	var final_config: Dictionary = final_inventory.call("configure", 2, stack_limits)
	var restore_inventory: Dictionary = final_inventory.call("restore_snapshot", final_state["inventory"])
	if (
		not bool(final_config.get("ok", false))
		or not bool(restore_inventory.get("ok", false))
		or int(final_inventory.call("get_total_count", "iron_ore")) != 10
	):
		_fail("Finalized inventory did not contain the accepted reward. Config=%s Restore=%s IronCount=%d" % [str(final_config), str(restore_inventory), int(final_inventory.call("get_total_count", "iron_ore"))])
		return
	var pickups: Array = final_state.get("pickups", [])
	if pickups.size() != 1 or int(pickups[0].get("quantity", -1)) != 1:
		_fail("The overflow reward was not persisted as exactly one pickup.")
		return

	var duplicate_finalize: Dictionary = journal.call("finalize_operation", final_state, operation_id)
	if (
		not bool(duplicate_finalize.get("ok", false))
		or str(duplicate_finalize.get("status", "")) != "already_completed"
		or duplicate_finalize["state"].get("pickups", []).size() != 1
	):
		_fail("Finalizing the same operation twice must not duplicate its pickup or inventory reward.")
		return
	var duplicate_prepare_after_completion: Dictionary = journal.call("prepare_operation", final_state, operation)
	if (
		not bool(duplicate_prepare_after_completion.get("ok", false))
		or str(duplicate_prepare_after_completion.get("status", "")) != "already_completed"
	):
		_fail("A completed operation must not be prepared and rewarded again.")
		return

	var stale_state: Dictionary = world_state.duplicate(true)
	stale_state["inventory"] = {
		"model_version": 1,
		"slots": [{"item_id": "iron_ore", "quantity": 7}, {"item_id": "", "quantity": 0}]
	}
	var stale_prepare: Dictionary = journal.call("prepare_operation", stale_state, operation)
	if bool(stale_prepare.get("ok", true)) or str(stale_prepare.get("error", "")) != "stale_inventory_snapshot":
		_fail("A reward plan built from an outdated inventory must be rejected.")
		return

	# Final-cycle recovery must instruct the runtime adapter to set the voxel to air.
	var depleted_cycle: Dictionary = deposit_model.call("consume_cycle", deposit_after, 9)
	if not bool(depleted_cycle.get("ok", false)) or int(depleted_cycle["state"]["remaining"]) != 0:
		_fail("Could not create the depleted final-cycle fixture.")
		return
	var final_cycle_id: String = journal.call("build_operation_id", "world-a", position, int(depleted_cycle["state"]["cycle_index"]))
	var final_reward: Dictionary = planner.call(
		"plan_reward",
		final_cycle_id,
		"iron_ore",
		1,
		final_state["inventory"],
		2,
		stack_limits,
		Vector3i(position[0], position[1], position[2])
	)
	var final_operation := {
		"world_id": "world-a",
		"operation_id": final_cycle_id,
		"voxel_position": position,
		"voxel_id": 6,
		"item_id": "iron_ore",
		"deposit_before": deposit_after,
		"deposit_after": depleted_cycle["state"],
		"reward_plan": final_reward
	}
	var final_prepared: Dictionary = journal.call("prepare_operation", final_state, final_operation)
	if not bool(final_prepared.get("ok", false)):
		_fail("The depleted final cycle could not be prepared: " + str(final_prepared))
		return
	var final_recovery: Dictionary = journal.call("get_recovery_instructions", final_prepared["state"])
	if (
		not bool(final_recovery.get("ok", false))
		or int(final_recovery.get("target_voxel_id", -1)) != 0
		or not bool(final_recovery.get("depleted", false))
	):
		_fail("A depleted deposit recovery must turn the source voxel into air.")
		return

	print("Deepstar Foundry mining transaction journal test passed: prepare, recovery, idempotent finalize, no duplicate rewards and depleted voxel recovery.")
	quit(0)


func _fail(message: String) -> void:
	push_error("Mining transaction journal test failed: " + message)
	quit(1)
