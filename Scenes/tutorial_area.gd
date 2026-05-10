extends Area2D

@onready var tutorial: Control = $"../../TutorialList"


func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if (event is InputEventMouseButton) and (event.button_index == MOUSE_BUTTON_LEFT) and (event.pressed):
		tutorial.visible = !tutorial.visible
