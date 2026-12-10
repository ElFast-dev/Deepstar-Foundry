extends Node3D
## Small technical scene used to validate Godot + Voxel Tools on Android.
## It intentionally starts with a flat test world, not the final planet generator.

const PLAYER_SCENE: PackedScene = preload("res://scenes/player.tscn")
const VIEW_DISTANCE: int = 32
const AUTOSAVE_INTERVAL: float = 20.0
const EXCAVATION_RANGE: float = 7.0

var _terrain: VoxelTerrain
var _player: CharacterBody3D
var _camera: Camera3D
var _status_label: Label
var _is_exiting: bool = false


func _ready() -> void:
	_create_environment()
	_create_voxel_terrain()
	_create_player()
	_create_hud()
	_start_autosave_timer()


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


func _create_voxel_terrain() -> void:
	_terrain = VoxelTerrain.new()
	_terrain.name = "VoxelTerrain"
	_terrain.mesh_block_size = 16
	_terrain.max_view_distance = VIEW_DISTANCE
	_terrain.generate_collisions = true
	_terrain.use_gpu_generation = false

	var library := VoxelBlockyLibrary.new()

	# Voxel ID 0 is air; solid ground uses ID 1.
	var air_model := VoxelBlockyModelEmpty.new()
	library.add_model(air_model)

	var ground_model := VoxelBlockyModelCube.new()
	ground_model.color = Color(0.46, 0.49, 0.51, 1.0)
	ground_model.collision_aabbs = [AABB(Vector3.ZERO, Vector3.ONE)]
	library.add_model(ground_model)
	library.bake()

	var mesher := VoxelMesherBlocky.new()
	mesher.library = library
	_terrain.mesher = mesher

	# The first test uses CPU-generated flat terrain to isolate plugin,
	# chunk streaming, collision and edit behavior from GPU compute support.
	var generator := VoxelGeneratorFlat.new()
	generator.channel = VoxelBuffer.CHANNEL_TYPE
	generator.height = 0.0
	generator.voxel_type = 1
	_terrain.generator = generator

	# Only modified blocks are stored; untouched terrain is regenerated.
	var stream := VoxelStreamSQLite.new()
	stream.database_path = "user://deepstar_prototype_world.sqlite"
	_terrain.stream = stream

	var terrain_material := StandardMaterial3D.new()
	terrain_material.vertex_color_use_as_albedo = true
	terrain_material.roughness = 0.95
	_terrain.material_override = terrain_material

	add_child(_terrain)


func _create_player() -> void:
	_player = PLAYER_SCENE.instantiate()
	_player.name = "Player"
	_player.position = Vector3(0.0, 8.0, 0.0)
	_player.mine_requested.connect(_excavate_target)
	add_child(_player)
	_camera = _player.get_node("Camera3D") as Camera3D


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

	var voxel_tool := _terrain.get_voxel_tool()
	voxel_tool.channel = VoxelBuffer.CHANNEL_TYPE

	var ray_origin: Vector3 = _camera.global_position
	var ray_direction: Vector3 = -_camera.global_basis.z
	var hit = voxel_tool.raycast(ray_origin, ray_direction, EXCAVATION_RANGE)

	if hit == null:
		_status_label.text = "No hay un bloque dentro del alcance de excavación."
		return

	voxel_tool.set_voxel(hit.position, 0)
	_status_label.text = "Bloque excavado en " + str(hit.position)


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
		_terrain.save_modified_blocks()


func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_CLOSE_REQUEST or what == NOTIFICATION_WM_GO_BACK_REQUEST:
		_save_and_exit()


func _save_and_exit() -> void:
	if _is_exiting:
		return
	_is_exiting = true

	if _terrain != null:
		var tracker = _terrain.save_modified_blocks()
		if tracker != null:
			while not tracker.is_complete():
				await get_tree().process_frame

	get_tree().quit()
