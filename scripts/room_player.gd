extends CharacterBody3D

@export var move_speed := 3.8
@export var look_sensitivity := 0.003
@export var gravity := 18.0

@onready var camera: Camera3D = $Camera3D
@onready var proximity: Area3D = $ProximityArea

var world_controller: Node
var touch_direction := Vector2.ZERO
var pitch := 0.0
var active_interactable: Area3D
var look_touch_id := -1

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	camera.current = true

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		_rotate_look(event.relative)
	elif event is InputEventScreenTouch:
		if event.pressed and look_touch_id == -1:
			look_touch_id = event.index
		elif not event.pressed and event.index == look_touch_id:
			look_touch_id = -1
	elif event is InputEventScreenDrag and event.index == look_touch_id:
		_rotate_look(event.relative)
	elif event is InputEventKey and event.pressed and event.keycode == KEY_ESCAPE:
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _rotate_look(relative: Vector2) -> void:
	rotate_y(-relative.x * look_sensitivity)
	pitch = clampf(pitch - relative.y * look_sensitivity, deg_to_rad(-72), deg_to_rad(72))
	camera.rotation.x = pitch

func _physics_process(delta: float) -> void:
	var input_vector := touch_direction
	input_vector.x += Input.get_action_strength("move_right") - Input.get_action_strength("move_left")
	input_vector.y += Input.get_action_strength("move_back") - Input.get_action_strength("move_forward")
	input_vector = input_vector.limit_length(1.0)
	var direction := (transform.basis * Vector3(input_vector.x, 0, input_vector.y)).normalized()
	velocity.x = direction.x * move_speed
	velocity.z = direction.z * move_speed
	if not is_on_floor():
		velocity.y -= gravity * delta
	else:
		velocity.y = 0.0
	move_and_slide()
	_update_interactable()

func set_touch_direction(direction: Vector2, pressed: bool) -> void:
	if pressed:
		touch_direction += direction
	else:
		touch_direction -= direction
	touch_direction = touch_direction.limit_length(1.0)

func _update_interactable() -> void:
	active_interactable = null
	var nearest_distance := INF
	for area in proximity.get_overlapping_areas():
		if not area.is_in_group("interactable"):
			continue
		var distance := global_position.distance_to(area.global_position)
		if distance < nearest_distance:
			nearest_distance = distance
			active_interactable = area
	if world_controller:
		if active_interactable:
			world_controller.update_prompt("TAP INTERACT  •  " + str(active_interactable.get_meta("title")))
		else:
			world_controller.update_prompt("")

func interact() -> void:
	if active_interactable and world_controller:
		world_controller.show_message(str(active_interactable.get_meta("title")) + "\n" + str(active_interactable.get_meta("body")))

