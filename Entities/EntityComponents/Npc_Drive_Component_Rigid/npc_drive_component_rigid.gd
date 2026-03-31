extends Node2D
class_name NpcDriveComponent

@export var enabled: bool = true

@export var npc_drive_properties: NpcDriveProperties

var player_drive_properties = preload("res://Resources/player_drive_properties.tres")

@export_group("Options")
## Optional if no client is given the owner is set as the client.
@export var client: RigidBody2D
var print_header: String
var final_speed: float
@onready var direction_marker: Marker2D = $DirectionMarker

func _ready() -> void:
	if npc_drive_properties == null:
		enabled = false
		return

	if client == null:
		client = owner
	
	_set_physics()
	
	print_header = owner.name + ":" + name + ":"

func _set_physics() -> void:
	client.linear_damp = npc_drive_properties.linear_damp
	client.angular_damp = npc_drive_properties.angular_damp
	client.mass = npc_drive_properties.mass

func _physics_process(_delta: float) -> void:
	if !enabled:
		return
	
	var _reverse_time: float = 0.02
	var _forward_time: float = 0.7 # 0.7
	if Input.is_action_pressed("gas"):
		final_speed = lerpf(final_speed, npc_drive_properties.speed, _reverse_time)
	else:
		final_speed = -lerpf(final_speed, npc_drive_properties.speed, _forward_time)
	
	var direction: Vector2 = (global_position - direction_marker.global_position).normalized() * final_speed
	client.apply_central_force(direction)

func enable() -> void:
	enabled = true
	final_speed = npc_drive_properties.speed * .2

func disable() -> void:
	enabled = false
