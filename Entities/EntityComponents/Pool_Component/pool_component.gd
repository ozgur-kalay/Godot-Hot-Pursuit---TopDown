extends Node
class_name PoolComponent

signal activated
signal deactivated

@export_category("Debug")
@export var print_activated: bool

@export var enabled: bool = true

@export_group("Options")
## Optional: If no client is assigned than the owner is set as the client
@export var client: Node2D

var is_active: bool = false

func _ready() -> void:
	if client == null:
		client = owner
	
	if !enabled:
		deactivate()

func activate(spawn_position: Vector2) -> void:
	if !enabled:
		return
	client.position = spawn_position
	client.set_deferred("process_mode", Node.PROCESS_MODE_INHERIT)
	client.show()
	is_active = true
	activated.emit()
	if print_activated:
		print(owner.name, ":", name, ": activated")

func deactivate() -> void:
	client.set_deferred("process_mode", Node.PROCESS_MODE_DISABLED)
	client.hide()
	is_active = false
	deactivated.emit()

func _process(_delta: float) -> void:
	if not is_active:
		return
	
	if client.position.y > client.get_viewport_rect().size.y:
		deactivate()
	elif client.position.y < -(client.get_viewport_rect().size.y * 0.5):
		deactivate()
