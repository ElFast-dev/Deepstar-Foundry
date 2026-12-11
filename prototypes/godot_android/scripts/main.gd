extends Node3D
## Android voxel prototype: visible touch controls, timed mining and diagnostics.

const PLAYER_SCENE: PackedScene = preload("res://scenes/player.tscn")
const VISUAL_SLICE_SCRIPT: Script = preload("res://scripts/visual_slice.gd")
const BENCHMARK_RUNNER_SCRIPT: Script = preload("res://scripts/benchmark_runner.gd")
const VIEW_DISTANCE: int = 32
const AUTOSAVE_INTERVAL: float = 20.0
const EXCAVATION_RANGE: float = 7.0
const MINING_PROGRESS_RETENTION_MSEC: int = 5000
const DEFAULT_JOYSTICK_SIZE: float = 188.0
const MIN_JOYSTICK_SIZE: float = 144.0
const MAX_JOYSTICK_SIZE: float = 240.0
const DEFAULT_JUMP_BUTTON_SIZE: float = 144.0
const MIN_JUMP_BUTTON_SIZE: float = 120.0
const MAX_JUMP_BUTTON_SIZE: float = 200.0
const DEFAULT_JOYSTICK_CENTER_RATIO: Vector2 = Vector2(0.12, 0.84)
const DEFAULT_JUMP_CENTER_RATIO: Vector2 = Vector2(0.91, 0.86)
const DEFAULT_LOOK_SENSITIVITY: float = 0.0025
const ANTIALIASING_OPTION_KEYS: Array[String] = [
	"AA_OPTION_MSAA_2X",
	"AA_OPTION_MSAA_4X",
	"AA_OPTION_SMAA_1X",
	"AA_OPTION_FXAA",
	"AA_OPTION_DISABLED"
]
const LANGUAGE_PREFERENCE_AUTOMATIC: String = "auto"
const LANGUAGE_PREFERENCE_SPANISH_LATAM: String = "es-419"
const LANGUAGE_PREFERENCE_ENGLISH: String = "en"
const MINING_PROFILES: Dictionary = {
	1: {
		"name_key": "BLOCK_STONE_NAME",
		"seconds": 1.6,
		"hardness": 1.6,
		"required_tool": "manual",
		"drop_profile": "stone"
	},
	2: {
		"name_key": "BLOCK_DIRT_NAME",
		"seconds": 0.55,
		"hardness": 0.55,
		"required_tool": "manual",
		"drop_profile": "dirt"
	},
	3: {
		"name_key": "BLOCK_GRAVEL_NAME",
		"seconds": 0.9,
		"hardness": 0.9,
		"required_tool": "manual",
		"drop_profile": "gravel"
	},
	4: {
		"name_key": "ORE_COAL_NAME",
		"seconds": 2.0,
		"hardness": 2.0,
		"required_tool": "manual",
		"drop_profile": "coal"
	},
	5: {
		"name_key": "ORE_COPPER_NAME",
		"seconds": 2.2,
		"hardness": 2.2,
		"required_tool": "manual",
		"drop_profile": "copper_ore"
	},
	6: {
		"name_key": "ORE_IRON_NAME",
		"seconds": 2.6,
		"hardness": 2.6,
		"required_tool": "manual",
		"drop_profile": "iron_ore"
	}
}

var _terrain: Node3D
var _visual_slice_root: Node3D
var _visual_slice_voxel_seed_started: bool = false
var _visual_slice_voxel_seeded: bool = false
var _player: CharacterBody3D
var _camera: Camera3D
var _status_label: Label
var _fps_label: Label
var _look_hint: Label
var _movement_caption: Label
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
var _menu_button: Button
var _debug_toggle_button: Button
var _selection_outline: MeshInstance3D

var _menu_layer: CanvasLayer
var _menu_root: Control
var _menu_backdrop: ColorRect
var _menu_panel: PanelContainer
var _menu_title: Label
var _menu_subtitle: Label
var _menu_scroll: ScrollContainer
var _menu_content: VBoxContainer
var _menu_footer_separator: HSeparator
var _menu_footer: HBoxContainer
var _menu_page: String = "main"
var _menu_visible: bool = false
var _has_entered_world: bool = false
var _controls_layout_editing: bool = false
var _joystick_layout_handle: Control
var _jump_layout_handle: Control
var _joystick_size: float = DEFAULT_JOYSTICK_SIZE
var _jump_button_size: float = DEFAULT_JUMP_BUTTON_SIZE
var _joystick_center_ratio: Vector2 = DEFAULT_JOYSTICK_CENTER_RATIO
var _jump_center_ratio: Vector2 = DEFAULT_JUMP_CENTER_RATIO
var _look_sensitivity: float = DEFAULT_LOOK_SENSITIVITY
var _language_preference: String = LANGUAGE_PREFERENCE_AUTOMATIC
var _layout_edit_button: Button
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
	_create_visual_slice()
	_create_selection_outline()
	_create_hud()
	_create_main_menu()
	_start_autosave_timer()
	_record_debug_event("Mundo voxel y personaje inicializados.")
	print("Deepstar Foundry: prototype world and player initialized.")
	print("Deepstar Foundry: voxel industrial visual slice initialized.")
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


func _add_voxel_cube_model(library: Resource, color: Color) -> bool:
	var model := _instantiate_voxel_class("VoxelBlockyModelCube") as Resource
	if model == null:
		return false
	model.set("color", color)
	model.set("collision_aabbs", [AABB(Vector3.ZERO, Vector3.ONE)])
	library.call("add_model", model)
	return true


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
	ground_model.set("color", Color(0.39, 0.45, 0.42, 1.0))
	ground_model.set("collision_aabbs", [AABB(Vector3.ZERO, Vector3.ONE)])
	library.call("add_model", ground_model)

	# Voxel IDs 2–6 match MINING_PROFILES and provide the first material catalogue.
	var additional_block_colors: Array[Color] = [
		Color(0.43, 0.50, 0.35, 1.0), # 2: soil
		Color(0.57, 0.54, 0.46, 1.0), # 3: gravel
		Color(0.12, 0.14, 0.15, 1.0), # 4: coal
		Color(0.76, 0.35, 0.16, 1.0), # 5: copper ore
		Color(0.65, 0.68, 0.66, 1.0)  # 6: iron ore
	]
	for block_color in additional_block_colors:
		if not _add_voxel_cube_model(library, block_color):
			return false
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


func _create_visual_slice() -> void:
	_visual_slice_root = VISUAL_SLICE_SCRIPT.new() as Node3D
	if _visual_slice_root == null:
		push_error("Could not instantiate the voxel industrial visual slice.")
		return
	_visual_slice_root.name = "FirstVisualSlice"
	add_child(_visual_slice_root)


func _seed_visual_slice_voxels() -> void:
	if _terrain == null:
		return

	var voxel_tool: Object = _terrain.call("get_voxel_tool")
	var type_channel: int = ClassDB.class_get_integer_constant("VoxelBuffer", "CHANNEL_TYPE")
	voxel_tool.set("channel", type_channel)
	var editable_area := AABB(Vector3(-8.0, -2.0, -18.0), Vector3(18.0, 5.0, 20.0))
	var area_ready: bool = false
	for _frame in range(360):
		if bool(voxel_tool.call("is_area_editable", editable_area)):
			area_ready = true
			break
		await get_tree().process_frame

	if not area_ready:
		_visual_slice_voxel_seed_started = false
		push_warning("Visual slice voxel sample region did not become editable; decorative reference meshes remain available.")
		return

	var changed_voxels: int = 0

	# Soil patch: replace only untouched generator stone.
	for x in range(2, 6):
		for z in range(-12, -8):
			var soil_position := Vector3i(x, -1, z)
			if int(voxel_tool.call("get_voxel", soil_position)) == 1:
				voxel_tool.call("set_voxel", soil_position, 2)
				changed_voxels += 1

	# Small stepped outcrop. Before adding it, check its support footprint:
	# if any supporting surface voxel was mined/modified in an older save,
	# skip this sample rather than placing rock back over the player's work.
	var rock_positions: Array[Vector3i] = [
		Vector3i(-6, 0, -10),
		Vector3i(-5, 0, -10),
		Vector3i(-5, 1, -10),
		Vector3i(-6, 0, -9),
		Vector3i(-5, 0, -9),
		Vector3i(-4, 0, -9)
	]
	var outcrop_support_positions: Array[Vector3i] = [
		Vector3i(-6, -1, -10),
		Vector3i(-5, -1, -10),
		Vector3i(-6, -1, -9),
		Vector3i(-5, -1, -9),
		Vector3i(-4, -1, -9)
	]
	var outcrop_site_pristine: bool = true
	for support_position in outcrop_support_positions:
		if int(voxel_tool.call("get_voxel", support_position)) != 1:
			outcrop_site_pristine = false
			break

	if outcrop_site_pristine:
		for rock_position in rock_positions:
			if int(voxel_tool.call("get_voxel", rock_position)) == 0:
				voxel_tool.call("set_voxel", rock_position, 1)
				changed_voxels += 1

		# Copper replaces untouched stone on the exposed face of this new outcrop.
		var copper_positions: Array[Vector3i] = [
			Vector3i(-6, 0, -10),
			Vector3i(-5, 1, -10),
			Vector3i(-5, 0, -9)
		]
		for copper_position in copper_positions:
			if int(voxel_tool.call("get_voxel", copper_position)) == 1:
				voxel_tool.call("set_voxel", copper_position, 5)
				changed_voxels += 1
	else:
		_record_debug_event("Muestra de afloramiento omitida para conservar terreno previamente modificado.")

	# Small gravel transition beside the vegetation sample.
	for gravel_position in [Vector3i(6, -1, -13), Vector3i(7, -1, -13)]:
		if int(voxel_tool.call("get_voxel", gravel_position)) == 1:
			voxel_tool.call("set_voxel", gravel_position, 3)
			changed_voxels += 1

	_visual_slice_voxel_seeded = true
	_save_debug_preferences()
	if changed_voxels > 0:
		_save_modified_blocks()
		_record_debug_event(
			"Primera rebanada visual: %d bloques de muestra añadidos sin sobrescribir modificaciones existentes."
			% changed_voxels
		)
		print("Deepstar Foundry: visual slice voxel samples seeded: %d." % changed_voxels)
	else:
		_record_debug_event("Primera rebanada visual: los bloques de muestra ya existían o el área estaba modificada.")


func _create_player() -> void:
	_player = PLAYER_SCENE.instantiate() as CharacterBody3D
	_player.name = "Player"
	_player.position = Vector3(0.0, 8.0, 0.0)
	_player.connect("mining_hold_changed", Callable(self, "_set_mining_active"))
	_player.connect("aim_changed", Callable(self, "_refresh_selection_target"))
	_player.connect("pause_menu_requested", Callable(self, "_show_main_menu"))
	add_child(_player)
	_player.call("set_look_sensitivity", _look_sensitivity)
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
	_status_label.text = tr("HUD_GAME_STATUS")
	_status_label.set_meta("localization_key", "HUD_GAME_STATUS")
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
	_look_hint.text = tr("HUD_LOOK_HINT")
	_look_hint.set_meta("localization_key", "HUD_LOOK_HINT")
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
	_set_localized_control_text(
		_status_label,
		"STATUS_MOBILE_HELP" if OS.has_feature("mobile") else "STATUS_DESKTOP_HELP"
	)


func _create_mobile_controls() -> void:
	var is_mobile: bool = OS.has_feature("mobile")

	var joystick_script: Script = load("res://scripts/virtual_joystick.gd") as Script
	_joystick = joystick_script.new() as Control
	_joystick.name = "VisibleMovementJoystick"
	_joystick.visible = is_mobile
	_joystick.set_anchors_and_offsets_preset(Control.PRESET_TOP_LEFT)
	_joystick.custom_minimum_size = Vector2(_joystick_size, _joystick_size)
	_hud_root.add_child(_joystick)
	_joystick.connect(
		"direction_changed",
		Callable(_player, "set_mobile_move_vector")
	)

	_movement_caption = Label.new()
	_movement_caption.text = tr("HUD_MOVE")
	_movement_caption.set_meta("localization_key", "HUD_MOVE")
	_movement_caption.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_movement_caption.add_theme_font_size_override("font_size", 13)
	_movement_caption.add_theme_color_override("font_color", Color(1.0, 1.0, 1.0))
	_movement_caption.add_theme_color_override("font_shadow_color", Color(0.0, 0.0, 0.0, 0.9))
	_movement_caption.add_theme_constant_override("shadow_offset_x", 1)
	_movement_caption.add_theme_constant_override("shadow_offset_y", 1)
	_movement_caption.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_movement_caption.visible = is_mobile
	_hud_root.add_child(_movement_caption)

	_jump_button = _make_hud_button(tr("HUD_JUMP_BUTTON"), Vector2(_jump_button_size, _jump_button_size), Color(0.12, 0.34, 0.50))
	_jump_button.set_meta("localization_key", "HUD_JUMP_BUTTON")
	_jump_button.name = "JumpButton"
	_jump_button.set_anchors_and_offsets_preset(Control.PRESET_TOP_LEFT)
	_jump_button.visible = is_mobile
	_jump_button.add_theme_font_size_override("font_size", 21)
	_jump_button.pressed.connect(Callable(_player, "request_jump"))
	_hud_root.add_child(_jump_button)
	_apply_mobile_controls_layout()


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
	_menu_button = _make_hud_button(tr("HUD_MENU"), Vector2(84.0, 48.0), Color(0.13, 0.20, 0.30))
	_menu_button.set_meta("localization_key", "HUD_MENU")
	_menu_button.name = "MainMenuButton"
	_menu_button.set_anchors_and_offsets_preset(Control.PRESET_TOP_RIGHT)
	_menu_button.offset_left = -194.0
	_menu_button.offset_top = 16.0
	_menu_button.offset_right = -108.0
	_menu_button.offset_bottom = 64.0
	_menu_button.add_theme_font_size_override("font_size", 15)
	_menu_button.pressed.connect(_show_main_menu)
	_hud_root.add_child(_menu_button)

	_debug_toggle_button = _make_hud_button("DBG", Vector2(82.0, 48.0), Color(0.13, 0.20, 0.30))
	_debug_toggle_button.name = "DebugToggleButton"
	_debug_toggle_button.set_anchors_and_offsets_preset(Control.PRESET_TOP_RIGHT)
	_debug_toggle_button.offset_left = -100.0
	_debug_toggle_button.offset_top = 16.0
	_debug_toggle_button.offset_right = -18.0
	_debug_toggle_button.offset_bottom = 64.0
	_debug_toggle_button.add_theme_font_size_override("font_size", 16)
	_debug_toggle_button.pressed.connect(_toggle_debug_panel)
	_hud_root.add_child(_debug_toggle_button)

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
	title.text = tr("DBG_PANEL_TITLE")
	_set_localized_control_text(title, "DBG_PANEL_TITLE")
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
	outline_toggle.text = tr("DBG_BLOCK_OUTLINE")
	_set_localized_control_text(outline_toggle, "DBG_BLOCK_OUTLINE")
	outline_toggle.button_pressed = _block_outline_enabled
	outline_toggle.toggled.connect(_set_block_outline_enabled)
	panel_column.add_child(outline_toggle)

	var scale_label := Label.new()
	scale_label.text = tr("DBG_RESOLUTION_HELP")
	_set_localized_control_text(scale_label, "DBG_RESOLUTION_HELP")
	scale_label.add_theme_color_override("font_color", Color(0.86, 0.91, 0.95))
	panel_column.add_child(scale_label)

	var scale_option := OptionButton.new()
	_set_localized_option_items(scale_option, PackedStringArray(["GRAPHICS_RESOLUTION_NATIVE", "GRAPHICS_RESOLUTION_BALANCED", "GRAPHICS_RESOLUTION_PERFORMANCE"]), 0)
	var scale_index: int = 0
	if is_equal_approx(_resolution_3d_scale, 0.85):
		scale_index = 1
	elif is_equal_approx(_resolution_3d_scale, 0.70):
		scale_index = 2
	scale_option.select(scale_index)
	scale_option.item_selected.connect(_on_resolution_scale_selected)
	panel_column.add_child(scale_option)

	var antialiasing_label := Label.new()
	antialiasing_label.text = tr("DBG_AA_LABEL")
	_set_localized_control_text(antialiasing_label, "DBG_AA_LABEL")
	antialiasing_label.add_theme_color_override("font_color", Color(0.86, 0.91, 0.95))
	panel_column.add_child(antialiasing_label)

	var antialiasing_option := OptionButton.new()
	_set_localized_option_items(antialiasing_option, PackedStringArray(ANTIALIASING_OPTION_KEYS), _antialiasing_mode_index)
	antialiasing_option.select(_antialiasing_mode_index)
	antialiasing_option.item_selected.connect(_on_antialiasing_mode_selected)
	panel_column.add_child(antialiasing_option)

	var benchmark_separator := HSeparator.new()
	panel_column.add_child(benchmark_separator)

	var benchmark_title := Label.new()
	benchmark_title.text = tr("DBG_BENCHMARK_TITLE")
	_set_localized_control_text(benchmark_title, "DBG_BENCHMARK_TITLE")
	benchmark_title.add_theme_font_size_override("font_size", 15)
	benchmark_title.add_theme_color_override("font_color", Color(0.88, 0.94, 1.0))
	panel_column.add_child(benchmark_title)

	var benchmark_help := Label.new()
	benchmark_help.text = tr("DBG_BENCHMARK_HELP")
	_set_localized_control_text(benchmark_help, "DBG_BENCHMARK_HELP")
	benchmark_help.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	benchmark_help.add_theme_font_size_override("font_size", 12)
	benchmark_help.add_theme_color_override("font_color", Color(0.72, 0.82, 0.90))
	panel_column.add_child(benchmark_help)

	_benchmark_button = _make_hud_button(
		tr("DBG_BENCHMARK_START"),
		Vector2(0.0, 48.0),
		Color(0.12, 0.36, 0.42)
	)
	_set_localized_control_text(_benchmark_button, "DBG_BENCHMARK_START")
	_benchmark_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_benchmark_button.pressed.connect(_start_automatic_benchmark)
	panel_column.add_child(_benchmark_button)

	_benchmark_export_button = _make_hud_button(
		tr("DBG_BENCHMARK_EXPORT"),
		Vector2(0.0, 44.0),
		Color(0.12, 0.36, 0.28)
	)
	_set_localized_control_text(_benchmark_export_button, "DBG_BENCHMARK_EXPORT")
	_benchmark_export_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_benchmark_export_button.disabled = true
	_benchmark_export_button.pressed.connect(_open_benchmark_export_dialog)
	panel_column.add_child(_benchmark_export_button)

	_benchmark_copy_button = _make_hud_button(
		tr("DBG_BENCHMARK_COPY"),
		Vector2(0.0, 44.0),
		Color(0.18, 0.28, 0.40)
	)
	_set_localized_control_text(_benchmark_copy_button, "DBG_BENCHMARK_COPY")
	_benchmark_copy_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_benchmark_copy_button.disabled = true
	_benchmark_copy_button.pressed.connect(_copy_benchmark_summary)
	panel_column.add_child(_benchmark_copy_button)

	_benchmark_status_label = Label.new()
	_benchmark_status_label.text = tr("DBG_BENCHMARK_NOT_RUN")
	_benchmark_status_label.set_meta("localization_key", "DBG_BENCHMARK_NOT_RUN")
	_benchmark_status_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_benchmark_status_label.add_theme_font_size_override("font_size", 12)
	_benchmark_status_label.add_theme_color_override("font_color", Color(0.70, 0.86, 0.76))
	panel_column.add_child(_benchmark_status_label)

	var fps_toggle := CheckButton.new()
	fps_toggle.text = tr("DBG_SHOW_FPS")
	_set_localized_control_text(fps_toggle, "DBG_SHOW_FPS")
	fps_toggle.button_pressed = false
	fps_toggle.toggled.connect(_on_performance_hud_toggled)
	panel_column.add_child(fps_toggle)

	var events_toggle := CheckButton.new()
	events_toggle.text = tr("DBG_RECORD_EVENTS")
	_set_localized_control_text(events_toggle, "DBG_RECORD_EVENTS")
	events_toggle.button_pressed = true
	events_toggle.toggled.connect(_on_debug_recording_toggled)
	panel_column.add_child(events_toggle)

	var copy_button := _make_hud_button(tr("DBG_COPY_REPORT"), Vector2(0.0, 48.0), Color(0.12, 0.36, 0.28))
	_set_localized_control_text(copy_button, "DBG_COPY_REPORT")
	copy_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	copy_button.pressed.connect(_copy_debug_report)
	panel_column.add_child(copy_button)

	var save_button := _make_hud_button(tr("DBG_SAVE_REPORT"), Vector2(0.0, 46.0), Color(0.18, 0.28, 0.40))
	_set_localized_control_text(save_button, "DBG_SAVE_REPORT")
	save_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	save_button.pressed.connect(_save_debug_report)
	panel_column.add_child(save_button)

	var close_button := _make_hud_button(tr("DBG_CLOSE"), Vector2(0.0, 42.0), Color(0.27, 0.29, 0.32))
	_set_localized_control_text(close_button, "DBG_CLOSE")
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
	_apply_mobile_controls_layout()
	if _menu_root != null:
		_menu_root.size = viewport_size
		_layout_menu_panel()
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
	var profile_name: String = _get_mining_profile_name(profile, voxel_id)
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
			% [profile_name, str(position)]
		)

	var elapsed: float = float(record.get("elapsed", 0.0)) + maxf(delta, 0.0)
	var required_seconds: float = maxf(0.1, float(profile.get("seconds", 2.0)))
	record["voxel_id"] = voxel_id
	record["elapsed"] = elapsed
	record["last_work_msec"] = now_msec
	_mining_work[position] = record

	var completed: bool = elapsed >= required_seconds - 0.001
	return {
		"name": profile_name,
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
	_antialiasing_mode_index = clampi(aa_index, 0, ANTIALIASING_OPTION_KEYS.size() - 1)
	get_viewport().scaling_3d_scale = _resolution_3d_scale
	_apply_antialiasing_mode()


func _get_antialiasing_label_for_index(index: int) -> String:
	return tr(ANTIALIASING_OPTION_KEYS[clampi(index, 0, ANTIALIASING_OPTION_KEYS.size() - 1)])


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
	if index < 0 or index >= ANTIALIASING_OPTION_KEYS.size():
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
	return tr(ANTIALIASING_OPTION_KEYS[clampi(_antialiasing_mode_index, 0, ANTIALIASING_OPTION_KEYS.size() - 1)])


func _normalize_language_preference(value: String) -> String:
	var normalized: String = value.strip_edges().to_lower().replace("_", "-")
	if normalized in ["en", "en-us", "en-gb"]:
		return LANGUAGE_PREFERENCE_ENGLISH
	if normalized in ["es", "es-419", "es-mx", "es-ar", "es-cl", "es-co", "es-pe"]:
		return LANGUAGE_PREFERENCE_SPANISH_LATAM
	return LANGUAGE_PREFERENCE_AUTOMATIC


func _resolve_language_preference(preference: String) -> String:
	if preference != LANGUAGE_PREFERENCE_AUTOMATIC:
		return preference
	var device_language: String = OS.get_locale_language().to_lower().replace("_", "-")
	return LANGUAGE_PREFERENCE_ENGLISH if device_language.begins_with("en") else LANGUAGE_PREFERENCE_SPANISH_LATAM


func _get_language_option_index() -> int:
	match _language_preference:
		LANGUAGE_PREFERENCE_SPANISH_LATAM:
			return 1
		LANGUAGE_PREFERENCE_ENGLISH:
			return 2
		_:
			return 0


func _set_localized_control_text(control: Control, key: String) -> void:
	if control == null:
		return
	control.set_meta("localization_key", key)
	if control is Button:
		(control as Button).text = tr(key)
	elif control is Label:
		(control as Label).text = tr(key)


func _set_localized_option_items(option: OptionButton, keys: PackedStringArray, selected_index: int) -> void:
	option.clear()
	option.set_meta("localization_item_keys", keys)
	for key in keys:
		option.add_item(tr(key))
	if selected_index >= 0 and selected_index < option.item_count:
		option.select(selected_index)


func _refresh_localized_controls(node: Node) -> void:
	if node.has_meta("localization_key") and node is Control:
		_set_localized_control_text(node as Control, str(node.get_meta("localization_key")))
	if node is OptionButton and node.has_meta("localization_item_keys"):
		var option := node as OptionButton
		var keys: PackedStringArray = option.get_meta("localization_item_keys")
		_set_localized_option_items(option, keys, option.selected)
	for child in node.get_children():
		_refresh_localized_controls(child)


func _apply_game_language(preference: String, save_preference: bool = true, rebuild_menu: bool = true) -> void:
	_language_preference = _normalize_language_preference(preference)
	var resolved: String = _resolve_language_preference(_language_preference)
	# The game stores the Latin American Spanish preference as es-419.
	# Godot 4.7 uses its generic Spanish locale internally ("es").
	TranslationServer.set_locale("en" if resolved == LANGUAGE_PREFERENCE_ENGLISH else "es")
	if save_preference:
		_save_debug_preferences()
	if _hud_root != null:
		_refresh_localized_controls(_hud_root)
	if rebuild_menu and _menu_visible and _menu_layer != null and _menu_layer.visible:
		_build_menu_page(_menu_page)


func _on_language_selected(index: int) -> void:
	var preferences: Array[String] = [
		LANGUAGE_PREFERENCE_AUTOMATIC,
		LANGUAGE_PREFERENCE_SPANISH_LATAM,
		LANGUAGE_PREFERENCE_ENGLISH
	]
	if index < 0 or index >= preferences.size():
		return
	_apply_game_language(preferences[index])


func _get_mining_profile_name(profile: Dictionary, voxel_id: int = -1) -> String:
	var name_key: String = str(profile.get("name_key", "BLOCK_UNKNOWN_NAME"))
	if name_key == "BLOCK_UNKNOWN_NAME":
		return tr(name_key).format({"id": voxel_id})
	return tr(name_key)


func _get_msaa_3d_label(value: int) -> String:
	match value:
		Viewport.MSAA_2X:
			return "2x"
		Viewport.MSAA_4X:
			return "4x"
		_:
			return tr("AA_OPTION_DISABLED")


func _get_screen_space_aa_label(value: int) -> String:
	match value:
		Viewport.SCREEN_SPACE_AA_SMAA:
			return "SMAA 1x"
		Viewport.SCREEN_SPACE_AA_FXAA:
			return "FXAA"
		_:
			return tr("AA_OPTION_DISABLED")


func _load_debug_preferences() -> void:
	var config := ConfigFile.new()
	if config.load("user://deepstar_settings.cfg") == OK:
		_visual_slice_voxel_seeded = bool(config.get_value("world", "visual_slice_voxel_seeded", false))
		_block_outline_enabled = bool(
			config.get_value("debug", "block_outline_enabled", true)
		)
		_resolution_3d_scale = float(
			config.get_value("graphics", "resolution_3d_scale", 1.0)
		)
		_antialiasing_mode_index = int(
			config.get_value("graphics", "antialiasing_mode_index", 0)
		)
		_joystick_size = float(config.get_value("controls", "joystick_size", DEFAULT_JOYSTICK_SIZE))
		_jump_button_size = float(config.get_value("controls", "jump_button_size", DEFAULT_JUMP_BUTTON_SIZE))
		_joystick_center_ratio = config.get_value("controls", "joystick_center_ratio", DEFAULT_JOYSTICK_CENTER_RATIO)
		_jump_center_ratio = config.get_value("controls", "jump_center_ratio", DEFAULT_JUMP_CENTER_RATIO)
		_look_sensitivity = float(config.get_value("controls", "look_sensitivity", DEFAULT_LOOK_SENSITIVITY))
		_language_preference = _normalize_language_preference(str(config.get_value("language", "preferred_language", LANGUAGE_PREFERENCE_AUTOMATIC)))
	_resolution_3d_scale = clampf(_resolution_3d_scale, 0.70, 1.0)
	_antialiasing_mode_index = clampi(_antialiasing_mode_index, 0, ANTIALIASING_OPTION_KEYS.size() - 1)
	_joystick_size = clampf(_joystick_size, MIN_JOYSTICK_SIZE, MAX_JOYSTICK_SIZE)
	_jump_button_size = clampf(_jump_button_size, MIN_JUMP_BUTTON_SIZE, MAX_JUMP_BUTTON_SIZE)
	_look_sensitivity = clampf(_look_sensitivity, 0.0010, 0.0050)
	_joystick_center_ratio = _joystick_center_ratio.clamp(Vector2.ZERO, Vector2.ONE)
	_jump_center_ratio = _jump_center_ratio.clamp(Vector2.ZERO, Vector2.ONE)
	get_viewport().scaling_3d_scale = _resolution_3d_scale
	_apply_antialiasing_mode()
	_apply_game_language(_language_preference, false, false)
	if _player != null:
		_player.call("set_look_sensitivity", _look_sensitivity)
	if _hud_root != null:
		_apply_mobile_controls_layout()


func _save_debug_preferences() -> void:
	var config := ConfigFile.new()
	config.set_value("language", "preferred_language", _language_preference)
	config.set_value("world", "visual_slice_voxel_seeded", _visual_slice_voxel_seeded)
	config.set_value("debug", "block_outline_enabled", _block_outline_enabled)
	config.set_value("graphics", "resolution_3d_scale", _resolution_3d_scale)
	config.set_value("graphics", "antialiasing_mode_index", _antialiasing_mode_index)
	config.set_value("controls", "joystick_size", _joystick_size)
	config.set_value("controls", "jump_button_size", _jump_button_size)
	config.set_value("controls", "joystick_center_ratio", _joystick_center_ratio)
	config.set_value("controls", "jump_center_ratio", _jump_center_ratio)
	config.set_value("controls", "look_sensitivity", _look_sensitivity)
	var error: Error = config.save("user://deepstar_settings.cfg")
	if error != OK:
		push_warning("Could not save Deepstar debug preferences: " + str(error))


func _apply_mobile_controls_layout() -> void:
	if _hud_root == null:
		return
	var viewport_size: Vector2 = _hud_root.size
	if viewport_size.x <= 0.0 or viewport_size.y <= 0.0:
		return
	if _joystick != null:
		var joystick_extent := Vector2(_joystick_size, _joystick_size)
		_joystick.custom_minimum_size = joystick_extent
		_joystick.size = joystick_extent
		_joystick.position = _position_from_center_ratio(
			_joystick_center_ratio, joystick_extent, viewport_size
		)
		if _movement_caption != null:
			_movement_caption.position = Vector2(
				_joystick.position.x,
				maxf(8.0, _joystick.position.y - 28.0)
			)
			_movement_caption.size = Vector2(_joystick_size, 22.0)
	if _jump_button != null:
		var jump_extent := Vector2(_jump_button_size, _jump_button_size)
		_jump_button.custom_minimum_size = jump_extent
		_jump_button.size = jump_extent
		_jump_button.position = _position_from_center_ratio(
			_jump_center_ratio, jump_extent, viewport_size
		)
	if _controls_layout_editing:
		_sync_layout_handles()


func _position_from_center_ratio(ratio: Vector2, extent: Vector2, viewport_size: Vector2) -> Vector2:
	var margin: float = 14.0
	var center := Vector2(ratio.x * viewport_size.x, ratio.y * viewport_size.y)
	var result := center - extent * 0.5
	result.x = clampf(result.x, margin, maxf(margin, viewport_size.x - extent.x - margin))
	result.y = clampf(result.y, margin, maxf(margin, viewport_size.y - extent.y - margin))
	return result


func _update_control_center_ratios() -> void:
	if _hud_root == null:
		return
	var viewport_size: Vector2 = _hud_root.size
	if viewport_size.x <= 0.0 or viewport_size.y <= 0.0:
		return
	if _joystick != null:
		_joystick_center_ratio = (_joystick.position + _joystick.size * 0.5) / viewport_size
	if _jump_button != null:
		_jump_center_ratio = (_jump_button.position + _jump_button.size * 0.5) / viewport_size


func _set_gameplay_hud_visible(visible_in_game: bool) -> void:
	var show_mobile_controls: bool = OS.has_feature("mobile") and (
		visible_in_game or _controls_layout_editing
	)
	if _joystick != null:
		_joystick.visible = show_mobile_controls
	if _jump_button != null:
		_jump_button.visible = show_mobile_controls
	if _movement_caption != null:
		_movement_caption.visible = show_mobile_controls
	if _look_hint != null:
		_look_hint.visible = OS.has_feature("mobile") and visible_in_game
	if _status_label != null:
		_status_label.visible = visible_in_game
	if _menu_button != null:
		_menu_button.visible = visible_in_game
	if _debug_toggle_button != null:
		_debug_toggle_button.visible = visible_in_game
	if _fps_label != null:
		_fps_label.visible = visible_in_game and _show_performance_hud


func _create_main_menu() -> void:
	_menu_layer = CanvasLayer.new()
	_menu_layer.name = "MainMenuLayer"
	_menu_layer.layer = 30
	_menu_layer.process_mode = Node.PROCESS_MODE_ALWAYS
	_menu_layer.visible = false
	add_child(_menu_layer)

	_menu_root = Control.new()
	_menu_root.name = "MainMenuRoot"
	_menu_root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_menu_root.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_menu_layer.add_child(_menu_root)

	_menu_backdrop = ColorRect.new()
	_menu_backdrop.name = "MenuBackdrop"
	_menu_backdrop.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_menu_backdrop.color = Color(0.012, 0.028, 0.052, 0.88)
	_menu_backdrop.mouse_filter = Control.MOUSE_FILTER_STOP
	_menu_root.add_child(_menu_backdrop)

	_menu_panel = PanelContainer.new()
	_menu_panel.name = "MenuPanel"
	_menu_panel.mouse_filter = Control.MOUSE_FILTER_STOP
	var panel_style := StyleBoxFlat.new()
	panel_style.bg_color = Color(0.025, 0.055, 0.085, 0.98)
	panel_style.border_color = Color(0.40, 0.66, 0.82, 0.96)
	panel_style.set_border_width_all(2)
	panel_style.set_corner_radius_all(18)
	panel_style.content_margin_left = 24.0
	panel_style.content_margin_right = 24.0
	panel_style.content_margin_top = 20.0
	panel_style.content_margin_bottom = 20.0
	_menu_panel.add_theme_stylebox_override("panel", panel_style)
	_menu_root.add_child(_menu_panel)

	var panel_column := VBoxContainer.new()
	panel_column.add_theme_constant_override("separation", 12)
	panel_column.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	panel_column.size_flags_vertical = Control.SIZE_EXPAND_FILL
	_menu_panel.add_child(panel_column)

	_menu_title = Label.new()
	_menu_title.text = tr("GAME_TITLE")
	_menu_title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_menu_title.add_theme_font_size_override("font_size", 29)
	_menu_title.add_theme_color_override("font_color", Color(0.92, 0.96, 1.0))
	panel_column.add_child(_menu_title)

	_menu_subtitle = Label.new()
	_menu_subtitle.text = tr("MENU_PROTOTYPE_SUBTITLE")
	_menu_subtitle.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_menu_subtitle.add_theme_font_size_override("font_size", 12)
	_menu_subtitle.add_theme_color_override("font_color", Color(0.63, 0.77, 0.88))
	panel_column.add_child(_menu_subtitle)

	var separator := HSeparator.new()
	panel_column.add_child(separator)

	_menu_scroll = ScrollContainer.new()
	_menu_scroll.name = "MenuScroll"
	_menu_scroll.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_menu_scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	_menu_scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	_menu_scroll.vertical_scroll_mode = ScrollContainer.SCROLL_MODE_AUTO
	panel_column.add_child(_menu_scroll)

	_menu_content = VBoxContainer.new()
	_menu_content.name = "MenuContent"
	_menu_content.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_menu_content.add_theme_constant_override("separation", 10)
	_menu_scroll.add_child(_menu_content)

	_menu_footer_separator = HSeparator.new()
	_menu_footer_separator.name = "MenuFooterSeparator"
	_menu_footer_separator.visible = false
	panel_column.add_child(_menu_footer_separator)

	_menu_footer = HBoxContainer.new()
	_menu_footer.name = "MenuFooter"
	_menu_footer.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_menu_footer.add_theme_constant_override("separation", 10)
	_menu_footer.visible = false
	panel_column.add_child(_menu_footer)

	_menu_root.resized.connect(_layout_menu_panel)
	_layout_menu_panel()
	call_deferred("_show_main_menu", false)


func _layout_menu_panel() -> void:
	if _menu_panel == null or _menu_root == null:
		return
	var viewport_size: Vector2 = _menu_root.size
	if viewport_size.x <= 0.0 or viewport_size.y <= 0.0:
		return
	var panel_size := Vector2(560.0, 440.0)
	match _menu_page:
		"settings":
			panel_size = Vector2(560.0, 400.0)
		"controls":
			panel_size = Vector2(620.0, 600.0)
		"graphics":
			panel_size = Vector2(600.0, 520.0)
	var available_height: float = maxf(180.0, viewport_size.y - 28.0)
	if _controls_layout_editing:
		panel_size = Vector2(minf(720.0, viewport_size.x - 28.0), minf(210.0, available_height))
	else:
		panel_size.x = minf(panel_size.x, maxf(300.0, viewport_size.x - 28.0))
		panel_size.y = minf(panel_size.y, available_height)
	_menu_panel.position = Vector2(
		(viewport_size.x - panel_size.x) * 0.5,
		14.0 if _controls_layout_editing else (viewport_size.y - panel_size.y) * 0.5
	)
	_menu_panel.custom_minimum_size = panel_size
	_menu_panel.size = panel_size
	if _controls_layout_editing:
		_menu_backdrop.color = Color(0.008, 0.018, 0.028, 0.20)
		_menu_backdrop.mouse_filter = Control.MOUSE_FILTER_IGNORE
	else:
		_menu_backdrop.color = Color(0.012, 0.028, 0.052, 0.88)
		_menu_backdrop.mouse_filter = Control.MOUSE_FILTER_STOP


func _show_main_menu(_opened_from_game: bool = true) -> void:
	if _benchmark_running or _menu_layer == null or _is_exiting:
		return
	if _player != null:
		_player.call("cancel_active_input")
	if _joystick != null and _joystick.has_method("release_input"):
		_joystick.call("release_input")
	if _mining_active:
		_set_mining_active(false)
	_save_modified_blocks()
	_menu_visible = true
	_controls_layout_editing = false
	_remove_layout_handles()
	if _debug_panel != null:
		_debug_panel.visible = false
	_set_gameplay_hud_visible(false)
	if not OS.has_feature("mobile"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	get_tree().paused = true
	_menu_layer.visible = true
	_build_menu_page("main")
	_record_debug_event("Menú principal/pausa abierto.")


func _resume_game() -> void:
	if _controls_layout_editing:
		_finish_controls_layout_editing()
	_menu_visible = false
	_menu_layer.visible = false
	_set_gameplay_hud_visible(true)
	if _debug_panel != null:
		_debug_panel.visible = false
	get_tree().paused = false
	if not _visual_slice_voxel_seeded and not _visual_slice_voxel_seed_started:
		_visual_slice_voxel_seed_started = true
		call_deferred("_seed_visual_slice_voxels")
	_has_entered_world = true
	_record_debug_event("Entrada al mundo: controles y simulación activos.")
	if not OS.has_feature("mobile"):
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _build_menu_page(page: String) -> void:
	if _menu_content == null:
		return
	_controls_layout_editing = false
	_remove_layout_handles()
	_menu_page = page
	_set_gameplay_hud_visible(false)
	_menu_scroll.visible = true
	_menu_scroll.scroll_vertical = 0
	_layout_edit_button = null
	for child in _menu_content.get_children():
		_menu_content.remove_child(child)
		child.queue_free()
	_clear_menu_footer()

	match page:
		"main":
			_menu_title.text = tr("GAME_TITLE")
			_menu_subtitle.text = tr("MENU_WORLD_TAGLINE")
			_add_menu_button(
				tr("MENU_ENTER_WORLD") if not _has_entered_world else tr("MENU_CONTINUE"),
				_resume_game,
				Color(0.10, 0.39, 0.54)
			)
			_add_menu_button(
				tr("MENU_SETTINGS"),
				func() -> void: _build_menu_page("settings"),
				Color(0.15, 0.26, 0.38)
			)
			_add_menu_footer_button(tr("MENU_EXIT_PROTOTYPE"), _save_and_exit, Color(0.28, 0.20, 0.22))
			var note := Label.new()
			note.text = tr("MENU_TECHNICAL_NOTE")
			note.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
			note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			note.add_theme_font_size_override("font_size", 12)
			note.add_theme_color_override("font_color", Color(0.66, 0.77, 0.84))
			_menu_content.add_child(note)
		"settings":
			_menu_title.text = tr("SETTINGS_TITLE")
			_menu_subtitle.text = tr("SETTINGS_SUBTITLE")
			var language_label := Label.new()
			language_label.text = tr("SETTINGS_LANGUAGE_LABEL")
			_menu_content.add_child(language_label)
			var language_option := OptionButton.new()
			_set_localized_option_items(language_option, PackedStringArray(["LANGUAGE_AUTOMATIC", "LANGUAGE_SPANISH_LATAM", "LANGUAGE_ENGLISH"]), _get_language_option_index())
			language_option.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			language_option.item_selected.connect(_on_language_selected)
			_menu_content.add_child(language_option)
			_add_menu_button(
				tr("SETTINGS_TOUCH_CONTROLS"),
				func() -> void: _build_menu_page("controls"),
				Color(0.10, 0.36, 0.48)
			)
			_add_menu_button(
				tr("SETTINGS_SCREEN_GRAPHICS"),
				func() -> void: _build_menu_page("graphics"),
				Color(0.15, 0.26, 0.38)
			)
			_add_menu_footer_button(tr("MENU_BACK_MAIN"), func() -> void: _build_menu_page("main"), Color(0.25, 0.29, 0.34))
		"controls":
			_menu_title.text = tr("CONTROLS_TITLE")
			_menu_subtitle.text = tr("CONTROLS_SUBTITLE")
			_add_menu_slider(
				tr("CONTROL_JOYSTICK_SIZE"),
				_joystick_size,
				MIN_JOYSTICK_SIZE,
				MAX_JOYSTICK_SIZE,
				8.0,
				"",
				0,
				Callable(self, "_on_joystick_size_changed")
			)
			_add_menu_slider(
				tr("CONTROL_JUMP_BUTTON_SIZE"),
				_jump_button_size,
				MIN_JUMP_BUTTON_SIZE,
				MAX_JUMP_BUTTON_SIZE,
				8.0,
				"",
				0,
				Callable(self, "_on_jump_button_size_changed")
			)
			_add_menu_slider(
				tr("CONTROL_CAMERA_SENSITIVITY"),
				_look_sensitivity,
				0.0010,
				0.0050,
				0.00025,
				"",
				5,
				Callable(self, "_on_look_sensitivity_changed")
			)
			_layout_edit_button = _add_menu_button(
				tr("CONTROL_EDIT_POSITIONS"),
				_begin_controls_layout_editing,
				Color(0.10, 0.39, 0.48)
			)
			_add_menu_footer_button(tr("CONTROL_RESET"), _reset_controls_layout, Color(0.25, 0.29, 0.34))
			_add_menu_footer_button(tr("CONTROL_BACK_SETTINGS"), func() -> void: _build_menu_page("settings"), Color(0.25, 0.29, 0.34))
			var hint := Label.new()
			hint.text = tr("CONTROL_HINT")
			hint.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			hint.add_theme_font_size_override("font_size", 12)
			hint.add_theme_color_override("font_color", Color(0.68, 0.79, 0.86))
			_menu_content.add_child(hint)
		"graphics":
			_menu_title.text = tr("GRAPHICS_TITLE")
			_menu_subtitle.text = tr("GRAPHICS_SUBTITLE")
			var scale_label := Label.new()
			scale_label.text = tr("GRAPHICS_RESOLUTION")
			_menu_content.add_child(scale_label)
			var scale_option := OptionButton.new()
			_set_localized_option_items(scale_option, PackedStringArray(["GRAPHICS_RESOLUTION_NATIVE", "GRAPHICS_RESOLUTION_BALANCED", "GRAPHICS_RESOLUTION_PERFORMANCE"]), 0)
			var scale_index: int = 0
			if is_equal_approx(_resolution_3d_scale, 0.85):
				scale_index = 1
			elif is_equal_approx(_resolution_3d_scale, 0.70):
				scale_index = 2
			scale_option.select(scale_index)
			scale_option.item_selected.connect(_on_resolution_scale_selected)
			_menu_content.add_child(scale_option)
			var aa_label := Label.new()
			aa_label.text = tr("GRAPHICS_AA_LABEL")
			_menu_content.add_child(aa_label)
			var aa_option := OptionButton.new()
			_set_localized_option_items(aa_option, PackedStringArray(ANTIALIASING_OPTION_KEYS), _antialiasing_mode_index)
			aa_option.item_selected.connect(_on_antialiasing_mode_selected)
			_menu_content.add_child(aa_option)
			_add_menu_footer_button(tr("GRAPHICS_BACK_SETTINGS"), func() -> void: _build_menu_page("settings"), Color(0.25, 0.29, 0.34))
	_layout_menu_panel()




func _add_menu_button(label_text: String, callback: Callable, color: Color) -> Button:
	var button := _make_hud_button(label_text, Vector2(0.0, 48.0), color)
	button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	button.add_theme_font_size_override("font_size", 16)
	button.pressed.connect(callback)
	_menu_content.add_child(button)
	return button


func _clear_menu_footer() -> void:
	if _menu_footer == null:
		return
	for child in _menu_footer.get_children():
		_menu_footer.remove_child(child)
		child.queue_free()
	_menu_footer.visible = false
	_menu_footer_separator.visible = false


func _add_menu_footer_button(label_text: String, callback: Callable, color: Color) -> Button:
	var button := _make_hud_button(label_text, Vector2(0.0, 52.0), color)
	button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	button.custom_minimum_size = Vector2(0.0, 52.0)
	button.add_theme_font_size_override("font_size", 15)
	button.pressed.connect(callback)
	_menu_footer.add_child(button)
	_menu_footer.visible = true
	_menu_footer_separator.visible = true
	return button


func _add_menu_slider(
	label_text: String,
	initial_value: float,
	minimum: float,
	maximum: float,
	step_value: float,
	suffix: String,
	decimals: int,
	callback: Callable
) -> HSlider:
	var value_label := Label.new()
	value_label.text = label_text + ": " + _format_control_slider_value(initial_value, decimals) + suffix
	value_label.add_theme_color_override("font_color", Color(0.88, 0.93, 0.98))
	_menu_content.add_child(value_label)
	var slider := HSlider.new()
	slider.min_value = minimum
	slider.max_value = maximum
	slider.step = step_value
	slider.value = initial_value
	slider.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	slider.custom_minimum_size = Vector2(0.0, 34.0)
	slider.value_changed.connect(func(value: float) -> void:
		value_label.text = label_text + ": " + _format_control_slider_value(value, decimals) + suffix
		callback.call(value)
	)
	slider.drag_ended.connect(func(_changed: bool) -> void:
		_save_debug_preferences()
	)
	_menu_content.add_child(slider)
	return slider


func _format_control_slider_value(value: float, decimals: int) -> String:
	if decimals <= 0:
		return str(int(round(value)))
	return ("%.5f" % value)


func _on_joystick_size_changed(value: float) -> void:
	_joystick_size = clampf(value, MIN_JOYSTICK_SIZE, MAX_JOYSTICK_SIZE)
	_apply_mobile_controls_layout()


func _on_jump_button_size_changed(value: float) -> void:
	_jump_button_size = clampf(value, MIN_JUMP_BUTTON_SIZE, MAX_JUMP_BUTTON_SIZE)
	_apply_mobile_controls_layout()


func _on_look_sensitivity_changed(value: float) -> void:
	_look_sensitivity = clampf(value, 0.0010, 0.0050)
	if _player != null:
		_player.call("set_look_sensitivity", _look_sensitivity)


func _reset_controls_layout() -> void:
	_joystick_size = DEFAULT_JOYSTICK_SIZE
	_jump_button_size = DEFAULT_JUMP_BUTTON_SIZE
	_joystick_center_ratio = DEFAULT_JOYSTICK_CENTER_RATIO
	_jump_center_ratio = DEFAULT_JUMP_CENTER_RATIO
	_look_sensitivity = DEFAULT_LOOK_SENSITIVITY
	if _player != null:
		_player.call("set_look_sensitivity", _look_sensitivity)
	_apply_mobile_controls_layout()
	_save_debug_preferences()
	_build_menu_page("controls")


func _begin_controls_layout_editing() -> void:
	_controls_layout_editing = true
	if _joystick != null:
		_joystick.visible = true
	if _jump_button != null:
		_jump_button.visible = true
	if _movement_caption != null:
		_movement_caption.visible = true
	for child in _menu_content.get_children():
		_menu_content.remove_child(child)
		child.queue_free()
	_menu_subtitle.text = tr("CONTROL_EDIT_SUBTITLE")
	_menu_scroll.visible = false
	_clear_menu_footer()
	var finish_button := _add_menu_footer_button(
		tr("CONTROL_FINISH_SAVE"),
		_finish_controls_layout_editing,
		Color(0.10, 0.39, 0.48)
	)
	finish_button.custom_minimum_size.y = 54.0
	_layout_menu_panel()
	_create_layout_drag_handles()


func _finish_controls_layout_editing() -> void:
	if not _controls_layout_editing:
		return
	_update_control_center_ratios()
	_controls_layout_editing = false
	_remove_layout_handles()
	_set_gameplay_hud_visible(false)
	_apply_mobile_controls_layout()
	_save_debug_preferences()
	_build_menu_page("controls")


func _create_layout_drag_handles() -> void:
	_remove_layout_handles()
	if _joystick != null:
		_joystick_layout_handle = _create_layout_drag_handle(_joystick, tr("CONTROL_MOVE_JOYSTICK"))
	if _jump_button != null:
		_jump_layout_handle = _create_layout_drag_handle(_jump_button, tr("CONTROL_MOVE_JUMP"))


func _create_layout_drag_handle(target: Control, label_text: String) -> Control:
	var handle := PanelContainer.new()
	handle.name = label_text.replace(" ", "") + "DragHandle"
	handle.mouse_filter = Control.MOUSE_FILTER_STOP
	handle.z_index = 100
	var style := StyleBoxFlat.new()
	style.bg_color = Color(0.08, 0.42, 0.58, 0.46)
	style.border_color = Color(0.75, 0.94, 1.0, 0.98)
	style.set_border_width_all(3)
	style.set_corner_radius_all(16)
	handle.add_theme_stylebox_override("panel", style)
	var label := Label.new()
	label.text = "↕\n" + label_text
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	label.add_theme_font_size_override("font_size", 15)
	label.add_theme_color_override("font_color", Color.WHITE)
	label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	handle.add_child(label)
	_menu_root.add_child(handle)
	handle.position = target.position
	handle.size = target.size
	var drag_state: Dictionary = {"touch_index": -1, "mouse_active": false}
	handle.gui_input.connect(func(event: InputEvent) -> void:
		_handle_layout_drag_event(event, target, handle, drag_state)
	)
	return handle


func _handle_layout_drag_event(
	event: InputEvent,
	target: Control,
	handle: Control,
	drag_state: Dictionary
) -> void:
	if event is InputEventScreenTouch:
		if event.pressed and int(drag_state.get("touch_index", -1)) == -1:
			drag_state["touch_index"] = event.index
			handle.accept_event()
		elif not event.pressed and int(drag_state.get("touch_index", -1)) == event.index:
			drag_state["touch_index"] = -1
			_update_control_center_ratios()
			_save_debug_preferences()
			handle.accept_event()
	elif event is InputEventScreenDrag and int(drag_state.get("touch_index", -1)) == event.index:
		target.position += event.relative
		_clamp_control_position(target)
		handle.position = target.position
		handle.size = target.size
		handle.accept_event()
	elif event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		drag_state["mouse_active"] = event.pressed
		if not event.pressed:
			_update_control_center_ratios()
			_save_debug_preferences()
		handle.accept_event()
	elif event is InputEventMouseMotion and bool(drag_state.get("mouse_active", false)):
		target.position += event.relative
		_clamp_control_position(target)
		handle.position = target.position
		handle.size = target.size
		handle.accept_event()


func _clamp_control_position(target: Control) -> void:
	var viewport_size: Vector2 = _hud_root.size
	var margin: float = 14.0
	target.position.x = clampf(target.position.x, margin, maxf(margin, viewport_size.x - target.size.x - margin))
	target.position.y = clampf(target.position.y, margin, maxf(margin, viewport_size.y - target.size.y - margin))


func _sync_layout_handles() -> void:
	if is_instance_valid(_joystick_layout_handle) and _joystick != null:
		_joystick_layout_handle.position = _joystick.position
		_joystick_layout_handle.size = _joystick.size
	if is_instance_valid(_jump_layout_handle) and _jump_button != null:
		_jump_layout_handle.position = _jump_button.position
		_jump_layout_handle.size = _jump_button.size


func _remove_layout_handles() -> void:
	if is_instance_valid(_joystick_layout_handle):
		_joystick_layout_handle.queue_free()
	_joystick_layout_handle = null
	if is_instance_valid(_jump_layout_handle):
		_jump_layout_handle.queue_free()
	_jump_layout_handle = null


func _get_mining_profile(voxel_id: int) -> Dictionary:
	if MINING_PROFILES.has(voxel_id):
		return MINING_PROFILES[voxel_id]
	return {
		"name_key": "BLOCK_UNKNOWN_NAME",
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
		_update_status_message(tr("STATUS_BLOCK_MINED").format({"resource": profile_name}))
		_save_modified_blocks()

	_mining_work.erase(position)
	_current_mining_voxel_id = -1


func _update_status_message(message: String) -> void:
	if _status_label != null:
		_status_label.remove_meta("localization_key")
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
		"content_scale_mode": str(ProjectSettings.get_setting("display/window/stretch/mode", "disabled")),
		"content_scale_aspect": str(ProjectSettings.get_setting("display/window/stretch/aspect", "keep")),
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
		"save_database": "user://deepstar_prototype_world.sqlite",
		"visual_voxel_material_ids": {"stone": 1, "soil": 2, "gravel": 3, "coal": 4, "copper": 5, "iron": 6},
		"visual_slice_robot_reference_height_m": 1.85
	}
	if _terrain != null:
		terrain_info["stream_statistics"] = str(_terrain.call("get_statistics"))

	return {
		"report_version": 1,
		"generated_at_utc": Time.get_datetime_string_from_system(true),
		"game": {
			"name": str(ProjectSettings.get_setting("application/config/name")),
			"prototype_build": "android-visual-slice-040",
			"prototype_version": "0.4.0",
			"visual_slice_enabled": _visual_slice_root != null,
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
			"antialiasing_mode": _get_antialiasing_label(),
			"joystick_size": _joystick_size,
			"jump_button_size": _jump_button_size,
			"joystick_center_ratio": str(_joystick_center_ratio),
			"jump_center_ratio": str(_jump_center_ratio),
			"look_sensitivity": _look_sensitivity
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
	if what == NOTIFICATION_WM_CLOSE_REQUEST:
		_save_and_exit()
	elif what == NOTIFICATION_WM_GO_BACK_REQUEST:
		if _menu_visible:
			if _controls_layout_editing:
				_finish_controls_layout_editing()
			elif _menu_page != "main":
				_build_menu_page("main")
			else:
				_save_and_exit()
		else:
			_show_main_menu()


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
