extends RigidBody2D

var default_rotation: float
@onready var npc_drive_component: NpcDriveComponent = $EntityComponents/NpcDriveComponent
@onready var npc_crash_component: NpcCrashComponent = $EntityComponents/NpcCrashComponent

func _ready() -> void:
	default_rotation = rotation

func _on_pool_component_activated() -> void:
	rotation = default_rotation
	linear_velocity = Vector2.ZERO
	angular_velocity = 0
	npc_drive_component._set_physics()
	npc_drive_component.enable()
	npc_crash_component.disable()
	

func _on_pool_component_deactivated() -> void:
	pass # Replace with function body.

func _on_crash_detector_component_crash_detected() -> void:
	npc_drive_component.disable()
	npc_crash_component.enable()
