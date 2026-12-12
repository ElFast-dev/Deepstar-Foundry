extends SceneTree
## CI smoke test for versioned two-copy game-state snapshots and recovery.

const STORE_SCRIPT: Script = preload("res://scripts/world_state_store.gd")
const BASE_PATH: String = "user://deepstar_ci_world_state"
const WORLD_ID: String = "deepstar-ci-world"


func _initialize() -> void:
	call_deferred("_run_test")


func _run_test() -> void:
	_remove_test_files()
	var store: RefCounted = STORE_SCRIPT.new()

	var missing: Dictionary = store.call("load_snapshot", BASE_PATH, WORLD_ID)
	if str(missing.get("status", "")) != "not_found":
		_fail("An empty path should report not_found.")
		return

	var first_state := {
		"inventory": [
			{"item_id": "stone", "quantity": 7},
			{"item_id": "iron_ore", "quantity": 3}
		],
		"mined_blocks": {
			"0,-1,0": {"resource_id": "copper_ore", "remaining": 5}
		},
		"pickups": []
	}
	var first: Dictionary = store.call("save_snapshot", BASE_PATH, WORLD_ID, first_state)
	if not bool(first.get("ok", false)) or int(first.get("generation", 0)) != 1:
		_fail("First snapshot was not committed: " + str(first))
		return

	var second_state := {
		"inventory": [
			{"item_id": "stone", "quantity": 9},
			{"item_id": "iron_ore", "quantity": 4}
		],
		"mined_blocks": {
			"0,-1,0": {"resource_id": "copper_ore", "remaining": 2}
		},
		"pickups": [
			{"pickup_id": "pickup-1", "item_id": "copper_ore", "quantity": 1}
		]
	}
	var second: Dictionary = store.call("save_snapshot", BASE_PATH, WORLD_ID, second_state)
	if not bool(second.get("ok", false)) or int(second.get("generation", 0)) != 2:
		_fail("Second snapshot was not committed: " + str(second))
		return

	var latest: Dictionary = store.call("load_snapshot", BASE_PATH, WORLD_ID)
	if str(latest.get("status", "")) != "ok" or int(latest.get("generation", 0)) != 2:
		_fail("Latest snapshot did not load: " + str(latest))
		return
	var latest_state: Dictionary = latest.get("state", {})
	if not _values_match(latest_state, second_state):
		_fail("Loaded state does not match the latest snapshot: " + str(latest_state))
		return

	# Damage the newest slot. The other complete copy must still load.
	var newest_path: String = BASE_PATH + "." + str(latest.get("slot", ""))
	if not _write_text(newest_path, "{truncated"):
		_fail("Could not create the interrupted-write fixture.")
		return

	var recovered: Dictionary = store.call("load_snapshot", BASE_PATH, WORLD_ID)
	if (
		str(recovered.get("status", "")) != "ok"
		or int(recovered.get("generation", 0)) != 1
		or not bool(recovered.get("recovered_from_backup", false))
	):
		_fail("The older valid snapshot was not recovered: " + str(recovered))
		return
	var recovered_state: Dictionary = recovered.get("state", {})
	if not _values_match(recovered_state, first_state):
		_fail("Recovered state does not match the previous complete snapshot: " + str(recovered_state))
		return

	# A new save must replace the damaged alternate copy, not the valid backup.
	var third: Dictionary = store.call("save_snapshot", BASE_PATH, WORLD_ID, second_state)
	if not bool(third.get("ok", false)) or int(third.get("generation", 0)) != 2:
		_fail("Saving after recovery did not create generation 2: " + str(third))
		return

	var wrong_world: Dictionary = store.call("load_snapshot", BASE_PATH, "another-world")
	if str(wrong_world.get("status", "")) != "world_mismatch":
		_fail("The store accepted a snapshot from a different world ID.")
		return

	print("Deepstar Foundry world-state store test passed: snapshots, checksums, backup recovery and world ID.")
	_remove_test_files()
	quit(0)


func _write_text(path: String, content: String) -> bool:
	var file := FileAccess.open(path, FileAccess.WRITE)
	if file == null:
		return false
	file.store_string(content)
	file.flush()
	var error: Error = file.get_error()
	file.close()
	return error == OK


func _remove_test_files() -> void:
	for suffix in [".a", ".b"]:
		var path: String = ProjectSettings.globalize_path(BASE_PATH + suffix)
		if FileAccess.file_exists(BASE_PATH + suffix):
			DirAccess.remove_absolute(path)


func _fail(message: String) -> void:
	push_error("World state store test failed: " + message)
	_remove_test_files()
	quit(1)


func _values_match(actual: Variant, expected: Variant) -> bool:
	var actual_type: int = typeof(actual)
	var expected_type: int = typeof(expected)
	var actual_is_numeric: bool = actual_type == TYPE_INT or actual_type == TYPE_FLOAT
	var expected_is_numeric: bool = expected_type == TYPE_INT or expected_type == TYPE_FLOAT
	if actual_is_numeric and expected_is_numeric:
		return is_equal_approx(float(actual), float(expected))
	if actual_type != expected_type:
		return false
	if actual is Dictionary:
		var actual_dictionary: Dictionary = actual
		var expected_dictionary: Dictionary = expected
		if actual_dictionary.size() != expected_dictionary.size():
			return false
		for key in expected_dictionary.keys():
			if not actual_dictionary.has(key):
				return false
			if not _values_match(actual_dictionary[key], expected_dictionary[key]):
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
