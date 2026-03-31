extends Node2D

@export var activate_on_start: bool = false

@export var player_inventory: PlayerInventory
@export var show_on_start: bool = true
@onready var label: Label = $Label

var default_process_mode: ProcessMode
var default_modulation: Color

var print_header: String

func _ready() -> void:
	#print_header = owner.name + ":" + name + ":"
	if !show_on_start:
		hide()
	
	default_process_mode = process_mode
	default_modulation = modulate
	
	if activate_on_start:
		activate()

func deactivate() -> void:
	process_mode = Node.PROCESS_MODE_DISABLED
	hide()

func _on_pool_component_activated() -> void:
	activate()
	
func activate() -> void:
	process_mode = default_process_mode
	modulate = default_modulation
	show()
	label.text = "$" + str(player_inventory.last_collected_cash_value)
	
	var tween: Tween = create_tween()
	var new_modulate: Color =  default_modulation
	new_modulate.a = 0
	var time: float = 0.8
	var effect_new_position: Vector2 = position + Vector2(position.x, position.y - 100)
	tween.set_parallel(true)
	tween.tween_property(self, "position", effect_new_position , time)
	tween.tween_property(self, "modulate", new_modulate, time)
	await tween.finished
	hide() 
