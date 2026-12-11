extends CharacterBody3D
## Provisional controller for the first Deepstar Foundry prototype.
## The capsule is a temporary 2 m character placeholder; final robot visuals come later.

signal mine_requested

const MOVE_SPEED: float = 4.5
const JUMP_SPEED: float = 4.8
const LOOK_SENSITIVITY: float = 0.0025
const TOUCH_MOVE_RADIUS: float = 82.0
const MOBILE_LEFT_ZONE: float = 0.48
const MOBILE_JUMP_ZONE_Y: float = 0.78

@onready var camera: Camera3D = $Camera3D

var _move_touch_index: int = -1
var _look_touch_index: int = -1
var _jump_touch_index: int = -1
var _move_touch_origin: Vector2 = Vector2.ZERO
var _touch_move_vector: Vector2 = Vector2.ZERO
var _look_touch_moved: bool = false
var _jump_buffered: bool = false


func _ready() -> void:
	_install_default_input_map()
	_add_voxel_viewer()

	if not OS.has_feature("mobile"):
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _install_default_input_map() -> void:
	_add_key_action("move_left", KEY_A)
	_add_key_action("move_right", KEY_D)
	_add_key_action("move_forward", KEY_W)
	_add_key_action("move_back", KEY_S)
	_add_key_action("jump", KEY_SPACE)


func _add_key_action(action_name: String, key_code: int) -> void:
	if not InputMap.has_action(action_name):
		InputMap.add_action(action_name)

	var event := InputEventKey.new()
	event.physical_keycode = key_code
	InputMap.action_add_event(action_name, event)


func _add_voxel_viewer() -> void:
	var viewer := VoxelViewer.new()
	viewer.name = "VoxelViewer"
	viewer.view_distance = 32
	viewer.requires_visuals = true
	viewer.requires_collisions = true
	camera.add_child(viewer)


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == KEY_ESCAPE:
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
			return

	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			if Input.mouse_mode != Input.MOUSE_MODE_CAPTURED:
				Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
				return
			mine_requested.emit()
		return

	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		_apply_look(event.relative)
		return

	if event is InputEventScreenTouch:
		_handle_screen_touch(event)
		return

	if event is InputEventScreenDrag:
		_handle_screen_drag(event)


func _handle_screen_touch(event: InputEventScreenTouch) -> void:
	var screen_size: Vector2 = get_viewport().get_visible_rect().size

	if event.pressed:
		if event.position.x < screen_size.x * MOBILE_LEFT_ZONE and _move_touch_index == -1:
			_move_touch_index = event.index
			_move_touch_origin = event.position
			_touch_move_vector = Vector2.ZERO
		elif event.position.y > screen_size.y * MOBILE_JUMP_ZONE_Y and _jump_touch_index == -1:
			_jump_touch_index = event.index
			_jump_buffered = true
		elif _look_touch_index == -1:
			_look_touch_index = event.index
			_look_touch_moved = false
	else:
		if event.index == _move_touch_index:
			_move_touch_index = -1
			_touch_move_vector = Vector2.ZERO
		elif event.index == _look_touch_index:
			if not _look_touch_moved:
				mine_requested.emit()
			_look_touch_index = -1
			_look_touch_moved = false
		elif event.index == _jump_touch_index:
			_jump_touch_index = -1


func _handle_screen_drag(event: InputEventScreenDrag) -> void:
	if event.index == _move_touch_index:
		var drag: Vector2 = (event.position - _move_touch_origin) / TOUCH_MOVE_RADIUS
		_touch_move_vector = Vector2(
			clampf(drag.x, -1.0, 1.0),
			clampf(-drag.y, -1.0, 1.0)
		)
	elif event.index == _look_touch_index:
		if event.relative.length_squared() > 0.0:
			_look_touch_moved = true
			_apply_look(event.relative)


func _apply_look(relative_motion: Vector2) -> void:
	rotate_y(-relative_motion.x * LOOK_SENSITIVITY)
	camera.rotate_x(-relative_motion.y * LOOK_SENSITIVITY)
	camera.rotation.x = clampf(camera.rotation.x, deg_to_rad(-85.0), deg_to_rad(85.0))


func _physics_process(delta: float) -> void:
	var input_vector: Vector2
	if _move_touch_index != -1:
		input_vector = _touch_move_vector
	else:
		input_vector = Input.get_vector("move_left", "move_right", "move_forward", "move_back")

	var movement_direction := (global_basis * Vector3(input_vector.x, 0.0, input_vector.y)).normalized()
	velocity.x = movement_direction.x * MOVE_SPEED
	velocity.z = movement_direction.z * MOVE_SPEED

	if is_on_floor():
		if Input.is_action_just_pressed("jump") or _jump_buffered:
			velocity.y = JUMP_SPEED
	else:
		var gravity: float = float(ProjectSettings.get_setting("physics/3d/default_gravity"))
		velocity.y -= gravity * delta

	_jump_buffered = false
	move_and_slide()
