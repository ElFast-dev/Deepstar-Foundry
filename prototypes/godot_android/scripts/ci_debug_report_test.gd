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
	var hud_root: Node = main.get_node("PrototypeHUD/HUDRoot")
	var benchmark_button_found: bool = false
	for hud_button in hud_root.find_children("*", "Button", true, false):
		if String(hud_button.text).contains("INICIAR PRUEBA AUTOMÁTICA"):
			benchmark_button_found = true
	if not benchmark_button_found:
		push_error("The automatic benchmark button is missing from the DBG panel.")
		quit(1)
		return
	for button in hud_root.find_children("*", "Button", true, false):
		if String(button.text).contains("MINAR"):
			push_error("The MINAR button must not be present in the new touch-mining interface.")
			quit(1)
			return
	for progress_bar in hud_root.find_children("*", "ProgressBar", true, false):
		push_error("The mining progress bar must not be present in the new interface.")
		quit(1)
		return
	var selection_outline: MeshInstance3D = main.get_node_or_null("VoxelSelectionOutline") as MeshInstance3D
	if selection_outline == null:
		push_error("The block selection outline was not created.")
		quit(1)
		return
	main.call(
		"_update_selection_outline",
		{"position": Vector3i(0, -1, 0), "id": 1}
	)
	if not selection_outline.visible:
		push_error("The block selection outline did not become visible for an aimed voxel.")
		quit(1)
		return

	var report: Dictionary = main.call("_build_debug_report")
	if report.is_empty():
		push_error("The diagnostic report is empty.")
		quit(1)
		return
	var graphics_report: Dictionary = report.get("graphics", {})
	if int(graphics_report.get("msaa_3d", -1)) != int(Viewport.MSAA_2X):
		push_error("The project does not report the expected 2x 3D MSAA setting.")
		quit(1)
		return
	if int(graphics_report.get("screen_space_aa", -1)) != int(Viewport.SCREEN_SPACE_AA_DISABLED):
		push_error("The default screen-space AA mode should be disabled with MSAA 2x.")
		quit(1)
		return
	main.call("_on_antialiasing_mode_selected", 1)
	if int(main.get_viewport().msaa_3d) != int(Viewport.MSAA_4X):
		push_error("Selecting the 4x MSAA test mode did not apply it.")
		quit(1)
		return
	main.call("_on_antialiasing_mode_selected", 2)
	if int(main.get_viewport().msaa_3d) != int(Viewport.MSAA_DISABLED) or int(main.get_viewport().screen_space_aa) != int(Viewport.SCREEN_SPACE_AA_SMAA):
		push_error("Selecting SMAA did not apply the expected screen-space AA mode.")
		quit(1)
		return
	main.call("_on_antialiasing_mode_selected", 3)
	if int(main.get_viewport().screen_space_aa) != int(Viewport.SCREEN_SPACE_AA_FXAA):
		push_error("Selecting FXAA did not apply the expected screen-space AA mode.")
		quit(1)
		return
	main.call("_on_antialiasing_mode_selected", 4)
	if int(main.get_viewport().msaa_3d) != int(Viewport.MSAA_DISABLED) or int(main.get_viewport().screen_space_aa) != int(Viewport.SCREEN_SPACE_AA_DISABLED):
		push_error("Selecting disabled AA did not turn off both AA methods.")
		quit(1)
		return
	main.call("_on_antialiasing_mode_selected", 0)
	var aa_report: Dictionary = main.call("_build_debug_report").get("graphics", {})
	if str(aa_report.get("antialiasing_mode", "")) != "MSAA 2× — actual":
		push_error("The diagnostic report did not restore/report the default MSAA 2x mode.")
		quit(1)
		return

	var player: Node = main.get_node("Player")
	var mining_events: Array[bool] = []
	var aim_change_events: Array[bool] = []
	player.connect(
		"aim_changed",
		func() -> void:
			aim_change_events.append(true)
	)
	player.connect(
		"mining_hold_changed",
		func(active: bool) -> void:
			mining_events.append(active)
			main.call("_set_mining_active", active)
	)

	var right_touch := InputEventScreenTouch.new()
	right_touch.index = 3
	right_touch.position = Vector2(320.0, 360.0)
	right_touch.pressed = true
	player.call("_handle_screen_touch", right_touch)
	if mining_events.size() != 1 or not mining_events[0]:
		push_error("Touching the world did not activate mining.")
		quit(1)
		return
	if aim_change_events.size() != 1:
		push_error("Touch-down did not immediately refresh the voxel selection.")
		quit(1)
		return
	if not bool(player.call("has_mining_touch")):
		push_error("The player did not retain the active mining touch position.")
		quit(1)
		return
	var initial_aim_position: Vector2 = main.call("_get_current_aim_screen_position")
	if initial_aim_position != right_touch.position:
		push_error("The selected voxel ray did not originate at the finger touch position.")
		quit(1)
		return
	var center_ray: Dictionary = main.call(
		"_get_selection_ray",
		main.get_viewport().get_visible_rect().size * 0.5
	)
	var touch_ray: Dictionary = main.call("_get_selection_ray", initial_aim_position)
	var center_direction: Vector3 = center_ray["direction"]
	var touch_direction: Vector3 = touch_ray["direction"]
	if center_direction.is_equal_approx(touch_direction):
		push_error("Touch selection still uses the camera-center ray.")
		quit(1)
		return

	var right_drag := InputEventScreenDrag.new()
	right_drag.index = 3
	right_drag.position = Vector2(380.0, 330.0)
	right_drag.screen_relative = Vector2(60.0, -30.0)
	player.call("_handle_screen_drag", right_drag)
	if mining_events.size() != 1:
		push_error("Camera dragging released the mining hold; contact should remain active.")
		quit(1)
		return
	if aim_change_events.size() != 2:
		push_error("Camera dragging did not immediately refresh the voxel selection.")
		quit(1)
		return
	var dragged_aim_position: Vector2 = main.call("_get_current_aim_screen_position")
	if dragged_aim_position != right_drag.position:
		push_error("Dragging did not move the selected voxel position with the finger.")
		quit(1)
		return

	var right_release := InputEventScreenTouch.new()
	right_release.index = 3
	right_release.position = right_touch.position
	right_release.pressed = false
	player.call("_handle_screen_touch", right_release)
	if mining_events.size() != 2 or mining_events[1]:
		push_error("Releasing the mining touch did not end the mining hold.")
		quit(1)
		return
	if aim_change_events.size() != 3:
		push_error("Touch release did not clear the active voxel selection immediately.")
		quit(1)
		return
	if bool(player.call("has_mining_touch")):
		push_error("The mining touch position remained active after releasing the finger.")
		quit(1)
		return

	player.call("set_benchmark_locked", true)
	var blocked_touch := InputEventScreenTouch.new()
	blocked_touch.index = 4
	blocked_touch.position = Vector2(440.0, 360.0)
	blocked_touch.pressed = true
	player.call("_unhandled_input", blocked_touch)
	if mining_events.size() != 2:
		push_error("The benchmark lock allowed world touch input to start mining.")
		quit(1)
		return
	player.call("set_benchmark_locked", false)

	var released_block := Vector3i(12, -1, 10)
	main.call("_apply_mining_effort", released_block, 1, 0.8, 20000)
	main.call("_set_mining_active", true)
	main.call("_set_mining_active", false)
	var after_release: Dictionary = main.call(
		"_apply_mining_effort", released_block, 1, 0.2, 24000
	)
	if not is_equal_approx(float(after_release.get("elapsed", 0.0)), 1.0):
		push_error("Releasing the mining contact deleted the stored progress before five seconds.")
		quit(1)
		return

	var block_a := Vector3i(10, -1, 10)
	var block_b := Vector3i(11, -1, 10)
	var first_effort: Dictionary = main.call("_apply_mining_effort", block_a, 1, 0.6, 1000)
	main.call("_apply_mining_effort", block_b, 1, 0.25, 2000)
	var resumed_effort: Dictionary = main.call("_apply_mining_effort", block_a, 1, 0.7, 4000)
	if not is_equal_approx(float(resumed_effort.get("elapsed", 0.0)), 1.3):
		push_error("Returning to a voxel within five seconds did not resume its mining progress.")
		quit(1)
		return
	if bool(resumed_effort.get("completed", true)):
		push_error("The stone voxel completed too early after resuming progress.")
		quit(1)
		return

	var completed_effort: Dictionary = main.call("_apply_mining_effort", block_a, 1, 0.3, 5200)
	if not bool(completed_effort.get("completed", false)):
		push_error("Mining did not complete after cumulative work reached the stone threshold.")
		quit(1)
		return

	var expired_first: Dictionary = main.call("_apply_mining_effort", block_a, 1, 0.4, 10000)
	var expired_second: Dictionary = main.call("_apply_mining_effort", block_a, 1, 0.3, 15001)
	if not is_equal_approx(float(expired_second.get("elapsed", 0.0)), 0.3):
		push_error("Mining progress was not reset after more than five seconds of inactivity.")
		quit(1)
		return

	main.call("_set_block_outline_enabled", false)
	var outline_disabled_report: Dictionary = main.call("_build_debug_report")
	if bool(outline_disabled_report.get("game", {}).get("selection_outline_enabled", true)):
		push_error("The block selection outline toggle could not be disabled.")
		quit(1)
		return
	main.call("_set_block_outline_enabled", true)

	main.call("_on_resolution_scale_selected", 1)
	if not is_equal_approx(float(main.get_viewport().scaling_3d_scale), 0.85):
		push_error("The 3D resolution scaling debug option did not apply 85 percent.")
		quit(1)
		return
	var scale_report: Dictionary = main.call("_build_debug_report")
	if not is_equal_approx(float(scale_report.get("debug_settings", {}).get("resolution_3d_scale", 1.0)), 0.85):
		push_error("The debug report did not record the active 3D resolution scale.")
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
