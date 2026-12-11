extends CharacterBody3D
## Provisional first-person controller for the Android voxel prototype.

signal mining_hold_changed(active: bool)

const MOVE_SPEED: float = 4.5
const JUMP_SPEED: float = 4.8
const LOOK_SENSITIVITY: float = 0.0025
const RIGHT_LOOK_ZONE_RATIO: float = 0.38

@onready var camera: Camera3D = $Camera3D

var _mobile_move_vector: Vector2 = Vector2.ZERO
var _look_touch_index: int = -1
var _look_touch_moved: bool = false
var _jump_requested: bool = false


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
	_jump_requested = true


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == KEY_ESCAPE:
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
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
	var screen_width: float = get_viewport().get_visible_rect().size.x

	if event.pressed:
		if event.position.x >= screen_width * RIGHT_LOOK_ZONE_RATIO and _look_touch_index == -1:
			_look_touch_index = event.index
			_look_touch_moved = false
			# A stationary hold on the right side mines the block under the reticle.
			mining_hold_changed.emit(true)
	else:
		if event.index == _look_touch_index:
			_look_touch_index = -1
			mining_hold_changed.emit(false)
			_look_touch_moved = false


func _handle_screen_drag(event: InputEventScreenDrag) -> void:
	if event.index == _look_touch_index:
		# A right-side drag is camera look; a stationary hold is block mining.
		if not _look_touch_moved and event.screen_relative.length_squared() > 36.0:
			_look_touch_moved = true
			mining_hold_changed.emit(false)
		if _look_touch_moved:
			# screen_relative is independent of the project's canvas stretch scale.
			_apply_look(event.screen_relative)


func _apply_look(relative_motion: Vector2) -> void:
	rotate_y(-relative_motion.x * LOOK_SENSITIVITY)
	camera.rotate_x(-relative_motion.y * LOOK_SENSITIVITY)
	camera.rotation.x = clampf(camera.rotation.x, deg_to_rad(-85.0), deg_to_rad(85.0))


func _physics_process(delta: float) -> void:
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
