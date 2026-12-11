extends SceneTree
## Headless test for the in-game diagnostic panel and JSON report export.

const EXTENSION_RESOURCE_PATH: String = "res://addons/zylann.voxel/voxel.gdextension"
const EXTENSION_PATH_SUFFIX: String = "/addons/zylann.voxel/voxel.gdextension"
const REPORT_PATH: String = "user://deepstar_debug_report.json"


func _initialize() -> void:
	call_deferred("_run_test")


func _run_test() -> void:
	if not _ensure_voxel_extension():
		quit(1)
		return

	var packed_scene: PackedScene = load("res://scenes/main.tscn") as PackedScene
	if packed_scene == null:
		push_error("Could not load the main prototype scene for diagnostics test.")
		quit(1)
		return

	var main: Node = packed_scene.instantiate()
	if main == null:
		push_error("Could not instantiate the main prototype scene for diagnostics test.")
		quit(1)
		return
	root.add_child(main)
	await process_frame
	await process_frame

	if not main.has_method("_refresh_debug_panel") or not main.has_method("_build_debug_report"):
		push_error("The main scene does not expose the expected diagnostic methods.")
		quit(1)
		return

	main.call("_refresh_debug_panel")
	var report: Dictionary = main.call("_build_debug_report")
	if report.is_empty():
		push_error("The diagnostic report is empty.")
		quit(1)
		return

	var player: Node = main.get_node("Player")
	var mining_events: Array[bool] = []
	player.connect(
		"mining_hold_changed",
		func(active: bool) -> void:
			mining_events.append(active)
	)

	var right_touch := InputEventScreenTouch.new()
	right_touch.index = 3
	right_touch.position = Vector2(1000.0, 360.0)
	right_touch.pressed = true
	player.call("_handle_screen_touch", right_touch)
	if mining_events.size() != 1 or not mining_events[0]:
		push_error("Holding the right side did not activate mining.")
		quit(1)
		return

	var right_drag := InputEventScreenDrag.new()
	right_drag.index = 3
	right_drag.screen_relative = Vector2(10.0, 0.0)
	player.call("_handle_screen_drag", right_drag)
	if mining_events.size() != 2 or mining_events[1]:
		push_error("Dragging the right side did not switch from mining to camera look.")
		quit(1)
		return

	var right_release := InputEventScreenTouch.new()
	right_release.index = 3
	right_release.position = right_touch.position
	right_release.pressed = false
	player.call("_handle_screen_touch", right_release)
	if mining_events.size() != 3 or mining_events[2]:
		push_error("Releasing the right side did not end the mining hold.")
		quit(1)
		return

	var json_text: String = JSON.stringify(report, "\t")
	var parsed: Variant = JSON.parse_string(json_text)
	if not parsed is Dictionary:
		push_error("The diagnostic report could not be serialized as a JSON object.")
		quit(1)
		return
	if not report.has("device") or not report.has("performance") or not report.has("terrain"):
		push_error("The diagnostic report is missing a required information group.")
		quit(1)
		return

	main.call("_save_debug_report")
	await process_frame
	if not FileAccess.file_exists(REPORT_PATH):
		push_error("The diagnostic JSON file was not created in user://.")
		quit(1)
		return

	var saved_file: FileAccess = FileAccess.open(REPORT_PATH, FileAccess.READ)
	if saved_file == null:
		push_error("The saved diagnostic report could not be opened.")
		quit(1)
		return
	var saved_content: String = saved_file.get_as_text()
	saved_file.close()
	if not JSON.parse_string(saved_content) is Dictionary:
		push_error("The saved diagnostic report is not valid JSON.")
		quit(1)
		return

	DirAccess.remove_absolute(ProjectSettings.globalize_path(REPORT_PATH))
	main.queue_free()
	print("Deepstar Foundry diagnostics test passed: device report JSON, panel refresh and local save.")
	quit(0)


func _ensure_voxel_extension() -> bool:
	if not FileAccess.file_exists(EXTENSION_RESOURCE_PATH):
		push_error("Voxel Tools GDExtension descriptor not found.")
		return false

	for loaded_path in GDExtensionManager.get_loaded_extensions():
		if loaded_path == EXTENSION_RESOURCE_PATH or loaded_path.ends_with(EXTENSION_PATH_SUFFIX):
			return true

	var extension_path: String = ProjectSettings.globalize_path(EXTENSION_RESOURCE_PATH)
	var status: int = GDExtensionManager.load_extension(extension_path)
	if status != GDExtensionManager.LOAD_STATUS_OK and status != GDExtensionManager.LOAD_STATUS_ALREADY_LOADED:
		push_error("Could not load Voxel Tools for diagnostics test. Status=" + str(status))
		return false
	return true
