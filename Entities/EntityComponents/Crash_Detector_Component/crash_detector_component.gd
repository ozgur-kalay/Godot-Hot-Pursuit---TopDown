extends Area2D
class_name CrashDetector

signal crash_detected
@export var crash_detectable_sibling: CrashDetectable

var print_header: String

func _ready() -> void:
	print_header = owner.name + ":" + name + ":"
	if crash_detectable_sibling == null:
		printerr(print_header, " crash detectable sibling must be given to avoid self detection.")

func _on_area_entered(area: Area2D) -> void:
	if area != crash_detectable_sibling:
		crash_detected.emit()
