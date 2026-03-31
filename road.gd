extends Sprite2D

@export var player_drive_properties: PlayerDriveProperties

var scroll_offset: float = 0.0

# Adjusts how much of the players speed is used to give the desired visual effect of the road moving
var visual_fx_factor: float = 0.2

func _process(delta: float) -> void:
	scroll_offset += _get_speed(delta)
	material.set("shader_parameter/scroll_offset", scroll_offset)
	
func _get_speed(delta: float) -> float:
	return -(player_drive_properties.current_speed * visual_fx_factor) * delta
