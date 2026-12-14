extends CharacterBody3D

## Temporary keyboard movement controller for the first desktop test.
## Mobile joystick and touch look controls will be added as a separate feature.

@export var move_speed: float = 5.0
@export var gravity: float = 18.0

func _physics_process(delta: float) -> void:
    var input_dir := Vector2.ZERO
    input_dir.x = Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left")
    input_dir.y = Input.get_action_strength("ui_down") - Input.get_action_strength("ui_up")
    input_dir = input_dir.normalized()

    var direction := Vector3(input_dir.x, 0.0, input_dir.y)
    velocity.x = direction.x * move_speed
    velocity.z = direction.z * move_speed

    if not is_on_floor():
        velocity.y -= gravity * delta
    else:
        velocity.y = 0.0

    move_and_slide()
