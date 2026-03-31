extends Node2D

@export var player_car_drive_props: PlayerDriveProperties
@onready var speed_arm: Sprite2D = $SpeedArm

@onready var speed_digital: Label = $SpeedDigital

# Adjusts how much of the players speed is to be used. Range 10-100
var visual_fx_factor: float = 20

func _physics_process(_delta: float) -> void:
	speed_arm.rotation_degrees = player_car_drive_props.current_speed * visual_fx_factor
	speed_digital.text = str(int(player_car_drive_props.current_speed * 10))
