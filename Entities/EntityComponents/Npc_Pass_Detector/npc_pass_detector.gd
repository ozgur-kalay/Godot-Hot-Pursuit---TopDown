extends Area2D

signal npc_car_passed(cash_value: int)

func _on_area_entered(_area: Area2D) -> void:
	pass
	#print(owner.name, ":", name, ": npc car detected = ", area.owner.name)

func _on_area_exited(area: Area2D) -> void:
	print(owner.name, ":", name, ": npc car passed = ", area.owner.name)
	var npc_pass_component: NpcPassComponent = area
	if npc_pass_component.client.position.y > position.y:
		var cash_value = npc_pass_component.collectable_value.value
		npc_pass_component.disable()
		npc_car_passed.emit(cash_value)
