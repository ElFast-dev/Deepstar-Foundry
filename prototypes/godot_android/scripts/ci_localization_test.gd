extends SceneTree
## Regression test for the project's Spanish and English localization resources.

const EXPECTED_HEADERS := ["keys", "es", "en"]
const REQUIRED_KEYS := [
	"GAME_TITLE",
	"MENU_SETTINGS",
	"SETTINGS_LANGUAGE_LABEL",
	"LANGUAGE_SPANISH_LATAM",
	"LANGUAGE_ENGLISH",
	"MODULE_ROBOT_MINING_NAME",
	"MACHINE_MINING_DRILL_COMBUSTION_NAME",
	"MACHINE_FURNACE_STONE_NAME",
	"ORE_IRON_NAME",
	"ORE_COPPER_NAME",
	"BLOCK_STONE_NAME",
	"ORE_COAL_NAME",
	"UI_FUEL_ENERGY_REMAINING"
]

var _csv_entry_count: int = 0


func _initialize() -> void:
	call_deferred("_run_test")


func _run_test() -> void:
	if not _validate_csv():
		return

	var loaded_locales: PackedStringArray = TranslationServer.get_loaded_locales()
	if not loaded_locales.has("es") or not loaded_locales.has("en"):
		_fail("Expected both Spanish ('es') and English ('en') translation resources. Loaded: " + str(loaded_locales))
		return

	TranslationServer.set_locale("es")
	var spanish_expected := {
		"GAME_TITLE": "DEEPSTAR FOUNDRY",
		"MODULE_ROBOT_MINING_NAME": "Módulo de minería",
		"MACHINE_MINING_DRILL_COMBUSTION_NAME": "Perforadora minera de combustión",
		"MACHINE_FURNACE_STONE_NAME": "Horno de piedra",
		"ORE_IRON_NAME": "Mineral de hierro",
		"ORE_COPPER_NAME": "Mineral de cobre",
		"BLOCK_STONE_NAME": "Roca común",
		"ORE_COAL_NAME": "Carbón"
	}
	for key in spanish_expected:
		var actual: String = str(TranslationServer.translate(key))
		if actual != str(spanish_expected[key]):
			_fail("Spanish translation mismatch for %s: expected '%s', received '%s'." % [key, spanish_expected[key], actual])
			return

	TranslationServer.set_locale("en")
	var english_expected := {
		"GAME_TITLE": "DEEPSTAR FOUNDRY",
		"MODULE_ROBOT_MINING_NAME": "Mining module",
		"MACHINE_MINING_DRILL_COMBUSTION_NAME": "Combustion mining drill",
		"MACHINE_FURNACE_STONE_NAME": "Stone furnace",
		"ORE_IRON_NAME": "Iron ore",
		"ORE_COPPER_NAME": "Copper ore",
		"BLOCK_STONE_NAME": "Common rock",
		"ORE_COAL_NAME": "Coal"
	}
	for key in english_expected:
		var actual: String = str(TranslationServer.translate(key))
		if actual != str(english_expected[key]):
			_fail("English translation mismatch for %s: expected '%s', received '%s'." % [key, english_expected[key], actual])
			return

	TranslationServer.set_locale("es")
	print("Deepstar Foundry localization tests passed: %d unique CSV entries, Spanish and English resources loaded, approved names translated correctly." % _csv_entry_count)
	quit(0)


func _validate_csv() -> bool:
	var file := FileAccess.open("res://translations/game.csv", FileAccess.READ)
	if file == null:
		_fail("Could not open res://translations/game.csv.")
		return false

	var header: PackedStringArray = file.get_csv_line()
	if header.size() != EXPECTED_HEADERS.size():
		_fail("Localization CSV must have the columns keys, es, en. Received: " + str(header))
		return false
	for column_index in range(EXPECTED_HEADERS.size()):
		if header[column_index] != EXPECTED_HEADERS[column_index]:
			_fail("Localization CSV column %d must be '%s'. Received: %s" % [column_index + 1, EXPECTED_HEADERS[column_index], header[column_index]])
			return false

	var seen: Dictionary = {}
	var count: int = 0
	while not file.eof_reached():
		var columns: PackedStringArray = file.get_csv_line()
		if columns.is_empty() or (columns.size() == 1 and columns[0].is_empty()):
			continue
		if columns.size() != 3:
			_fail("Localization CSV row %d must have exactly three columns." % (count + 2))
			return false
		var key: String = columns[0].strip_edges()
		if key.is_empty():
			_fail("Localization CSV row %d has an empty key." % (count + 2))
			return false
		if seen.has(key):
			_fail("Duplicate localization key: " + key)
			return false
		if columns[1].is_empty() or columns[2].is_empty():
			_fail("Localization key '%s' is missing a Spanish or English translation." % key)
			return false
		seen[key] = true
		count += 1
	_csv_entry_count = count

	for required_key in REQUIRED_KEYS:
		if not seen.has(required_key):
			_fail("Required localization key is missing from CSV: " + required_key)
			return false

	# Scan every project GDScript file, including nested script folders.
	# Localization IDs are uppercase; the listed tokens are technical constants
	# or literal UI examples rather than translation identifiers.
	var script_paths: Array[String] = []
	if not _collect_script_paths("res://scripts", script_paths):
		return false
	script_paths.sort()

	var key_regex := RegEx.new()
	if key_regex.compile('"([A-Z][A-Z0-9_]{2,})"') != OK:
		_fail("Could not compile localization-key validation expression.")
		return false
	var non_translation_tokens := PackedStringArray([
		"CHANNEL_TYPE",
		"DBG",
		"FXAA",
		"CPU",
		"MINAR"
	])
	for script_path in script_paths:
		var script_file := FileAccess.open(script_path, FileAccess.READ)
		if script_file == null:
			_fail("Could not read project script: " + script_path)
			return false
		var script_source: String = script_file.get_as_text()
		script_file.close()
		for result in key_regex.search_all(script_source):
			var source_key: String = result.get_string(1)
			if non_translation_tokens.has(source_key):
				continue
			if not seen.has(source_key):
				_fail(
					"Localization-like identifier '%s' in %s is missing from CSV."
					% [source_key, script_path]
				)
				return false

	if count < REQUIRED_KEYS.size():
		_fail("Localization CSV unexpectedly contains too few rows.")
		return false
	file.close()
	return true


func _collect_script_paths(directory_path: String, script_paths: Array[String]) -> bool:
	var directory := DirAccess.open(directory_path)
	if directory == null:
		_fail("Could not open project script directory: " + directory_path)
		return false

	var open_error: Error = directory.list_dir_begin()
	if open_error != OK:
		_fail("Could not list project script directory: " + directory_path)
		return false

	var entry_name: String = directory.get_next()
	while not entry_name.is_empty():
		if entry_name != "." and entry_name != "..":
			if directory.current_is_dir():
				if not _collect_script_paths(directory_path.path_join(entry_name), script_paths):
					directory.list_dir_end()
					return false
			elif entry_name.ends_with(".gd"):
				script_paths.append(directory_path.path_join(entry_name))
		entry_name = directory.get_next()

	directory.list_dir_end()
	return true


func _fail(message: String) -> void:
	push_error("Deepstar Foundry localization test failed: " + message)
	quit(1)
