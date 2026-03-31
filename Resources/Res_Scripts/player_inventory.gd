extends Resource
class_name PlayerInventory

# last_collected_cash is used by ui elements, its for visual effects only.
var last_collected_cash_value: int = 0

var cash: int = 0

func add_cash(value: int) -> void:
	cash += value
	last_collected_cash_value = value
	
