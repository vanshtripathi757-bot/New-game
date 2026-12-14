extends Node3D
const PICKUP_SCRIPT := preload("res://scripts/resource_pickup.gd")
const JOYSTICK_SCRIPT := preload("res://scripts/mobile_joystick.gd")
@onready var player: SurvivalPlayer = $Player
@onready var camera_pivot: Node3D = $CameraPivot
var _status_label: Label
var _hint_label: Label
var _environment: Environment
var _sun: DirectionalLight3D
var _clock_label: Label
var _day_time: float = 0.28
var _campfire_count: int = 0
var _game_over_layer: CanvasLayer

func _ready() -> void:
	_create_environment()
	_create_ground()
	_create_boundaries()
	_create_forest()
	player.camera_pivot = camera_pivot
	camera_pivot.global_position = player.global_position + Vector3(0.0, 1.45, 0.0)
	_create_hud()
	if not InputMap.has_action("sprint"):
		InputMap.add_action("sprint")
	player.stats_changed.connect(_on_stats_changed)
	player.campfire_requested.connect(_create_campfire_near_player)
	player.crafting_feedback.connect(_show_crafting_feedback)
	player.game_over.connect(_show_game_over)
	_on_stats_changed(player.health, player.hunger, player.thirst, player.wood, player.stone, player.berries, player.water)

func _process(delta: float) -> void:
	if is_instance_valid(camera_pivot) and is_instance_valid(player):
		camera_pivot.global_position = player.global_position + Vector3(0.0, 1.45, 0.0)
	_day_time = fposmod(_day_time + delta / 240.0, 1.0)
	var sun_angle := _day_time * TAU - PI * 0.5
	if is_instance_valid(_sun):
		_sun.rotation_degrees = Vector3(-rad_to_deg(sun_angle), -32.0, 0.0)
		var daylight := clampf(sin(_day_time * TAU) * 1.6 + 0.25, 0.08, 1.0)
		_sun.light_energy = daylight * 1.25
		_sun.shadow_enabled = daylight > 0.18
	if is_instance_valid(_environment):
		var daylight_factor := clampf(sin(_day_time * TAU) * 1.8 + 0.35, 0.08, 1.0)
		_environment.ambient_light_energy = lerpf(0.18, 0.85, daylight_factor)
		_environment.background_color = Color(0.025, 0.045, 0.09).lerp(Color(0.42, 0.62, 0.72), daylight_factor)
	if is_instance_valid(_clock_label):
		var total_minutes := int(_day_time * 24.0 * 60.0)
		_clock_label.text = "DAY 1  |  %02d:%02d" % [int(total_minutes / 60) % 24, total_minutes % 60]

func _create_environment() -> void:
	var world_environment := WorldEnvironment.new()
	_environment = Environment.new()
	_environment.background_mode = Environment.BG_COLOR
	_environment.background_color = Color(0.42, 0.62, 0.72)
	_environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	_environment.ambient_light_color = Color(0.62, 0.72, 0.68)
	_environment.ambient_light_energy = 0.8
	_environment.fog_enabled = true
	_environment.fog_light_color = Color(0.48, 0.61, 0.58)
	_environment.fog_density = 0.006
	_environment.fog_depth_begin = 18.0
	_environment.fog_depth_end = 95.0
	world_environment.environment = _environment
	add_child(world_environment)
	_sun = DirectionalLight3D.new()
	_sun.rotation_degrees = Vector3(-48.0, -32.0, 0.0)
	_sun.light_energy = 1.15
	_sun.shadow_enabled = true
	add_child(_sun)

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

func _create_boundaries() -> void:
	var wall_specs := [
		[Vector3(-49.5, 4.5, 0.0), Vector3(1.0, 10.0, 100.0)],
		[Vector3(49.5, 4.5, 0.0), Vector3(1.0, 10.0, 100.0)],
		[Vector3(0.0, 4.5, -49.5), Vector3(100.0, 10.0, 1.0)],
		[Vector3(0.0, 4.5, 49.5), Vector3(100.0, 10.0, 1.0)]
	]
	for spec in wall_specs:
		var wall := StaticBody3D.new()
		wall.position = spec[0]
		var collision := CollisionShape3D.new()
		var shape := BoxShape3D.new()
		shape.size = spec[1]
		collision.shape = shape
		wall.add_child(collision)
		add_child(wall)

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
		var rock_position := Vector3(x, 0.0, z)
		_create_rock(rock_position, rng.randf_range(0.65, 1.3))
		_create_pickup(rock_position + Vector3(1.0, 0.0, 0.7), "stone")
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
	var foliage_colors := [
		Color(0.10, 0.25, 0.15),
		Color(0.14, 0.32, 0.18),
		Color(0.18, 0.36, 0.20)
	]
	for layer in range(3):
		var leaves := MeshInstance3D.new()
		var leaf_mesh := CylinderMesh.new()
		leaf_mesh.top_radius = 0.0
		leaf_mesh.bottom_radius = 1.55 - float(layer) * 0.30
		leaf_mesh.height = 1.75
		leaves.mesh = leaf_mesh
		var foliage := StandardMaterial3D.new()
		foliage.albedo_color = foliage_colors[layer]
		foliage.roughness = 0.92
		leaves.material_override = foliage
		leaves.position.y = 2.55 + float(layer) * 0.82
		leaves.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_ON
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
	match kind:
		"berry":
			material.albedo_color = Color(0.72, 0.16, 0.20)
		"water":
			material.albedo_color = Color(0.20, 0.72, 0.92)
		"stone":
			material.albedo_color = Color(0.62, 0.66, 0.70)
		_:
			material.albedo_color = Color(0.70, 0.52, 0.28)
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
	panel.custom_minimum_size = Vector2(275.0, 190.0)
	panel.size = Vector2(275.0, 190.0)
	canvas.add_child(panel)
	var column := VBoxContainer.new()
	column.add_theme_constant_override("separation", 4)
	panel.add_child(column)
	_clock_label = Label.new()
	_clock_label.add_theme_font_size_override("font_size", 15)
	column.add_child(_clock_label)
	_status_label = Label.new()
	_status_label.add_theme_font_size_override("font_size", 16)
	column.add_child(_status_label)
	_hint_label = Label.new()
	_hint_label.text = "Gather resources | Craft: 5 wood + 3 stone"
	_hint_label.add_theme_font_size_override("font_size", 12)
	column.add_child(_hint_label)
	var save_button := Button.new()
	save_button.text = "SAVE GAME"
	save_button.custom_minimum_size = Vector2(110.0, 36.0)
	save_button.pressed.connect(_save_game)
	column.add_child(save_button)
	var load_button := Button.new()
	load_button.text = "LOAD GAME"
	load_button.custom_minimum_size = Vector2(110.0, 36.0)
	load_button.pressed.connect(_load_game)
	column.add_child(load_button)
	var look_area := Control.new()
	look_area.name = "CameraLookArea"
	look_area.set_script(load("res://scripts/camera_look_area.gd"))
	look_area.anchor_left = 0.5
	look_area.anchor_right = 1.0
	look_area.anchor_top = 0.0
	look_area.anchor_bottom = 1.0
	look_area.offset_bottom = -320.0
	look_area.mouse_filter = Control.MOUSE_FILTER_STOP
	look_area.z_index = 1
	look_area.set("camera_pivot", camera_pivot)
	look_area.set("camera", camera_pivot.get_node("Camera3D"))
	canvas.add_child(look_area)
	var joystick := Control.new()
	joystick.name = "VirtualJoystick"
	joystick.set_script(JOYSTICK_SCRIPT)
	joystick.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
	joystick.position = Vector2(20.0, -190.0)
	joystick.size = Vector2(166.0, 166.0)
	canvas.add_child(joystick)
	var eat_button := Button.new()
	eat_button.text = "EAT"
	eat_button.custom_minimum_size = Vector2(108.0, 54.0)
	eat_button.size = Vector2(108.0, 54.0)
	eat_button.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	eat_button.position = Vector2(-128.0, -108.0)
	eat_button.pressed.connect(Callable(player, "eat_berry"))
	canvas.add_child(eat_button)
	var drink_button := Button.new()
	drink_button.text = "DRINK"
	drink_button.custom_minimum_size = Vector2(108.0, 54.0)
	drink_button.size = Vector2(108.0, 54.0)
	drink_button.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	drink_button.position = Vector2(-128.0, -172.0)
	drink_button.pressed.connect(Callable(player, "drink_water"))
	canvas.add_child(drink_button)
	var craft_button := Button.new()
	craft_button.text = "CRAFT FIRE"
	craft_button.custom_minimum_size = Vector2(108.0, 54.0)
	craft_button.size = Vector2(108.0, 54.0)
	craft_button.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	craft_button.position = Vector2(-128.0, -236.0)
	craft_button.pressed.connect(Callable(player, "craft_campfire"))
	canvas.add_child(craft_button)
	var sprint_button := Button.new()
	sprint_button.text = "SPRINT"
	sprint_button.custom_minimum_size = Vector2(108.0, 54.0)
	sprint_button.size = Vector2(108.0, 54.0)
	sprint_button.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	sprint_button.position = Vector2(-128.0, -300.0)
	sprint_button.button_down.connect(_on_sprint_down)
	sprint_button.button_up.connect(_on_sprint_up)
	canvas.add_child(sprint_button)

func _create_campfire_near_player() -> void:
	_campfire_count += 1
	var fire_root := Node3D.new()
	fire_root.name = "Campfire_%d" % _campfire_count
	fire_root.position = player.global_position + Vector3(1.8, 0.0, -1.8)
	add_child(fire_root)
	for index in range(5):
		var log := MeshInstance3D.new()
		var log_mesh := CylinderMesh.new()
		log_mesh.top_radius = 0.10
		log_mesh.bottom_radius = 0.10
		log_mesh.height = 1.0
		log.mesh = log_mesh
		log.rotation_degrees.z = 90.0
		log.rotation_degrees.y = float(index) * 72.0
		log.position.y = 0.12
		var log_material := StandardMaterial3D.new()
		log_material.albedo_color = Color(0.25, 0.13, 0.07)
		log.material_override = log_material
		fire_root.add_child(log)
	var flame := MeshInstance3D.new()
	var flame_mesh := SphereMesh.new()
	flame_mesh.radius = 0.32
	flame_mesh.height = 0.75
	flame.mesh = flame_mesh
	flame.position.y = 0.48
	var flame_material := StandardMaterial3D.new()
	flame_material.albedo_color = Color(1.0, 0.34, 0.06)
	flame_material.emission_enabled = true
	flame_material.emission = Color(1.0, 0.20, 0.025)
	flame_material.emission_energy_multiplier = 2.0
	flame.material_override = flame_material
	fire_root.add_child(flame)
	var fire_light := OmniLight3D.new()
	fire_light.position.y = 1.0
	fire_light.light_color = Color(1.0, 0.48, 0.18)
	fire_light.light_energy = 1.8
	fire_light.omni_range = 9.0
	fire_root.add_child(fire_light)
	if is_instance_valid(_hint_label):
		_hint_label.text = "Objective complete: Campfire built. Keep surviving!"

func _on_sprint_down() -> void:
	Input.action_press("sprint")

func _on_sprint_up() -> void:
	Input.action_release("sprint")

func _on_stats_changed(health: float, hunger: float, thirst: float, wood: int, stone: int, berries: int, water: int) -> void:
	if not is_instance_valid(_status_label):
		return
	_status_label.text = "HP %d  FOOD %d  WATER %d\nWOOD %d  STONE %d\nBERRIES %d  BOTTLES %d" % [roundi(health), roundi(hunger), roundi(thirst), wood, stone, berries, water]

func _save_game() -> void:
	var save_data := ConfigFile.new()
	save_data.set_value("player", "health", player.health)
	save_data.set_value("player", "hunger", player.hunger)
	save_data.set_value("player", "thirst", player.thirst)
	save_data.set_value("player", "wood", player.wood)
	save_data.set_value("player", "stone", player.stone)
	save_data.set_value("player", "berries", player.berries)
	save_data.set_value("player", "water", player.water)
	save_data.set_value("player", "position", player.global_position)
	save_data.set_value("world", "day_time", _day_time)
	var result := save_data.save("user://survival_save.cfg")
	if is_instance_valid(_hint_label):
		_hint_label.text = "Game saved." if result == OK else "Save failed."

func _load_game() -> void:
	var save_data := ConfigFile.new()
	var result := save_data.load("user://survival_save.cfg")
	if result != OK:
		if is_instance_valid(_hint_label):
			_hint_label.text = "No save found yet."
		return
	player.health = float(save_data.get_value("player", "health", player.health))
	player.hunger = float(save_data.get_value("player", "hunger", player.hunger))
	player.thirst = float(save_data.get_value("player", "thirst", player.thirst))
	player.wood = int(save_data.get_value("player", "wood", player.wood))
	player.stone = int(save_data.get_value("player", "stone", player.stone))
	player.berries = int(save_data.get_value("player", "berries", player.berries))
	player.water = int(save_data.get_value("player", "water", player.water))
	player.global_position = save_data.get_value("player", "position", player.global_position)
	_day_time = float(save_data.get_value("world", "day_time", _day_time))
	player.call("_emit_stats")
	if is_instance_valid(_hint_label):
		_hint_label.text = "Saved game loaded."

func _show_game_over() -> void:
	if is_instance_valid(_game_over_layer):
		return
	_game_over_layer = CanvasLayer.new()
	_game_over_layer.layer = 10
	add_child(_game_over_layer)
	var overlay := ColorRect.new()
	overlay.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	overlay.color = Color(0.015, 0.025, 0.035, 0.88)
	overlay.mouse_filter = Control.MOUSE_FILTER_STOP
	_game_over_layer.add_child(overlay)
	var panel := PanelContainer.new()
	panel.set_anchors_preset(Control.PRESET_CENTER)
	panel.position = Vector2(-160.0, -110.0)
	panel.custom_minimum_size = Vector2(320.0, 220.0)
	panel.size = Vector2(320.0, 220.0)
	overlay.add_child(panel)
	var content := VBoxContainer.new()
	content.alignment = BoxContainer.ALIGNMENT_CENTER
	content.add_theme_constant_override("separation", 14)
	panel.add_child(content)
	var title := Label.new()
	title.text = "SURVIVAL ENDED"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 26)
	content.add_child(title)
	var message := Label.new()
	message.text = "Your supplies ran out. Try another run."
	message.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	content.add_child(message)
	var restart_button := Button.new()
	restart_button.text = "PLAY AGAIN"
	restart_button.custom_minimum_size = Vector2(180.0, 52.0)
	restart_button.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	restart_button.pressed.connect(_restart_game)
	content.add_child(restart_button)

func _restart_game() -> void:
	get_tree().reload_current_scene()

func _show_crafting_feedback(message: String) -> void:
	if is_instance_valid(_hint_label):
		_hint_label.text = message
