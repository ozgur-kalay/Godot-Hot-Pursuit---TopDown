extends Sprite2D

@export var player_drive_properties: CarDriveProperties

var scroll_offset: float = 0.0
var scroll_speed_multiplier: float = 1.4

func _process(delta: float) -> void:
	scroll_offset += -player_drive_properties.current_speed * delta
	material.set("shader_parameter/scroll_offset", scroll_offset * scroll_speed_multiplier)
