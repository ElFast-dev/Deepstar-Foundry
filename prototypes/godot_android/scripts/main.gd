extends Node3D
## Android voxel prototype: visible touch controls, timed mining and diagnostics.

const PLAYER_SCENE: PackedScene = preload("res://scenes/player.tscn")
const VIEW_DISTANCE: int = 32
const AUTOSAVE_INTERVAL: float = 20.0
const EXCAVATION_RANGE: float = 7.0
const MINING_PROFILES: Dictionary = {
	1: {
		"name": "Piedra",
		"seconds": 1.6,
		"hardness": 1.6,
		"required_tool": "manual",
		"drop_profile": "stone"
	},
	2: {
		"name": "Tierra",
		"seconds": 0.55,
		"hardness": 0.55,
		"required_tool": "manual",
		"drop_profile": "dirt"
	},
	3: {
		"name": "Grava",
		"seconds": 0.9,
		"hardness": 0.9,
		"required_tool": "manual",
		"drop_profile": "gravel"
	},
	4: {
		"name": "Mena de carbón",
		"seconds": 2.0,
		"hardness": 2.0,
		"required_tool": "manual",
		"drop_profile": "coal"
	},
	5: {
		"name": "Mena de cobre",
		"seconds": 2.2,
		"hardness": 2.2,
		"required_tool": "manual",
		"drop_profile": "copper_ore"
	},
	6: {
		"name": "Mena de hierro",
		"seconds": 2.6,
		"hardness": 2.6,
		"required_tool": "manual",
		"drop_profile": "iron_ore"
	}
}

var _terrain: Node3D
var _player: CharacterBody3D
var _camera: Camera3D
var _status_label: Label
var _mining_label: Label
var _mining_progress: ProgressBar
var _fps_label: Label
var _look_hint: Label
var _hud_root: Control
var _debug_panel: PanelContainer
var _debug_info_label: Label
var _debug_status_label: Label
var _joystick: Control
var _mining_button: Button
var _jump_button: Button
var _is_exiting: bool = false

var _mining_active: bool = false
var _mining_elapsed: float = 0.0
var _mining_required_seconds: float = 0.0
var _mining_refresh_clock: float = 0.0
var _mining_position: Vector3i = Vector3i.ZERO
var _mining_voxel_id: int = -1
var _mining_profile_name: String = ""
var _debug_recording: bool = true
var _show_performance_hud: bool = false
var _debug_events: Array[String] = []
var _session_started_msec: int = 0
var _ui_refresh_clock: float = 0.0


func _ready() -> void:
	_session_started_msec = Time.get_ticks_msec()
	_record_debug_event("Inicio de sesión del prototipo.")
	_create_environment()
	if not _create_voxel_terrain():
		push_error("Prototype stopped: VoxelTerrain could not be initialized.")
		get_tree().quit(1)
		return
	_create_player()
	_create_hud()
	_start_autosave_timer()
	_record_debug_event("Mundo voxel y personaje inicializados.")
	print("Deepstar Foundry: prototype world and player initialized.")
	print("Deepstar Foundry: visible touch controls and diagnostics initialized.")


func _process(delta: float) -> void:
	if _mining_active:
		_update_mining(delta)

	_ui_refresh_clock -= delta
	if _ui_refresh_clock <= 0.0:
		_ui_refresh_clock = 0.25
		_update_performance_hud()
		if _debug_panel != null and _debug_panel.visible:
			_refresh_debug_panel()


func _create_environment() -> void:
	var world_environment := WorldEnvironment.new()
	var environment := Environment.new()
	environment.background_mode = Environment.BG_SKY

	var sky := Sky.new()
	var sky_material := ProceduralSkyMaterial.new()
	sky_material.sky_top_color = Color(0.18, 0.36, 0.62)
	sky_material.sky_horizon_color = Color(0.66, 0.76, 0.84)
	sky_material.ground_bottom_color = Color(0.12, 0.13, 0.15)
	sky_material.ground_horizon_color = Color(0.48, 0.50, 0.52)
	sky.sky_material = sky_material

	environment.sky = sky
	environment.ambient_light_source = Environment.AMBIENT_SOURCE_SKY
	environment.tonemap_mode = Environment.TONE_MAPPER_FILMIC
	world_environment.environment = environment
	add_child(world_environment)

	var sun := DirectionalLight3D.new()
	sun.name = "Sun"
	sun.rotation_degrees = Vector3(-48.0, 32.0, 0.0)
	sun.light_energy = 1.0
	sun.shadow_enabled = false
	add_child(sun)


func _instantiate_voxel_class(class_id: String) -> Object:
	if not ClassDB.class_exists(class_id):
		push_error("Voxel Tools class is not registered: " + class_id)
		return null

	var instance: Object = ClassDB.instantiate(class_id)
	if instance == null:
		push_error("Could not instantiate Voxel Tools class: " + class_id)
	return instance


func _create_voxel_terrain() -> bool:
	_terrain = _instantiate_voxel_class("VoxelTerrain") as Node3D
	if _terrain == null:
		return false

	_terrain.name = "VoxelTerrain"
	_terrain.set("mesh_block_size", 16)
	_terrain.set("max_view_distance", VIEW_DISTANCE)
	_terrain.set("generate_collisions", true)
	_terrain.set("use_gpu_generation", false)

	var library := _instantiate_voxel_class("VoxelBlockyLibrary") as Resource
	var air_model := _instantiate_voxel_class("VoxelBlockyModelEmpty") as Resource
	var ground_model := _instantiate_voxel_class("VoxelBlockyModelCube") as Resource
	if library == null or air_model == null or ground_model == null:
		return false

	library.call("add_model", air_model)
	ground_model.set("color", Color(0.46, 0.49, 0.51, 1.0))
	ground_model.set("collision_aabbs", [AABB(Vector3.ZERO, Vector3.ONE)])
	library.call("add_model", ground_model)
	library.call("bake")

	var mesher := _instantiate_voxel_class("VoxelMesherBlocky") as Resource
	if mesher == null:
		return false
	mesher.set("library", library)
	_terrain.set("mesher", mesher)

	var generator := _instantiate_voxel_class("VoxelGeneratorFlat") as Resource
	if generator == null:
		return false
	var type_channel: int = ClassDB.class_get_integer_constant("VoxelBuffer", "CHANNEL_TYPE")
	generator.set("channel", type_channel)
	generator.set("height", 0.0)
	generator.set("voxel_type", 1)
	_terrain.set("generator", generator)

	var stream := _instantiate_voxel_class("VoxelStreamSQLite") as Resource
	if stream == null:
		return false
	stream.set("database_path", "user://deepstar_prototype_world.sqlite")
	_terrain.set("stream", stream)

	var terrain_material := StandardMaterial3D.new()
	terrain_material.vertex_color_use_as_albedo = true
	terrain_material.roughness = 0.95
	_terrain.set("material_override", terrain_material)

	add_child(_terrain)
	return true


func _create_player() -> void:
	_player = PLAYER_SCENE.instantiate() as CharacterBody3D
	_player.name = "Player"
	_player.position = Vector3(0.0, 8.0, 0.0)
	_player.connect("mining_hold_changed", Callable(self, "_set_mining_active"))
	add_child(_player)
	_camera = _player.get_node("Camera3D") as Camera3D

	var viewer := _instantiate_voxel_class("VoxelViewer") as Node3D
	if viewer == null:
		push_error("Could not create VoxelViewer.")
		get_tree().quit(1)
		return

	viewer.name = "VoxelViewer"
	viewer.set("view_distance", VIEW_DISTANCE)
	viewer.set("requires_visuals", true)
	viewer.set("requires_collisions", true)
	_camera.add_child(viewer)


func _create_hud() -> void:
	var canvas := CanvasLayer.new()
	canvas.name = "PrototypeHUD"
	canvas.layer = 10
	add_child(canvas)

	_hud_root = Control.new()
	_hud_root.name = "HUDRoot"
	_hud_root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_hud_root.mouse_filter = Control.MOUSE_FILTER_IGNORE
	canvas.add_child(_hud_root)

	_status_label = Label.new()
	_status_label.position = Vector2(18.0, 14.0)
	_status_label.text = "DEEPSTAR FOUNDRY  |  PROTOTIPO ANDROID"
	_status_label.add_theme_font_size_override("font_size", 17)
	_status_label.add_theme_color_override("font_color", Color(1.0, 1.0, 1.0))
	_status_label.add_theme_color_override("font_shadow_color", Color(0.0, 0.0, 0.0, 0.95))
	_status_label.add_theme_constant_override("shadow_offset_x", 1)
	_status_label.add_theme_constant_override("shadow_offset_y", 1)
	_hud_root.add_child(_status_label)

	_mining_label = Label.new()
	_mining_label.text = "Apunta a un bloque y mantén MINAR"
	_mining_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_mining_label.add_theme_color_override("font_color", Color(1.0, 1.0, 1.0))
	_mining_label.add_theme_color_override("font_shadow_color", Color(0.0, 0.0, 0.0, 0.95))
	_mining_label.add_theme_constant_override("shadow_offset_x", 1)
	_mining_label.add_theme_constant_override("shadow_offset_y", 1)
	_hud_root.add_child(_mining_label)

	_mining_progress = ProgressBar.new()
	_mining_progress.min_value = 0.0
	_mining_progress.max_value = 100.0
	_mining_progress.value = 0.0
	_mining_progress.show_percentage = true
	_hud_root.add_child(_mining_progress)

	_fps_label = Label.new()
	_fps_label.position = Vector2(18.0, 42.0)
	_fps_label.add_theme_font_size_override("font_size", 14)
	_fps_label.add_theme_color_override("font_color", Color(0.75, 0.95, 0.75))
	_fps_label.add_theme_color_override("font_shadow_color", Color(0.0, 0.0, 0.0, 0.95))
	_fps_label.visible = false
	_hud_root.add_child(_fps_label)

	_look_hint = Label.new()
	_look_hint.text = "DESLIZA PARA MIRAR · MANTÉN PARA MINAR"
	_look_hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_look_hint.add_theme_font_size_override("font_size", 12)
	_look_hint.add_theme_color_override("font_color", Color(1.0, 1.0, 1.0, 0.82))
	_look_hint.add_theme_color_override("font_shadow_color", Color(0.0, 0.0, 0.0, 0.95))
	_look_hint.add_theme_constant_override("shadow_offset_x", 1)
	_look_hint.add_theme_constant_override("shadow_offset_y", 1)
	_look_hint.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_look_hint.visible = OS.has_feature("mobile")
	_hud_root.add_child(_look_hint)

	_create_mobile_controls()
	_create_debug_panel()
	_hud_root.resized.connect(_layout_hud)
	call_deferred("_layout_hud")
	_update_status_message(
		"Joystick izquierdo: mover. Derecha: desliza para mirar o mantén para minar."
		if OS.has_feature("mobile")
		else "WASD: mover  |  Ratón: mirar  |  Mantén clic izquierdo: excavar  |  ESC: liberar ratón"
	)


func _create_mobile_controls() -> void:
	var is_mobile: bool = OS.has_feature("mobile")

	var joystick_script: Script = load("res://scripts/virtual_joystick.gd") as Script
	_joystick = joystick_script.new() as Control
	_joystick.name = "VisibleMovementJoystick"
	_joystick.visible = is_mobile
	_joystick.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_LEFT)
	_joystick.offset_left = 24.0
	_joystick.offset_top = -212.0
	_joystick.offset_right = 212.0
	_joystick.offset_bottom = -24.0
	_hud_root.add_child(_joystick)
	_joystick.connect(
		"direction_changed",
		Callable(_player, "set_mobile_move_vector")
	)

	var movement_caption := Label.new()
	movement_caption.text = "MOVER"
	movement_caption.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	movement_caption.add_theme_font_size_override("font_size", 13)
	movement_caption.add_theme_color_override("font_color", Color(1.0, 1.0, 1.0))
	movement_caption.add_theme_color_override("font_shadow_color", Color(0.0, 0.0, 0.0, 0.9))
	movement_caption.add_theme_constant_override("shadow_offset_x", 1)
	movement_caption.add_theme_constant_override("shadow_offset_y", 1)
	movement_caption.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_LEFT)
	movement_caption.offset_left = 24.0
	movement_caption.offset_top = -242.0
	movement_caption.offset_right = 212.0
	movement_caption.offset_bottom = -218.0
	movement_caption.visible = is_mobile
	_hud_root.add_child(movement_caption)

	_mining_button = _make_hud_button("MINAR\nMANTENER", Vector2(158.0, 76.0), Color(0.56, 0.22, 0.12))
	_mining_button.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_RIGHT)
	_mining_button.offset_left = -184.0
	_mining_button.offset_top = -100.0
	_mining_button.offset_right = -24.0
	_mining_button.offset_bottom = -24.0
	_mining_button.visible = is_mobile
	_mining_button.button_down.connect(_set_mining_active.bind(true))
	_mining_button.button_up.connect(_set_mining_active.bind(false))
	_hud_root.add_child(_mining_button)

	_jump_button = _make_hud_button("SALTAR", Vector2(112.0, 66.0), Color(0.12, 0.34, 0.50))
	_jump_button.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_RIGHT)
	_jump_button.offset_left = -136.0
	_jump_button.offset_top = -180.0
	_jump_button.offset_right = -24.0
	_jump_button.offset_bottom = -114.0
	_jump_button.visible = is_mobile
	_jump_button.pressed.connect(Callable(_player, "request_jump"))
	_hud_root.add_child(_jump_button)


func _make_hud_button(label_text: String, minimum_size: Vector2, color: Color) -> Button:
	var button := Button.new()
	button.text = label_text
	button.custom_minimum_size = minimum_size
	button.add_theme_font_size_override("font_size", 18)
	button.add_theme_color_override("font_color", Color.WHITE)
	button.add_theme_color_override("font_pressed_color", Color.WHITE)
	button.focus_mode = Control.FOCUS_NONE
	button.mouse_filter = Control.MOUSE_FILTER_STOP

	var normal_style := StyleBoxFlat.new()
	normal_style.bg_color = Color(color.r, color.g, color.b, 0.88)
	normal_style.border_color = Color(0.84, 0.92, 1.0, 0.88)
	normal_style.set_border_width_all(2)
	normal_style.set_corner_radius_all(16)
	normal_style.content_margin_left = 8.0
	normal_style.content_margin_right = 8.0
	normal_style.content_margin_top = 6.0
	normal_style.content_margin_bottom = 6.0

	var pressed_style := normal_style.duplicate() as StyleBoxFlat
	pressed_style.bg_color = Color(minf(color.r + 0.18, 1.0), minf(color.g + 0.18, 1.0), minf(color.b + 0.18, 1.0), 0.98)
	button.add_theme_stylebox_override("normal", normal_style)
	button.add_theme_stylebox_override("hover", normal_style)
	button.add_theme_stylebox_override("focus", normal_style)
	button.add_theme_stylebox_override("pressed", pressed_style)
	return button


func _create_debug_panel() -> void:
	var debug_button := _make_hud_button("DBG", Vector2(82.0, 48.0), Color(0.13, 0.20, 0.30))
	debug_button.set_anchors_and_offsets_preset(Control.PRESET_TOP_RIGHT)
	debug_button.offset_left = -100.0
	debug_button.offset_top = 16.0
	debug_button.offset_right = -18.0
	debug_button.offset_bottom = 64.0
	debug_button.add_theme_font_size_override("font_size", 16)
	debug_button.pressed.connect(_toggle_debug_panel)
	_hud_root.add_child(debug_button)

	_debug_panel = PanelContainer.new()
	_debug_panel.name = "DebugDiagnosticsPanel"
	_debug_panel.position = Vector2(16.0, 76.0)
	_debug_panel.visible = false
	var panel_style := StyleBoxFlat.new()
	panel_style.bg_color = Color(0.025, 0.045, 0.07, 0.96)
	panel_style.border_color = Color(0.50, 0.66, 0.80, 0.95)
	panel_style.set_border_width_all(2)
	panel_style.set_corner_radius_all(12)
	panel_style.content_margin_left = 12.0
	panel_style.content_margin_right = 12.0
	panel_style.content_margin_top = 10.0
	panel_style.content_margin_bottom = 10.0
	_debug_panel.add_theme_stylebox_override("panel", panel_style)
	_hud_root.add_child(_debug_panel)

	var panel_scroll := ScrollContainer.new()
	panel_scroll.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	panel_scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	_debug_panel.add_child(panel_scroll)

	var panel_column := VBoxContainer.new()
	panel_column.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	panel_column.add_theme_constant_override("separation", 8)
	panel_scroll.add_child(panel_column)

	var title := Label.new()
	title.text = "DEPURACIÓN Y DIAGNÓSTICO"
	title.add_theme_font_size_override("font_size", 18)
	title.add_theme_color_override("font_color", Color(0.88, 0.94, 1.0))
	panel_column.add_child(title)

	_debug_info_label = Label.new()
	_debug_info_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_debug_info_label.add_theme_font_size_override("font_size", 13)
	_debug_info_label.add_theme_color_override("font_color", Color(0.86, 0.91, 0.95))
	_debug_info_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	panel_column.add_child(_debug_info_label)

	var fps_toggle := CheckButton.new()
	fps_toggle.text = "Mostrar FPS y memoria en pantalla"
	fps_toggle.button_pressed = false
	fps_toggle.toggled.connect(_on_performance_hud_toggled)
	panel_column.add_child(fps_toggle)

	var events_toggle := CheckButton.new()
	events_toggle.text = "Registrar historial de eventos"
	events_toggle.button_pressed = true
	events_toggle.toggled.connect(_on_debug_recording_toggled)
	panel_column.add_child(events_toggle)

	var copy_button := _make_hud_button("COPIAR INFORME DEL TELÉFONO", Vector2(0.0, 48.0), Color(0.12, 0.36, 0.28))
	copy_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	copy_button.pressed.connect(_copy_debug_report)
	panel_column.add_child(copy_button)

	var save_button := _make_hud_button("GUARDAR INFORME EN EL JUEGO", Vector2(0.0, 46.0), Color(0.18, 0.28, 0.40))
	save_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	save_button.pressed.connect(_save_debug_report)
	panel_column.add_child(save_button)

	var close_button := _make_hud_button("CERRAR", Vector2(0.0, 42.0), Color(0.27, 0.29, 0.32))
	close_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	close_button.pressed.connect(_toggle_debug_panel)
	panel_column.add_child(close_button)

	_debug_status_label = Label.new()
	_debug_status_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_debug_status_label.add_theme_font_size_override("font_size", 12)
	_debug_status_label.add_theme_color_override("font_color", Color(0.64, 0.86, 0.72))
	panel_column.add_child(_debug_status_label)


func _layout_hud() -> void:
	if _hud_root == null:
		return

	var viewport_size: Vector2 = _hud_root.size
	if _mining_label != null:
		_mining_label.position = Vector2(viewport_size.x * 0.5 - 180.0, viewport_size.y - 82.0)
		_mining_label.size = Vector2(360.0, 24.0)
	if _look_hint != null:
		_look_hint.position = Vector2(viewport_size.x * 0.66, viewport_size.y * 0.50)
		_look_hint.size = Vector2(minf(220.0, viewport_size.x * 0.30), 22.0)
	if _mining_progress != null:
		_mining_progress.position = Vector2(viewport_size.x * 0.5 - 145.0, viewport_size.y - 54.0)
		_mining_progress.size = Vector2(290.0, 18.0)
	if _debug_panel != null:
		_debug_panel.size = Vector2(
			maxf(280.0, minf(460.0, viewport_size.x - 32.0)),
			maxf(280.0, minf(480.0, viewport_size.y - 100.0))
		)


func _toggle_debug_panel() -> void:
	_debug_panel.visible = not _debug_panel.visible
	if _debug_panel.visible:
		_refresh_debug_panel()
		_record_debug_event("Panel de depuración abierto.")


func _on_performance_hud_toggled(enabled: bool) -> void:
	_show_performance_hud = enabled
	_fps_label.visible = enabled


func _on_debug_recording_toggled(enabled: bool) -> void:
	_debug_recording = enabled
	if enabled:
		_record_debug_event("Registro de eventos activado.")
	_update_debug_status("Registro de eventos: " + ("activado" if enabled else "desactivado"))


func _set_mining_active(active: bool) -> void:
	if _mining_active == active:
		return

	_mining_active = active
	if active:
		_mining_refresh_clock = 0.0
		_record_debug_event("Se inició la minería mantenida.")
	else:
		_reset_mining_progress()
		_record_debug_event("Se detuvo la minería.")


func _update_mining(delta: float) -> void:
	_mining_refresh_clock -= delta
	if _mining_refresh_clock <= 0.0:
		_mining_refresh_clock = 0.08
		var target: Dictionary = _get_aimed_voxel()
		if target.is_empty():
			_reset_mining_target()
			_mining_label.text = "Apunta a un bloque dentro del alcance"
			return

		var target_position: Vector3i = target["position"]
		var target_id: int = int(target["id"])
		if target_position != _mining_position or target_id != _mining_voxel_id:
			_mining_position = target_position
			_mining_voxel_id = target_id
			_mining_elapsed = 0.0
			var profile: Dictionary = _get_mining_profile(target_id)
			_mining_profile_name = str(profile.get("name", "Bloque"))
			_mining_required_seconds = maxf(0.1, float(profile.get("seconds", 2.0)))
			_mining_progress.value = 0.0
			_record_debug_event(
				"Objetivo de minería: %s en %s." % [_mining_profile_name, str(_mining_position)]
			)

	_mining_elapsed += delta
	var progress: float = clampf(_mining_elapsed / _mining_required_seconds, 0.0, 1.0)
	_mining_progress.value = progress * 100.0
	_mining_label.text = "%s  |  %.0f%%" % [_mining_profile_name, progress * 100.0]

	if progress >= 1.0:
		_finish_mining_block()


func _get_aimed_voxel() -> Dictionary:
	if _terrain == null or _camera == null:
		return {}

	var voxel_tool: Object = _terrain.call("get_voxel_tool")
	var type_channel: int = ClassDB.class_get_integer_constant("VoxelBuffer", "CHANNEL_TYPE")
	voxel_tool.set("channel", type_channel)

	var ray_origin: Vector3 = _camera.global_position
	var ray_direction: Vector3 = -_camera.global_basis.z
	var hit: Variant = voxel_tool.call("raycast", ray_origin, ray_direction, EXCAVATION_RANGE)
	if hit == null:
		return {}

	var hit_position: Vector3i = hit.get("position")
	var voxel_id: int = int(voxel_tool.call("get_voxel", hit_position))
	if voxel_id <= 0:
		return {}

	return {"position": hit_position, "id": voxel_id}


func _get_mining_profile(voxel_id: int) -> Dictionary:
	if MINING_PROFILES.has(voxel_id):
		return MINING_PROFILES[voxel_id]
	return {
		"name": "Bloque %d" % voxel_id,
		"seconds": 2.0,
		"hardness": 2.0,
		"required_tool": "manual",
		"drop_profile": "unassigned"
	}


func _finish_mining_block() -> void:
	var voxel_tool: Object = _terrain.call("get_voxel_tool")
	var type_channel: int = ClassDB.class_get_integer_constant("VoxelBuffer", "CHANNEL_TYPE")
	voxel_tool.set("channel", type_channel)
	var current_id: int = int(voxel_tool.call("get_voxel", _mining_position))

	if current_id == _mining_voxel_id:
		voxel_tool.call("set_voxel", _mining_position, 0)
		_record_debug_event(
			"Bloque excavado: %s (ID %d) en %s."
			% [_mining_profile_name, _mining_voxel_id, str(_mining_position)]
		)
		_update_status_message("Bloque excavado: " + _mining_profile_name)
		_save_modified_blocks()

	_reset_mining_target()
	_mining_refresh_clock = 0.08


func _reset_mining_target() -> void:
	_mining_position = Vector3i.ZERO
	_mining_voxel_id = -1
	_mining_profile_name = ""
	_mining_required_seconds = 0.0
	_mining_elapsed = 0.0
	_mining_progress.value = 0.0


func _reset_mining_progress() -> void:
	_reset_mining_target()
	_mining_label.text = "Apunta a un bloque y mantén MINAR"


func _update_status_message(message: String) -> void:
	if _status_label != null:
		_status_label.text = message


func _start_autosave_timer() -> void:
	var timer := Timer.new()
	timer.name = "VoxelAutosaveTimer"
	timer.wait_time = AUTOSAVE_INTERVAL
	timer.one_shot = false
	timer.timeout.connect(_save_modified_blocks)
	add_child(timer)
	timer.start()


func _save_modified_blocks() -> void:
	if _terrain != null:
		_terrain.call("save_modified_blocks")


func _update_performance_hud() -> void:
	if not _show_performance_hud or _fps_label == null:
		return

	var fps: float = float(Performance.get_monitor(Performance.TIME_FPS))
	var frame_ms: float = float(Performance.get_monitor(Performance.TIME_PROCESS)) * 1000.0
	var video_memory: float = float(Performance.get_monitor(Performance.RENDER_VIDEO_MEM_USED))
	var app_memory: int = OS.get_static_memory_usage()
	_fps_label.text = "FPS: %.0f  |  Frame: %.1f ms  |  VRAM: %s  |  RAM app: %s" % [
		fps,
		frame_ms,
		_format_bytes(video_memory),
		_format_bytes(float(app_memory))
	]


func _refresh_debug_panel() -> void:
	if _debug_info_label == null:
		return

	var fps: float = float(Performance.get_monitor(Performance.TIME_FPS))
	var frame_ms: float = float(Performance.get_monitor(Performance.TIME_PROCESS)) * 1000.0
	var physics_ms: float = float(Performance.get_monitor(Performance.TIME_PHYSICS_PROCESS)) * 1000.0
	var app_memory: int = OS.get_static_memory_usage()
	var peak_memory: int = OS.get_static_memory_peak_usage()
	var video_memory: float = float(Performance.get_monitor(Performance.RENDER_VIDEO_MEM_USED))
	var gpu_name: String = RenderingServer.get_video_adapter_name()
	var model_name: String = OS.get_model_name()
	var player_position: String = "no disponible"
	if _player != null:
		player_position = str(_player.global_position)

	_debug_info_label.text = (
		"Dispositivo: %s\n" % model_name
		+ "Sistema: %s %s\n" % [OS.get_name(), OS.get_version()]
		+ "CPU: %s (%d núcleos lógicos)\n" % [OS.get_processor_name(), OS.get_processor_count()]
		+ "GPU: %s\n" % gpu_name
		+ "Render: %s / %s\n" % [
			RenderingServer.get_current_rendering_method(),
			RenderingServer.get_current_rendering_driver_name()
		]
		+ "Pantalla: %s | %d DPI | %.0f Hz\n" % [
			str(DisplayServer.screen_get_size()),
			DisplayServer.screen_get_dpi(),
			DisplayServer.screen_get_refresh_rate()
		]
		+ "FPS: %.0f | Fotograma: %.2f ms | Física: %.2f ms\n" % [fps, frame_ms, physics_ms]
		+ "RAM del juego: %s | Pico: %s\n" % [
			_format_bytes(float(app_memory)),
			_format_bytes(float(peak_memory))
		]
		+ "Memoria gráfica: %s\n" % _format_bytes(video_memory)
		+ "Posición del jugador: %s\n" % player_position
		+ "Sesión: %.1f s | Eventos: %d"
		% [_get_uptime_seconds(), _debug_events.size()]
	)


func _copy_debug_report() -> void:
	var report_text: String = JSON.stringify(_build_debug_report(), "\t")
	if DisplayServer.has_feature(DisplayServer.FEATURE_CLIPBOARD):
		DisplayServer.clipboard_set(report_text)
		_update_debug_status("Informe completo copiado. Pégalo en el chat.")
		_record_debug_event("Informe técnico copiado al portapapeles.")
	else:
		_update_debug_status("El portapapeles no está disponible; usa GUARDAR INFORME.")


func _save_debug_report() -> void:
	var report_text: String = JSON.stringify(_build_debug_report(), "\t")
	var output_file: FileAccess = FileAccess.open("user://deepstar_debug_report.json", FileAccess.WRITE)
	if output_file == null:
		_update_debug_status("No se pudo guardar el informe. Error: %d" % FileAccess.get_open_error())
		return

	output_file.store_string(report_text)
	output_file.close()
	_update_debug_status("Guardado en user://deepstar_debug_report.json")
	_record_debug_event("Informe técnico guardado en el almacenamiento privado del juego.")


func _build_debug_report() -> Dictionary:
	var device_info: Dictionary = {
		"os": OS.get_name(),
		"os_version": OS.get_version(),
		"os_version_alias": OS.get_version_alias(),
		"model": OS.get_model_name(),
		"processor": OS.get_processor_name(),
		"logical_cpu_count": OS.get_processor_count(),
		"locale": OS.get_locale(),
		"screen_pixels": str(DisplayServer.screen_get_size()),
		"viewport_pixels": str(get_viewport().get_visible_rect().size),
		"screen_dpi": DisplayServer.screen_get_dpi(),
		"screen_scale": DisplayServer.screen_get_scale(),
		"screen_refresh_rate_hz": DisplayServer.screen_get_refresh_rate(),
		"screen_orientation": DisplayServer.screen_get_orientation(),
		"touchscreen_supported": DisplayServer.has_feature(DisplayServer.FEATURE_TOUCHSCREEN),
		"hardware_keyboard_connected": DisplayServer.has_hardware_keyboard(),
		"clipboard_supported": DisplayServer.has_feature(DisplayServer.FEATURE_CLIPBOARD)
	}

	var graphics_info: Dictionary = {
		"adapter_name": RenderingServer.get_video_adapter_name(),
		"rendering_method": RenderingServer.get_current_rendering_method(),
		"rendering_driver": RenderingServer.get_current_rendering_driver_name(),
		"driver_info": OS.get_video_adapter_driver_info()
	}

	var performance_info: Dictionary = {
		"fps": Performance.get_monitor(Performance.TIME_FPS),
		"frame_time_ms": Performance.get_monitor(Performance.TIME_PROCESS) * 1000.0,
		"physics_time_ms": Performance.get_monitor(Performance.TIME_PHYSICS_PROCESS) * 1000.0,
		"app_static_memory_bytes": OS.get_static_memory_usage(),
		"app_static_memory_peak_bytes": OS.get_static_memory_peak_usage(),
		"objects": Performance.get_monitor(Performance.OBJECT_COUNT),
		"nodes": Performance.get_monitor(Performance.OBJECT_NODE_COUNT),
		"draw_calls": Performance.get_monitor(Performance.RENDER_TOTAL_DRAW_CALLS_IN_FRAME),
		"rendered_objects": Performance.get_monitor(Performance.RENDER_TOTAL_OBJECTS_IN_FRAME),
		"video_memory_bytes": Performance.get_monitor(Performance.RENDER_VIDEO_MEM_USED),
		"texture_memory_bytes": Performance.get_monitor(Performance.RENDER_TEXTURE_MEM_USED),
		"buffer_memory_bytes": Performance.get_monitor(Performance.RENDER_BUFFER_MEM_USED),
		"physics_3d_active_objects": Performance.get_monitor(Performance.PHYSICS_3D_ACTIVE_OBJECTS),
		"physics_3d_collision_pairs": Performance.get_monitor(Performance.PHYSICS_3D_COLLISION_PAIRS)
	}

	var player_info: Dictionary = {}
	if _player != null:
		player_info = {
			"position": str(_player.global_position),
			"velocity": str(_player.velocity),
			"is_on_floor": _player.is_on_floor(),
			"camera_rotation_degrees": str(_camera.global_rotation_degrees)
		}

	var terrain_info: Dictionary = {
		"voxel_extension": "Voxel Tools GDExtension 1.7x",
		"mesh_block_size": 16,
		"view_distance": VIEW_DISTANCE,
		"generation": "CPU",
		"collision_generation": true,
		"save_database": "user://deepstar_prototype_world.sqlite"
	}
	if _terrain != null:
		terrain_info["stream_statistics"] = str(_terrain.call("get_statistics"))

	return {
		"report_version": 1,
		"generated_at_utc": Time.get_datetime_string_from_system(true),
		"game": {
			"name": str(ProjectSettings.get_setting("application/config/name")),
			"prototype_build": "android-touch-mining-debug-01",
			"debug_build": OS.is_debug_build(),
			"session_uptime_seconds": _get_uptime_seconds(),
			"mining_active": _mining_active,
			"mining_target_id": _mining_voxel_id,
			"mining_target_name": _mining_profile_name,
			"mining_progress_percent": _mining_progress.value if _mining_progress != null else 0.0,
			"mining_profiles": MINING_PROFILES
		},
		"engine": {
			"name": "Godot Engine",
			"version": Engine.get_version_info()
		},
		"device": device_info,
		"graphics": graphics_info,
		"performance": performance_info,
		"player": player_info,
		"terrain": terrain_info,
		"debug_settings": {
			"performance_hud": _show_performance_hud,
			"event_recording": _debug_recording
		},
		"recent_events": _debug_events.duplicate(),
		"privacy": {
			"note": "El informe no incluye IMEI, número de serie, ID publicitario, contactos, archivos personales ni ubicación."
		},
		"known_limits": [
			"La RAM total del dispositivo y la temperatura física no están disponibles mediante la API portable usada por este prototipo.",
			"Las métricas de memoria estática de Godot solo están disponibles en builds de depuración; pueden valer 0 en builds de lanzamiento.",
			"El terreno actual solo genera bloques de piedra ID 1; el perfil está preparado para ampliarse cuando existan otros materiales."
		]
	}


func _update_debug_status(message: String) -> void:
	if _debug_status_label != null:
		_debug_status_label.text = message


func _format_bytes(value: float) -> String:
	if value <= 0.0:
		return "no disponible"
	return "%.1f MiB" % (value / 1048576.0)


func _get_uptime_seconds() -> float:
	return float(Time.get_ticks_msec() - _session_started_msec) / 1000.0


func _record_debug_event(message: String) -> void:
	if not _debug_recording:
		return
	var timestamp: String = Time.get_datetime_string_from_system()
	_debug_events.append("%s | %s" % [timestamp, message])
	while _debug_events.size() > 80:
		_debug_events.pop_front()


func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_CLOSE_REQUEST or what == NOTIFICATION_WM_GO_BACK_REQUEST:
		_save_and_exit()


func _save_and_exit() -> void:
	if _is_exiting:
		return
	_is_exiting = true
	if _terrain != null:
		var tracker = _terrain.call("save_modified_blocks")
		if tracker != null:
			while not tracker.call("is_complete"):
				await get_tree().process_frame
	get_tree().quit()
