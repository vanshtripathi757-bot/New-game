extends Node3D

const PICKUP_SCRIPT := preload("res://scripts/resource_pickup.gd")
const JOYSTICK_SCRIPT := preload("res://scripts/mobile_joystick.gd")

@onready var player: CharacterBody3D = $Player
var _status_label: Label
var _hint_label: Label


func _ready() -> void:
	_create_environment()
	_create_ground()
	_create_forest()
	_create_hud()
	if not InputMap.has_action("sprint"):
		InputMap.add_action("sprint")
	player.connect("stats_changed", _on_stats_changed)
	_on_stats_changed(player.get("health"), player.get("hunger"), player.get("thirst"), player.get("wood"), player.get("berries"), player.get("water"))


func _create_environment() -> void:
	var world_environment := WorldEnvironment.new()
	var environment := Environment.new()
	environment.background_mode = Environment.BG_COLOR
	environment.background_color = Color(0.20, 0.31, 0.34)
	environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	environment.ambient_light_color = Color(0.62, 0.72, 0.68)
	environment.ambient_light_energy = 0.8
	world_environment.environment = environment
	add_child(world_environment)

	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-48.0, -32.0, 0.0)
	sun.light_energy = 1.15
	sun.shadow_enabled = true
	add_child(sun)


func _create_ground() -> void:
	var ground := StaticBody3D.new()
	ground.name = "ForestGround"
	ground.position.y = -0.55
	add_child(ground)

	var mesh_instance := MeshInstance3D.new()
	var plane := PlaneMesh.new()
	plane.size = Vector2(100.0, 100.0)
	mesh_instance.mesh = plane
	var material := StandardMaterial3D.new()
	material.albedo_color = Color(0.20, 0.29, 0.18)
	material.roughness = 1.0
	mesh_instance.material_override = material
	mesh_instance.position.y = 0.55
	ground.add_child(mesh_instance)

	var collision := CollisionShape3D.new()
	var shape := BoxShape3D.new()
	shape.size = Vector3(100.0, 1.0, 100.0)
	collision.shape = shape
	ground.add_child(collision)


func _create_forest() -> void:
	var rng := RandomNumberGenerator.new()
	rng.seed = 73421

	for index in range(34):
		var x := rng.randf_range(-42.0, 42.0)
		var z := rng.randf_range(-42.0, 42.0)
		if Vector2(x, z).length() < 9.0:
			continue
		_create_tree(Vector3(x, 0.0, z), rng.randf_range(0.8, 1.25))

	for index in range(18):
		var x := rng.randf_range(-35.0, 35.0)
		var z := rng.randf_range(-35.0, 35.0)
		if Vector2(x, z).length() < 7.0:
			continue
		_create_rock(Vector3(x, 0.0, z), rng.randf_range(0.65, 1.3))

	for index in range(12):
		var x := rng.randf_range(-28.0, 28.0)
		var z := rng.randf_range(-28.0, 28.0)
		if Vector2(x, z).length() < 6.0:
			continue
		_create_pickup(Vector3(x, 0.0, z), "berry")

	for index in range(7):
		var x := rng.randf_range(-32.0, 32.0)
		var z := rng.randf_range(-32.0, 32.0)
		if Vector2(x, z).length() < 8.0:
			continue
		_create_pickup(Vector3(x, 0.0, z), "water")


func _create_tree(world_position: Vector3, scale_factor: float) -> void:
	var tree := StaticBody3D.new()
	tree.position = world_position
	tree.scale = Vector3.ONE * scale_factor
	add_child(tree)

	var trunk := MeshInstance3D.new()
	var trunk_mesh := CylinderMesh.new()
	trunk_mesh.top_radius = 0.22
	trunk_mesh.bottom_radius = 0.34
	trunk_mesh.height = 3.2
	trunk.mesh = trunk_mesh
	var bark := StandardMaterial3D.new()
	bark.albedo_color = Color(0.24, 0.15, 0.09)
	bark.roughness = 1.0
	trunk.material_override = bark
	trunk.position.y = 1.6
	tree.add_child(trunk)

	var leaves := MeshInstance3D.new()
	var leaf_mesh := SphereMesh.new()
	leaf_mesh.radius = 1.45
	leaf_mesh.height = 2.8
	leaves.mesh = leaf_mesh
	var foliage := StandardMaterial3D.new()
	foliage.albedo_color = Color(0.12, 0.28, 0.17)
	foliage.roughness = 1.0
	leaves.material_override = foliage
	leaves.position.y = 3.5
	tree.add_child(leaves)

	var collision := CollisionShape3D.new()
	var shape := CylinderShape3D.new()
	shape.radius = 0.38
	shape.height = 3.2
	collision.shape = shape
	collision.position.y = 1.6
	tree.add_child(collision)

	_create_pickup(world_position + Vector3(0.0, 0.25, 1.25), "wood")


func _create_rock(world_position: Vector3, scale_factor: float) -> void:
	var rock := MeshInstance3D.new()
	var rock_mesh := SphereMesh.new()
	rock_mesh.radius = 0.8
	rock_mesh.height = 1.0
	rock.mesh = rock_mesh
	rock.position = world_position + Vector3(0.0, 0.35 * scale_factor, 0.0)
	rock.scale = Vector3(scale_factor, scale_factor * 0.75, scale_factor)
	var stone := StandardMaterial3D.new()
	stone.albedo_color = Color(0.31, 0.35, 0.34)
	stone.roughness = 1.0
	rock.material_override = stone
	add_child(rock)


func _create_pickup(world_position: Vector3, kind: String) -> void:
	var pickup := Area3D.new()
	pickup.position = world_position
	pickup.set_script(PICKUP_SCRIPT)
	pickup.set("resource_type", kind)
	pickup.set("amount", 1)
	pickup.collision_layer = 0
	pickup.collision_mask = 1
	add_child(pickup)

	var collision := CollisionShape3D.new()
	var shape := SphereShape3D.new()
	shape.radius = 1.1
	collision.shape = shape
	collision.position.y = 0.7
	pickup.add_child(collision)

	var visual := MeshInstance3D.new()
	var sphere := SphereMesh.new()
	sphere.radius = 0.28 if kind == "berry" else 0.20
	sphere.height = 0.55 if kind == "berry" else 0.4
	visual.mesh = sphere
	var material := StandardMaterial3D.new()
	material.albedo_color = Color(0.72, 0.16, 0.20) if kind == "berry" else (Color(0.20, 0.72, 0.92) if kind == "water" else Color(0.70, 0.52, 0.28))
	material.emission_enabled = true
	material.emission = material.albedo_color
	material.emission_energy_multiplier = 0.22
	visual.material_override = material
	visual.position.y = 0.65
	pickup.add_child(visual)


func _create_hud() -> void:
	var canvas := CanvasLayer.new()
	canvas.name = "MobileHUD"
	add_child(canvas)

	var panel := PanelContainer.new()
	panel.position = Vector2(18.0, 18.0)
	panel.custom_minimum_size = Vector2(255.0, 112.0)
	canvas.add_child(panel)

	var column := VBoxContainer.new()
	column.add_theme_constant_override("separation", 4)
	panel.add_child(column)

	_status_label = Label.new()
	_status_label.add_theme_font_size_override("font_size", 17)
	column.add_child(_status_label)

	_hint_label = Label.new()
	_hint_label.text = "Collect glowing items: wood and berries"
	_hint_label.add_theme_font_size_override("font_size", 12)
	column.add_child(_hint_label)

	var joystick := Control.new()
	joystick.name = "VirtualJoystick"
	joystick.set_script(JOYSTICK_SCRIPT)
	joystick.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
	joystick.position = Vector2(24.0, -190.0)
	joystick.size = Vector2(166.0, 166.0)
	canvas.add_child(joystick)

	var eat_button := Button.new()
	eat_button.text = "EAT"
	eat_button.custom_minimum_size = Vector2(86.0, 58.0)
	eat_button.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	eat_button.position = Vector2(-340.0, -92.0)
	eat_button.pressed.connect(Callable(player, "eat_berry"))
	canvas.add_child(eat_button)

	var drink_button := Button.new()
	drink_button.text = "DRINK"
	drink_button.custom_minimum_size = Vector2(86.0, 58.0)
	drink_button.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	drink_button.position = Vector2(-238.0, -92.0)
	drink_button.pressed.connect(Callable(player, "drink_water"))
	canvas.add_child(drink_button)

	var sprint_button := Button.new()
	sprint_button.text = "SPRINT"
	sprint_button.custom_minimum_size = Vector2(112.0, 58.0)
	sprint_button.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	sprint_button.position = Vector2(-138.0, -92.0)
	sprint_button.button_down.connect(_on_sprint_down)
	sprint_button.button_up.connect(_on_sprint_up)
	canvas.add_child(sprint_button)


func _on_sprint_down() -> void:
	Input.action_press("sprint")


func _on_sprint_up() -> void:
	Input.action_release("sprint")


func _on_stats_changed(health: float, hunger: float, thirst: float, wood: int, berries: int, water: int) -> void:
	if not is_instance_valid(_status_label):
		return
	_status_label.text = "HEALTH  %d   HUNGER  %d\nTHIRST  %d     WOOD  %d\nBERRIES  %d   WATER  %d" % [
		roundi(health), roundi(hunger), roundi(thirst), wood, berries, water
	]
