extends Node3D
## Android voxel prototype: visible touch controls, timed mining and diagnostics.

const PLAYER_SCENE: PackedScene = preload("res://scenes/player.tscn")
const BENCHMARK_RUNNER_SCRIPT: Script = preload("res://scripts/benchmark_runner.gd")
const VIEW_DISTANCE: int = 32
const AUTOSAVE_INTERVAL: float = 20.0
const EXCAVATION_RANGE: float = 7.0
const MINING_PROGRESS_RETENTION_MSEC: int = 5000
const ANTIALIASING_OPTIONS: Array[String] = [
	"MSAA 2× — actual",
	"MSAA 4× — mayor calidad/coste",
	"SMAA 1× — bordes claros",
	"FXAA — rápido, algo borroso",
	"Desactivado"
]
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
var _fps_label: Label
var _look_hint: Label
var _hud_root: Control
var _debug_panel: PanelContainer
var _debug_info_label: Label
var _debug_status_label: Label
var _benchmark_button: Button
var _benchmark_export_button: Button
var _benchmark_copy_button: Button
var _benchmark_status_label: Label
var _benchmark_runner: Node
var _benchmark_last_result: Dictionary = {}
var _benchmark_running: bool = false
var _joystick: Control
var _jump_button: Button
var _selection_outline: MeshInstance3D
var _is_exiting: bool = false

var _mining_active: bool = false
var _mining_work: Dictionary = {}
var _current_aimed_voxel: Dictionary = {}
var _current_mining_position: Vector3i = Vector3i.ZERO
var _current_mining_voxel_id: int = -1
var _selection_refresh_clock: float = 0.0
var _work_prune_clock: float = 0.0
var _block_outline_enabled: bool = true
var _resolution_3d_scale: float = 1.0
var _antialiasing_mode_index: int = 0
var _debug_recording: bool = true
var _show_performance_hud: bool = false
var _debug_events: Array[String] = []
var _session_started_msec: int = 0
var _ui_refresh_clock: float = 0.0


func _ready() -> void:
	_session_started_msec = Time.get_ticks_msec()
	_load_debug_preferences()
	_record_debug_event("Inicio de sesión del prototipo.")
	_create_environment()
	if not _create_voxel_terrain():
		push_error("Prototype stopped: VoxelTerrain could not be initialized.")
		get_tree().quit(1)
		return
	_create_player()
	_create_selection_outline()
	_create_hud()
	_start_autosave_timer()
	_record_debug_event("Mundo voxel y personaje inicializados.")
	print("Deepstar Foundry: prototype world and player initialized.")
	print("Deepstar Foundry: visible touch controls and diagnostics initialized.")


func _process(delta: float) -> void:
	_selection_refresh_clock -= delta
	if _selection_refresh_clock <= 0.0:
		_selection_refresh_clock = 0.06
		_refresh_selection_target()

	if _mining_active:
		_update_mining(delta, _current_aimed_voxel)

	_work_prune_clock -= delta
	if _work_prune_clock <= 0.0:
		_work_prune_clock = 0.5
		_prune_mining_work()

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
	_player.connect("aim_changed", Callable(self, "_refresh_selection_target"))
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

	_fps_label = Label.new()
	_fps_label.position = Vector2(18.0, 42.0)
	_fps_label.add_theme_font_size_override("font_size", 14)
	_fps_label.add_theme_color_override("font_color", Color(0.75, 0.95, 0.75))
	_fps_label.add_theme_color_override("font_shadow_color", Color(0.0, 0.0, 0.0, 0.95))
	_fps_label.visible = false
	_hud_root.add_child(_fps_label)

	_look_hint = Label.new()
	_look_hint.text = "MANTÉN SOBRE UN BLOQUE · ARRASTRA PARA MIRAR"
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
		"Joystick izquierdo: mover. Toca un bloque y mantén; arrastra para mirar o cambiar de objetivo."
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

	var outline_toggle := CheckButton.new()
	outline_toggle.text = "Marcar contorno del bloque apuntado"
	outline_toggle.button_pressed = _block_outline_enabled
	outline_toggle.toggled.connect(_set_block_outline_enabled)
	panel_column.add_child(outline_toggle)

	var scale_label := Label.new()
	scale_label.text = "Resolución 3D (menor puede mejorar FPS)"
	scale_label.add_theme_color_override("font_color", Color(0.86, 0.91, 0.95))
	panel_column.add_child(scale_label)

	var scale_option := OptionButton.new()
	scale_option.add_item("100 % — nativa", 0)
	scale_option.add_item("85 % — equilibrada", 1)
	scale_option.add_item("70 % — rendimiento", 2)
	var scale_index: int = 0
	if is_equal_approx(_resolution_3d_scale, 0.85):
		scale_index = 1
	elif is_equal_approx(_resolution_3d_scale, 0.70):
		scale_index = 2
	scale_option.select(scale_index)
	scale_option.item_selected.connect(_on_resolution_scale_selected)
	panel_column.add_child(scale_option)

	var antialiasing_label := Label.new()
	antialiasing_label.text = "Suavizado de bordes 3D"
	antialiasing_label.add_theme_color_override("font_color", Color(0.86, 0.91, 0.95))
	panel_column.add_child(antialiasing_label)

	var antialiasing_option := OptionButton.new()
	for option_label in ANTIALIASING_OPTIONS:
		antialiasing_option.add_item(option_label)
	antialiasing_option.select(_antialiasing_mode_index)
	antialiasing_option.item_selected.connect(_on_antialiasing_mode_selected)
	panel_column.add_child(antialiasing_option)

	var benchmark_separator := HSeparator.new()
	panel_column.add_child(benchmark_separator)

	var benchmark_title := Label.new()
	benchmark_title.text = "LABORATORIO DE PRUEBAS AUTOMÁTICAS"
	benchmark_title.add_theme_font_size_override("font_size", 15)
	benchmark_title.add_theme_color_override("font_color", Color(0.88, 0.94, 1.0))
	panel_column.add_child(benchmark_title)

	var benchmark_help := Label.new()
	benchmark_help.text = "Mide las 15 combinaciones de escala y suavizado sin cambiar nada manualmente. Congela personaje/cámara y conserva el mundo."
	benchmark_help.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	benchmark_help.add_theme_font_size_override("font_size", 12)
	benchmark_help.add_theme_color_override("font_color", Color(0.72, 0.82, 0.90))
	panel_column.add_child(benchmark_help)

	_benchmark_button = _make_hud_button(
		"INICIAR PRUEBA AUTOMÁTICA",
		Vector2(0.0, 48.0),
		Color(0.12, 0.36, 0.42)
	)
	_benchmark_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_benchmark_button.pressed.connect(_start_automatic_benchmark)
	panel_column.add_child(_benchmark_button)

	_benchmark_export_button = _make_hud_button(
		"EXPORTAR ZIP A DESCARGAS",
		Vector2(0.0, 44.0),
		Color(0.12, 0.36, 0.28)
	)
	_benchmark_export_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_benchmark_export_button.disabled = true
	_benchmark_export_button.pressed.connect(_open_benchmark_export_dialog)
	panel_column.add_child(_benchmark_export_button)

	_benchmark_copy_button = _make_hud_button(
		"COPIAR RESUMEN PARA EL CHAT",
		Vector2(0.0, 44.0),
		Color(0.18, 0.28, 0.40)
	)
	_benchmark_copy_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_benchmark_copy_button.disabled = true
	_benchmark_copy_button.pressed.connect(_copy_benchmark_summary)
	panel_column.add_child(_benchmark_copy_button)

	_benchmark_status_label = Label.new()
	_benchmark_status_label.text = "Aún no se ha ejecutado ningún benchmark."
	_benchmark_status_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_benchmark_status_label.add_theme_font_size_override("font_size", 12)
	_benchmark_status_label.add_theme_color_override("font_color", Color(0.70, 0.86, 0.76))
	panel_column.add_child(_benchmark_status_label)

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
	if _look_hint != null:
		_look_hint.position = Vector2(viewport_size.x * 0.56, viewport_size.y * 0.68)
		_look_hint.size = Vector2(minf(360.0, viewport_size.x * 0.40), 24.0)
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
		_record_debug_event("Se inició la minería por contacto.")
	else:
		_current_mining_voxel_id = -1
		_record_debug_event("Se soltó el contacto de minería; el avance queda guardado temporalmente.")


func _update_mining(delta: float, target: Dictionary) -> void:
	if target.is_empty():
		_current_mining_voxel_id = -1
		return

	var target_position: Vector3i = target["position"]
	var target_id: int = int(target["id"])
	_current_mining_position = target_position
	_current_mining_voxel_id = target_id

	var effort: Dictionary = _apply_mining_effort(
		target_position,
		target_id,
		delta,
		Time.get_ticks_msec()
	)
	if effort.is_empty():
		return

	if bool(effort.get("completed", false)):
		_finish_mining_block(
			target_position,
			target_id,
			str(effort.get("name", "Bloque"))
		)


func _apply_mining_effort(
	position: Vector3i,
	voxel_id: int,
	delta: float,
	now_msec: int = -1
) -> Dictionary:
	if now_msec < 0:
		now_msec = Time.get_ticks_msec()

	var profile: Dictionary = _get_mining_profile(voxel_id)
	var record: Dictionary = _mining_work.get(position, {})
	var is_new_record: bool = record.is_empty()
	if not is_new_record:
		is_new_record = (
			int(record.get("voxel_id", -1)) != voxel_id
			or now_msec - int(record.get("last_work_msec", 0)) > MINING_PROGRESS_RETENTION_MSEC
		)

	if is_new_record:
		record = {
			"voxel_id": voxel_id,
			"elapsed": 0.0
		}
		_record_debug_event(
			"Se inició o reinició el avance de %s en %s."
			% [str(profile.get("name", "Bloque")), str(position)]
		)

	var elapsed: float = float(record.get("elapsed", 0.0)) + maxf(delta, 0.0)
	var required_seconds: float = maxf(0.1, float(profile.get("seconds", 2.0)))
	record["voxel_id"] = voxel_id
	record["elapsed"] = elapsed
	record["last_work_msec"] = now_msec
	_mining_work[position] = record

	var completed: bool = elapsed >= required_seconds - 0.001
	return {
		"name": str(profile.get("name", "Bloque")),
		"elapsed": elapsed,
		"required_seconds": required_seconds,
		"progress_fraction": clampf(elapsed / required_seconds, 0.0, 1.0),
		"completed": completed
	}


func _prune_mining_work(now_msec: int = -1) -> void:
	if now_msec < 0:
		now_msec = Time.get_ticks_msec()

	for position in _mining_work.keys():
		var record: Dictionary = _mining_work[position]
		var last_work_msec: int = int(record.get("last_work_msec", 0))
		if now_msec - last_work_msec > MINING_PROGRESS_RETENTION_MSEC:
			_mining_work.erase(position)


func _refresh_selection_target() -> void:
	# Touch input and drag events trigger this immediately; desktop keeps the
	# lightweight timed refresh in _process().
	_current_aimed_voxel = _get_aimed_voxel()
	_update_selection_outline(_current_aimed_voxel)
	_selection_refresh_clock = 0.06


func _get_current_aim_screen_position() -> Vector2:
	if _player != null and bool(_player.call("has_mining_touch")):
		return _player.call("get_mining_touch_position")
	if OS.has_feature("mobile"):
		# On mobile, there is no selected block until the player touches the world.
		return Vector2(-1.0, -1.0)
	return get_viewport().get_visible_rect().size * 0.5


func _get_selection_ray(screen_position: Vector2) -> Dictionary:
	return {
		"origin": _camera.project_ray_origin(screen_position),
		"direction": _camera.project_ray_normal(screen_position)
	}


func _get_aimed_voxel() -> Dictionary:
	if _terrain == null or _camera == null:
		return {}

	var screen_position: Vector2 = _get_current_aim_screen_position()
	if screen_position.x < 0.0 or screen_position.y < 0.0:
		return {}

	var selection_ray: Dictionary = _get_selection_ray(screen_position)
	var voxel_tool: Object = _terrain.call("get_voxel_tool")
	var type_channel: int = ClassDB.class_get_integer_constant("VoxelBuffer", "CHANNEL_TYPE")
	voxel_tool.set("channel", type_channel)

	var ray_origin: Vector3 = selection_ray["origin"]
	var ray_direction: Vector3 = selection_ray["direction"]
	var hit: Variant = voxel_tool.call("raycast", ray_origin, ray_direction, EXCAVATION_RANGE)
	if hit == null:
		return {}

	var hit_position: Vector3i = hit.get("position")
	var voxel_id: int = int(voxel_tool.call("get_voxel", hit_position))
	if voxel_id <= 0:
		return {}

	return {"position": hit_position, "id": voxel_id}


func _create_selection_outline() -> void:
	var outline_mesh := ImmediateMesh.new()
	var material := StandardMaterial3D.new()
	material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	material.albedo_color = Color(0.22, 1.0, 0.55, 1.0)
	material.no_depth_test = false
	material.render_priority = 1
	outline_mesh.surface_begin(Mesh.PRIMITIVE_LINES, material)

	var low: float = -0.505
	var high: float = 0.505
	for x in [low, high]:
		for z in [low, high]:
			outline_mesh.surface_add_vertex(Vector3(x, low, z))
			outline_mesh.surface_add_vertex(Vector3(x, high, z))
	for y in [low, high]:
		for z in [low, high]:
			outline_mesh.surface_add_vertex(Vector3(low, y, z))
			outline_mesh.surface_add_vertex(Vector3(high, y, z))
	for y in [low, high]:
		for x in [low, high]:
			outline_mesh.surface_add_vertex(Vector3(x, y, low))
			outline_mesh.surface_add_vertex(Vector3(x, y, high))
	outline_mesh.surface_end()

	_selection_outline = MeshInstance3D.new()
	_selection_outline.name = "VoxelSelectionOutline"
	_selection_outline.mesh = outline_mesh
	_selection_outline.visible = false
	_selection_outline.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	add_child(_selection_outline)


func _update_selection_outline(target: Dictionary) -> void:
	if _selection_outline == null:
		return
	if not _block_outline_enabled or target.is_empty() or _terrain == null:
		_selection_outline.visible = false
		return

	var voxel_position: Vector3i = target["position"]
	var local_center: Vector3 = Vector3(voxel_position) + Vector3.ONE * 0.5
	_selection_outline.global_position = _terrain.to_global(local_center)
	_selection_outline.visible = true


func _set_block_outline_enabled(enabled: bool) -> void:
	_block_outline_enabled = enabled
	if not enabled and _selection_outline != null:
		_selection_outline.visible = false
	_save_debug_preferences()
	_record_debug_event(
		"Contorno del bloque: " + ("activado" if enabled else "desactivado")
	)


func _apply_benchmark_settings(scale_value: float, aa_index: int) -> void:
	# Benchmark-only override: do not save temporary settings into the user's preferences.
	_resolution_3d_scale = clampf(scale_value, 0.70, 1.0)
	_antialiasing_mode_index = clampi(aa_index, 0, ANTIALIASING_OPTIONS.size() - 1)
	get_viewport().scaling_3d_scale = _resolution_3d_scale
	_apply_antialiasing_mode()


func _get_antialiasing_label_for_index(index: int) -> String:
	return ANTIALIASING_OPTIONS[clampi(index, 0, ANTIALIASING_OPTIONS.size() - 1)]


func _start_automatic_benchmark() -> void:
	if _benchmark_running:
		return
	_benchmark_running = true
	_benchmark_last_result.clear()
	_benchmark_button.disabled = true
	_benchmark_export_button.disabled = true
	_benchmark_copy_button.disabled = true
	_benchmark_status_label.text = "Prueba en curso. Tiempo estimado: alrededor de 2 minutos."
	_update_debug_status("Benchmark iniciado. No cierres el juego mientras se mide.")
	_benchmark_runner = BENCHMARK_RUNNER_SCRIPT.new() as Node
	add_child(_benchmark_runner)
	var result_variant: Variant = await _benchmark_runner.call("run_suite", self)
	if result_variant is Dictionary:
		_benchmark_last_result = result_variant
	if _benchmark_runner != null:
		_benchmark_runner.queue_free()
	_benchmark_runner = null
	_benchmark_running = false
	_benchmark_button.disabled = false

	if not bool(_benchmark_last_result.get("success", false)):
		var error_message: String = str(_benchmark_last_result.get("error", "Error desconocido"))
		_benchmark_status_label.text = "La prueba no pudo guardarse: " + error_message
		_update_debug_status("Benchmark incompleto: " + error_message)
		return

	_benchmark_export_button.disabled = false
	_benchmark_copy_button.disabled = false
	var completed: int = int(_benchmark_last_result.get("completed_steps", 0))
	var total: int = int(_benchmark_last_result.get("total_steps", 0))
	var captures: int = int(_benchmark_last_result.get("capture_count", 0))
	var was_cancelled: bool = bool(_benchmark_last_result.get("cancelled", false))
	_benchmark_status_label.text = (
		"Resultados guardados: %d/%d pruebas · %d capturas. %s"
		% [completed, total, captures, "Cancelada (resultado parcial)." if was_cancelled else "Completa."]
	)
	_update_debug_status("Benchmark listo. Exporta el ZIP y adjúntalo al chat.")
	_record_debug_event("Benchmark gráfico automático finalizado: %d de %d pruebas." % [completed, total])
	_open_benchmark_export_dialog()


func _copy_benchmark_summary() -> void:
	if _benchmark_last_result.is_empty():
		return
	var summary_text: String = str(_benchmark_last_result.get("summary_text", ""))
	if summary_text.is_empty():
		_update_debug_status("No hay resumen de benchmark para copiar.")
		return
	if DisplayServer.has_feature(DisplayServer.FEATURE_CLIPBOARD):
		DisplayServer.clipboard_set(summary_text)
		_update_debug_status("Resumen del benchmark copiado. Pégalo en el chat.")
	else:
		_update_debug_status("Portapapeles no disponible; exporta el ZIP.")


func _open_benchmark_export_dialog() -> void:
	if _benchmark_last_result.is_empty():
		return
	var zip_path: String = str(_benchmark_last_result.get("zip_path", ""))
	if zip_path.is_empty() or not FileAccess.file_exists(zip_path):
		_update_debug_status("No se encuentra el ZIP del benchmark.")
		return

	var dialog := FileDialog.new()
	dialog.title = "Guardar resultados de Deepstar Foundry"
	dialog.file_mode = FileDialog.FILE_MODE_SAVE_FILE
	dialog.access = FileDialog.ACCESS_FILESYSTEM
	dialog.use_native_dialog = OS.has_feature("mobile")
	dialog.filters = PackedStringArray(["*.zip;Paquete ZIP;application/zip"])
	dialog.current_file = str(_benchmark_last_result.get("zip_filename", "Deepstar_Benchmark.zip"))
	dialog.file_selected.connect(func(destination_uri: String) -> void:
		_on_benchmark_export_file_selected(destination_uri)
		dialog.queue_free()
	)
	dialog.canceled.connect(func() -> void:
		dialog.queue_free()
	)
	add_child(dialog)
	dialog.popup_centered_ratio(0.85)


func _on_benchmark_export_file_selected(destination_uri: String) -> void:
	if _benchmark_last_result.is_empty():
		return
	var source_path: String = str(_benchmark_last_result.get("zip_path", ""))
	var source_file: FileAccess = FileAccess.open(source_path, FileAccess.READ)
	if source_file == null:
		_update_debug_status("No se pudo abrir el ZIP temporal del benchmark.")
		return
	var package_bytes: PackedByteArray = source_file.get_buffer(source_file.get_length())
	source_file.close()

	# On Android the native Storage Access Framework returns a content URI,
	# which FileAccess can write to directly.
	var destination_file: FileAccess = FileAccess.open(destination_uri, FileAccess.WRITE)
	if destination_file == null:
		_update_debug_status("Android no permitió guardar el ZIP en esa ubicación.")
		return
	destination_file.store_buffer(package_bytes)
	destination_file.flush()
	destination_file.close()
	_update_debug_status("ZIP exportado correctamente. Adjunta ese archivo al chat.")
	_record_debug_event("Paquete ZIP del benchmark exportado por el selector de archivos.")


func _on_resolution_scale_selected(index: int) -> void:
	var scales: Array[float] = [1.0, 0.85, 0.70]
	if index < 0 or index >= scales.size():
		return
	_resolution_3d_scale = scales[index]
	get_viewport().scaling_3d_scale = _resolution_3d_scale
	_save_debug_preferences()
	_update_debug_status(
		"Resolución 3D: %d %%." % int(round(_resolution_3d_scale * 100.0))
	)
	_record_debug_event(
		"Escala 3D cambiada a %d %%." % int(round(_resolution_3d_scale * 100.0))
	)


func _on_antialiasing_mode_selected(index: int) -> void:
	if index < 0 or index >= ANTIALIASING_OPTIONS.size():
		return
	_antialiasing_mode_index = index
	_apply_antialiasing_mode()
	_save_debug_preferences()
	var label: String = _get_antialiasing_label()
	_update_debug_status("Suavizado 3D: " + label)
	_record_debug_event("Suavizado 3D cambiado a " + label + ".")


func _apply_antialiasing_mode() -> void:
	var viewport: Viewport = get_viewport()
	match _antialiasing_mode_index:
		0:
			viewport.msaa_3d = Viewport.MSAA_2X
			viewport.screen_space_aa = Viewport.SCREEN_SPACE_AA_DISABLED
		1:
			viewport.msaa_3d = Viewport.MSAA_4X
			viewport.screen_space_aa = Viewport.SCREEN_SPACE_AA_DISABLED
		2:
			viewport.msaa_3d = Viewport.MSAA_DISABLED
			viewport.screen_space_aa = Viewport.SCREEN_SPACE_AA_SMAA
		3:
			viewport.msaa_3d = Viewport.MSAA_DISABLED
			viewport.screen_space_aa = Viewport.SCREEN_SPACE_AA_FXAA
		_:
			viewport.msaa_3d = Viewport.MSAA_DISABLED
			viewport.screen_space_aa = Viewport.SCREEN_SPACE_AA_DISABLED


func _get_antialiasing_label() -> String:
	return ANTIALIASING_OPTIONS[clampi(_antialiasing_mode_index, 0, ANTIALIASING_OPTIONS.size() - 1)]


func _get_msaa_3d_label(value: int) -> String:
	match value:
		Viewport.MSAA_2X:
			return "2x"
		Viewport.MSAA_4X:
			return "4x"
		_:
			return "desactivado"


func _get_screen_space_aa_label(value: int) -> String:
	match value:
		Viewport.SCREEN_SPACE_AA_SMAA:
			return "SMAA 1x"
		Viewport.SCREEN_SPACE_AA_FXAA:
			return "FXAA"
		_:
			return "desactivado"


func _load_debug_preferences() -> void:
	var config := ConfigFile.new()
	if config.load("user://deepstar_settings.cfg") == OK:
		_block_outline_enabled = bool(
			config.get_value("debug", "block_outline_enabled", true)
		)
		_resolution_3d_scale = float(
			config.get_value("graphics", "resolution_3d_scale", 1.0)
		)
		_antialiasing_mode_index = int(
			config.get_value("graphics", "antialiasing_mode_index", 0)
		)
	_resolution_3d_scale = clampf(_resolution_3d_scale, 0.70, 1.0)
	_antialiasing_mode_index = clampi(_antialiasing_mode_index, 0, ANTIALIASING_OPTIONS.size() - 1)
	get_viewport().scaling_3d_scale = _resolution_3d_scale
	_apply_antialiasing_mode()


func _save_debug_preferences() -> void:
	var config := ConfigFile.new()
	config.set_value("debug", "block_outline_enabled", _block_outline_enabled)
	config.set_value("graphics", "resolution_3d_scale", _resolution_3d_scale)
	config.set_value("graphics", "antialiasing_mode_index", _antialiasing_mode_index)
	var error: Error = config.save("user://deepstar_settings.cfg")
	if error != OK:
		push_warning("Could not save Deepstar debug preferences: " + str(error))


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


func _finish_mining_block(
	position: Vector3i,
	voxel_id: int,
	profile_name: String
) -> void:
	if _terrain == null:
		return

	var voxel_tool: Object = _terrain.call("get_voxel_tool")
	var type_channel: int = ClassDB.class_get_integer_constant("VoxelBuffer", "CHANNEL_TYPE")
	voxel_tool.set("channel", type_channel)
	var current_id: int = int(voxel_tool.call("get_voxel", position))

	if current_id == voxel_id:
		voxel_tool.call("set_voxel", position, 0)
		_record_debug_event(
			"Bloque excavado: %s (ID %d) en %s."
			% [profile_name, voxel_id, str(position)]
		)
		_update_status_message("Bloque excavado: " + profile_name)
		_save_modified_blocks()

	_mining_work.erase(position)
	_current_mining_voxel_id = -1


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
		+ "Suavizado 3D: %s\n" % _get_antialiasing_label()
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
		"driver_info": OS.get_video_adapter_driver_info(),
		"msaa_3d": int(get_viewport().msaa_3d),
		"msaa_3d_label": _get_msaa_3d_label(int(get_viewport().msaa_3d)),
		"screen_space_aa": int(get_viewport().screen_space_aa),
		"screen_space_aa_label": _get_screen_space_aa_label(int(get_viewport().screen_space_aa)),
		"antialiasing_mode": _get_antialiasing_label()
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
			"prototype_build": "android-voxel-benchmark-render-metrics-034",
			"debug_build": OS.is_debug_build(),
			"session_uptime_seconds": _get_uptime_seconds(),
			"mining_active": _mining_active,
			"mining_target_id": _current_mining_voxel_id,
			"mining_target_position": str(_current_mining_position),
			"mining_progress_cache_count": _mining_work.size(),
			"mining_progress_retention_seconds": 5,
			"selection_outline_enabled": _block_outline_enabled,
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
			"event_recording": _debug_recording,
			"block_outline_enabled": _block_outline_enabled,
			"resolution_3d_scale": _resolution_3d_scale,
			"antialiasing_mode_index": _antialiasing_mode_index,
			"antialiasing_mode": _get_antialiasing_label()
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
