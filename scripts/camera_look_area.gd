extends Control
class_name CameraLookArea

@export var horizontal_sensitivity: float = 0.008
@export var vertical_sensitivity: float = 0.006
var camera_pivot: Node3D
var camera: Camera3D
var _active_touch: int = -1
var _mouse_look_active: bool = false

func _gui_input(event: InputEvent) -> void:
	if not is_instance_valid(camera_pivot):
		return
	if event is InputEventScreenTouch:
		if event.pressed and _active_touch == -1:
			_active_touch = event.index
			accept_event()
		elif not event.pressed and event.index == _active_touch:
			_active_touch = -1
			accept_event()
	elif event is InputEventScreenDrag and event.index == _active_touch:
		_rotate_camera(event.relative)
		accept_event()
	elif event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		_mouse_look_active = event.pressed
		accept_event()
	elif event is InputEventMouseMotion and _mouse_look_active:
		_rotate_camera(event.relative)
		accept_event()

func _rotate_camera(relative_motion: Vector2) -> void:
	camera_pivot.rotation.y -= relative_motion.x * horizontal_sensitivity
	if is_instance_valid(camera):
		camera.rotation.x = clampf(
			camera.rotation.x - relative_motion.y * vertical_sensitivity,
			deg_to_rad(-52.0),
			deg_to_rad(-12.0)
		)

func _draw() -> void:
	if size.x > 0.0:
		draw_string(
			ThemeDB.fallback_font,
			Vector2(18.0, 34.0),
			"DRAG TO LOOK",
			HORIZONTAL_ALIGNMENT_LEFT,
			-1.0,
			13,
			Color(0.88, 0.95, 0.90, 0.45)
		)
