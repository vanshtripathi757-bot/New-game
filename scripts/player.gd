extends CharacterBody3D
class_name SurvivalPlayer
signal stats_changed(health: float, hunger: float, thirst: float, wood: int, stone: int, berries: int, water: int)
signal movement_state_changed(state: String)
signal campfire_requested
signal crafting_feedback(message: String)
signal game_over
@export var move_speed: float = 4.8
@export var sprint_speed: float = 7.0
@export var gravity: float = 18.0
@export var max_health: float = 100.0
@export var max_hunger: float = 100.0
@export var max_thirst: float = 100.0
var health: float = 100.0
var hunger: float = 100.0
var thirst: float = 100.0
var wood: int = 0
var stone: int = 0
var berries: int = 0
var water: int = 0
var _survival_tick: float = 0.0
var _joystick: Node
var camera_pivot: Node3D
var _movement_state: String = "idle"
var _is_dead: bool = false

func _ready() -> void:
	health = max_health
	hunger = max_hunger
	thirst = max_thirst
	_emit_stats()

func _physics_process(delta: float) -> void:
	if _is_dead:
		return
	if not is_instance_valid(_joystick):
		_joystick = get_tree().get_first_node_in_group("mobile_joystick")
	var input_dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	if is_instance_valid(_joystick):
		input_dir = Vector2(_joystick.get("output"))
	var direction := Vector3(input_dir.x, 0.0, input_dir.y)
	if is_instance_valid(camera_pivot):
		var camera_right := camera_pivot.global_basis.x
		var camera_forward := -camera_pivot.global_basis.z
		camera_right.y = 0.0
		camera_forward.y = 0.0
		camera_right = camera_right.normalized()
		camera_forward = camera_forward.normalized()
		direction = camera_right * input_dir.x + camera_forward * -input_dir.y
	if direction.length_squared() > 0.001:
		direction = direction.normalized()
		rotation.y = lerp_angle(rotation.y, atan2(-direction.x, -direction.z), delta * 10.0)
	var sprinting := Input.is_action_pressed("sprint") and hunger > 5.0 and thirst > 5.0 and direction.length_squared() > 0.001
	var current_speed := sprint_speed if sprinting else move_speed
	velocity.x = direction.x * current_speed
	velocity.z = direction.z * current_speed
	if not is_on_floor():
		velocity.y -= gravity * delta
	else:
		velocity.y = 0.0
	move_and_slide()
	var next_state := "sprint" if sprinting else ("walk" if direction.length_squared() > 0.001 else "idle")
	if next_state != _movement_state:
		_movement_state = next_state
		movement_state_changed.emit(_movement_state)
	_survival_tick += delta
	if _survival_tick >= 1.0:
		_survival_tick = 0.0
		_update_survival()

func _update_survival() -> void:
	hunger = maxf(0.0, hunger - 0.12)
	thirst = maxf(0.0, thirst - 0.20)
	if hunger <= 0.0 or thirst <= 0.0:
		health = maxf(0.0, health - 1.0)
	_emit_stats()
	if health <= 0.0 and not _is_dead:
		_is_dead = true
		velocity = Vector3.ZERO
		game_over.emit()

func collect_resource(resource_type: String, amount: int = 1) -> void:
	match resource_type:
		"wood":
			wood += amount
		"stone":
			stone += amount
		"berry":
			berries += amount
		"water":
			water += amount
	_emit_stats()

func eat_berry() -> void:
	if berries <= 0:
		return
	berries -= 1
	hunger = minf(max_hunger, hunger + 18.0)
	_emit_stats()

func drink_water() -> void:
	if water <= 0:
		return
	water -= 1
	thirst = minf(max_thirst, thirst + 30.0)
	_emit_stats()

func craft_campfire() -> void:
	if wood < 5 or stone < 3:
		crafting_feedback.emit("Need 5 wood and 3 stone to craft a campfire.")
		return
	wood -= 5
	stone -= 3
	_emit_stats()
	campfire_requested.emit()

func _emit_stats() -> void:
	stats_changed.emit(health, hunger, thirst, wood, stone, berries, water)
