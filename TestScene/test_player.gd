extends Area2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print(name, ": global_location: ", global_position)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var speed: float = 3
	var dir_vec: Vector2 = Input.get_vector("test_left", "test_right", "test_up", "test_down")
	position += dir_vec * speed


func _on_test_spawn_points_area_shape_entered(area_rid: RID, area: Area2D, area_shape_index: int, local_shape_index: int) -> void:
	print("local_shape_index = ", local_shape_index)
