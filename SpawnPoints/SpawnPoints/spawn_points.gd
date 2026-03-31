extends Node2D
class_name SpawnPoints

@export var randomize_points: bool = true
@export var shuffle_frequency: int = 10
var shuffle_count_down: int

var spawn_points: Array[Classes.SpawnPoint] = []
var available_points: Array[Classes.SpawnPoint] = []

func _ready() -> void:
	spawn_points.clear()
	
	for child in get_children():
		
		var spawn_point: Classes.SpawnPoint = Classes.SpawnPoint.new()
		spawn_point.collision_shape = child
		spawn_point.shape_index = child.get_index()
		spawn_point.center = child.global_position
		spawn_points.append(spawn_point)
	
	available_points.append_array(spawn_points)
	
	shuffle_count_down = shuffle_frequency
	if randomize_points:
		available_points.shuffle()

func _on_area_shape_entered(area_rid: RID, area: Area2D, area_shape_index: int, local_shape_index: int) -> void:
	spawn_points[local_shape_index].occupants_count +=1


func _on_area_shape_exited(area_rid: RID, area: Area2D, area_shape_index: int, local_shape_index: int) -> void:
	spawn_points[local_shape_index].occupants_count -=1

# ==========
# Public
# ==========
func get_point() -> Classes.SpawnPoint:
	var _spawn_point: Classes.SpawnPoint = null
	
	for spawn_point in available_points:
		if spawn_point.occupants_count > 0:
			continue
		else:
			_spawn_point = spawn_point
			break
	
	if randomize_points:
		shuffle_count_down -= 1
		if shuffle_count_down <= 0:
			shuffle_count_down = shuffle_frequency
			available_points.shuffle()
			
	if _spawn_point != null:
		return _spawn_point
	else:
		return null
