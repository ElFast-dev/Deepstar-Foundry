extends RefCounted
## Data-only inventory model. Capacity and stack limits are injected by the caller;
## this script deliberately does not choose final game-balance values.

const ITEM_CATALOG_SCRIPT: Script = preload("res://scripts/item_catalog.gd")
const SNAPSHOT_VERSION: int = 1
const EMPTY_SLOT: Dictionary = {
	"item_id": "",
	"quantity": 0
}

var _catalog: Object
var _stack_limits: Dictionary = {}
var _slots: Array = []


func configure(slot_count: int, stack_limits: Dictionary, catalog: Object = null) -> Dictionary:
	if slot_count <= 0:
		return _failure("invalid_slot_count", "Slot count must be greater than zero.")

	var candidate_catalog: Object = catalog
	if candidate_catalog == null:
		candidate_catalog = ITEM_CATALOG_SCRIPT.new()
	if (
		not candidate_catalog.has_method("has_item")
		or not candidate_catalog.has_method("get_item_ids")
	):
		return _failure("invalid_catalog", "The item catalogue does not implement the required API.")

	var candidate_limits: Dictionary = {}
	var item_ids: Array = candidate_catalog.call("get_item_ids")
	for item_id_variant in item_ids:
		var item_id: String = str(item_id_variant)
		if not stack_limits.has(item_id):
			return _failure("missing_stack_limit", "No stack limit was supplied for item: " + item_id)
		var limit: int = _to_positive_integer(stack_limits[item_id])
		if limit < 1:
			return _failure("invalid_stack_limit", "Stack limits must be positive whole numbers.")
		candidate_limits[item_id] = limit

	for key in stack_limits.keys():
		if typeof(key) != TYPE_STRING or not bool(candidate_catalog.call("has_item", str(key))):
			return _failure("unknown_stack_limit_item", "A stack limit references an unknown item.")

	_catalog = candidate_catalog
	_stack_limits = candidate_limits
	_slots.clear()
	for _index in range(slot_count):
		_slots.append(EMPTY_SLOT.duplicate(true))

	return {"ok": true, "slot_count": _slots.size()}


func get_slot_count() -> int:
	return _slots.size()


func get_slots() -> Array:
	return _slots.duplicate(true)


func get_total_count(item_id: String) -> int:
	if _catalog == null or not bool(_catalog.call("has_item", item_id)):
		return 0
	var total: int = 0
	for slot_variant in _slots:
		var slot: Dictionary = slot_variant
		if str(slot.get("item_id", "")) == item_id:
			total += int(slot.get("quantity", 0))
	return total


func get_item_totals() -> Dictionary:
	var totals: Dictionary = {}
	for slot_variant in _slots:
		var slot: Dictionary = slot_variant
		var item_id: String = str(slot.get("item_id", ""))
		if item_id.is_empty():
			continue
		totals[item_id] = int(totals.get(item_id, 0)) + int(slot.get("quantity", 0))
	return totals


func can_add_batch(item_id: String, quantity: Variant) -> Dictionary:
	var normalized_quantity: int = _to_positive_integer(quantity)
	if normalized_quantity < 1:
		return _failure("invalid_quantity", "Batch quantity must be a positive whole number.")
	if _catalog == null or not bool(_catalog.call("has_item", item_id)):
		return _failure("unknown_item", "The requested item ID is not registered.")
	if not _stack_limits.has(item_id):
		return _failure("missing_stack_limit", "The item has no configured stack limit.")

	var stack_limit: int = int(_stack_limits[item_id])
	var capacity: int = 0
	for slot_variant in _slots:
		var slot: Dictionary = slot_variant
		var slot_item_id: String = str(slot.get("item_id", ""))
		var slot_quantity: int = int(slot.get("quantity", 0))
		if slot_item_id == item_id:
			capacity += maxi(0, stack_limit - slot_quantity)
		elif slot_item_id.is_empty():
			capacity += stack_limit

	var accepted: int = mini(normalized_quantity, capacity)
	var remainder: int = normalized_quantity - accepted
	return {
		"ok": true,
		"can_add": remainder == 0,
		"accepted": accepted,
		"remainder": remainder
	}


func try_add_batch(item_id: String, quantity: Variant) -> Dictionary:
	var capacity_check: Dictionary = can_add_batch(item_id, quantity)
	if not bool(capacity_check.get("ok", false)):
		return capacity_check

	var remaining: int = int(capacity_check.get("accepted", 0))
	var accepted: int = remaining
	var stack_limit: int = int(_stack_limits[item_id])

	# Fill partial stacks of the same item before occupying empty slots.
	for index in range(_slots.size()):
		if remaining <= 0:
			break
		var slot: Dictionary = _slots[index]
		if str(slot.get("item_id", "")) != item_id:
			continue
		var current_quantity: int = int(slot.get("quantity", 0))
		var available: int = maxi(0, stack_limit - current_quantity)
		var moved: int = mini(remaining, available)
		if moved <= 0:
			continue
		slot["quantity"] = current_quantity + moved
		_slots[index] = slot
		remaining -= moved

	# Then create new stacks in empty slots.
	for index in range(_slots.size()):
		if remaining <= 0:
			break
		var slot: Dictionary = _slots[index]
		if not str(slot.get("item_id", "")).is_empty():
			continue
		var moved: int = mini(remaining, stack_limit)
		_slots[index] = {
			"item_id": item_id,
			"quantity": moved
		}
		remaining -= moved

	var requested: int = _to_positive_integer(quantity)
	return {
		"ok": true,
		"accepted": accepted,
		"remainder": requested - accepted,
		"complete": requested == accepted
	}


func remove_item(item_id: String, quantity: Variant) -> Dictionary:
	var normalized_quantity: int = _to_positive_integer(quantity)
	if normalized_quantity < 1:
		return _failure("invalid_quantity", "Removal quantity must be a positive whole number.")
	if _catalog == null or not bool(_catalog.call("has_item", item_id)):
		return _failure("unknown_item", "The requested item ID is not registered.")

	var available: int = get_total_count(item_id)
	if available < normalized_quantity:
		return {
			"ok": false,
			"error": "insufficient_quantity",
			"removed": 0,
			"missing": normalized_quantity - available
		}

	var remaining: int = normalized_quantity
	for index in range(_slots.size()):
		if remaining <= 0:
			break
		var slot: Dictionary = _slots[index]
		if str(slot.get("item_id", "")) != item_id:
			continue
		var current_quantity: int = int(slot.get("quantity", 0))
		var removed: int = mini(remaining, current_quantity)
		var new_quantity: int = current_quantity - removed
		if new_quantity == 0:
			_slots[index] = EMPTY_SLOT.duplicate(true)
		else:
			slot["quantity"] = new_quantity
			_slots[index] = slot
		remaining -= removed

	return {"ok": true, "removed": normalized_quantity, "remaining": get_total_count(item_id)}


func reset() -> void:
	for index in range(_slots.size()):
		_slots[index] = EMPTY_SLOT.duplicate(true)


func to_snapshot() -> Dictionary:
	return {
		"model_version": SNAPSHOT_VERSION,
		"slots": _slots.duplicate(true)
	}


func restore_snapshot(snapshot: Variant) -> Dictionary:
	if typeof(snapshot) != TYPE_DICTIONARY:
		return _failure("invalid_snapshot", "Inventory snapshot must be a dictionary.")
	if _catalog == null or _slots.is_empty():
		return _failure("not_configured", "Configure the inventory before restoring a snapshot.")

	var snapshot_dictionary: Dictionary = snapshot
	var version: int = _to_positive_integer(snapshot_dictionary.get("model_version", null))
	if version != SNAPSHOT_VERSION:
		return _failure("unsupported_version", "Inventory snapshot version is not supported.")

	var slots_value: Variant = snapshot_dictionary.get("slots", null)
	if not slots_value is Array:
		return _failure("invalid_slots", "Inventory snapshot slots must be an array.")
	var incoming_slots: Array = slots_value
	if incoming_slots.size() != _slots.size():
		return _failure("slot_count_mismatch", "Inventory snapshot has a different slot count.")

	var validated_slots: Array = []
	for slot_variant in incoming_slots:
		if not slot_variant is Dictionary:
			return _failure("invalid_slot", "Each inventory slot must be a dictionary.")
		var slot: Dictionary = slot_variant
		var item_id_value: Variant = slot.get("item_id", null)
		if typeof(item_id_value) != TYPE_STRING:
			return _failure("invalid_item_id", "Each slot must contain a string item ID.")
		var item_id: String = str(item_id_value)
		var quantity: int = _to_non_negative_integer(slot.get("quantity", null))
		if quantity < 0:
			return _failure("invalid_quantity", "Slot quantity must be a non-negative whole number.")

		if item_id.is_empty():
			if quantity != 0:
				return _failure("invalid_empty_slot", "An empty slot cannot contain a quantity.")
			validated_slots.append(EMPTY_SLOT.duplicate(true))
			continue

		if not bool(_catalog.call("has_item", item_id)):
			return _failure("unknown_item", "Snapshot contains an unregistered item ID.")
		if quantity == 0:
			return _failure("invalid_occupied_slot", "An occupied slot must contain at least one item.")
		if quantity > int(_stack_limits.get(item_id, 0)):
			return _failure("stack_limit_exceeded", "Snapshot contains a stack larger than its configured limit.")
		validated_slots.append({
			"item_id": item_id,
			"quantity": quantity
		})

	# Commit the restored data only after every slot has passed validation.
	_slots = validated_slots
	return {"ok": true, "slot_count": _slots.size()}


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
