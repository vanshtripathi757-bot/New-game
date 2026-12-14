extends Control

var output: Vector2 = Vector2.ZERO
var _finger_index: int = -1
var _mouse_active: bool = false
const RADIUS: float = 62.0
const KNOB_RADIUS: float = 25.0


func _ready() -> void:
	add_to_group("mobile_joystick")
	custom_minimum_size = Vector2(166.0, 166.0)
	mouse_filter = Control.MOUSE_FILTER_STOP
	queue_redraw()


func _gui_input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		if event.pressed and _finger_index == -1:
			_finger_index = event.index
			_update_output(event.position)
		elif not event.pressed and event.index == _finger_index:
			_finger_index = -1
			output = Vector2.ZERO
			queue_redraw()
	elif event is InputEventScreenDrag and event.index == _finger_index:
		_update_output(event.position)
	elif event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		_mouse_active = event.pressed
		if _mouse_active:
			_update_output(event.position)
		else:
			output = Vector2.ZERO
			queue_redraw()
	elif event is InputEventMouseMotion and _mouse_active:
		_update_output(event.position)


func _update_output(pointer: Vector2) -> void:
	var offset := pointer - size * 0.5
	if offset.length() > RADIUS:
		offset = offset.normalized() * RADIUS
	output = Vector2(offset.x / RADIUS, offset.y / RADIUS)
	queue_redraw()


func _draw() -> void:
	var center := size * 0.5
	draw_circle(center, RADIUS, Color(0.04, 0.07, 0.08, 0.48))
	draw_arc(center, RADIUS, 0.0, TAU, 48, Color(0.55, 0.78, 0.72, 0.72), 3.0)
	draw_circle(center + output * RADIUS, KNOB_RADIUS, Color(0.45, 0.82, 0.68, 0.88))
	draw_arc(center + output * RADIUS, KNOB_RADIUS, 0.0, TAU, 32, Color(0.9, 1.0, 0.94, 0.9), 2.0)
