extends Area2D
class_name CollectableComponent

@export var client: Node2D

enum CollectableTypes{SELECT, CASH}
@export var collectable_type: CollectableTypes

enum CollectableEffects{QUEUE_FREE, CUSTOM}
@export var collectable_effect: CollectableEffects = CollectableEffects.QUEUE_FREE

@export var collectable_value_properties: CollectableValueProperties

@export_category("Optional")
## Assign a manual callable when collected.
@export var custom_callable_client: Node
@export var custom_callable: StringName

func _ready() -> void:
	if client == null:
		printerr(owner.name, ":", name, ": ERROR: NO CLIENT WAS ASSIGNED")

func _on_area_entered(_area: Area2D) -> void:
	match collectable_effect:
		CollectableEffects.QUEUE_FREE:
			client.queue_free()
		CollectableEffects.CUSTOM:
			custom_callable_client.call(custom_callable)
