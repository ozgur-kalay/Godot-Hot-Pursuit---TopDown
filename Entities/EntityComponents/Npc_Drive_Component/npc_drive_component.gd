extends Node2D

@export var enabled: bool = true

@export var npc_drive_properties: NpcDriveProperties

var player_drive_properties = preload("res://Resources/player_drive_properties.tres")

@export_group("Options")
## Optional if no client is given the owner is set as the client.
@export var client: Node2D
var print_header: String
var final_speed: float
@onready var direction_marker: Marker2D = $DirectionMarker

func _ready() -> void:
	if npc_drive_properties == null:
		enabled = false
		return

	if client == null:
		client = owner
	
	
	print_header = owner.name + ":" + name + ":"

func _physics_process(_delta: float) -> void:
	if !enabled:
		return
	
	var _reverse_time: float = 0.02
	var _forward_time: float = 0.3 # 0.7
	if Input.is_action_pressed("gas"):
		final_speed = lerpf(final_speed, npc_drive_properties.speed * 0.1, _reverse_time)
	else:
		final_speed = -lerpf(final_speed, npc_drive_properties.speed, _forward_time)
	
	var direction: Vector2 = (global_position - direction_marker.global_position).normalized() * final_speed
	client.position += direction

func enable() -> void:
	enabled = true
	final_speed = npc_drive_properties.speed * .2

func disable() -> void:
	enabled = false
