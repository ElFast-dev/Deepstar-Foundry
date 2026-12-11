extends Node3D
## Small technical scene used to validate Godot + Voxel Tools on Android.
## Voxel classes are instantiated through ClassDB after the bootstrap autoload
## has loaded the native extension. This avoids GDScript compile-order coupling.

const PLAYER_SCENE: PackedScene = preload("res://scenes/player.tscn")
const VIEW_DISTANCE: int = 32
const AUTOSAVE_INTERVAL: float = 20.0
const EXCAVATION_RANGE: float = 7.0

var _terrain: Node3D
var _player: CharacterBody3D
var _camera: Camera3D
var _status_label: Label
var _is_exiting: bool = false


func _ready() -> void:
	_create_environment()
	if not _create_voxel_terrain():
		push_error("Prototype stopped: VoxelTerrain could not be initialized.")
		get_tree().quit(1)
		return
	_create_player()
	_create_hud()
	_start_autosave_timer()
	print("Deepstar Foundry: prototype world and player initialized.")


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
	# Keep the first mobile test lightweight. Shadows can be measured later.
	sun.shadow_enabled = false
	add_child(sun)


func _instantiate_voxel_class(class_name: String) -> Object:
	if not ClassDB.class_exists(class_name):
		push_error("Voxel Tools class is not registered: " + class_name)
		return null

	var instance: Object = ClassDB.instantiate(class_name)
	if instance == null:
		push_error("Could not instantiate Voxel Tools class: " + class_name)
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

	# Voxel ID 0 is air; solid ground uses ID 1.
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

	# Use CPU generation in the first test. TYPE is the blocky voxel channel.
	var generator := _instantiate_voxel_class("VoxelGeneratorFlat") as Resource
	if generator == null:
		return false
	var type_channel: int = ClassDB.class_get_integer_constant("VoxelBuffer", "CHANNEL_TYPE")
	generator.set("channel", type_channel)
	generator.set("height", 0.0)
	generator.set("voxel_type", 1)
	_terrain.set("generator", generator)

	# Only modified blocks are stored; untouched terrain is regenerated.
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
	_player = PLAYER_SCENE.instantiate()
	_player.name = "Player"
	_player.position = Vector3(0.0, 8.0, 0.0)
	_player.mine_requested.connect(_excavate_target)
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
	add_child(canvas)

	_status_label = Label.new()
	_status_label.position = Vector2(18.0, 16.0)
	_status_label.text = (
		"DEEPSTAR FOUNDRY — PROTOTIPO TÉCNICO\n"
		+ "PC: WASD + ratón | Clic izquierdo: excavar | ESC: liberar ratón\n"
		+ "Móvil: arrastra a la izquierda para moverte; desliza a la derecha para mirar; "
		+ "toque derecho para excavar; esquina inferior derecha para saltar."
	)
	_status_label.add_theme_color_override("font_color", Color(1.0, 1.0, 1.0))
	_status_label.add_theme_color_override("font_shadow_color", Color(0.0, 0.0, 0.0, 0.9))
	_status_label.add_theme_constant_override("shadow_offset_x", 1)
	_status_label.add_theme_constant_override("shadow_offset_y", 1)
	canvas.add_child(_status_label)


func _excavate_target() -> void:
	if _terrain == null or _camera == null:
		return

	var voxel_tool: Object = _terrain.call("get_voxel_tool")
	var type_channel: int = ClassDB.class_get_integer_constant("VoxelBuffer", "CHANNEL_TYPE")
	voxel_tool.set("channel", type_channel)

	var ray_origin: Vector3 = _camera.global_position
	var ray_direction: Vector3 = -_camera.global_basis.z
	var hit = voxel_tool.call("raycast", ray_origin, ray_direction, EXCAVATION_RANGE)

	if hit == null:
		_status_label.text = "No hay un bloque dentro del alcance de excavación."
		return

	var hit_position: Vector3i = hit.get("position")
	voxel_tool.call("set_voxel", hit_position, 0)
	_status_label.text = "Bloque excavado en " + str(hit_position)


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
