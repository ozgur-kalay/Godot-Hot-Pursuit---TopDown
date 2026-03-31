extends CharacterBody2D


@export var drive_properties: PlayerDriveProperties
@onready var sprite_2d: Sprite2D = $Sprite2D

var half_tex_size: float = 0
var clamp_left: float = 0
var clamp_right: float = 0
var mouse_pos_x: float = 0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	half_tex_size = sprite_2d.texture.get_size().x / 7 / 2 * sprite_2d.scale.x
	clamp_left = half_tex_size
	clamp_right = get_viewport_rect().size.x - half_tex_size
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	_apply_accelaration(delta)
	_apply_steering(delta)
	#print(name, ": speed = ", drive_properties.current_speed)
	

func _apply_accelaration(delta: float) -> void:
	var accel: float = Input.is_action_pressed("gas")
	
	if accel > 0:
		drive_properties.current_speed += drive_properties.accel_rate * accel * delta
	else:
		drive_properties.current_speed -= drive_properties.decel_rate * delta
		
	drive_properties.current_speed = clampf(drive_properties.current_speed, 0.0, drive_properties.max_speed)
	
	#linear_velocity = Vector2(0, drive_properties.current_speed)

func _apply_steering(dt: float) -> void:
	if Input.is_action_pressed("gas"):
		mouse_pos_x = get_viewport().get_mouse_position().x
	position.x = move_toward(position.x, mouse_pos_x, drive_properties.steering_accel * drive_properties.current_speed * dt)
	
	var dx = mouse_pos_x - position.x
	
	# Convert your logic into velocity
	velocity.x = dx * drive_properties.steering_accel * drive_properties.current_speed
	
	# Clamp to avoid insane impulses
	var _vel_clamp: float = 0.01 * dt
	velocity.x = clamp(velocity.x, -_vel_clamp, _vel_clamp)
	
	position.x = clampf(position.x, clamp_left, clamp_right)
	
