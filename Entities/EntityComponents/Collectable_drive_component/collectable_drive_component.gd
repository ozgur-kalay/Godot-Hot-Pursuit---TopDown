extends Node
class_name CollectableDriveComponent

@export var collectable_drive_properties: CollectableDriveProperties

var player_drive_properties = preload("res://Resources/player_drive_properties.tres")

@export_group("Options")
## Optional if no client is given the owner is set as the client.
@export var client: Node2D

var final_speed: float
var enabled: bool = true

func _ready() -> void:
	if collectable_drive_properties == null:
		enabled = false
		return

	if client == null:
		client = owner

func _physics_process(_delta: float) -> void:
	if !enabled:
		return
		
	if Input.is_action_pressed("gas"):
		final_speed = lerpf(final_speed, _get_speed(), 0.5)
	else:
		final_speed = lerpf(final_speed, collectable_drive_properties.speed, 0.5)

	client.position.y -= final_speed
	
func _get_speed() -> float:
	var _speed: float = -(player_drive_properties.current_speed - collectable_drive_properties.speed)
	return _speed
