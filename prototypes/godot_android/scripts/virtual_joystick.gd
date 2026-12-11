extends Control
## Visible virtual joystick for Android movement.

signal direction_changed(value: Vector2)

const KNOB_RADIUS: float = 29.0
const BASE_ALPHA: float = 0.62

var _touch_index: int = -1
var _mouse_active: bool = false
var _direction: Vector2 = Vector2.ZERO
var _knob_position: Vector2 = Vector2.ZERO


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_STOP
	if custom_minimum_size == Vector2.ZERO:
		custom_minimum_size = Vector2(188.0, 188.0)
	_knob_position = size * 0.5


func release_input() -> void:
	_touch_index = -1
	_mouse_active = false
	_reset_joystick()


func _notification(what: int) -> void:
	if what == NOTIFICATION_RESIZED and _touch_index == -1 and not _mouse_active:
		_knob_position = size * 0.5
		queue_redraw()


func _gui_input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		if event.pressed and _touch_index == -1:
			_touch_index = event.index
			_update_from_position(event.position)
			accept_event()
		elif not event.pressed and event.index == _touch_index:
			_touch_index = -1
			_reset_joystick()
			accept_event()
	elif event is InputEventScreenDrag and event.index == _touch_index:
		_update_from_position(event.position)
		accept_event()
	elif event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		_mouse_active = event.pressed
		if _mouse_active:
			_update_from_position(event.position)
		else:
			_reset_joystick()
		accept_event()
	elif event is InputEventMouseMotion and _mouse_active:
		_update_from_position(event.position)
		accept_event()


func _update_from_position(local_position: Vector2) -> void:
	var center: Vector2 = size * 0.5
	var max_radius: float = minf(size.x, size.y) * 0.34
	var displacement: Vector2 = local_position - center
	_direction = (displacement / max_radius).limit_length(1.0)
	_knob_position = center + _direction * max_radius
	direction_changed.emit(_direction)
	queue_redraw()


func _reset_joystick() -> void:
	_direction = Vector2.ZERO
	_knob_position = size * 0.5
	direction_changed.emit(_direction)
	queue_redraw()


func _draw() -> void:
	var center: Vector2 = size * 0.5
	var base_radius: float = minf(size.x, size.y) * 0.44
	draw_circle(center, base_radius, Color(0.025, 0.045, 0.065, BASE_ALPHA))
	draw_arc(center, base_radius, 0.0, TAU, 64, Color(0.76, 0.86, 0.94, 0.88), 3.0, true)
	draw_arc(center, base_radius * 0.58, 0.0, TAU, 48, Color(0.76, 0.86, 0.94, 0.32), 1.5, true)
	draw_circle(_knob_position, KNOB_RADIUS, Color(0.78, 0.88, 0.96, 0.93))
	draw_arc(_knob_position, KNOB_RADIUS, 0.0, TAU, 48, Color(0.035, 0.075, 0.12, 0.98), 2.0, true)
