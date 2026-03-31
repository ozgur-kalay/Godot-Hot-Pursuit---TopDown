extends Node
class_name NpcCrashComponent

@export var enabled: bool = false

@export var npc_drive_properties: NpcDriveProperties

var player_drive_properties = preload("res://Resources/player_drive_properties.tres")

@export_group("Options")
## Optional if no client is given the owner is set as the client.
@export var client: RigidBody2D
var print_header: String
var final_speed: float

var crash_speed: float
var post_crash_speed_increament: float = 10

func _ready() -> void:

	if client == null:
		client = owner
	
	print_header = owner.name + ":" + name + ":"
	
	reset_crash_speed()

func _physics_process(_delta: float) -> void:
	if !enabled:
		return
	
	#client.apply_central_impulse(Vector2(0, 2000))
	client.apply_impulse(Vector2(0, crash_speed))
	client.apply_torque(10)
	crash_speed += lerpf(1, post_crash_speed_increament, 0.2)

func enable() -> void:
	enabled = true
	reset_crash_speed()

func disable() -> void:
	enabled = false

func reset_crash_speed() -> void:
	crash_speed = npc_drive_properties.speed * 0.01
