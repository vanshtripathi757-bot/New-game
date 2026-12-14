extends Area3D
@export_enum("wood", "stone", "berry", "water") var resource_type: String = "wood"
@export var amount: int = 1
var _collected: bool = false

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node3D) -> void:
	if _collected or not body.has_method("collect_resource"):
		return
	_collected = true
	body.call("collect_resource", resource_type, amount)
	queue_free()
