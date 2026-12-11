extends CharacterBody3D
## Provisional first-person controller for the Android voxel prototype.

signal mining_hold_changed(active: bool)
signal aim_changed
signal pause_menu_requested

const MOVE_SPEED: float = 4.5
const JUMP_SPEED: float = 4.8
const DEFAULT_LOOK_SENSITIVITY: float = 0.0025

@onready var camera: Camera3D = $Camera3D

var _mobile_move_vector: Vector2 = Vector2.ZERO
var _look_touch_index: int = -1
var _mining_touch_position: Vector2 = Vector2.ZERO
var _has_mining_touch: bool = false
var _jump_requested: bool = false
var _benchmark_locked: bool = false
var _look_sensitivity: float = DEFAULT_LOOK_SENSITIVITY


func _ready() -> void:
	_install_default_input_map()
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


func set_mobile_move_vector(value: Vector2) -> void:
	_mobile_move_vector = value.limit_length(1.0)


func request_jump() -> void:
	if not _benchmark_locked:
		_jump_requested = true


func set_look_sensitivity(value: float) -> void:
	_look_sensitivity = clampf(value, 0.0010, 0.0050)


func cancel_active_input() -> void:
	_mobile_move_vector = Vector2.ZERO
	_jump_requested = false
	_look_touch_index = -1
	var had_mining_touch: bool = _has_mining_touch
	_has_mining_touch = false
	if had_mining_touch:
		mining_hold_changed.emit(false)
	aim_changed.emit()


func has_mining_touch() -> bool:
	return _has_mining_touch


func get_mining_touch_position() -> Vector2:
	return _mining_touch_position


func set_benchmark_locked(locked: bool) -> void:
	_benchmark_locked = locked
	if locked:
		_mobile_move_vector = Vector2.ZERO
		_jump_requested = false
		velocity = Vector3.ZERO


func _unhandled_input(event: InputEvent) -> void:
	if _benchmark_locked:
		return
	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == KEY_ESCAPE:
			if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
				Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
			else:
				pause_menu_requested.emit()
			return

	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		mining_hold_changed.emit(event.pressed)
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
	if event.pressed:
		if _look_touch_index == -1:
			_look_touch_index = event.index
			_mining_touch_position = event.position
			_has_mining_touch = true
			# Resolve the touched voxel immediately; never wait for the desktop refresh timer.
			aim_changed.emit()
			# Camera dragging may continue without releasing the mining contact.
			mining_hold_changed.emit(true)
	else:
		if event.index == _look_touch_index:
			_look_touch_index = -1
			_has_mining_touch = false
			aim_changed.emit()
			mining_hold_changed.emit(false)


func _handle_screen_drag(event: InputEventScreenDrag) -> void:
	if event.index == _look_touch_index:
		# The finger position selects the voxel while the same gesture rotates
		# the camera. Moving between blocks does not release the mining contact.
		_mining_touch_position = event.position
		_apply_look(event.screen_relative)
		# Recompute the target after updating both the finger and camera.
		aim_changed.emit()


func _apply_look(relative_motion: Vector2) -> void:
	rotate_y(-relative_motion.x * _look_sensitivity)
	camera.rotate_x(-relative_motion.y * _look_sensitivity)
	camera.rotation.x = clampf(camera.rotation.x, deg_to_rad(-85.0), deg_to_rad(85.0))


func _physics_process(delta: float) -> void:
	if _benchmark_locked:
		velocity = Vector3.ZERO
		return

	var input_vector: Vector2 = Input.get_vector(
		"move_left", "move_right", "move_forward", "move_back"
	)
	if OS.has_feature("mobile"):
		input_vector = _mobile_move_vector

	var movement_direction := (
		global_basis * Vector3(input_vector.x, 0.0, input_vector.y)
	).normalized()
	velocity.x = movement_direction.x * MOVE_SPEED
	velocity.z = movement_direction.z * MOVE_SPEED

	if is_on_floor():
		if Input.is_action_just_pressed("jump") or _jump_requested:
			velocity.y = JUMP_SPEED
	else:
		var gravity: float = float(ProjectSettings.get_setting("physics/3d/default_gravity"))
		velocity.y -= gravity * delta

	_jump_requested = false
	move_and_slide()
