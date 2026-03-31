@tool
extends Node2D
class_name EntityPool

class PoolItem:
	var item : Node2D
	var pool_component: PoolComponent

@export_category("Debug")
@export var print_spawned: bool = false
@export var print_clients_signal_received: bool = false
@export var print_spawn_success_failure: bool = false

@export_category("Control Options")
@export var enabled: bool = true
## This means this pool will only work if the player is pressing the gas.
## This is a flag set to control the release of NPCs and goodies.
## If you dont want this to be effected by player movement then make this false.
@export var enable_on_gas: bool = true

@export_category("Storage Properties")
@export var item: PackedScene = null
@export var storage_size: int = 10

@export_category("Spawn Options")
enum SpawnModes{Auto, OnSignal}
@export var spawn_mode: SpawnModes
@export var spawn_points: SpawnPoints

@export var spawn_time_min: float = 1.0 :
	get: return spawn_time_min
	set(val):
		spawn_time_min = val
		if spawn_time_min > spawn_time_max:
			spawn_time_max = spawn_time_min
			
@export var spawn_time_max: float = 1.0:
	get: return spawn_time_max
	set(val):
		spawn_time_max = val
		if spawn_time_max < spawn_time_min:
			spawn_time_min = spawn_time_max

@export_group("Spawn On Signal")
@export var signal_client: Node 
@export var signal_name: StringName

@onready var print_header: String

@onready var timer: Timer = $Timer

var pool_items: Array[PoolItem]

func _ready() -> void:
	if Engine.is_editor_hint():
		return
	if !enabled:
		return
	print_header = owner.name + ":" + name + ":"
	
	match spawn_mode:
		SpawnModes.Auto:
			timer.timeout.connect(_on_time_out)
			_start_timer()
		SpawnModes.OnSignal:
			var clients_signal: Signal = signal_client.get(signal_name)
			clients_signal.connect(_on_clients_signal)
	
	_initialize_pool()

func _process(delta: float) -> void:
	if Engine.is_editor_hint():
		return
	if enable_on_gas:
		if Input.is_action_pressed("gas"):
			enabled = true
		else:
			enabled = false

func _on_time_out() -> void:
	spawn_item()
	_start_timer()

func _start_timer() -> void:
	timer.start(randf_range(spawn_time_min, spawn_time_max))

func _on_clients_signal() -> void:
	spawn_item()
	if print_clients_signal_received:
		print(print_header, " Clients signal recieved")

func _initialize_pool() -> void:
	if item == null:
		printerr(print_header, "No item was given.")
		return
	
	pool_items.resize(storage_size)
	for i in storage_size:
		var item_instance: Node2D = item.instantiate()
		add_child(item_instance)
		var pool_item: PoolItem = PoolItem.new()
		pool_item.item = item_instance
		pool_item.pool_component = item_instance.find_child("PoolComponent")
		if pool_item.pool_component == null:
			printerr(print_header, "pool component is null")
		pool_item.pool_component.activated.connect(_on_pool_component_activated)
		pool_item.pool_component.deactivated.connect(_on_pool_component_deactivated)
		pool_item.pool_component.deactivate()
		pool_items[i] = pool_item

func _on_pool_component_activated() -> void:
	pass
	#print(print_header, "item activated received")
	
func _on_pool_component_deactivated() -> void:
	pass
	#print(print_header, "item deactivated received")

func spawn_item() -> void:
	if !enabled:
		return
	var _debug_spawn_success: bool = false
	for pool_item in pool_items:
		if pool_item.pool_component.is_active:
			continue
		var spawn_point: Classes.SpawnPoint = _get_spawn_point_obj()
		if spawn_point == null:
			pool_item.pool_component.activate(position)
		else:
			pool_item.pool_component.activate(spawn_point.center)
		_debug_spawn_success = true
		break
	
	if print_spawn_success_failure:
		if _debug_spawn_success:
			print(print_header, "spawn was success.")
		else:
			print(print_header, "no item was spawned as all are allready active. Increase storage_size.")
	
func _get_spawn_point_obj() -> Classes.SpawnPoint:
	if spawn_points == null:
		return null
	return spawn_points.get_point()
