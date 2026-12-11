extends SceneTree
## Headless regression test for the provisional menu and customizable touch controls.

func _initialize() -> void:
	call_deferred("_run_test")


func _run_test() -> void:
	var packed_scene: PackedScene = load("res://scenes/main.tscn") as PackedScene
	if packed_scene == null:
		_fail("Could not load the main scene for the UI test.")
		return
	var main: Node = packed_scene.instantiate()
	if main == null:
		_fail("Could not instantiate the main scene for the UI test.")
		return
	root.add_child(main)
	await process_frame
	await process_frame
	await process_frame

	var menu_layer: CanvasLayer = main.get("_menu_layer") as CanvasLayer
	if menu_layer == null or not menu_layer.visible:
		_fail("The provisional main menu did not open on startup.")
		return
	if not bool(main.get("_menu_visible")) or not paused:
		_fail("The initial menu must pause the world while remaining visible.")
		return

	var menu_button: Button = main.get("_menu_button") as Button
	if menu_button == null:
		_fail("The gameplay HUD is missing its pause/menu button.")
		return
	var jump_button: Button = main.get("_jump_button") as Button
	if jump_button == null:
		_fail("The square jump button was not created.")
		return
	if absf(jump_button.size.x - jump_button.size.y) > 0.5:
		_fail("The jump button is not square: " + str(jump_button.size))
		return
	if jump_button.size.x < 120.0:
		_fail("The jump button is smaller than the minimum comfortable target.")
		return
	if not jump_button.text.contains("\n"):
		_fail("The jump button icon and label must be displayed on separate lines.")
		return

	main.call("_build_menu_page", "controls")
	var menu_content: VBoxContainer = main.get("_menu_content") as VBoxContainer
	var sliders: Array[Node] = menu_content.find_children("*", "HSlider", true, false)
	if sliders.size() != 3:
		_fail("The controls page must expose joystick size, jump size and camera sensitivity sliders.")
		return

	main.call("_on_jump_button_size_changed", 176.0)
	main.call("_save_debug_preferences")
	var config := ConfigFile.new()
	if config.load("user://deepstar_settings.cfg") != OK:
		_fail("The customized controls preferences were not saved.")
		return
	if not is_equal_approx(float(config.get_value("controls", "jump_button_size", -1.0)), 176.0):
		_fail("The customized jump-button size was not persisted.")
		return

	main.call("_begin_controls_layout_editing")
	if not bool(main.get("_controls_layout_editing")):
		_fail("The control-position editing mode did not activate.")
		return
	var joystick: Control = main.get("_joystick") as Control
	var joystick_handle: Control = main.get("_joystick_layout_handle") as Control
	if joystick == null or joystick_handle == null:
		_fail("The joystick drag handle was not created.")
		return
	var start_position: Vector2 = joystick.position
	var drag_state: Dictionary = {"touch_index": -1, "mouse_active": false}
	var touch_down := InputEventScreenTouch.new()
	touch_down.index = 7
	touch_down.pressed = true
	touch_down.position = joystick_handle.position + Vector2(30.0, 30.0)
	main.call("_handle_layout_drag_event", touch_down, joystick, joystick_handle, drag_state)
	var touch_drag := InputEventScreenDrag.new()
	touch_drag.index = 7
	touch_drag.relative = Vector2(28.0, 18.0)
	main.call("_handle_layout_drag_event", touch_drag, joystick, joystick_handle, drag_state)
	var touch_up := InputEventScreenTouch.new()
	touch_up.index = 7
	touch_up.pressed = false
	main.call("_handle_layout_drag_event", touch_up, joystick, joystick_handle, drag_state)
	if joystick.position.distance_to(start_position) < 10.0:
		_fail("Dragging the joystick handle did not move the control.")
		return
	if not joystick.position.is_equal_approx(joystick_handle.position):
		_fail("The visual drag handle did not follow the joystick.")
		return

	main.call("_finish_controls_layout_editing")
	if bool(main.get("_controls_layout_editing")):
		_fail("Finishing control editing did not close layout-edit mode.")
		return
	config = ConfigFile.new()
	if config.load("user://deepstar_settings.cfg") != OK:
		_fail("The edited joystick position was not saved.")
		return
	var saved_joystick_ratio: Vector2 = config.get_value(
		"controls", "joystick_center_ratio", Vector2.ZERO
	)
	var saved_joystick_center: Vector2 = saved_joystick_ratio * (main.get("_hud_root") as Control).size
	var actual_joystick_center: Vector2 = joystick.position + joystick.size * 0.5
	if saved_joystick_center.distance_to(actual_joystick_center) > 2.0:
		_fail("The moved joystick position was not persisted.")
		return

	main.call("_reset_controls_layout")
	jump_button = main.get("_jump_button") as Button
	if not is_equal_approx(jump_button.size.x, 144.0) or not is_equal_approx(jump_button.size.y, 144.0):
		_fail("Reset controls did not restore the default square jump-button size.")
		return

	main.call("_resume_game")
	if paused or bool(main.get("_menu_visible")) or menu_layer.visible:
		_fail("The resume action did not hide the menu and unpause the world.")
		return
	main.call("_show_main_menu")
	if not paused or not menu_layer.visible:
		_fail("The gameplay pause action did not reopen the menu.")
		return
	main.call("_resume_game")
	main.queue_free()
	print("Deepstar Foundry UI tests passed: startup menu, pause/resume, square jump target, control sliders, touch dragging and settings persistence.")
	quit(0)


func _fail(message: String) -> void:
	push_error("Deepstar Foundry UI regression test failed: " + message)
	quit(1)
