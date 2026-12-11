extends SceneTree
## Headless regression test for the provisional menu and customizable touch controls.

func _initialize() -> void:
	call_deferred("_run_test")


func _run_test() -> void:
	# The UI regression test must use a predictable locale regardless of the runner's OS language.
	TranslationServer.set_locale("es")
	var language_config := ConfigFile.new()
	language_config.set_value("language", "preferred_language", "es-419")
	var language_save_error: Error = language_config.save("user://deepstar_settings.cfg")
	if language_save_error != OK:
		_fail("Could not prepare Spanish language preference for the UI test.")
		return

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

	var menu_footer: HBoxContainer = main.get("_menu_footer") as HBoxContainer
	var menu_content: VBoxContainer = main.get("_menu_content") as VBoxContainer
	if menu_footer == null or menu_footer.get_child_count() != 1:
		_fail("The main menu must place its exit action in a fixed footer.")
		return
	if not (menu_footer.get_child(0) as Button).text.contains("SALIR DEL PROTOTIPO"):
		_fail("The main menu exit action is not in the fixed footer.")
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
	if str(ProjectSettings.get_setting("display/window/stretch/mode", "disabled")) != "canvas_items":
		_fail("The project must preserve crisp canvas-item UI scaling.")
		return
	if str(ProjectSettings.get_setting("display/window/stretch/aspect", "keep")) != "expand":
		_fail("Landscape mobile builds must expand to wider aspect ratios instead of pillarboxing.")
		return

	var hud_root: Control = main.get("_hud_root") as Control
	var original_hud_size: Vector2 = hud_root.size
	for simulated_viewport in [Vector2(1280.0, 720.0), Vector2(1600.0, 720.0)]:
		hud_root.size = simulated_viewport
		main.call("_layout_hud")
		main.call("_build_menu_page", "controls")
		var joystick_control: Control = main.get("_joystick") as Control
		var jump_control: Control = main.get("_jump_button") as Control
		for control in [joystick_control, jump_control]:
			if control.position.x < 0.0 or control.position.y < 0.0:
				_fail("A mobile control moved outside the viewport at " + str(simulated_viewport) + ".")
				return
			if control.position.x + control.size.x > simulated_viewport.x or control.position.y + control.size.y > simulated_viewport.y:
				_fail("A mobile control was clipped at " + str(simulated_viewport) + ".")
				return
		var menu_root: Control = main.get("_menu_root") as Control
		var menu_panel: Control = main.get("_menu_panel") as Control
		if menu_root.size.distance_to(simulated_viewport) > 1.0:
			_fail("The main menu did not adapt to the expanded viewport.")
			return
		if menu_panel.position.x < 0.0 or menu_panel.position.y < 0.0 or menu_panel.position.x + menu_panel.size.x > simulated_viewport.x or menu_panel.position.y + menu_panel.size.y > simulated_viewport.y:
			_fail("The controls menu was clipped at " + str(simulated_viewport) + ".")
			return
	hud_root.size = original_hud_size
	main.call("_layout_hud")


	main.call("_build_menu_page", "settings")
	await process_frame
	menu_content = main.get("_menu_content") as VBoxContainer
	var language_options: Array[Node] = menu_content.find_children("*", "OptionButton", true, false)
	if language_options.size() != 1:
		_fail("Settings must expose one language selector.")
		return
	var language_selector := language_options[0] as OptionButton
	if language_selector.item_count != 3 or language_selector.selected != 1:
		_fail("Language selector must offer Automatic, Spanish (Latin America) and English, with Spanish selected.")
		return
	language_selector.select(2)
	main.call("_on_language_selected", 2)
	await process_frame
	if TranslationServer.get_locale() != "en":
		_fail("Selecting English did not switch the project's locale to English.")
		return
	menu_content = main.get("_menu_content") as VBoxContainer
	var english_buttons := menu_content.find_children("*", "Button", true, false)
	var found_english_controls: bool = false
	for item in english_buttons:
		if (item as Button).text == "TOUCH CONTROLS":
			found_english_controls = true
	if not found_english_controls:
		_fail("Settings menu did not rebuild with English text after changing language.")
		return
	language_options = menu_content.find_children("*", "OptionButton", true, false)
	if language_options.size() != 1:
		_fail("Language selector disappeared after switching to English.")
		return
	(language_options[0] as OptionButton).select(1)
	main.call("_on_language_selected", 1)
	await process_frame
	if TranslationServer.get_locale() != "es":
		_fail("Selecting Spanish did not restore the project's Spanish locale.")
		return
	var saved_language := ConfigFile.new()
	if saved_language.load("user://deepstar_settings.cfg") != OK or str(saved_language.get_value("language", "preferred_language", "")) != "es-419":
		_fail("The manually selected Spanish language preference was not persisted.")
		return
	menu_footer = main.get("_menu_footer") as HBoxContainer
	if menu_footer.get_child_count() != 1 or not (menu_footer.get_child(0) as Button).text.contains("VOLVER AL MENÚ PRINCIPAL"):
		_fail("The settings page main-menu action must stay in its fixed footer.")
		return
	main.call("_build_menu_page", "graphics")
	await process_frame
	if menu_footer.get_child_count() != 1 or not (menu_footer.get_child(0) as Button).text.contains("VOLVER A AJUSTES"):
		_fail("The graphics page back action must stay in its fixed footer.")
		return
	main.call("_build_menu_page", "controls")
	await process_frame
	if menu_footer.get_child_count() != 2:
		_fail("The controls page must keep reset and back actions in a fixed footer.")
		return
	if not (menu_footer.get_child(0) as Button).text.contains("RESTABLECER CONTROLES"):
		_fail("The controls reset action is not in the fixed footer.")
		return
	if not (menu_footer.get_child(1) as Button).text.contains("VOLVER A AJUSTES"):
		_fail("The controls back action is not in the fixed footer.")
		return
	var menu_scroll: ScrollContainer = main.get("_menu_scroll") as ScrollContainer
	var footer_position_before_scroll: Vector2 = menu_footer.get_global_rect().position
	menu_scroll.scroll_vertical = 10000
	await process_frame
	if menu_footer.get_global_rect().position.distance_to(footer_position_before_scroll) > 1.0:
		_fail("Scrolling menu content must not move the fixed footer actions.")
		return
	menu_content = main.get("_menu_content") as VBoxContainer
	var sliders: Array[Node] = menu_content.find_children("*", "HSlider", true, false)
	if sliders.size() != 3:
		_fail("The controls page must expose joystick size, jump size and camera sensitivity sliders.")
		return

	main.call("_on_joystick_size_changed", 208.0)
	main.call("_on_jump_button_size_changed", 176.0)
	main.call("_on_look_sensitivity_changed", 0.00325)
	main.call("_save_debug_preferences")
	var config := ConfigFile.new()
	if config.load("user://deepstar_settings.cfg") != OK:
		_fail("The customized controls preferences were not saved.")
		return
	if not is_equal_approx(float(config.get_value("controls", "joystick_size", -1.0)), 208.0):
		_fail("The customized joystick size was not persisted.")
		return
	if not is_equal_approx(float(config.get_value("controls", "jump_button_size", -1.0)), 176.0):
		_fail("The customized jump-button size was not persisted.")
		return
	if not is_equal_approx(float(config.get_value("controls", "look_sensitivity", -1.0)), 0.00325):
		_fail("The camera sensitivity was not persisted.")
		return
	main.set("_joystick_size", 188.0)
	main.set("_jump_button_size", 144.0)
	main.set("_look_sensitivity", 0.0025)
	main.call("_load_debug_preferences")
	if not is_equal_approx(float(main.get("_joystick_size")), 208.0) or not is_equal_approx(float(main.get("_jump_button_size")), 176.0):
		_fail("Saved control sizes were not restored when preferences were reloaded.")
		return
	if not is_equal_approx(float(main.get("_look_sensitivity")), 0.00325):
		_fail("Saved camera sensitivity was not restored when preferences were reloaded.")
		return
	var player: Node = main.get("_player") as Node
	if not is_equal_approx(float(player.get("_look_sensitivity")), 0.00325):
		_fail("The player camera did not receive the restored look sensitivity.")
		return

	main.call("_begin_controls_layout_editing")
	await process_frame
	if not bool(main.get("_controls_layout_editing")):
		_fail("The control-position editing mode did not activate.")
		return
	menu_scroll = main.get("_menu_scroll") as ScrollContainer
	if menu_scroll.visible:
		_fail("The control editor should not need scrolling to reach its finish action.")
		return
	menu_footer = main.get("_menu_footer") as HBoxContainer
	if menu_footer.get_child_count() != 1:
		_fail("The control editor must expose one fixed finish action.")
		return
	var finish_action: Button = menu_footer.get_child(0) as Button
	if not finish_action.text.contains("TERMINAR Y GUARDAR") or finish_action.size.y < 52.0:
		_fail("The editor finish action must be visible and large enough in the fixed footer.")
		return
	var panel_rect: Rect2 = (main.get("_menu_panel") as Control).get_global_rect()
	var finish_rect: Rect2 = finish_action.get_global_rect()
	if finish_rect.position.y < panel_rect.position.y or finish_rect.end.y > panel_rect.end.y + 1.0:
		_fail("The editor finish action is outside the visible menu panel.")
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
	var jump_handle: Control = main.get("_jump_layout_handle") as Control
	var jump_start_position: Vector2 = jump_button.position
	var jump_drag_state: Dictionary = {"touch_index": -1, "mouse_active": false}
	var jump_touch_down := InputEventScreenTouch.new()
	jump_touch_down.index = 8
	jump_touch_down.pressed = true
	jump_touch_down.position = jump_handle.position + Vector2(30.0, 30.0)
	main.call("_handle_layout_drag_event", jump_touch_down, jump_button, jump_handle, jump_drag_state)
	var jump_touch_drag := InputEventScreenDrag.new()
	jump_touch_drag.index = 8
	jump_touch_drag.relative = Vector2(-26.0, -18.0)
	main.call("_handle_layout_drag_event", jump_touch_drag, jump_button, jump_handle, jump_drag_state)
	var jump_touch_up := InputEventScreenTouch.new()
	jump_touch_up.index = 8
	jump_touch_up.pressed = false
	main.call("_handle_layout_drag_event", jump_touch_up, jump_button, jump_handle, jump_drag_state)
	if jump_button.position.distance_to(jump_start_position) < 10.0:
		_fail("Dragging the jump button handle did not move the control.")
		return
	if not jump_button.position.is_equal_approx(jump_handle.position):
		_fail("The visual drag handle did not follow the jump button.")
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
	var saved_jump_ratio: Vector2 = config.get_value("controls", "jump_center_ratio", Vector2.ZERO)
	var saved_jump_center: Vector2 = saved_jump_ratio * (main.get("_hud_root") as Control).size
	var actual_jump_center: Vector2 = jump_button.position + jump_button.size * 0.5
	if saved_jump_center.distance_to(actual_jump_center) > 2.0:
		_fail("The moved jump-button position was not persisted.")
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
	print("Deepstar Foundry UI tests passed: startup menu, fixed menu footers, always-visible editor finish action, pause/resume, square jump, expandable landscape layout, 16:9/20:9 bounds, control sizes, camera sensitivity, joystick/jump dragging and settings persistence.")
	quit(0)


func _fail(message: String) -> void:
	push_error("Deepstar Foundry UI regression test failed: " + message)
	quit(1)
