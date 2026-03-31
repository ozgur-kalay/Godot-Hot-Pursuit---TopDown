extends Node

signal release_text

func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_select"):
		release_text.emit()
