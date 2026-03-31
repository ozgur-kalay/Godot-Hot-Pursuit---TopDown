extends Area2D
class_name CollectorComponent

signal cash_collected

@export var player_inventory: PlayerInventory

func _on_area_entered(area: Area2D) -> void:
	var collectable: CollectableComponent = area
	
	match collectable.collectable_type:
		CollectableComponent.CollectableTypes.CASH:
			_collect_cash(collectable.collectable_value_properties.value)

func _on_npc_pass_detector_npc_car_passed(cash_value: int) -> void:
	_collect_cash(cash_value)
	
func _collect_cash(cash_value: int) -> void:
	player_inventory.add_cash(cash_value)
	cash_collected.emit()
	
