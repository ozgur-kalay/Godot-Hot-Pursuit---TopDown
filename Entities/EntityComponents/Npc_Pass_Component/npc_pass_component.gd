@tool
extends Area2D
class_name NpcPassComponent

@export var enabled: bool = true 

@export var collectable_value: CollectableValueProperties

@export_group("Options")
## If not set the owner is set as the client by default.
@export var client: Node2D
var collision_shape: CollisionShape2D
@export var enable_signal_client: Node
@export var enablesignal_name: StringName
@export var disable_signal_client: Node
@export var disable_signal_name: StringName

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Engine.is_editor_hint():
		return
	for child in get_children():
		if child is CollisionShape2D:
			collision_shape = child
			
	if collision_shape == null:
		enabled = false
		printerr(owner.name, get_parent().name, ":", name, ": does not have a collision shape. Use a rect that is the height of the NPC." )
		return
	
	collision_shape.shape.size.x = get_viewport_rect().size.x
	
	if client == null:
		client = owner
		
	if enable_signal_client != null:
		var _signal: Signal = enable_signal_client.get(enablesignal_name)
		_signal.connect(enable)
	
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta: float) -> void:
	if Engine.is_editor_hint():
		return
	if !enabled:
		return
	collision_shape.global_position.x = get_viewport_rect().size.x / 2
	
func enable() -> void:
	enabled = true
	set_deferred("monitorable", true)
	collision_shape.set_deferred("disabled", false)
	
func disable() -> void:
	enabled = false
	set_deferred("monitorable", false)
	collision_shape.set_deferred("disabled", true)
	
