extends SceneTree
## CI tests for stable item IDs and slot/stack inventory semantics.

const ITEM_CATALOG_SCRIPT: Script = preload("res://scripts/item_catalog.gd")
const INVENTORY_MODEL_SCRIPT: Script = preload("res://scripts/inventory_model.gd")


func _initialize() -> void:
	call_deferred("_run_test")


func _run_test() -> void:
	var catalog: RefCounted = ITEM_CATALOG_SCRIPT.new()
	if not bool(catalog.call("has_item", "stone")):
		_fail("The stable stone item ID is missing.")
		return
	if str(catalog.call("get_product_for_voxel", 1)) != "stone":
		_fail("Common rock must map to the stone item.")
		return
	if str(catalog.call("get_product_for_voxel", 4)) != "coal":
		_fail("Coal ore must map to the coal item.")
		return
	if str(catalog.call("get_product_for_voxel", 5)) != "copper_ore":
		_fail("Copper ore must map to the copper_ore item.")
		return
	if str(catalog.call("get_product_for_voxel", 6)) != "iron_ore":
		_fail("Iron ore must map to the iron_ore item.")
		return
	if not str(catalog.call("get_product_for_voxel", 2)).is_empty():
		_fail("Dirt must not become a gameplay item in M1.")
		return
	if not str(catalog.call("get_product_for_voxel", 3)).is_empty():
		_fail("Gravel must not become a gameplay item in M1.")
		return
	var stone_definition: Dictionary = catalog.call("get_item_definition", "stone")
	if str(stone_definition.get("name_key", "")) != "ITEM_STONE_NAME":
		_fail("Item display names must resolve through localization keys.")
		return

	var stack_limits := {
		"stone": 5,
		"coal": 5,
		"copper_ore": 5,
		"iron_ore": 5
	}
	var inventory: RefCounted = INVENTORY_MODEL_SCRIPT.new()
	var configured: Dictionary = inventory.call("configure", 3, stack_limits, catalog)
	if not bool(configured.get("ok", false)):
		_fail("Inventory configuration failed: " + str(configured))
		return
	if int(inventory.call("get_slot_count")) != 3:
		_fail("Inventory did not create the configured number of slots.")
		return

	var first_add: Dictionary = inventory.call("try_add_batch", "stone", 3)
	if not bool(first_add.get("ok", false)) or int(first_add.get("accepted", 0)) != 3:
		_fail("The first stone batch was not accepted: " + str(first_add))
		return
	var second_add: Dictionary = inventory.call("try_add_batch", "stone", 4)
	if (
		not bool(second_add.get("ok", false))
		or int(second_add.get("accepted", 0)) != 4
		or int(second_add.get("remainder", -1)) != 0
	):
		_fail("The second batch did not fill the existing stack before using a new slot.")
		return

	var slots_after_stone: Array = inventory.call("get_slots")
	if (
		str(slots_after_stone[0].get("item_id", "")) != "stone"
		or int(slots_after_stone[0].get("quantity", 0)) != 5
		or str(slots_after_stone[1].get("item_id", "")) != "stone"
		or int(slots_after_stone[1].get("quantity", 0)) != 2
	):
		_fail("Inventory did not preserve separate, correctly sized stone stacks.")
		return

	var iron_add: Dictionary = inventory.call("try_add_batch", "iron_ore", 4)
	if not bool(iron_add.get("ok", false)) or int(iron_add.get("accepted", 0)) != 4:
		_fail("The iron ore batch was not inserted into the empty slot.")
		return

	var before_capacity_check: Array = inventory.call("get_slots")
	var incompatible_capacity: Dictionary = inventory.call("can_add_batch", "copper_ore", 3)
	if (
		not bool(incompatible_capacity.get("ok", false))
		or bool(incompatible_capacity.get("can_add", true))
		or int(incompatible_capacity.get("accepted", -1)) != 0
		or int(incompatible_capacity.get("remainder", -1)) != 3
	):
		_fail("A free space inside an iron stack must not accept a different item type.")
		return
	var capacity_check: Dictionary = inventory.call("can_add_batch", "iron_ore", 3)
	if (
		not bool(capacity_check.get("ok", false))
		or bool(capacity_check.get("can_add", true))
		or int(capacity_check.get("accepted", -1)) != 1
		or int(capacity_check.get("remainder", -1)) != 2
	):
		_fail("Capacity preview did not report the one available space in the matching stack.")
		return
	if inventory.call("get_slots") != before_capacity_check:
		_fail("A capacity preview must not mutate the inventory.")
		return

	var partial_add: Dictionary = inventory.call("try_add_batch", "iron_ore", 3)
	if (
		not bool(partial_add.get("ok", false))
		or int(partial_add.get("accepted", -1)) != 1
		or int(partial_add.get("remainder", -1)) != 2
	):
		_fail("A partially fitting batch must add what fits and return the remainder.")
		return
	var full_slots: Array = inventory.call("get_slots")
	if (
		str(full_slots[2].get("item_id", "")) != "iron_ore"
		or int(full_slots[2].get("quantity", 0)) != 5
	):
		_fail("The partial batch should complete the existing iron stack without mixing items.")
		return

	var before_failed_remove: Array = inventory.call("get_slots")
	var failed_remove: Dictionary = inventory.call("remove_item", "iron_ore", 6)
	if bool(failed_remove.get("ok", true)) or int(failed_remove.get("removed", -1)) != 0:
		_fail("Removing more items than available must fail atomically.")
		return
	if inventory.call("get_slots") != before_failed_remove:
		_fail("A failed removal must leave all inventory slots unchanged.")
		return

	var first_remove: Dictionary = inventory.call("remove_item", "iron_ore", 2)
	var second_remove: Dictionary = inventory.call("remove_item", "iron_ore", 3)
	if (
		not bool(first_remove.get("ok", false))
		or not bool(second_remove.get("ok", false))
		or int(inventory.call("get_total_count", "iron_ore")) != 0
	):
		_fail("Removing an available stack must clear it without leaving empty occupied slots.")
		return

	var overflow_add: Dictionary = inventory.call("try_add_batch", "coal", 7)
	if (
		not bool(overflow_add.get("ok", false))
		or int(overflow_add.get("accepted", -1)) != 5
		or int(overflow_add.get("remainder", -1)) != 2
	):
		_fail("An overflowing batch must retain the exact unaccepted remainder.")
		return

	var before_invalid_add: Array = inventory.call("get_slots")
	var unknown_add: Dictionary = inventory.call("try_add_batch", "unregistered_item", 1)
	var fractional_add: Dictionary = inventory.call("try_add_batch", "stone", 2.5)
	if bool(unknown_add.get("ok", true)) or bool(fractional_add.get("ok", true)):
		_fail("Unknown items and fractional quantities must be rejected.")
		return
	if inventory.call("get_slots") != before_invalid_add:
		_fail("Invalid additions must not mutate the inventory.")
		return

	var stone_remove: Dictionary = inventory.call("remove_item", "stone", 6)
	if (
		not bool(stone_remove.get("ok", false))
		or int(inventory.call("get_total_count", "stone")) != 1
	):
		_fail("Removal across multiple stacks did not preserve the exact remainder.")
		return

	var snapshot: Dictionary = inventory.call("to_snapshot")
	var parsed_value: Variant = JSON.parse_string(JSON.stringify(snapshot))
	if not parsed_value is Dictionary:
		_fail("The inventory snapshot did not survive a JSON round trip.")
		return

	var restored: RefCounted = INVENTORY_MODEL_SCRIPT.new()
	var restored_config: Dictionary = restored.call("configure", 3, stack_limits, catalog)
	if not bool(restored_config.get("ok", false)):
		_fail("Could not configure the inventory used for restore testing.")
		return
	var restore_result: Dictionary = restored.call("restore_snapshot", parsed_value)
	if not bool(restore_result.get("ok", false)):
		_fail("A valid JSON snapshot was rejected: " + str(restore_result))
		return
	if restored.call("get_slots") != inventory.call("get_slots"):
		_fail("The restored inventory differs from the saved inventory.")
		return

	var before_corrupt_restore: Dictionary = restored.call("to_snapshot")
	var fractional_snapshot: Dictionary = parsed_value.duplicate(true)
	fractional_snapshot["slots"][0]["quantity"] = 1.5
	var fractional_restore: Dictionary = restored.call("restore_snapshot", fractional_snapshot)
	if bool(fractional_restore.get("ok", true)):
		_fail("A fractional slot quantity must be rejected during restore.")
		return
	if restored.call("to_snapshot") != before_corrupt_restore:
		_fail("A rejected restore must not partially overwrite a valid inventory.")
		return

	var unknown_snapshot: Dictionary = parsed_value.duplicate(true)
	unknown_snapshot["slots"][0]["item_id"] = "unregistered_item"
	var unknown_restore: Dictionary = restored.call("restore_snapshot", unknown_snapshot)
	if bool(unknown_restore.get("ok", true)):
		_fail("A snapshot containing an unknown item ID must be rejected.")
		return
	if restored.call("to_snapshot") != before_corrupt_restore:
		_fail("An unknown item in a snapshot must not mutate the current inventory.")
		return

	var oversized_snapshot: Dictionary = parsed_value.duplicate(true)
	oversized_snapshot["slots"][0]["quantity"] = 6
	var oversized_restore: Dictionary = restored.call("restore_snapshot", oversized_snapshot)
	if bool(oversized_restore.get("ok", true)):
		_fail("A stack larger than the configured limit must be rejected.")
		return

	print("Deepstar Foundry inventory model test passed: item IDs, slot stacks, partial batches, atomic removal and JSON restore.")
	quit(0)


func _fail(message: String) -> void:
	push_error("Inventory model test failed: " + message)
	quit(1)
