extends Node2D
#class_name SpawnPoints

@export var randomize_points: bool = true

var spawn_points: Array[Vector2] = []
var available_points: Array[Vector2] = []


func _ready() -> void:
	spawn_points.clear()
	
	for child in get_children():
		# Convert child local position → global space
		spawn_points.append(global_position + child.position)
	
	available_points.append_array(spawn_points)
	
	if randomize_points:
		available_points.shuffle()

# =========================
# Public API
# =========================
#func get_random_point() -> Vector2:
	#if spawn_points.is_empty():
		#return global_position
	#return spawn_points.pick_random()

# Optional deterministic access (useful with pooling index)

func get_random_point() -> Vector2:
	print(name, ": get_point")
	var point: Vector2
	if spawn_points.is_empty():
		point = global_position
	else:
		point = available_points.pick_random()
		var i = available_points.find(point)
		available_points.remove_at(i)
		
		print("available_points.size() = " , available_points.size())
		
		if available_points.size() == 0:
			available_points.append_array(spawn_points)
			if randomize_points:
				available_points.shuffle()
		
	return point
