extends RefCounted
## Small, versioned snapshot store for per-world gameplay state.
## Two alternating copies protect the last valid snapshot from an interrupted write.

const SCHEMA_VERSION: int = 1
const SLOT_A: String = "a"
const SLOT_B: String = "b"


func save_snapshot(base_path: String, world_id: String, state: Dictionary) -> Dictionary:
	if base_path.strip_edges().is_empty() or world_id.strip_edges().is_empty():
		return _failure("invalid_arguments", "A base path and world ID are required.")

	var current: Dictionary = load_snapshot(base_path, world_id)
	var status: String = str(current.get("status", "corrupt"))
	if status == "corrupt" or status == "world_mismatch":
		return _failure(
			status,
			"Existing snapshots are unreadable or belong to another world. Refusing to overwrite them."
		)

	var next_generation: int = 1
	var target_slot: String = SLOT_A
	if status == "ok":
		next_generation = int(current.get("generation", 0)) + 1
		target_slot = SLOT_B if str(current.get("slot", SLOT_A)) == SLOT_A else SLOT_A

	var payload := {
		"schema_version": SCHEMA_VERSION,
		"generation": next_generation,
		"world_id": world_id,
		"state": state.duplicate(true)
	}
	var payload_text: String = JSON.stringify(payload)
	var checksum: String = _sha256(payload_text)
	if checksum.is_empty():
		return _failure("hash_failed", "Could not compute the snapshot checksum.")

	var envelope := {
		"payload": payload_text,
		"sha256": checksum
	}
	var snapshot_path: String = _slot_path(base_path, target_slot)
	var file := FileAccess.open(snapshot_path, FileAccess.WRITE)
	if file == null:
		return _failure(
			"open_failed",
			"Could not open the alternate snapshot file. Error=%d" % FileAccess.get_open_error()
		)

	file.store_string(JSON.stringify(envelope))
	file.flush()
	var write_error: Error = file.get_error()
	file.close()
	if write_error != OK:
		return _failure("write_failed", "Snapshot write failed with error %d." % write_error)

	# Read-after-write verification catches truncation, encoding errors and bad hashes
	# before the caller treats the new generation as the durable state.
	var verified: Dictionary = _read_candidate(base_path, target_slot)
	if not bool(verified.get("valid", false)):
		return _failure(
			"verification_failed",
			"New snapshot failed read-after-write verification: %s" % str(verified.get("reason", "unknown"))
		)
	if int(verified.get("generation", -1)) != next_generation:
		return _failure("verification_failed", "The verified generation does not match the written generation.")
	if str(verified.get("world_id", "")) != world_id:
		return _failure("verification_failed", "The verified snapshot belongs to another world.")

	return {
		"ok": true,
		"status": "ok",
		"generation": next_generation,
		"slot": target_slot,
		"state": state.duplicate(true)
	}


func load_snapshot(base_path: String, expected_world_id: String) -> Dictionary:
	var candidate_a: Dictionary = _read_candidate(base_path, SLOT_A)
	var candidate_b: Dictionary = _read_candidate(base_path, SLOT_B)
	var any_file_exists: bool = (
		bool(candidate_a.get("exists", false))
		or bool(candidate_b.get("exists", false))
	)

	if not any_file_exists:
		return {"ok": true, "status": "not_found"}

	var valid_for_world: Array[Dictionary] = []
	var has_other_world: bool = false
	for candidate in [candidate_a, candidate_b]:
		if not bool(candidate.get("valid", false)):
			continue
		if str(candidate.get("world_id", "")) != expected_world_id:
			has_other_world = true
			continue
		valid_for_world.append(candidate)

	if valid_for_world.is_empty():
		if has_other_world:
			return {
				"ok": false,
				"status": "world_mismatch",
				"message": "Snapshot world ID does not match the requested world."
			}
		return {
			"ok": false,
			"status": "corrupt",
			"message": "No valid snapshot copy exists. Existing files were preserved."
		}

	valid_for_world.sort_custom(
		func(a: Dictionary, b: Dictionary) -> bool:
			return int(a.get("generation", 0)) > int(b.get("generation", 0))
	)
	var chosen: Dictionary = valid_for_world[0]
	var invalid_copy_exists: bool = (
		(bool(candidate_a.get("exists", false)) and not bool(candidate_a.get("valid", false)))
		or (bool(candidate_b.get("exists", false)) and not bool(candidate_b.get("valid", false)))
	)
	return {
		"ok": true,
		"status": "ok",
		"generation": int(chosen.get("generation", 0)),
		"slot": str(chosen.get("slot", SLOT_A)),
		"state": (chosen.get("state", {}) as Dictionary).duplicate(true),
		"recovered_from_backup": invalid_copy_exists
	}


func _read_candidate(base_path: String, slot: String) -> Dictionary:
	var path: String = _slot_path(base_path, slot)
	if not FileAccess.file_exists(path):
		return {"exists": false, "valid": false, "slot": slot}

	var file := FileAccess.open(path, FileAccess.READ)
	if file == null:
		return {
			"exists": true,
			"valid": false,
			"slot": slot,
			"reason": "open_failed"
		}
	var file_text: String = file.get_as_text()
	file.close()

	var envelope_parser := JSON.new()
	var envelope_parse_error: Error = envelope_parser.parse(file_text)
	if envelope_parse_error != OK:
		return {"exists": true, "valid": false, "slot": slot, "reason": "invalid_envelope"}
	var envelope_value: Variant = envelope_parser.data
	if not envelope_value is Dictionary:
		return {"exists": true, "valid": false, "slot": slot, "reason": "invalid_envelope"}
	var envelope: Dictionary = envelope_value
	var payload_value: Variant = envelope.get("payload", null)
	var checksum_value: Variant = envelope.get("sha256", null)
	if typeof(payload_value) != TYPE_STRING or typeof(checksum_value) != TYPE_STRING:
		return {"exists": true, "valid": false, "slot": slot, "reason": "missing_payload_or_checksum"}

	var payload_text: String = str(payload_value)
	if _sha256(payload_text) != str(checksum_value).to_lower():
		return {"exists": true, "valid": false, "slot": slot, "reason": "checksum_mismatch"}

	var payload_parser := JSON.new()
	var payload_parse_error: Error = payload_parser.parse(payload_text)
	if payload_parse_error != OK:
		return {"exists": true, "valid": false, "slot": slot, "reason": "invalid_payload"}
	var payload_value_parsed: Variant = payload_parser.data
	if not payload_value_parsed is Dictionary:
		return {"exists": true, "valid": false, "slot": slot, "reason": "invalid_payload"}
	var payload: Dictionary = payload_value_parsed
	if int(payload.get("schema_version", -1)) != SCHEMA_VERSION:
		return {"exists": true, "valid": false, "slot": slot, "reason": "unsupported_schema"}

	var generation: int = int(payload.get("generation", 0))
	var world_id: String = str(payload.get("world_id", ""))
	var state_value: Variant = payload.get("state", null)
	if generation < 1 or world_id.is_empty() or not state_value is Dictionary:
		return {"exists": true, "valid": false, "slot": slot, "reason": "invalid_fields"}

	return {
		"exists": true,
		"valid": true,
		"slot": slot,
		"generation": generation,
		"world_id": world_id,
		"state": state_value
	}


func _sha256(value: String) -> String:
	var hashing := HashingContext.new()
	if hashing.start(HashingContext.HASH_SHA256) != OK:
		return ""
	if hashing.update(value.to_utf8_buffer()) != OK:
		return ""
	return hashing.finish().hex_encode()


func _slot_path(base_path: String, slot: String) -> String:
	return base_path + "." + slot


func _failure(status: String, message: String) -> Dictionary:
	return {
		"ok": false,
		"status": status,
		"message": message
	}
