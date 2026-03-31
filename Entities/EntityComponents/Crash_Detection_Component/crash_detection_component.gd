extends Area2D

signal crash_detected

var print_header: String

func _ready() -> void:
	print_header = owner.name + ":" + name + ":"

func _on_area_entered(area: Area2D) -> void:
	print(print_header, ": CRASH DETECTED!")
	crash_detected.emit()
