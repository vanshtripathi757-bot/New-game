extends Node3D

@onready var player: CharacterBody3D = $Player

var message_label: Label
var prompt_label: Label
var room_label: Label
var message_timer := 0.0

var mat_floor: StandardMaterial3D
var mat_wall: StandardMaterial3D
var mat_wood: StandardMaterial3D
var mat_dark_wood: StandardMaterial3D
var mat_metal: StandardMaterial3D
var mat_glass: StandardMaterial3D
var mat_lamp: StandardMaterial3D

func _ready() -> void:
	_make_materials()
	_build_house()
	_build_lighting()
	_build_furniture()
	_build_interactions()
	_build_hud()
	player.world_controller = self

func _process(delta: float) -> void:
	if message_timer > 0.0:
		message_timer -= delta
		if message_timer <= 0.0 and message_label:
			message_label.text = ""
	_update_room_name()

func _make_materials() -> void:
	mat_floor = _mat(Color("#55483d"), 0.82)
	mat_wall = _mat(Color("#b6aa96"), 0.95)
	mat_wood = _mat(Color("#76513a"), 0.75)
	mat_dark_wood = _mat(Color("#392a24"), 0.78)
	mat_metal = _mat(Color("#39434a"), 0.38, 0.7)
	mat_glass = _mat(Color(0.28, 0.48, 0.55, 0.35), 0.12, 0.0)
	mat_lamp = _mat(Color("#f4c77b"), 0.3, 0.0)

func _mat(color: Color, roughness: float = 0.8, metallic: float = 0.0) -> StandardMaterial3D:
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.roughness = roughness
	material.metallic = metallic
	return material

func _build_house() -> void:
	# Three connected rooms: Hall, Workshop, Storage.
	for center_x in [0.0, 8.0, 16.0]:
		_box(self, "Floor", Vector3(center_x, -0.15, 0), Vector3(8, 0.3, 8), mat_floor)
		_box(self, "Ceiling", Vector3(center_x, 3.35, 0), Vector3(8, 0.2, 8), mat_dark_wood, false)
		_box(self, "Rug", Vector3(center_x, 0.015, 0), Vector3(3.2, 0.035, 2.3), mat_dark_wood, false)
	# Exterior walls.
	_box(self, "West wall", Vector3(-4, 1.6, 0), Vector3(0.25, 3.2, 8), mat_wall)
	_box(self, "East wall", Vector3(20, 1.6, 0), Vector3(0.25, 3.2, 8), mat_wall)
	_box(self, "North wall", Vector3(8, 1.6, -4), Vector3(24, 3.2, 0.25), mat_wall)
	_box(self, "South wall", Vector3(8, 1.6, 4), Vector3(24, 3.2, 0.25), mat_wall)
	# Partitions with wide open doorways.
	for partition_x in [4.0, 12.0]:
		_box(self, "Partition left", Vector3(partition_x, 1.6, -2.58), Vector3(0.22, 3.2, 2.85), mat_wall)
		_box(self, "Partition right", Vector3(partition_x, 1.6, 2.58), Vector3(0.22, 3.2, 2.85), mat_wall)
		_box(self, "Door header", Vector3(partition_x, 2.85, 0), Vector3(0.22, 0.7, 2.35), mat_dark_wood)
	# Door frames and room signs.
	for x in [4.0, 12.0]:
		for z in [-1.12, 1.12]:
			_box(self, "Door frame", Vector3(x, 1.55, z), Vector3(0.32, 3.1, 0.16), mat_dark_wood, false)
	_add_sign(Vector3(0, 2.8, -3.82), "MAIN HALL")
	_add_sign(Vector3(8, 2.8, -3.82), "WORKSHOP")
	_add_sign(Vector3(16, 2.8, -3.82), "STORAGE")

func _add_sign(pos: Vector3, text_value: String) -> void:
	var sign := Label3D.new()
	sign.text = text_value
	sign.position = pos
	sign.font_size = 32
	sign.modulate = Color("#e7d2ad")
	sign.outline_size = 6
	sign.outline_modulate = Color("#30231d")
	sign.billboard = BaseMaterial3D.BILLBOARD_DISABLED
	add_child(sign)

func _build_lighting() -> void:
	var environment := WorldEnvironment.new()
	var env := Environment.new()
	env.background_mode = Environment.BG_SKY
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.ambient_light_color = Color("#82909b")
	env.ambient_light_energy = 0.42
	env.tonemap_mode = Environment.TONE_MAPPER_FILMIC
	env.fog_enabled = true
	env.fog_light_color = Color("#7c8588")
	env.fog_density = 0.008
	environment.environment = env
	add_child(environment)
	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-48, -32, 0)
	sun.light_energy = 0.55
	sun.shadow_enabled = true
	add_child(sun)
	for x in [0.0, 8.0, 16.0]:
		var lamp := OmniLight3D.new()
		lamp.position = Vector3(x, 2.95, 0)
		lamp.light_color = Color("#ffd6a0")
		lamp.light_energy = 1.15
		lamp.omni_range = 8.5
		lamp.shadow_enabled = true
		add_child(lamp)
		_box(self, "Ceiling lamp", Vector3(x, 3.12, 0), Vector3(0.8, 0.08, 0.8), mat_lamp, false)

func _build_furniture() -> void:
	# Main hall: sofa, coffee table, side cabinet.
	_box(self, "Sofa base", Vector3(-1.3, 0.42, 1.45), Vector3(3.0, 0.55, 0.9), mat_dark_wood)
	_box(self, "Sofa back", Vector3(-1.3, 0.95, 1.82), Vector3(3.0, 0.75, 0.22), mat_wood)
	_box(self, "Coffee table", Vector3(0.2, 0.48, -0.1), Vector3(1.8, 0.12, 1.0), mat_wood)
	_box(self, "Table leg", Vector3(-0.5, 0.23, -0.45), Vector3(0.12, 0.45, 0.12), mat_dark_wood)
	_box(self, "Table leg", Vector3(0.9, 0.23, -0.45), Vector3(0.12, 0.45, 0.12), mat_dark_wood)
	_box(self, "Side cabinet", Vector3(-3.0, 0.65, -1.8), Vector3(1.2, 1.3, 0.8), mat_wood)
	# Workshop: workbench, shelves, tool shapes.
	_box(self, "Workbench", Vector3(7.0, 0.9, -2.6), Vector3(3.6, 0.18, 1.0), mat_wood)
	for x in [5.5, 8.5]:
		_box(self, "Workbench leg", Vector3(x, 0.43, -2.6), Vector3(0.16, 0.9, 0.16), mat_dark_wood)
	_box(self, "Workshop shelf", Vector3(10.8, 1.4, 2.7), Vector3(1.0, 2.6, 0.45), mat_dark_wood)
	for y in [0.65, 1.35, 2.05]:
		_box(self, "Shelf board", Vector3(10.8, y, 2.42), Vector3(1.25, 0.1, 0.9), mat_wood)
	_box(self, "Tool chest", Vector3(6.0, 0.5, 1.6), Vector3(1.4, 0.9, 0.8), mat_metal)
	# Storage: crates, barrels, stacked boxes.
	for i in range(3):
		_box(self, "Storage crate", Vector3(14.0 + i * 1.2, 0.48, -2.7), Vector3(0.95, 0.95, 0.95), mat_wood)
	_box(self, "Tall crate", Vector3(18.0, 0.75, 2.4), Vector3(1.2, 1.5, 1.2), mat_dark_wood)
	_cylinder(self, "Storage barrel", Vector3(14.2, 0.65, 2.4), 0.48, 1.3, mat_wood)
	_cylinder(self, "Storage barrel", Vector3(15.5, 0.65, 2.4), 0.48, 1.3, mat_wood)

func _cylinder(parent: Node3D, object_name: String, pos: Vector3, radius: float, height: float, material: Material) -> void:
	var body := StaticBody3D.new()
	body.name = object_name
	body.position = pos
	parent.add_child(body)
	var mesh_instance := MeshInstance3D.new()
	var mesh := CylinderMesh.new()
	mesh.top_radius = radius
	mesh.bottom_radius = radius
	mesh.height = height
	mesh_instance.mesh = mesh
	mesh_instance.material_override = material
	body.add_child(mesh_instance)
	var collision := CollisionShape3D.new()
	var shape := CylinderShape3D.new()
	shape.radius = radius
	shape.height = height
	collision.shape = shape
	body.add_child(collision)

func _box(parent: Node3D, object_name: String, pos: Vector3, dimensions: Vector3, material: Material, collision: bool = true) -> void:
	var holder: Node3D
	if collision:
		holder = StaticBody3D.new()
	else:
		holder = Node3D.new()
	holder.name = object_name
	holder.position = pos
	parent.add_child(holder)
	var mesh_instance := MeshInstance3D.new()
	var mesh := BoxMesh.new()
	mesh.size = dimensions
	mesh_instance.mesh = mesh
	mesh_instance.material_override = material
	holder.add_child(mesh_instance)
	if collision:
		var collision_node := CollisionShape3D.new()
		var shape := BoxShape3D.new()
		shape.size = dimensions
		collision_node.shape = shape
		holder.add_child(collision_node)

func _build_interactions() -> void:
	_add_interactable(Vector3(-2.7, 0.9, -1.8), "OLD LETTER", "The letter is addressed to someone who left years ago. The final line reads: 'The workshop key is still where we hid it.'")
	_add_interactable(Vector3(7.0, 1.25, -2.1), "WORKSHOP NOTE", "A handwritten note: 'Check the storage shelves before you restore the power.'")
	_add_interactable(Vector3(17.0, 1.1, -2.4), "LOCKED JOURNAL", "The journal is locked. A small brass symbol is stamped on its cover. There may be another clue nearby.")

func _add_interactable(pos: Vector3, title_text: String, body_text: String) -> void:
	var area := Area3D.new()
	area.name = title_text.replace(" ", "_")
	area.position = pos
	area.add_to_group("interactable")
	area.set_meta("title", title_text)
	area.set_meta("body", body_text)
	add_child(area)
	var shape_node := CollisionShape3D.new()
	var shape := SphereShape3D.new()
	shape.radius = 1.0
	shape_node.shape = shape
	area.add_child(shape_node)

func _build_hud() -> void:
	var layer := CanvasLayer.new()
	layer.name = "MobileHUD"
	add_child(layer)
	var root := Control.new()
	root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	layer.add_child(root)
	room_label = Label.new()
	room_label.position = Vector2(22, 24)
	room_label.add_theme_font_size_override("font_size", 22)
	room_label.add_theme_color_override("font_color", Color("#f4e6ce"))
	root.add_child(room_label)
	prompt_label = Label.new()
	prompt_label.anchor_left = 0.5
	prompt_label.anchor_right = 0.5
	prompt_label.anchor_top = 0.72
	prompt_label.anchor_bottom = 0.72
	prompt_label.position = Vector2(-180, -20)
	prompt_label.size = Vector2(360, 42)
	prompt_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	prompt_label.add_theme_font_size_override("font_size", 19)
	prompt_label.add_theme_color_override("font_color", Color("#ffe0a3"))
	root.add_child(prompt_label)
	message_label = Label.new()
	message_label.anchor_left = 0.5
	message_label.anchor_right = 0.5
	message_label.anchor_top = 0.5
	message_label.anchor_bottom = 0.5
	message_label.position = Vector2(-230, 20)
	message_label.size = Vector2(460, 120)
	message_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	message_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	message_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	message_label.add_theme_font_size_override("font_size", 20)
	message_label.add_theme_color_override("font_color", Color("#fff1d6"))
	root.add_child(message_label)
	_add_control_button(root, "↑", Vector2(104, -178), Vector2(64, 64), Vector2(24, 1), "up")
	_add_control_button(root, "↓", Vector2(104, -38), Vector2(64, 64), Vector2(24, 1), "down")
	_add_control_button(root, "←", Vector2(34, -108), Vector2(64, 64), Vector2(24, 1), "left")
	_add_control_button(root, "→", Vector2(174, -108), Vector2(64, 64), Vector2(24, 1), "right")
	var interact := Button.new()
	interact.text = "INTERACT"
	interact.anchor_left = 1.0
	interact.anchor_right = 1.0
	interact.anchor_top = 1.0
	interact.anchor_bottom = 1.0
	interact.position = Vector2(-174, -112)
	interact.size = Vector2(148, 64)
	interact.add_theme_font_size_override("font_size", 17)
	root.add_child(interact)
	interact.pressed.connect(player.interact)

func _add_control_button(root: Control, caption: String, offset: Vector2, button_size: Vector2, anchor: Vector2, direction: String) -> void:
	var button := Button.new()
	button.text = caption
	button.anchor_left = 0.0
	button.anchor_right = 0.0
	button.anchor_top = 1.0
	button.anchor_bottom = 1.0
	button.position = Vector2(offset.x, offset.y)
	button.size = button_size
	button.add_theme_font_size_override("font_size", 26)
	root.add_child(button)
	var vector := Vector2.ZERO
	match direction:
		"up": vector = Vector2(0, -1)
		"down": vector = Vector2(0, 1)
		"left": vector = Vector2(-1, 0)
		"right": vector = Vector2(1, 0)
	button.button_down.connect(player.set_touch_direction.bind(vector, true))
	button.button_up.connect(player.set_touch_direction.bind(vector, false))

func update_prompt(text_value: String) -> void:
	if prompt_label:
		prompt_label.text = text_value

func show_message(text_value: String) -> void:
	if message_label:
		message_label.text = text_value
		message_timer = 5.0

func _update_room_name() -> void:
	if not room_label or not player:
		return
	var x_pos: float = player.global_position.x
	var current_room := "MAIN HALL"
	if x_pos >= 4.0 and x_pos < 12.0:
		current_room = "WORKSHOP"
	elif x_pos >= 12.0:
		current_room = "STORAGE"
	room_label.text = current_room + "  •  THE OLD HOUSE"
